import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:observation-calculus",
  title: "Calculus of observations",
  tags: ["category-theory", "ribbon", "trace", "observation", "intention", "pre-transcription"],
  lean: {
    ref: "qou:MathlibExt.CategoricalObservation.observation_statement",
    validation: "not_checked",
  },
  uses: ["def:observation", "prop:categorical-interaction-calculus"],
  proofs: ["prf:observation-calculus"],
  cites: ["turaev1994"],
});
