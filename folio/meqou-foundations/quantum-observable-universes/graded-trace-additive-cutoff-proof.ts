import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-trace-additive-cutoff",
  renamedFrom: ["prf:graded-trace-residue-vanishing"],
  of: "prop:graded-trace-additive-cutoff",
  title: "Proof that every additive functional on the graded Markov trace stops at the block support level",
  uses: ["prop:graded-trace-additive-cutoff", "prop:block-energy-graded-markov-trace"],
  lean: { ref: "qou:QOU.HeckeTL.BlockEnergyLevel.map_gradedTrace_eq_zero" },
});
