import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean theorem dq_squared proves, over a domain with $d\\varTheta \\neq 0$, that $q^{-1}(1-q^{-1})\\,d\\varTheta\\,\\mathcal{L}_\\xi\\alpha = 0$ iff $q = 1$ or $\\mathcal{L}_\\xi\\alpha = 0$; the formula $d_q^2\\alpha = q^{-1}(1-q^{-1})\\,d\\varTheta \\wedge \\mathcal{L}_\\xi\\alpha$ itself enters as a definition and is not derived." },
  ],
  label: "prop:dq-squared",
  lean: { ref: "qou:QOU.Core.dq_squared",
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
