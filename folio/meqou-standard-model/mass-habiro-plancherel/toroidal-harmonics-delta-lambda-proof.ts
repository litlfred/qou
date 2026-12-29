import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toroidal-harmonics-delta-lambda",
  title: "Proof of the toroidal-harmonic change of variables and the bar-invariant loop value",
  uses: ["prop:toroidal-harmonics-delta-lambda", "meqou-foundations:def:bar-involution"],
});
