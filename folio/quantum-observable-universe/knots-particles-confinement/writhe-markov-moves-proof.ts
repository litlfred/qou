import { proof } from "../../schema/builders";

export default proof({
  label: "prf:writhe-markov-moves",
  of: "prop:writhe-markov-moves",
  title: "Proof of the writhe is unchanged by conjugation and shifts by one under stabilisation, so half the writhe is not a link invariant",
  lean: { ref: "qou:QOU.StandardModel.MarkovInvariance.writhe_stabilize" },
  uses: ["prop:writhe-markov-moves"],
});
