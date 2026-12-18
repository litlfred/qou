import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-eigenbasis-detection",
  renamedFrom: ["conj:knot-eigenbasis-detection"],
  proofs: ["prf:knot-eigenbasis-detection"],
  title: "Every tensor-tower summand is detected by a knotted braid closure",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.KnotClosureDetection.exists_odd_powers_ne_zero",
    validation: "leanok",
  },
  cites: ["alexander1923", "jones1987", "rolfsen", "lickorish1997"],
  uses: ["prop:knot-eigenbasis-complete"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Restated to require a knotted closure, then proved. Owner card tap 17:31:20Z 2026-12-15, verbatim option \"Require a knot closure, then prove it\" on \"Restate knot detection with a knotted closure, and prove it?\" (thread \"Fix false or vacuous braid conjectures\"; docs/coordination/owner-rulings.md). The former statement was vacuous: the trivial braid detects every summand. Lean: `QOU.BraidsAndKnots.KnotClosureDetection.exists_odd_powers_ne_zero` (any linear functional non-zero at 1 is non-zero on some σ₁^{m₁}⋯σ_{n-1}^{m_{n-1}}, mᵢ ∈ {3,5}, over a ring without zero divisors with a = q − q⁻¹ ≠ 0); standard axioms only. Cited, not formalised: y_λ is a non-zero quantum dimension, and the closure is the connected sum of (2, mᵢ) torus knots. Exact check of the n = 4, λ = (2,2) example: /mnt/project-files/braid-pullback-2026-12-15/sibling-A/knot_detection_tl4_check.py. Closes bean qou-eocf." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-eigenbasis-complete on owner card 2026-12-11, verbatim: \"Cite item 1, conj 2–3 (Recommended)\". Tracking bean qou-eocf.",
    },
  ],
  tags: ["hecke-algebra", "schur-weyl", "tensor-tower", "knot-detection"],
});
