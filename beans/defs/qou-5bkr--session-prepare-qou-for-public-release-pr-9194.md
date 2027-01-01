---
# qou-5bkr
$schema: bean/1.0.0
title: 'Session: prepare qou for public release (PR #9194)'
status: completed
type: epic
priority: normal
created_at: 2026-11-23T21:14:50Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-5vkl
---

EXTERNAL AGENT ACTIVE (HANDS-OFF FOR SWARM, 2026-11-23):
- PR #9194 rebase-merged onto main (21:36Z).
- External agent actively working on:
  1. Scan full git history for secrets, emails, private paths;
  2. Build site + Lean + PDF locally (no deploy);
  3. Add Read-the-work links to the site home page;
  4. Add CITATION.cff (no Zenodo release yet).
STRICT SWARM DECONFLICTION: Do NOT touch CITATION.cff, site home_page / index landing page, README.md, CONTRIBUTING.md, CONTRIBUTORS.md, authors-note, build-site.sh, publish-main-local.sh, or run gh-pages deploy while external agent owns this track.

## 2026-11-24 — fence crossed on owner's direct request (litlfred/qou#9383)

The owner asked directly (2026-11-24, "2y 3y 4y" and follow-ups) for the site landing, the work-plan page and the QA wiring. #9383 edits `scripts/build-site.sh`, `scripts/publish-main-local.sh` and one README row (links only), which this bean fences to the public-release agent. Recorded here so that agent sees it.

## 2026-11-24 — fence crossed again on an owner ruling (litlfred/qou#9396)
Owner ruling 2026-11-24, "1 qou is platform later" (recorded in docs/coordination/owner-rulings.md). PR #9396 makes qou a platform layer as dth-hrh is: index.config.json (site.landing "qou") + index.lock.json mounting the layers at the root, workspaces package.json, and the site built by cat-harness-tools build-instance-site.ts (Documents landing with the LHS navbar, papers at en/<slug>/, LaTeX PDF and Word as export links). It edits the fenced build-site.sh and publish-main-local.sh (both now run the platform route) and replaces #9383's build-site-landing.py with scripts/site-extras.py; README.md, CONTRIBUTING.md, CONTRIBUTORS.md and the authors' note are NOT touched. The owner ruled this directly, so the fence is crossed knowingly. #9383 is superseded (its commits are rebased into #9396); closing it is the owner's call. No gh-pages deploy was run.

## 2026-12-03 — status check: NOT done; owner-deferred (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
w478 and zo8u are completed. 1o0d and hdgf are drafts marked '[DEFERRED per owner]', and vluq (split into qou + qou-private) is todo. Stays open until the owner un-defers public release.


## 2026-12-27T14:12:00Z — claimed by thread "Drain stability epic, fourth sibling"

Owner 2026-12-27 14:07Z: one agent per epic in qou-5vkl. This thread owns epics qou-5bkr, qou-xip2, qou-nu9d. Re-measuring on main 801f7d798f before working.


## 2026-12-27T15:00:00Z — thread "Drain stability epic, fourth sibling"

The repo is public (owner 2026-12-27: "It is open now"); this epic's name is stale. qou-vluq completed. Only qou-1o0d and qou-hdgf remain, both parked as draft until qou-5vkl closes.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `completed` (preserved/merged into `qou-ufju`). PR #9194 rebase-merged (2026-11-23); summary and 2 owner-deferred release drafts (`qou-1o0d`, `qou-hdgf`) moved under `qou-ufju`.
