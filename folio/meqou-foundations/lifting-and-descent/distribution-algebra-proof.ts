import { proof } from "../../schema/builders";

export default proof({
  label: "prf:distribution-algebra",
  title: "Proof that convolution makes the distributions an associative unital algebra",
  uses: ["prop:distribution-algebra"],
  lean: { ref: "qou:FormalGroups.distribution_algebra_every_item" },
});
