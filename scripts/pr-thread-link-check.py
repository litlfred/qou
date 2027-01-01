#!/usr/bin/env python3
"""Warn when a qou pull request body has no link to its project thread.

Every PR opened from a project thread should carry the thread link
(`...?thread=cmsg_...`) so the owner and the PR board can see which thread
owns it. A PR made by a session outside the project carries the marker
`<!-- no-project-thread -->` instead, so the absence is explicit.

Warn-only: always exits 0. It never blocks a merge.

Usage:
    scripts/pr-thread-link-check.py 20870 20868   # named PRs
    scripts/pr-thread-link-check.py --open        # every open PR
    scripts/pr-thread-link-check.py --recent 50   # newest N PRs, any state

Reads PRs with `gh api` (REST only).
"""
import json
import re
import subprocess
import sys

REPO = "litlfred/qou"
THREAD = re.compile(r"thread=cmsg_[A-Za-z0-9]+")
WAIVER = "<!-- no-project-thread"


def gh(path):
    out = subprocess.run(["gh", "api", path], check=True, capture_output=True, text=True).stdout
    return json.loads(out)


def prs(args):
    if args and args[0] == "--open":
        res, page = [], 1
        while True:
            batch = gh(f"repos/{REPO}/pulls?state=open&per_page=100&page={page}")
            res += batch
            if len(batch) < 100:
                return res
            page += 1
    if args and args[0] == "--recent":
        n = int(args[1]) if len(args) > 1 else 30
        return gh(f"repos/{REPO}/pulls?state=all&sort=created&direction=desc&per_page={min(n, 100)}")[:n]
    return [gh(f"repos/{REPO}/pulls/{int(a)}") for a in args]


def classify(body):
    body = body or ""
    if THREAD.search(body):
        return "linked"
    if WAIVER in body:
        return "waived"
    return "missing"


def main(argv):
    if not argv:
        print(__doc__)
        return 0
    missing = 0
    for pr in prs(argv):
        status = classify(pr.get("body"))
        if status == "missing":
            missing += 1
            print(f"WARN  #{pr['number']}  {pr['head']['ref']}  no project-thread link "
                  f"(add `...?thread=cmsg_...`, or `<!-- no-project-thread -->` if made outside the project)")
        else:
            print(f"ok    #{pr['number']}  {status}")
    print(f"{missing} PR(s) without a thread link (warn only)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
