import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hook-sum-and-squared-contents",
  of: "prop:hook-sum-and-squared-contents",
  title: "Proof: Hook lengths and squared contents are positively correlated",
  uses: ["prop:hook-sum-and-squared-contents", "prop:content-sums-over-partitions"],
  cites: ["jucys1974", "macdonald1995", "lascoux-thibon2001"],
  lean: { ref: "qou:QOU.PlancherelFirstMoment.sum_hook_content" },
});
