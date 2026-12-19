---
# qou-spr1
$schema: bean/1.0.0
title: "Sprint cycles: swarm manager, merge train, handover and a near-final build per sprint"
status: in-progress
type: feature
priority: high
created_at: 2026-11-29T19:40:00Z
updated_at: 2026-12-19T14:42:00Z
parent: qou-nu9d
related: [qou-s028]
---

Owner, 2026-11-29 19:38Z: "keep merging and i want a near final build on currnent sprint (add bean to create srpint cycles w/ swmar mananger, handover, etc.)". Also: "just make sure abrupt shutfowns are coming" — sessions end without warning when budget runs out.

Make the 2026-11-29 merge-train day a repeatable cycle:
1. **Sprint open**: a swarm manager names the sprint goal, the threads, and one merge-train owner (owner rulings 2026-11-29 17:39Z "Merged train so things don't collide" and 18:24Z "Open PR's merge when green and ready for anything that is incoming").
2. **During**: threads open PRs and mark them ready; only the train merges (sweep: `/mnt/project-files/merge-log/sweep.sh`); re-pin at most every 15 min (each qou main push restarts a ~40 min site build); after any references.bib conflict, check brace depth 0 and no duplicate keys (a dropped brace broke every PDF 17:28–18:31Z, fixed in qou#10422).
3. **Sprint close**: one re-pin, one site + PDF build from that main, verified on gh-pages ("Publish qou <sha>" and "paper PDFs at <sha>" commits).
4. **Handover, continuously** (abrupt shutdown is the normal case): append each merge and re-pin to the merge log as it happens; keep this bean and the log as the restart point; no state only in a session.

## Handover state at 19:40Z
- qou main after re-pin 21 (#10434, 4ecda46): pins cat-harness 5756e29, tools 233b871, core 16c7e31, sci 31cb0cb. folio-assistant keeps sci 8216256.
- Log: /mnt/project-files/merge-log/merge-log-2026-11-28.md (passes 14–18).
- Open drafts left alone: qou#10309, #10305, #10162, #10153, #10137, #10117, #9400; cat-harness#1442; sci#220.
- Known QA debt: sci#255's model-estimates-with-error has no committed command (gen-skill-commands); BringSchwingerNormalizationDerivationReal has a duplicate declaration on main; site QA job fails on unresolved links (advisory).

## Done when
A sprint-cycle process (BPMN or skill) exists with the four phases above, names the swarm-manager and merge-train roles, and one sprint has been run through it ending in a verified site + PDF build.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `(none)` -> `qou-nu9d`. It was an orphan; sprint cycles, merge train and handover are agent operations (`qou-nu9d`). Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: process/tooling. Verdict: open; process or tooling. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 14:42Z — claimed (thread "Document swarm-manager handover process", session_0151ZZJzbmdazchNP463E3mJ)

Claimed on the swarm manager's idle sweep. Plan: author a `sprint-cycle` BPMN in cat-harness `sdlc/processes/` whose four phases call the existing subprocesses (swarm-work-item-open, merge-train, swarm-work-item-heartbeat) and add a close phase (one re-pin, one build from that main, verified). Rides on cat-harness PR 1518 (branch claude/project-thread-cr5dow). Cross-links qou PR 15961 (swarm-sibling-launch §5). Note: the qou GitHub Pages site is deprecated (AGENTS.md "Build output"); the close-phase build check will name the PDF build artifact, not gh-pages.

## 2026-12-19 15:05Z — process written (half of "Done when")

`Process_SprintCycle` (cat-harness `sdlc/processes/sprint-cycle.bpmn`, checklist, svg) and `swarm-work-item` §6 "Sprints" are on litlfred/cat-harness#1518, head `99f6fd82b`, which has gone to the merge steward. It has the four phases, and the swarm-manager and merge-steward lanes. It cross-links qou#15961 (swarm-sibling-launch §5). Still open: run one sprint through it, ending in a verified build. That needs the swarm manager to open a sprint after #1518 merges. Since the qou GitHub Pages site is deprecated, "verified" means the build ran on the re-pinned main sha and its artefacts exist, not a gh-pages commit.
