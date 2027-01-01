import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-trace-additive-cutoff",
  renamedFrom: ["prop:graded-trace-residue-vanishing"],
  title: "Every additive functional on the graded Markov trace stops at the block support level",
  lean: {
    ref: "qou:QOU.HeckeTL.BlockEnergyLevel.map_gradedTrace_eq_zero",
    validation: "leanok",
  },
  uses: ["prop:block-energy-graded-markov-trace"],
  proofs: ["prf:graded-trace-additive-cutoff"],
  tags: ["gs-filtration", "spectral-sequence", "finiteness", "graded-trace", "habiro-evaluation", "ring-first"],
});
