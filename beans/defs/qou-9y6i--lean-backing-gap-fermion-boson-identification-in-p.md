---
# qou-9y6i
$schema: bean/1.0.0
title: 'Lean backing gap: fermion/boson identification in prop:fermion-boson-knot-link'
status: todo
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-19T05:00:00Z
parent: qou-j79y
---

Block `knots-particles-confinement/fermion-boson-knot-link`. On branch `claude/lean-backing-knots-1207` the topological half is now derived (`QOU.BraidsAndKnots.FermionBosonKnotLink.t2_knot_iff_odd_link_iff_even`: closure of sigma_0^n in B_2 has gcd(2,n) components, from the strand permutation).

Missing: the identification one component <-> alpha_{!=0} != 0 (fermion) and two components with antiparallel orientation <-> alpha_{!=0} = 0 (boson). The proof block itself says this link is asserted, not derived. Owner decision: split into a proved topological proposition plus a conjecture for the weight identification (about 20 dependents cite prop:fermion-boson-knot-link, so a re-kind propagates).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: Lean backing gap. Verdict: open; math, goes on theme card L. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## Round-3 note 2026-12-15

Lean backing gap for prop:fermion-boson-knot-link. Belongs to the Lean foundations work. Not drained in the round-3 sweep, thread "Drain figure and chore backlogs".

## 2026-12-19 note (thread "Re-home orphan beans") — stays OPEN (rule 13a)

The owner's 2026-12-07 "Split it" is applied on main (commit 1bed4be78):
`prop:fermion-boson-knot-link` keeps the proved component count (Lean
`t2_knot_iff_odd_link_iff_even`), and the identification moved to the new
`conj:fermion-boson-weight` (`knots-particles-confinement/fermion-boson-weight.md`), whose
status note names this bean as its tracker. So the split is done, but this bean now tracks an
open conjecture and must not be closed: its remaining items are (1) odd n: Reeb winding gives
wt_{!=0}(alpha) != 0; (2) even n: additivity of torus weights over the two antiparallel
components; (3) the spin-statistics reading; no Lean statement yet.
