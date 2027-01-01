import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:block-energy-graded-markov-trace",
  title: "Graded Markov trace decomposition by block level over any commutative ring",
  lean: {
    ref: "qou:QOU.HeckeTL.BlockEnergyLevel.graded_trace_block_sum",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level"],
  proofs: ["prf:block-energy-graded-markov-trace"],
  tags: ["graded-trace", "markov-trace", "wedderburn-block", "ring-first"],
});
