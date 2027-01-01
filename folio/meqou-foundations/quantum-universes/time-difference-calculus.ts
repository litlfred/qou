import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:time-difference-calculus",
  title: "The Leibniz rule for the time difference",
  tags: ["category-theory", "braid", "twist", "time"],
  lean: {
    ref: "qou:MathlibExt.TimeDifference.time_difference_statement",
    validation: "not_checked",
  },
  uses: ["def:time-difference", "prop:categorical-time-calculus"],
  proofs: ["prf:time-difference-calculus"],
  cites: [],
});
