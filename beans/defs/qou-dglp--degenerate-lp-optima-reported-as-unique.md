---
# qou-dglp
$schema: bean/1.0.0
title: 'Degenerate LP optima reported as unique (active set / argmin / dual not invariant)'
status: in-progress
type: bug
priority: normal
tags:
    - exact-solutions
    - claim-status
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-11T21:00:00Z
parent: qou-sdx0
---

Found 2026-12-11 by the qou-lpdr sibling (thread 'Drain the strangulation milestones', session_01VQDpPg2RGjqg4fd6gi7hFe). When HiGHS is replaced by an exact certified simplex, some probes report a different, equally certified optimal point. That means the claimed point was never unique:
- computations/compound_shift_nf.py: triton x* and objective identical; active set {0,1,2,3,4} (HiGHS) vs {0,1,2,3,5} (exact); the witness calls the active set a "DISCRETE invariant".
- computations/probes/k_versus_selected_operator_probe.py: A=2 x* support {γ,σ₀,e⁻} vs {γ,σ₀,L₋}; objective and assertion unchanged.
- phase_b_lr_branching_constraint_probe: "dual pinned by the cost alone" picks the y0 = 0 point of a one-parameter family of duals.
- computations/pn_alpha_lp_dual.py: box-LP optimum 0 on a degenerate face, mirror vertex (L₋ vs L₊); landed on PR #13529 (owner card 'Land all').

Owner card 2026-12-11, 'Bean + audit (Recommended)': write an audit listing every degenerate-LP claim with both certified vertices; no content edits until the owner rules.

Done when: the audit (docs/audits/2026-12-11-degenerate-lp-optima.md) lists each case with its certified alternative and a proposed wording, and the owner has ruled on the wording.
