---
# cj151
$schema: bean/1.0.0
title: 'Conjecture carrier: jet_filtered_knot_factor (jet_filtered_knot_factor.lean) — §3b, framework/substrate §3b carrier'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T04:47:56Z
parent: qou-j5ch
---

§3b conjecture-class Lean carrier `instance : jet_filtered_knot_factor := sorry` at folio/quantum-observable-universe/lean/QOU/BraidKnot/jet_filtered_knot_factor.lean:67. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## Progress Update (2026-11-18 — Round 66, PR #8415)

- Added unconditional q-Plancherel weight consequences (`jetWeight_eq_zero_of_dq_zero`, `jetWeight_mul_partitionFunction`), conditional `jet_filtered_knot_factor` consumer theorems (`factor_sub_eq_zero`, `weighted_factor_eq`, `factor_diff_eq`), and falsifiability witness `not_of_mismatch` in `QOU/BraidKnot/jet_filtered_knot_factor.lean` (PR litlfred/qou#8415).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. jet_filtered_knot_factor carrier has no physics mention on main. The cited batch PR #8415 is still open and unmerged, so it is not evidence of progress.

- **2026-11-28 (merge-steward)**: Landed PR `#10036` (`claude/drain-cj05-kummer-filtration-and-cj151-jet-factor-20261128` @ `014807148e46`) onto `origin/main` at `a6e28adf8051481fee4e6a33043b1ce8c8fe5692` (`MISSING: 0`, draining `[CommRing]` / `0 Real.*` theorems; kept open/in-progress per Rule 13a for §3b conjecture carrier).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 03:05Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' to audit the carrier: find it on main, test for a trivial instance, check the literature, then prove it, refute it or restate it.



## 2026-12-27 03:48Z audit result (so(N) thread)
The class is trivial and the statement is refuted: two orders of the same three pairs give different Jones polynomials. The draft and patch are in /mnt/project-files/six-conjecture-classes/. The owner card for corrections and retirements is pending; keep this bean open until that PR merges.



## 2026-12-27 04:20Z
The correction is in litlfred/qou#20438, which is with the merge manager. Close this bean when it merges.



## 2026-12-27 04:48Z closed
litlfred/qou#20438 is merged.
