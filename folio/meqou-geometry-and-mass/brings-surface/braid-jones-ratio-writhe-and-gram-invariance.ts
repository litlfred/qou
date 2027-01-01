import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-jones-ratio-writhe-and-gram-invariance",
  title: "Exact writhe-difference ratio law for braid values and positive-rescaling invariance of Gram linear programmes",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.MarkovTraceRatioExact.markov_trace_ratio_exact",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:braid-jones-ratio-writhe-and-gram-invariance"],
  cites: ["jones1987"],
  tags: ["jones-polynomial", "markov-trace", "writhe", "linear-programming"],
});
