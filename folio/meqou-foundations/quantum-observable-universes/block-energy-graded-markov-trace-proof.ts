import { proof } from "../../schema/builders";

export default proof({
  label: "prf:block-energy-graded-markov-trace",
  renamedFrom: ["prf:graded-trace-block-sum"],
  of: "prop:block-energy-graded-markov-trace",
  title: "Proof of the graded Markov trace on the energy blocks",
  uses: ["prop:block-energy-graded-markov-trace"],
  lean: { ref: "qou:QOU.HeckeTL.BlockEnergyLevel.graded_trace_block_sum" },
});
