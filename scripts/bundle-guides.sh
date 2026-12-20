#!/bin/sh
# Copies each guide into its skill's folder, so that a skill reads the copy installed with it and
# fetches nothing. A link from one guide to another is pointed at the other skill's copy. What a
# guide holds between `<!-- plugin:skip -->` and `<!-- /plugin:skip -->`, each on a line of its
# own, is for readers outside the plugin and is left out of the copy.
#
#   scripts/bundle-guides.sh           write the copies
#   scripts/bundle-guides.sh --check   write nothing; fail when a copy is out of date
#
# Edit the guide at the root, never the copy, and run this after.
#
# The plugin is reviewed for the Claude directory, which refuses a plugin that fetches its
# instructions, runs a package, posts anything or changes the machine without a person's say.
# The checks below keep those out of the copies and out of the skills, and hold each skill to an
# "Ask first" section that names what it does only with the person's yes.

set -eu
cd "$(dirname "$0")/.."

check=false
if [ "${1:-}" = "--check" ]; then check=true; fi

stripped=$(mktemp)
tmp=$(mktemp)
trap 'rm -f "$stripped" "$tmp"' EXIT

failed=0

# forbid <file> <label> <extended regex> <why>
forbid() {
  if grep -nE "$3" "$1" >&2; then
    echo "$2: $4" >&2
    failed=1
  fi
}

# Every file a plugin user gets, against the rules of the directory.
review() {
  forbid "$1" "$2" 'raw\.githubusercontent\.com' \
    'a skill reads what it was installed with, never a file fetched later'
  forbid "$1" "$2" 'cdn\.jsdelivr\.net[^ )`]*\.json' \
    'a skill looks things up in the installed package, never in a file from the web'
  forbid "$1" "$2" '(^|[^[:alnum:]_-])npx ' \
    'a skill runs no package: it reads the package'"'"'s files'
  forbid "$1" "$2" 'gh (issue|pr) create' \
    'a skill drafts; the person posts'
}

for guide in integrate use themes contribute request; do
  copy="plugins/empty-tortilla/skills/empty-tortilla-$guide/$guide.md"

  # Leaves out each plugin:skip block and the blank lines just before it.
  if ! awk '
    /^<!-- plugin:skip -->$/ { if (skip) { print FILENAME ":" NR ": plugin:skip inside another" > "/dev/stderr"; bad = 1 }
                               skip = 1; blanks = 0; next }
    /^<!-- \/plugin:skip -->$/ { if (!skip) { print FILENAME ":" NR ": /plugin:skip without its start" > "/dev/stderr"; bad = 1 }
                                 skip = 0; next }
    skip { next }
    /^$/ { blanks++; next }
    { while (blanks > 0) { print ""; blanks-- } print }
    END { if (skip) { print FILENAME ": plugin:skip never closed" > "/dev/stderr"; bad = 1 }
          while (blanks > 0) { print ""; blanks-- }
          exit bad }
  ' "$guide.md" >"$stripped"; then
    failed=1
  fi

  sed -E 's#\]\(\./(integrate|use|themes|contribute|request)\.md#](../empty-tortilla-\1/\1.md#g' \
    "$stripped" >"$tmp"

  if grep -n '](\./' "$tmp" >&2; then
    echo "$guide.md: the links above lead out of the plugin, where an install has no file" >&2
    failed=1
  fi
  if grep -n 'plugin:skip' "$tmp" >&2; then
    echo "$guide.md: a plugin:skip marker above is not on a line of its own" >&2
    failed=1
  fi
  review "$tmp" "$guide.md"

  if [ "$check" = true ]; then
    if ! cmp -s "$tmp" "$copy"; then
      echo "out of date: $copy (run scripts/bundle-guides.sh)" >&2
      failed=1
    fi
  else
    cp "$tmp" "$copy"
  fi
done

for skill in plugins/empty-tortilla/skills/*/SKILL.md plugins/empty-tortilla/README.md; do
  review "$skill" "$skill"
done

# Each skill says, before anything else it asks of Claude, what waits for the person's yes.
for skill in plugins/empty-tortilla/skills/*/SKILL.md; do
  if ! grep -q '^## Ask first$' "$skill"; then
    echo "$skill: no '## Ask first' section: say what this skill does only with the person's yes" >&2
    failed=1
  fi
done

exit "$failed"
