import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.dq_squared_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: dq_squared_operator now proves the operator computation from d² = 0, Θ∧Θ = 0, [d, 𝓛_ξ] = 0, 𝓛_ξΘ = 0 and Leibniz.) The Lean theorem dq_squared proves, over a domain with $d\\varTheta \\neq 0$, that $q^{-1}(1-q^{-1})\\,d\\varTheta\\,\\mathcal{L}_\\xi\\alpha = 0$ iff $q = 1$ or $\\mathcal{L}_\\xi\\alpha = 0$; the formula $d_q^2\\alpha = q^{-1}(1-q^{-1})\\,d\\varTheta \\wedge \\mathcal{L}_\\xi\\alpha$ itself enters as a definition and is not derived." },
  ],
  label: "prop:dq-squared",
  lean: { ref: "qou:QOU.dq_squared_every_item",
    validation: "not_checked",
  },
  title: "$d_q^2$ does not vanish",
  tags: ["q-deformation", "exterior-derivative"],
  uses: ["def:categorical-q-ext-deriv"],
  proofs: ["prf:dq-squared"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/dq-squared-0.svg", blockIndex: 0, hash: "4b6d1699abb9" },
  ],

});
