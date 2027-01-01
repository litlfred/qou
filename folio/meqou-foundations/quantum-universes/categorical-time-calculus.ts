import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-time-calculus",
  title: "Calculus of turns and meetings",
  tags: ["category-theory", "braid", "twist", "time", "pre-transcription"],
  lean: {
    ref: "qou:MathlibExt.CategoricalTime.time_statement",
    validation: "not_checked",
  },
  uses: ["def:categorical-time"],
  proofs: ["prf:categorical-time-calculus"],
  cites: ["joyal1993"],
});
