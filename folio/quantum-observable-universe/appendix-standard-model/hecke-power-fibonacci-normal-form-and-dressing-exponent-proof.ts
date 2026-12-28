import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-power-fibonacci-normal-form-and-dressing-exponent",
  of: "prop:hecke-power-fibonacci-normal-form-and-dressing-exponent",
  title: "Proof of powers of a Hecke generator have Fibonacci coefficients in h, the folio and Plancherel traces are Fibonacci values, and no integer affine dressing count gives the tree exponent one",
  lean: { ref: "qou:QOU.StandardModel.WeinbergExponentStep.tauH_trace" },
  uses: ["prop:hecke-power-fibonacci-normal-form-and-dressing-exponent"],
});
