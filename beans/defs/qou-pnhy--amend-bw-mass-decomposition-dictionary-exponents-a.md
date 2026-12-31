---
# qou-pnhy
$schema: bean/1.0.0
title: 'Amend bw-mass-decomposition-dictionary: exponents are not numerology'
status: completed
pr: 8359
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T08:37:58Z
updated_at: 2026-12-31T23:44:06Z
parent: qou-v2om
---

The block declines term-mapping as 'a numerological exercise' -- right about COEFFICIENTS, wrong about EXPONENTS. An A-scaling exponent measures tensor body-order, the diagnostic the C(A,2) cap proof already used successfully. Amend to permit exponent-fingerprinting while keeping the coefficient-fitting ban.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8359, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

_2026-12-22T10:42:14Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — drain round 4 re-check (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Open content change, released.** `observations/bw-mass-decomposition-dictionary.md` is on main and still declines term-mapping; amending it to permit exponent-fingerprinting is a content change, which needs the owner's card. Listed on this lane's research card.
Checked against qou `main` at `9f00384e0b`.

## Update 2026-12-31T23:41:47Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
Claimed. Owner card 2026-12-31 ~23:30Z (relayed), option "Scaling exponents": powers of A may be compared with the model, fitted coefficients still may not, no reason given in the text. Draft PR #22316 (@ `e87faa9e05e9`). Close on merge.

## Closed 2026-12-31T23:44:06Z (editor session_01EucfRqm6G9mfzrAwgFGDgH)
PR #22316 merged as `d2b0e14200`: the block now allows comparing powers of A with the model and still refuses fitted coefficients (owner card 2026-12-31, option "Scaling exponents").
