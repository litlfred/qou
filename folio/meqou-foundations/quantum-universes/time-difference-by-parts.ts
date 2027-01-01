import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:time-difference-by-parts",
  title: "Integration by parts for the time difference",
  tags: ["category-theory", "braid", "twist", "time"],
  lean: {
    ref: "qou:MathlibExt.TimeDifference.by_parts_statement",
    validation: "not_checked",
  },
  uses: ["def:time-difference", "prop:time-difference-calculus"],
  proofs: ["prf:time-difference-by-parts"],
  cites: [],
});
