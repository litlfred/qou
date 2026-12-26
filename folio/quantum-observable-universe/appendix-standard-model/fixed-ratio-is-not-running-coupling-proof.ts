import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fixed-ratio-is-not-running-coupling",
  of: "prop:fixed-ratio-is-not-running-coupling",
  title: "Proof: A number without a scale cannot equal a running coupling; the scale Λ can be a single number",
  uses: ["prop:fixed-ratio-is-not-running-coupling"],
  lean: { ref: "qou:QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing.static_trace_ratio_cannot_equal_running_alpha_s" },
});
