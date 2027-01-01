import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-level-two-markov-weight-formula",
  title: "Proof of prop:wenzl-level-two-markov-weight-formula",
  proves: "prop:wenzl-level-two-markov-weight-formula",
  uses: ["prop:wenzl-level-two-markov-weight-formula"],
  citedSteps: [{ cite: "macdonald1995" }],
  cites: ["wenzl1988", "macdonald1995"],
  tags: ["wenzl-weights", "schur-polynomial", "markov-trace", "partition"],
});
