import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-carrier-bar-parts",
  of: "prop:ew-carrier-bar-parts",
  title: "Proof that the bar-odd difference of a carrier word is h[2k]ε",
  uses: ["prop:ew-carrier-bar-parts"],
  lean: { ref: "qou:QOU.StandardModel.ElectroweakCarrierBarParts.sign_sq" },
});
