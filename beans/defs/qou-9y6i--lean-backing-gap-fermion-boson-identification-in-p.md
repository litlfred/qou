---
# qou-9y6i
$schema: bean/1.0.0
title: 'Lean backing gap: fermion/boson identification in prop:fermion-boson-knot-link'
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-27T16:01:19Z
parent: qou-j79y
---

Block `knots-particles-confinement/fermion-boson-knot-link`. On branch `claude/lean-backing-knots-1207` the topological half is now derived (`QOU.BraidsAndKnots.FermionBosonKnotLink.t2_knot_iff_odd_link_iff_even`: closure of sigma_0^n in B_2 has gcd(2,n) components, from the strand permutation).

Missing: the identification one component <-> alpha_{!=0} != 0 (fermion) and two components with antiparallel orientation <-> alpha_{!=0} = 0 (boson). The proof block itself says this link is asserted, not derived. Owner decision: split into a proved topological proposition plus a conjecture for the weight identification (about 20 dependents cite prop:fermion-boson-knot-link, so a re-kind propagates).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Lean backing gap for prop:fermion-boson-knot-link. Belongs to the Lean foundations work. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".

## 2026-12-19 drain (thread "Close Lean backing gaps and formalise gists")

No change. The topological half is on main (t2_knot_iff_odd_link_iff_even); the weight identification now lives in conj:fermion-boson-weight, an open conjecture, so per the 2026-09-06 directive this bean stays open until that conjecture closes.



## 2026-12-27 00:52Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations', which is attacking conj:fermion-boson-weight.



## 2026-12-27 01:21Z result
conj:fermion-boson-weight can't be proved as stated, because the paper doesn't say which form is attached to T(2,n). The Lean theorem closure_winding_weight (standard axioms only) proves what holds under each reading. If the weight is the winding of the strands, the rule holds, with antiparallel orientation as an explicit hypothesis. If the form is a trace of matrix coefficients under the adjoint action, the weight is 0 for every closed braid and the rule fails for odd n. Missing: a construction, from the axioms, of a form whose weight is the winding. This bean stays open. The PR waits on the owner's card.



## 2026-12-27 03:04Z
litlfred/qou#20338 (closure_winding_weight) is merged. This bean stays open for constructing the winding form.



## 2026-12-27 05:08Z
Assigned to 'Prove so(N) and sp(N) braid relations': construct the winding form from the axioms, or prove no such form exists.



## 2026-12-27 05:20Z result: compiled without sorry, on a local branch
The form exists. In O_q(SL_2) over any nontrivial commutative ring, the product of the matrix coefficients around an oriented closed braid is nonzero, and its weight is the winding, for the charge circle and for the thermal grading. The rule for T(2,n) holds for this form. The adjoint action gives weight 0 to every closed braid. The antiparallel hypothesis cannot be dropped: parallel strands give weight ±2, and the trace over all labels always has a part of nonzero weight.
Conflict: when the inner product is positive, q > 0, and the torus preserves the contact form and the inner product, every q-harmonic form has weight 0. So def:fermion-boson-decomposition, which asks a fermion to be harmonic, allows no fermions, and in that reading the conjecture is false for odd n. An owner card on how to change the definition is pending; keep this bean open.



## 2026-12-27 06:29Z
The winding form is proved to be a sum of eigenforms of its own weight, a single one for knots, and a fermion has a positive eigenvalue. The new wording is finished and waits on a second owner card.



## 2026-12-27 11:03Z
The owner approved it; it is litlfred/qou#20562 (particles as eigenforms), with the merge manager.



## 2026-12-27 16:02Z: litlfred/qou#20562 merged (c5f7712c07)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
