#!/usr/bin/env bash
# publish-staleness-check.sh — does the live site, or the default paper's PDF,
# lag main by more than N hours? (issue #14147)
#
#   scripts/publish-staleness-check.sh [--max-hours N] [--repo OWNER/NAME] [--markdown FILE]
#
# Reads, through the GitHub API (gh), what gh-pages says it was built from:
#   site   build.json                                    sha
#   paper  papers/<default>/<default>.json               commit
# and compares each with main. An artefact is STALE when main has a commit it
# does not include that the artefact's publisher would act on, and the oldest
# such commit reached main more than N hours ago (default 6: both publishers run
# hourly and a paper build takes about 90 minutes). The clock starts when main
# moved past the published commit, read from the repository's push activity, not
# at the commit's own date: a pull request merged now can carry commits written
# yesterday (2026-12-22 09:39Z, a false alarm of 11 h minutes after a merge).
# When the activity does not reach back that far, the commit's date is used (the
# published commit's own when GitHub lists only the newest of a long gap). For
# the paper only changes under
# the Paper PDF job's watched paths count; when the oldest unpublished commit
# is not itself a watched-path change the lag is an over-estimate, on the safe
# side.
#
# Exit 0 fresh, 1 stale, 2 could not tell. Prints a table; --markdown also
# writes it to FILE (the Publish health workflow puts it in the alert issue).
#
# Why: on 2026-12-13 the default paper had failed every hour since 2026-12-11
# while the other papers kept publishing, so gh-pages took a "paper PDFs at"
# commit every hour and looked alive. The age of the default paper's PDF was
# the one number that showed it, and nothing read it.
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
. "$ROOT/scripts/lib/paper-env.sh"
MAX_HOURS=6
REPO="$REPO_SLUG"
MD=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --max-hours) MAX_HOURS="$2"; shift 2 ;;
    --repo)      REPO="$2"; shift 2 ;;
    --markdown)  MD="$2"; shift 2 ;;
    -h|--help)   sed -n 2,24p "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done
PAPER="$DEFAULT_PAPER"
# The Paper PDF job's watched paths (.github/workflows/paper-pdf.yml, job
# `changed`, env PATHS). Keep the two in step.
PAPER_PATHS='^(folio/|references\.bib$|scripts/build-paper-pdf\.sh$|scripts/publish-paper-pdf\.sh$|scripts/lib/|\.folio-assistant-pin$|\.github/workflows/paper-pdf\.yml$)'

raw() { gh api "repos/$REPO/contents/$1?ref=gh-pages" -H "Accept: application/vnd.github.raw" 2>/dev/null; }
main=$(gh api "repos/$REPO/commits/main" --jq .sha 2>/dev/null) || { echo "? cannot read main" >&2; exit 2; }
now=$(date -u +%s)

# When main moved past commit $1: the time of the push whose `before` is $1.
# Empty when the last 100 pushes do not show it.
landed_after() {
  gh api "repos/$REPO/activity?ref=refs/heads/main&per_page=100" 2>/dev/null \
    | jq -r --arg p "$1" '[.[] | select(.before == $p) | .timestamp] | max // empty' 2>/dev/null
}

worst=0
rows=()
check() { # name published_sha paths_regex
  local name=$1 pub=$2 paths=$3 state lag="0" note=""
  if [ -z "$pub" ]; then
    state="unknown"; note="gh-pages names no source commit"; [ $worst -lt 2 ] && worst=2
  elif [ "$pub" = "$main" ]; then
    state="fresh"; note="at main"
  else
    local cmp; cmp=$(gh api "repos/$REPO/compare/$pub...$main" \
      --jq '{ahead: .ahead_by, first: ((if (.commits | length) < .ahead_by then .base_commit else .commits[0] end).commit.committer.date // ""), files: [.files[].filename]}' 2>/dev/null)
    if [ -z "$cmp" ]; then
      state="unknown"; note="cannot compare ${pub:0:12}...main"; [ $worst -lt 2 ] && worst=2
    else
      local ahead first nfiles relevant=1
      ahead=$(jq -r .ahead <<<"$cmp"); first=$(jq -r .first <<<"$cmp")
      nfiles=$(jq '.files | length' <<<"$cmp")
      if [ -n "$paths" ] && [ "$nfiles" -lt 300 ] && ! jq -r '.files[]' <<<"$cmp" | grep -Eq "$paths"; then
        relevant=0
      fi
      if [ "$relevant" = 0 ]; then
        state="fresh"; note="main is $ahead commit(s) ahead, none on a watched path"
      else
        local since what="main moved past it"
        since=$(landed_after "$pub")
        [ -n "$since" ] || { since=$first; what="oldest unpublished commit written"; }
        lag=$(( (now - $(date -u -d "$since" +%s)) / 3600 ))
        note="main is $ahead commit(s) ahead; $what ${since}"
        if [ "$lag" -gt "$MAX_HOURS" ]; then state="STALE"; [ $worst -lt 1 ] && worst=1; else state="behind"; fi
      fi
    fi
  fi
  rows+=("| $name | \`${pub:0:12}\` | ${lag} h | $state | $note |")
}

site_sha=$(raw build.json | jq -r '.sha // empty' 2>/dev/null)
paper_sha=$(raw "papers/$PAPER/$PAPER.json" | jq -r '.commit // empty' 2>/dev/null)
check "site (build.json)" "$site_sha" ""
check "paper PDF ($PAPER)" "$paper_sha" "$PAPER_PATHS"

out=$(
  echo "Live gh-pages against main \`${main:0:12}\`, threshold ${MAX_HOURS} h, $(date -u +%Y-%m-%dT%H:%MZ):"
  echo
  echo "| artefact | built from | lag | state | detail |"
  echo "|---|---|---|---|---|"
  printf '%s\n' "${rows[@]}"
)
echo "$out"
[ -n "$MD" ] && echo "$out" > "$MD"
[ -n "${GITHUB_STEP_SUMMARY:-}" ] && echo "$out" >> "$GITHUB_STEP_SUMMARY"
exit $worst
