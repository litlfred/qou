import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-trace-additive-cutoff",
  title: "Vanishing of every additive functional on graded Markov traces above the support level",
  lean: {
    ref: "qou:QOU.HeckeTL.BlockEnergyLevel.map_gradedTrace_eq_zero",
    validation: "leanok",
  },
  uses: ["prop:block-energy-graded-markov-trace"],
  proofs: ["prf:graded-trace-additive-cutoff"],
  tags: ["graded-trace", "finiteness", "ring-first"],
});
