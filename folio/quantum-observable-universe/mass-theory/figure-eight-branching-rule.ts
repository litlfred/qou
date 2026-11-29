import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "No Lean declaration formalises this statement. The declaration figure_eight_branching_rule in figure-eight-branching-rule.lean states a reflexive identity and is not linked; a content-bearing statement needs $\\chi(4_1, \\lambda)$ defined from a seminormal representation and skewSYTCount defined." },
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
