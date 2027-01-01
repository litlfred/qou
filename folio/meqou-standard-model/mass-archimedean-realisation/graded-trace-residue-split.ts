import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-trace-residue-split",
  title:
    "Graded-trace residue split on the confinement filtration",
  lean: {
    ref: "qou:QOU.BraidKnot.graded_trace_residue_split_of_section",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition"],
  proofs: ["prf:graded-trace-residue-split"],
  tags: [
    "filtration",
    "graded-trace",
    "residue",
    "strutinsky",
    "associated-graded",
    "mass",
    "spectral-sequence",
  ],
});
