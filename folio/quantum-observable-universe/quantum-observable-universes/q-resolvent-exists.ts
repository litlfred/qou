import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: QOU.QResolventExists.q_resolvent_exists now proves the Peter–Weyl construction: if every s + λ_j is a unit, Σ (s + λ_j)⁻¹ π_j is a two-sided inverse of s + Δ_q.) The Lean declaration QResolvent.exists proves only that the resolvent structure is inhabited, with the witness $\\widehat{\\Delta_q} = R = \\mathrm{id}$; existence of $(s + \\widehat{\\Delta_q})^{-1}$ for $s$ outside the categorical spectrum is not formalised." },
  ],
  label: "prop:q-resolvent-exists",
  title: "Existence of the $q$-resolvent",
  lean: { ref: "qou:QOU.QResolventExists.q_resolvent_exists",
    validation: "not_checked",
  },
  uses: [
    "def:q-resolvent",
    "prop:categorical-laplace-exists",
  ],
  proofs: ["prf:q-resolvent-exists"],
  tags: ["existence", "resolvent"],
});
