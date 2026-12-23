import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descent-condition",
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The hypothesis that the transition functions are lifts through a central extension with kernel $\\mathcal{O}_M^{\\times}$ is now in the statement; it was taken from the brane tower before, which supplies no such extension. The statement also names the relation $g^{(n+1)}_{ij} = a^{(n)}_{ij} g^{(n)}_{ij}$, which only the proof had, and reads $\\kappa_n$ in the Čech group of the cover, where vanishing means being a coboundary; the previous text read it in $H^2(M, \\mathcal{O}_M^{\\times})$, which needs an acyclic cover. lean.ref moved from `descent_condition_of_lifts` (one fixed group) to `descent_condition_of_sections`, for sections over the overlaps, from `MathlibExt/PresheafLiftTwist.lean`." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs all three items: `QOU.Torsion.descent_condition_of_lifts` proves, for local lifts through a surjection with central kernel, that the deviation is a kernel-valued Čech $2$-cocycle, that twisting by kernel-valued data multiplies it by a coboundary, and that cocycle-making corrections exist exactly when it is a coboundary. The 2026-11-29 caveat refers to the previous target `descent_condition`, which is kept." },
    { kind: "refined-framing", date: "2026-12-07", body: "Item 3 now defines global consistency (owner: \"Fix all as proposed\", 2026-12-07); the term was undefined. The previous item 3 read: \"$A_\\infty$ is globally consistent if and only if $\\kappa_n = 0$ for every $n$, that is, if and only if each $g^{(n)}$ is a Čech coboundary $\\delta b^{(n)}$ that the $2$-morphism data can absorb.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration descent_condition obtains global consistency from vanishing obstructions by projecting the equivalence global_iff_vanishing, a field of the DescentCondition structure, so it assumes the conclusion; the equivalence with the twisted $2$-cocycle condition is not formalised." },
  ],
  lean: { ref: "qou:QOU.Torsion.descent_condition_of_sections",
    validation: "leanok",
  },
  title: "Descent condition --- twisted $2$-cocycle",
  tags: ["descent", "cocycle", "twisted", "yekutieli"],
  uses: [
    "def:yekutieli-triple",
    "rem:distributional-connection",
    "prop:yekutieli-lifting",
  ],
  cites: ["hartshorne-1977"],
  proofs: ["prf:descent-condition"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/descent-condition-0.svg", blockIndex: 0, hash: "692b9f7f5d74" },
  ],

});
