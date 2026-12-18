---
# qou-55ub
$schema: bean/1.0.0
title: 'Formalise in Lean that the Markov trace, the Hoefsmit pairing and the electroweak coupling have placement depth 0 (conj:knot-indexed-convolution-grid)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:31:46Z
updated_at: 2026-12-14T23:39:05Z
parent: qou-rtxm
---

Demoted from prop:knot-indexed-convolution-grid by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1; the brief: a vacuous Lean cannot back a proved result). The lean.ref placement_depth is a def (:= 0 on an enum) and the only theorem is rfl on that lookup table. The narrative proof (values stay in Q(q) because each operation uses only field operations with constants in Q(q): z for the trace, Hoefsmit rescaled seminormal entries for the pairing, the Hecke relations for the coupling) appears sound and rests on jones1987 and hoefsmit1974.

## Done when

Lean: H_m(q) over Q(q) (or Z[q^{+-1}]) with its Markov trace at z = q^3/(q^2+1) and the rational Hoefsmit form; theorem that tr_M and chi_lambda map Q(q)-coefficient elements to Q(q), and that the coupling lands in H_6 over Z[q^{+-1}]; then restore the block to a proposition (conjecture propagation up).

## Fill-lean 2026-12-11 (qou PR #13687, branch claude/fill-lean-A-2026-12-11)

Trace and coupling items proved (knot_indexed_convolution_grid_depth_zero); block is prop:knot-indexed-convolution-grid again. Remaining: new conj:knot-indexed-convolution-grid-hoefsmit (chi_lambda(x) in Q(q)), which needs the rational seminormal entries in Lean.

## Fill-lean 2026-12-18 (qou PR #15481, branch claude/fill-lean-W4-2026-12-11)

The Hoefsmit placement (chi_lambda(x) in Q(q)) is proved as item 3 of prop:knot-indexed-convolution-grid. Main's prop:knot-indexed-convolution-grid-hoefsmit stays beside it; folding one into the other is an open choice. R8 pass. Completed when #15481 merges.
