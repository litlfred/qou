import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:block-energy-graded-markov-trace",
  renamedFrom: ["prop:graded-trace-block-sum"],
  title: "The graded Markov trace on the energy blocks",
  lean: {
    ref: "qou:QOU.HeckeTL.BlockEnergyLevel.graded_trace_block_sum",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level"],
  proofs: ["prf:block-energy-graded-markov-trace"],
  tags: ["gs-filtration", "graded-trace", "markov-trace", "wedderburn-block", "ring-first"],
});
