import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-jacobiator",
  lean: { ref: "qou:QOU.QJacobiator.q_jacobiator_statement",
    validation: "not_checked",
  },
  title: "Jacobiator of the q-Lie bracket",
  tags: ["q-deformation", "lie-bracket", "leibniz-algebra"],
  uses: ["def:categorical-q-lie-bracket"],
  proofs: ["prf:q-jacobiator"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/q-jacobiator-0.svg", blockIndex: 0, hash: "1aac21e2c547" },
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The Darboux witness is over any commutative ring with q ≠ 1 a unit, where it was over an integral domain: the Jacobiator is nonzero exactly when p(1 − p) ≠ 0, p = q⁻¹ (darboux_jac_ne_zero_iff). Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    {
      kind: "note",
      date: "2026-12-08",
      body: "The Lean reference q_jacobiator_statement bundles qbr_antisymm, the formula q_jacobiator, jac_zero_of_leibniz, and the Darboux witness darboux_jac_ne_zero (derivations of K[x, y, z], Θ = dz − y dx, ξ = ∂_z, U = zV, V = ∂_x + y∂_z, W = ∂_y; Jac_q evaluated on x is −q⁻¹(1 − q⁻¹)), with not_leibniz applied to it. The statement now names the Darboux model; extending non-vanishing to every point of a contact manifold by the Darboux theorem is a marked remark (cited geiges2008).",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "(Resolved 2026-12-07: QOU.QJacobiator.q_jacobiator now proves the Jacobiator formula for horizontal fields, and not_leibniz the Leibniz conclusion; the Darboux example is cited \\cite{geiges2008}; Lean statement pending.) The Lean declaration jacobiator_nonzero proves that $-q^{-1}(1 - q^{-1})\\,c \\neq 0$ for $q \\neq 1$ and $c \\neq 0$ in a domain; the Jacobiator formula for horizontal vector fields, the non-degeneracy of the Levi form and the conclusion that the bracket is not Leibniz are not formalised.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «This extension is cited; its Lean statement is pending.»" },
  ],
});
