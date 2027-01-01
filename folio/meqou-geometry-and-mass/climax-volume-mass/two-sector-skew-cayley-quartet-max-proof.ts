import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-sector-skew-cayley-quartet-max",
  title: "Proof of two-sector skew-Cayley unitarity, quadrature, and quartet maximization",
  of: "thm:two-sector-skew-cayley-quartet-max",
  uses: ["thm:two-sector-skew-cayley-quartet-max"],
  lean: { ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.complex_skew_cayley_jarlskog_package" },
});
