import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-conjugation-on-multiplicative-group",
  of: "prop:bring-conjugation-on-multiplicative-group",
  title: "Proof: Complex conjugation on the multiplicative group",
  uses: ["prop:bring-conjugation-on-multiplicative-group"],
  lean: {
    ref: "qou:QOU.StandardModel.BringConjGm.bring_conjugation_on_gm",
  },
});
