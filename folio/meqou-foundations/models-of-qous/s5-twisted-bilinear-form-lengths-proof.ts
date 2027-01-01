import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s5-twisted-bilinear-form-lengths",
  title: "Proof of $S_5$-invariant bilinear form uniqueness and split $(3, 2)$ norm ratios",
  of: "prop:s5-twisted-bilinear-form-lengths",
  uses: ["prop:s5-twisted-bilinear-form-lengths"],
});
