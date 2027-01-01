---
# cj01
$schema: bean/1.0.0
title: 'Conjecture carrier: He4DemandClosure (NuclearOperatorRegimes.lean) — §3b, framework/substrate §3b carrier'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-05T13:20:00Z
updated_at: 2026-12-27T16:01:15Z
parent: qou-v2om
---

§3b conjecture-class Lean carrier `instance : He4DemandClosure := sorry` at folio/quantum-observable-universe/lean/QOU/Interactions/NuclearOperatorRegimes.lean:141. The sorry IS the conjecture (per AGENTS.md §3b) — do NOT fabricate an instance (audit-dodge). Category: framework/substrate §3b carrier. Track backing/derivation status; advance only via genuine derivation or owner-directed reframing. Parent: b9cj.

## Round 69 Formalization Progress (PR #8293)
- Formalized `QOU.Interactions.trefoil_eq_hopfMinus_gen1_and_intertwine` (sorry-free, 0 advisories across all 6 static vacuity audits).
- Verified at 80-dps `mpmath` (`computations/probes/scale_mobius_adjoint_reduced_trefoil_probe.py`, `scriptHash: ae187b673714`, Commit 1 `9b139cda51963d9af6817b576a80c90bb2f74d00`, Commit 2 / Witness `474ee8c61ef5b687f244b6a129aeb23ef9956372`, PR `litlfred/qou#8293`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — checked against main's Lean (milestone drain qou-sfms, batch A, theme card 'lean' option A)
Carrier now at QOU/Confinement/NuclearOperatorRegimes.lean:142 as class He4DemandClosure with instances for [] and [c] only; the general closure is still open, so this stays as its tracking bean. Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua

## 2026-12-22, re-measured on main (thread "Make the conjecture carriers honest statements", via the drain manager)
The carrier is now an honest class with no instance and no code-level sorry, so the "instance := sorry" this bean describes no longer exists. The file path above is stale: carriers moved (for example He4DemandClosure is now in QOU/Confinement/NuclearOperatorRegimes.lean, and QCollatz is in the collatz_* files under QOU/Observations). What remains is the open research conjecture itself, which moves forward only through a genuine derivation.



## 2026-12-27 05:22Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' to audit the carrier.



## 2026-12-27 06:29Z audit result
He4DemandClosure is only a predicate on a list of numbers. The real statement is now a Lean theorem over ordered commutative rings: with the recorded operators, helium-4 has zero demand if 5h² ≤ 2, and does not if 3h² ≥ 2. Recommendation: remove the carrier. An owner card for the PR is pending.



## 2026-12-27 11:03Z
The owner approved it; it is litlfred/qou#20531 (helium-4 and torus-knot classes), with the merge manager.



## 2026-12-27 16:02Z: litlfred/qou#20531 merged (e416c9de77)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
