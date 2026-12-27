import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-length-unit",
  of: "prop:one-length-unit",
  title: "Proof: With one mass there is one unit of length",
  uses: ["prop:one-length-unit"],
  lean: { ref: "qou:QOU.FluidDynamics.LengthDimensionalAnalysis.length_exponents_unique" },
});
