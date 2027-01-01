---
# qou-i5so
$schema: bean/1.0.0
title: 'RESEARCH: descent measure on the Skein filtration ell — one lemma buys q-Collatz halting AND q-NS regularity'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-15T21:16:08Z
updated_at: 2027-01-01T05:22:00Z
parent: qcz14
---



## Round 69 Update (2026-11-18T11:37:12Z)
- Addressed in PR `litlfred/qou#8454` (HEAD `23a754272622fa31774e4f5d1455018224c86d36`, C1 `bcdf148ad3ef8ce5d5b1c640e65680b5b11b62b6`).

## Claim reset and applicability review 2026-11-22T21:40:00Z

Reset in-progress -> todo on owner card 2026-11-22 ("Do all three", analytic-conjectures drain thread). No bean update or main commit was carrying this claim. Re-claim with `bun run beans:claim` if you pick it up.

Applicability check against the rulings in force on 2026-11-22 (docs/coordination/owner-rulings.md): strand colour states, the rescaled generator b = -qX, convention D, photon norm 1, block-level U(1)_em charge, the photon/electron words. Verdict: Still applies, RESTATED: 'q-NS regularity' means fixed q > 1 only, per the 2026-11-21 ruling; the title's 'one lemma buys ... q-NS regularity' does not extend to classical NS. The 2026-11-18 note citing PR #8454 is void: it closed unmerged.

## 2026-11-22T21:58:00Z: applicability review — RESCOPE

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. See the reset note: "q-NS regularity" is fixed q > 1 only; #8454 note void.


Correction 2026-11-22T22:00:00Z: the reset note above lists "photon norm 1" among the rulings checked. That wording was wrong: the 2026-11-22 ruling keeps the photon as 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 with its fixed constant term 1, not a norm-one definition. No verdict here depended on it.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qcz14` (q-Collatz) per owner Option B (2027-01-01); conjecture summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
