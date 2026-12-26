import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-block-measure",
  title: "Proof: normalisation, expectation, and the position of the unit",
  uses: ["lem:markov-block-measure"],
});
