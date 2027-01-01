---
# cj8c
$schema: bean/1.0.0
title: 'Conjecture carrier: jet_convergence_classical_limit (jet_convergence_classical_limit.lean) — §3b, framework/substrate §3b carrier'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T05:06:11Z
parent: qou-j5ch
---

§3b conjecture-class Lean carrier `instance : jet_convergence_classical_limit := sorry` at folio/quantum-observable-universe/lean/QOU/BraidKnot/jet_convergence_classical_limit.lean:44. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.



**2026-08-01 (PR #4489):** FIXED — removed a FABRICATED trivial instance ⟨fun _=>0,0,tendsto_const_nhds⟩ (audit-dodge). Class was already content-bearing; now instance-less + sorry-free, matching sibling jet_filtered. Conjecture remains OPEN.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-01 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


**2026-11-20T08:32:31Z — owner-approved status change (coordinator session_01VQDpPdnjTBLBcPi6D5gj61, PR #8542 batch C):** in-progress → todo. Open conjecture: stale claim released; never to be completed while the conjecture is open (AGENTS rule 13a).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. jet_convergence_classical_limit carrier, no physics mention on main.

- **2026-11-28 (`#10069` landed)**: `[CommRing R]` / `PolyJetCat R` upgrade merged on `origin/main` at `75d8d91c2eb23e8eb954847693373ffd4fcd5362` (shrinking `transcendental-boundary-baseline.json` `378 -> 377`).

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 03:05Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' to audit the carrier: find it on main, test for a trivial instance, check the literature, then prove it, refute it or restate it.



## 2026-12-27 03:48Z audit result (so(N) thread)
The class is trivial, and the stated limit is false for every q > 1: the standard channel's share is at most (n−1)/(2n−5) for all nonnegative weights. The expected limit 1/4, 1/2, 1/4 is being proved next. The draft and patch are in /mnt/project-files/six-conjecture-classes/. The owner card for corrections and retirements is pending; keep this bean open until that PR merges.



## 2026-12-27 04:20Z
The correction is in litlfred/qou#20438. The corrected limit is proved in Lean (QOU.BraidKnot.ClassicalShare.shares_converge) on a private branch, and an owner card for its PR is pending. Held by 'Prove so(N) and sp(N) braid relations'; do not reassign.



## 2026-12-27 04:48Z
The limit theorem is litlfred/qou#20443, which the owner approved; it is with the merge manager. Close this bean when it merges.



## 2026-12-27 05:06Z closed
litlfred/qou#20443 merged: the shares of the three channels tend to 1/4, 1/2, 1/4.
