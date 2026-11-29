import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration figure_eight_branching_rule states a reflexive identity $X = X$ and carries no content; the expression of $\\chi(4_1, \\lambda)$ through the skew counts $f^{\\lambda/\\mu}$ is not formalised." },
  ],
  label: "prop:figure-eight-branching-rule",
  title:
    "Figure-eight character from Young's lattice branching multiplicities",
  lean: { ref: "qou:QOU.BraidKnot.figure_eight_branching_rule",
    validation: "not_checked",
  },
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
