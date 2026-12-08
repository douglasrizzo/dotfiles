#!/usr/bin/env bash
# Fails when a staged text file, or the name and email git will commit with, matches a
# pattern in .git/info/private-patterns: one extended regex per line, case-insensitive,
# with # starting a comment. That file lives inside .git, so the patterns are never committed.
set -uo pipefail

file="$(git rev-parse --git-common-dir)/info/private-patterns"
[[ -s $file ]] || exit 0
patterns=$(tr -d '\r' <"$file" | grep -vE '^[[:space:]]*(#|$)') || exit 0

# grep exits 2 on an invalid pattern, which the checks below would read as "no match".
grep -qiE -e "$patterns" </dev/null
if (($? > 1)); then
	echo "invalid pattern in $file" >&2
	exit 2
fi

status=0
for ident in GIT_AUTHOR_IDENT GIT_COMMITTER_IDENT; do
	# Drop the trailing timestamp and timezone, leaving "Name <email>".
	who=$(git var "$ident" | sed -E 's/ [0-9]+ [-+][0-9]{4}$//')
	if grep -qiE -e "$patterns" <<<"$who"; then
		echo "$ident matches a private pattern: $who"
		status=1
	fi
done
if (($#)) && grep -nHiE -e "$patterns" -- "$@"; then
	status=1
fi
exit "$status"
