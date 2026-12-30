import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "reeb_chart_swap_every_item now also states the paragraph on orientation and dilations: the row weights in every grading (QOU/QuantumGroup/ChartRowWeights.lean), and that the real dilation is in the torus only for t = 0. Issue #21250." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.QuantumGroup.ReebChartSwapCircle.reeb_chart_swap_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
    { kind: "status", date: "2026-12-26", body: "Proved for SU_q(2) and restated as a proposition (bean qou-ak2j). The general statement for an arbitrary quantum observable universe is replaced by the case G_q = SU_q(2), with Aut(P(V)) the algebra automorphisms of the torus-invariant functions. Lean: `QOU.Transcendental.QuantumGroup.ReebChartSwapCircle.reeb_circle_eq_chart_circle` over C; the ring-first part, with the square criterion and the uniqueness of the rotation, is `QOU.QuantumGroup.PodlesChartRotation` (`circles_coincide`, `map_chartRot_eq_map_leftTorus_iff`, `chartRot_unique`, `map_chartRot_ne_int`), with `weightZero_eq_adjoin` in `PodlesStrongGrading` for the generators. The former Lean `QOU.ChartSwap.eqReeb`, which assumed (H1) and (H2), is in fsh-guts." },
    { kind: "note", date: "2026-12-21", body: "(Superseded 2026-12-26.) Owner card tap 2026-12-21 21:37:55Z, option verbatim \"Reword all three\": the torus weights of the heuristic are now derived from the q-determinant (Lean `QOU.Core.QuantumTorusWeights`: `qdet_weights`, `inv_mem_neg`, `chart_coordinate_weight`, `chart_coordinate_weight_doubled`; PR #16965). (H1) and (H2) themselves stay conjectured." },
    { kind: "status", date: "2026-12-11", body: "(Superseded 2026-12-26.) Reclassified from a conditional proposition to a conjecture (owner card 2026-12-11, \"Yes, full conjectures (Recommended)\"): the conditional form was the transitivity of (H1) and (H2), with all the content in the hypotheses. (H1) and (H2) are now the conjectured statements; the Lean `QOU.ChartSwap.eqReeb` proves the reduction. Tracking beans qou-ak2j (prove H1, H2 for SU_q(2)) and qou-2n36." },
    { kind: "caveat", date: "2026-12-08", body: "(Superseded 2026-12-26.) The statement is conditional on (H1) and (H2), which the Lean takes as the fields `chartSwap_eq_torus` and `reebFlow_eq_torus` of `ChartSwapReebData`. Deriving them for $\\mathrm{SU}_q(2)$ needs the quantum group, its projective quotient and the automorphism group, none of which is formalised; the argument for them is in the remark." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «the argument below supports (H1) and (H2); it is not formalised, and it uses the classical torus weights»" },
  ],
  label: "prop:reeb-u1-chart-swap",
  renamedFrom: ["conj:reeb-u1-chart-swap"],
  title:
    "Chart-swap $U(1)$ equals the Reeb $U(1)$ as subgroups of $\\mathrm{Aut}(\\mathbb{P}(V))$",
  tags: [
    "reeb",
    "chart-transition",
    "wick-rotation",
    "imaginary-unit",
    "u1-action",
    "knot-operator",
    "categorical-coordinate",
  ],
  uses: [
    "def:contact-affine-chart",
    "rem:affine-chart-origin-of-i-and-q",
    "conj:categorical-reeb-exists",
    "ex:categorical-reeb-brings",
    "ex:reeb-su2",
    "def:frobenius-hopf-aether",
    "rem:i-as-braiding-orientation",
    "def:projective-line-object",
    "def:quantum-observable-universe",
  ],
  lean: {
    ref: "qou:QOU.Transcendental.QuantumGroup.ReebChartSwapCircle.reeb_chart_swap_every_item",
    validation: "leanok",
  },
  proofs: ["prf:reeb-u1-chart-swap"],
});
