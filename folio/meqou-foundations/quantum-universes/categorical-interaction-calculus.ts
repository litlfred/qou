import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-interaction-calculus",
  title: "Calculus of interactions",
  tags: ["category-theory", "ribbon", "trace", "interaction", "pre-transcription"],
  lean: {
    ref: "qou:MathlibExt.CategoricalTime.interaction_statement",
    validation: "not_checked",
  },
  uses: ["def:categorical-interaction", "def:categorical-time", "prop:categorical-time-calculus", "def:categorical-trace"],
  proofs: ["prf:categorical-interaction-calculus"],
  cites: ["turaev1994"],
});
