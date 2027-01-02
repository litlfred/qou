import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higher-dilogarithm-terms-fail-five-term",
  of: "prop:higher-dilogarithm-terms-fail-five-term",
  title: "Proof: No non-zero higher term of the quantum dilogarithm satisfies the five-term relation",
  uses: ["prop:higher-dilogarithm-terms-fail-five-term"],
  lean: { ref: "qou:QOU.MassTheory.FiveTermPoleExclusion.polynomial_eq_zero_of_fiveTerm" },
});
