import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descent-condition",
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Item 3 now defines global consistency (owner: \"Fix all as proposed\", 2026-12-07); the term was undefined. The previous item 3 read: \"$A_\\infty$ is globally consistent if and only if $\\kappa_n = 0$ for every $n$, that is, if and only if each $g^{(n)}$ is a Čech coboundary $\\delta b^{(n)}$ that the $2$-morphism data can absorb.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration descent_condition obtains global consistency from vanishing obstructions by projecting the equivalence global_iff_vanishing, a field of the DescentCondition structure, so it assumes the conclusion; the equivalence with the twisted $2$-cocycle condition is not formalised." },
  ],
  lean: { ref: "qou:QOU.Torsion.descent_condition",
    validation: "not_checked",
  },
  title: "Descent condition --- twisted $2$-cocycle",
  tags: ["descent", "cocycle", "twisted", "yekutieli"],
  uses: [
    "def:yekutieli-triple",
    "rem:distributional-connection",
    "prop:yekutieli-lifting",
  ],
  proofs: ["prf:descent-condition"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/descent-condition-0.svg", blockIndex: 0, hash: "2cc87fe2ebcd" },
  ],

});
