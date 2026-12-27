import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-pair-product-half-ceiling",
  of: "prop:positive-pair-product-half-ceiling",
  title: "Proof: A product of positive factors has second-order coefficient below one half",
  uses: ["prop:positive-pair-product-half-ceiling"],
  lean: { ref: "qou:QOU.FlavorDressing.sq_sum_eq" },
});
