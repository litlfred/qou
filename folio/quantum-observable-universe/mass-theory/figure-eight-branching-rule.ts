import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "No Lean declaration formalises this statement. The declaration figure_eight_branching_rule in figure-eight-branching-rule.lean states a reflexive identity and is not linked; a content-bearing statement needs $\\chi(4_1, \\lambda)$ defined from a seminormal representation and skewSYTCount defined." },
    { kind: "note", body: "The unlinked figure-eight-branching-rule.lean carries the formula $-f^{\\lambda/[2,1]}h^2$ for the word $\\sigma_0\\sigma_1^{-1}\\sigma_0^{-1}\\sigma_1$, which does not match the statement; a formaliser should restate it for $(\\sigma_0\\sigma_1^{-1})^2$ with correction $+f^{\\lambda/[2,1]}(2h^2+h^4)$." },
  ],
  label: "prop:figure-eight-branching-rule",
  title:
    "Figure-eight character from Young's lattice branching multiplicities",
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["hoefsmit1974"],
  tags: [
    "figure-eight",
    "branching-rule",
    "youngs-lattice",
    "skew-tableaux",
    "frobenius-character",
    "combinatorial",
  ],
});
