import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-cp-exponent-sum",
  of: "prop:higgs-cp-exponent-sum",
  title: "Proof of a braid of nonzero exponent sum is never conjugate to its mirror: the torus-link carriers fail the strict CP test, 4₁ does not",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPReadings.expSum_values" },
  uses: ["prop:higgs-cp-exponent-sum"],
});
