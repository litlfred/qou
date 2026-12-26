import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-dressing-exponent-step",
  of: "prop:weinberg-dressing-exponent-step",
  title: "Proof of the Weinberg dressing step is a Fibonacci polynomial in h, and no integer affine per-carrier count gives exponent one",
  lean: { ref: "qou:QOU.StandardModel.WeinbergExponentStep.no_integer_affine_dressing_count" },
  uses: ["prop:weinberg-dressing-exponent-step"],
});
