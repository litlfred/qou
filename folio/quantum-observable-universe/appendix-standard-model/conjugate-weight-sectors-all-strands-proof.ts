import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conjugate-weight-sectors-all-strands",
  of: "prop:conjugate-weight-sectors-all-strands",
  title: "Proof of on the spin-chain representation of the Temperley-Lieb algebra on any number of strands, the weight-w and weight-minus-w sector masses differ by q to the 2w",
  lean: { ref: "qou:QOU.StandardModel.ConjugateSectorMassAllN.dtr_mul_comm" },
  uses: ["prop:conjugate-weight-sectors-all-strands"],
});
