---
# cj4bb
$schema: bean/1.0.0
title: 'Conjecture carrier: TwoFiltrationBridge (TwoFiltrationBridge.lean) — §3b, framework/substrate §3b carrier'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T04:47:57Z
parent: qou-cv7z
---

§3b conjecture-class Lean carrier `instance : TwoFiltrationBridge := sorry` at folio/quantum-observable-universe/lean/QOU/BraidKnot/TwoFiltrationBridge.lean:69. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

### Progress (Round 71 — PR litlfred/qou#8300)
- Formalized in PR `litlfred/qou#8300` (`feat/round71-deltalambda-idempotent-ajtrefoil-n5-gbdepth-43c1`, Commit 1 `a2b0ac0a51416e015d2c71b026de5cf8836daab0`, Head `432940fd4ad329afd23f7d920528ba787ac8691a`, `scriptHash: 06c965f4587d`).

## 2026-11-22 — applicability review (wave-2, owner instruction to review older beans against current rulings)

**The carrier encodes a definition, per the 2026-11-16 demoted-conjecture review.** `/mnt/project-files/qou-demoted-conjectures/two-filtration-bridge/result.md` (summary table there): `d_II` in `conj:two-filtration-bridge` is defined by the cases the general proposition then "proves", so the statement is a tautology. The unproved content is two identifications (H-match: Goldman # on Z(H_n) intertwines with orientation reversal on periods; H-parity) plus a knot assignment. It also records an open tension with the Φ_q truncation result (max hook vs the Lusztig a-function). The honest next step is to restate the `TwoFiltrationBridge` class around H-match and H-parity, not to inhabit it. That restatement belongs with the demoted-conjecture relabel (draft PR #8088) and the owner's call. The PR #8300 note above does not change this.

## 2026-11-22 — applicability verdict (STRICT review, wave-2 brief)

**RESCOPE.** 2026-11-16 demoted-conjecture verdict: d_II is a definition; restate the carrier around H-match / H-parity (open conjecture: never closed).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 03:05Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' to audit the carrier: find it on main, test for a trivial instance, check the literature, then prove it, refute it or restate it.



## 2026-12-27 03:48Z audit result (so(N) thread)
A definition by cases, with nothing to conjecture. Retirement is proposed. The draft and patch are in /mnt/project-files/six-conjecture-classes/. The owner card for corrections and retirements is pending; keep this bean open until that PR merges.



## 2026-12-27 04:20Z
The correction is in litlfred/qou#20438, which is with the merge manager. Close this bean when it merges.



## 2026-12-27 04:48Z closed
litlfred/qou#20438 is merged.
