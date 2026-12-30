import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-markov-trace-from-gs-filtration",
  uses: ["meqou-geometry-and-mass:prop:gb-spectral-sequence", "prop:confinement-level-exists"],
  title:
    "Graded Markov trace as the induced trace on $J^\\ell / J^{\\ell+1}$",
  lean: {
    ref: "qou:QOU.BraidKnot.graded_trace_descent",
    validation: "not_checked",
  },
  cites: [
    "kassel1995",
    "geckpfeiffer2000",
    "ariki1996",
    "mathas1999",
  ],
  tags: [
    "graded-trace",
    "gb-filtration",
    "markov-trace",
    "associated-graded",
    "spectral-sequence",
    "narrative-replacement",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "The Lean declaration `graded_trace_descent` proves, for submodules $J' \\le J$ of an algebra and a linear functional $\\mathrm{tr}$: a descended map on $J/J'$ exists iff $\\mathrm{tr}$ vanishes on $J'$; it is unique; and when $J'$ is a right ideal and the trace form is non-degenerate, the vanishing holds iff $J' = 0$. The older structure `GradedMarkovTraceFromGSFiltration` and its `gradedTrace_exists_unique`, which took the vanishing as a hypothesis, are kept in the same file." },
  ],
});
