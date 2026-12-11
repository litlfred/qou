import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-lichnerowicz-argument",
  renamedFrom: ["prf:categorical-lichnerowicz"],
  title: "Where the two hypotheses of the conditional Lichnerowicz identity come from",
  interprets: "rem:categorical-lichnerowicz",
  uses: ["rem:categorical-lichnerowicz"],
  cites: ["lichnerowicz1963"],
});
