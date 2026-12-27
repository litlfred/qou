import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-bit-is-convention-up-to-weyl",
  of: "prop:complex-bit-is-convention-up-to-weyl",
  title: "Proof of the complex bit is the charge-sign convention composed with the weak Weyl reflection, an inner gauge element, and the time bit is a naming of the root up to one relative bit",
  lean: { ref: "qou:QOU.StandardModel.SignBitsAreConventions.read_bar" },
  uses: ["prop:complex-bit-is-convention-up-to-weyl"],
});
