import { proof } from "../../schema/builders";

export default proof({
  label: "prf:affine-scale-invariance-no-go",
  title: "Proof of affine strict monotonicity and scale-invariant intercept",
  of: "prop:affine-scale-invariance-no-go",
  uses: ["prop:affine-scale-invariance-no-go"],
  lean: { ref: "qou:QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing.static_trace_ratio_cannot_equal_running_alpha_s" },
});
