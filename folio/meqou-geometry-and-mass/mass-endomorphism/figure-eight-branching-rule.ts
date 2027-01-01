import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-15", body: "The Lean `figure_eight_branching_rule_seminormal` proves the formula for $(\\sigma_0\\sigma_1^{-1})^2$ with no hypothesis, over any field with $q \\neq 0$, $q^4 \\neq 1$ (real $q > 1$ is an instance), with $\\chi$ the trace of the word in Hoefsmit's seminormal formulas on standard tableaux of shape $\\lambda$ [hoefsmit1974]. The proof sorts the tableaux by the cells of $1, 2, 3$ (`Fig8SeminormalTrace.fig8Trace_eq`) and counts each class as $f^{\\lambda/\\mu}$, $\\mu \\vdash 3$, by corner recursion (`Fig8ClassCount.fig8Trace_ofRowLens`); `figure_eight_hbranch_seminormal` is the branching identity $\\chi = \\sum_{\\mu \\vdash 3} f^{\\lambda/\\mu}\\,\\chi_\\mu$. $f^{\\lambda/\\mu}$ is the library skew-tableau count." },
  ],
  label: "prop:figure-eight-branching-rule",
  title:
    "Figure-eight character from Young's lattice branching multiplicities",
  uses: ["meqou-foundations:prop:hoefsmit-seminormal-form"],
  lean: {
    ref: "qou:QOU.BraidKnot.figure_eight_branching_rule_seminormal",
    validation: "not_checked",
  },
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
