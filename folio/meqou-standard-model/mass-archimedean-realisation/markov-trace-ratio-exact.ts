import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-ratio-exact",
  title:
    "Ratios of Markov traces are normalization-independent",
  uses: ["meqou-geometry-and-mass:prop:braid-jones-ratio-writhe-and-gram-invariance", "prop:operator-selection-lp", "meqou-geometry-and-mass:prop:markov-trace-axiomatic-closed-form", "def:archimedean-realization-functor"],
  cites: ["jones1987"],
  tags: [
    "normalization",
    "markov-trace",
    "jones-polynomial",
    "optimization",
    "gram-matrix",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.MarkovTraceRatioExact.markov_trace_ratio_exact",
    validation: "leanok",
  },
});
