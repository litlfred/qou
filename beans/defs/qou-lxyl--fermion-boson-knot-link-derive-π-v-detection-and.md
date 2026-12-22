---
# qou-lxyl
$schema: bean/1.0.0
title: 'fermion-boson-knot-link: derive π_V detection and spin statements'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:51Z
updated_at: 2026-12-22T09:45:31Z
parent: qou-uisz
---

prop:fermion-boson-knot-link now fixes the antiparallel orientation for T(2,n), n even, so that the two vertical windings cancel. Still asserted: that π_V(α) detects the Reeb winding (nonzero for one component, n odd), and the half-integer/integer spin statements. Supply these or demote the block to a remark/definition of the dictionary.

From the narrative-proof owner-items pass, 2026-11-29.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math/content. Verdict: open; math or content, owned elsewhere or too large for this round; no card. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. Settled by the owner's split of 2026-12-07 ("Split it"). prop:fermion-boson-knot-link now states only "for odd n it is a knot (1 component); for even n it is a link (2 components)", backed by `QOU.BraidsAndKnots.FermionBosonKnotLink.t2_knot_iff_odd_link_iff_even`. The two asserted claims this bean listed (π_V detects the Reeb winding; the spin statements) moved to conj:fermion-boson-weight, tracked by qou-9y6i, which stays open.
