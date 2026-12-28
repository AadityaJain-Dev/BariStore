#!/bin/sh
# Makes pr/<work-branch>: the work branch's change, without the fork-only paths (.fork/paths), as one commit on
# upstream/main, and pushes it to the fork. Run it on a feature/ or bugfix/ branch with everything committed.
# The commit's subject is PR.md's first line (its "# " taken off), else the branch's last commit's subject.
set -eu
root=$(git rev-parse --show-toplevel)
branch=$(git branch --show-current)
case "$branch" in
    feature/*|bugfix/*) ;;
    *) echo "Run it on a feature/ or bugfix/ branch, not '$branch'." >&2; exit 1;;
esac
if ! git diff --quiet || ! git diff --cached --quiet; then
    echo "Commit or set aside the changes first." >&2; exit 1
fi
git remote get-url upstream >/dev/null 2>&1 || git remote add upstream https://github.com/barismd/BariStore.git
git fetch -q upstream main

excludes=""
for p in $(tr -d '\r' < "$root/.fork/paths" | sed -e '/^#/d' -e '/^[[:space:]]*$/d'); do
    excludes="$excludes :(exclude)$p"
done

index=$(mktemp)
msg=$(mktemp)
trap 'rm -f "$index" "$msg"' EXIT
GIT_INDEX_FILE="$index" git read-tree upstream/main
# shellcheck disable=SC2086
if ! git diff --binary upstream/main...HEAD -- . $excludes | GIT_INDEX_FILE="$index" git apply --cached --3way; then
    echo "The change does not apply to upstream/main: merge upstream/main into $branch first." >&2; exit 1
fi
tree=$(GIT_INDEX_FILE="$index" git write-tree)
if [ "$tree" = "$(git rev-parse 'upstream/main^{tree}')" ]; then
    echo "$branch changes nothing outside the fork-only paths." >&2; exit 1
fi

if [ -f "$root/PR.md" ]; then
    sed -n '1{s/^#* *//;p;}' "$root/PR.md" > "$msg"
else
    git log -1 --format=%s > "$msg"
fi
commit=$(git commit-tree "$tree" -p upstream/main -F "$msg")
pr="pr/$branch"
git branch -f "$pr" "$commit"
git push --force-with-lease origin "$pr"
echo "Pushed $pr ($(git diff --shortstat upstream/main "$pr")). Open the pull request from it against barismd/BariStore main."
