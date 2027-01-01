import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:two-sector-skew-cayley-quartet-max",
  renamedFrom: ["thm:complex-skew-cayley-full-ckm-jarlskog"],
  title: "Two-sector cleared skew-Cayley product, phase quadrature, and strict quartet maximization",
  uses: ["thm:nearest-neighbor-skew-cayley-su3"],
  lean: { ref: "qou:QOU.StandardModel.ComplexSkewCayleyJarlskog.complex_skew_cayley_jarlskog_package" },
  tags: ["algebra", "skew-cayley", "su3", "rephasing", "commutative-ring"],
  proofs: ["prf:two-sector-skew-cayley-quartet-max"],
});
