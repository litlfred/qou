import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-trace-block-sum",
  of: "prop:graded-trace-block-sum",
  title: "Proof of the graded Markov trace on the energy blocks",
  uses: ["prop:graded-trace-block-sum", "prop:confinement-level-exists"],
});
