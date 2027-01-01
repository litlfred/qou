import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:affine-scale-invariance-no-go",
  renamedFrom: ["prop:fixed-ratio-is-not-running-coupling"],
  title: "Strict monotonicity and scale-invariant intercept of affine laws over ordered rings",
  uses: [],
  lean: { ref: "qou:QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing.static_trace_ratio_cannot_equal_running_alpha_s" },
  tags: ["algebra", "ordered-ring", "no-go", "anti-fit"],
  proofs: ["prf:affine-scale-invariance-no-go"],
});
