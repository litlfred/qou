---
# qou-fx5g
$schema: bean/1.0.0
title: Update the ell-1 binding ceiling from 59% to 69.2% in downstream artifacts (D frame, proton pin)
status: scrapped
pr: 8302
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T13:08:39Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2om
---


## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8302, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — binding-hygiene drain (session https://claude.ai/code/session_01Qmmkt97hXiyVzatJQADqZY)

Premise check against `docs/coordination/owner-rulings.md` on main `2ae54ab40` (owner instruction 2026-11-21: no bean is worked on a superseded basis). Body has no evidence beyond the title. The 59% -> 69.2% ceiling is a ratio to measured binding, and the 'proton pin' it names should be re-checked against the q0 anchor rulings before any edit. Routed to the precision thread (q0 anchor) per the drain brief. Not touched.

_2026-12-22T11:35:25Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open, released.** No work on main since its last recorded section; what remains is a derivation, a content re-scope or a new probe, which needs the owner's pick (ask-before-changing). Kept open on the owner's lane card (2026-12-22, "Fix the three defects, keep rest").
Checked against qou `main` at `6395eb2455`.

## Triage Closeout (2027-01-01)

Status set to `scrapped`. Obsolete stale numerical target (`59% -> 69.2%` D-frame ceiling): `qou-bmz8` and commit `0a03025fe44` / PR #17446 proved `69.2%` came from stale pre-regen chi caches (post-regen ceilings are `0.1469 / 0.0692 / 0.1037 / 0.0440`).
