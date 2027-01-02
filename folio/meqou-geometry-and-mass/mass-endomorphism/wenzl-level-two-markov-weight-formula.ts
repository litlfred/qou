import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wenzl-level-two-markov-weight-formula",
  renamedFrom: ["prop:y-lambda-recipe-from-partition"],
  title: "Principal Schur-specialisation closed formula for level-$2$ Markov weights $y_\\lambda(q)$",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.y_lambda_recipe",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:jones-markov-trace", "prop:markov-branching-three-term"],
  proofs: ["prf:wenzl-level-two-markov-weight-formula"],
  cites: ["wenzl1988", "macdonald1995"],
  tags: ["wenzl-weights", "schur-polynomial", "markov-trace", "partition"],
});
