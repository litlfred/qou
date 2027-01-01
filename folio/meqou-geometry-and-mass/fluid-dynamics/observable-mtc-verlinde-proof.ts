import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observable-mtc-verlinde",
  of: "prop:observable-mtc-verlinde",
  title: "Proof of the fusion rules and the Verlinde formulas at $q = e^{i\\pi/N}$",
  uses: ["prop:observable-mtc-verlinde", "prop:observable-mtc-modular"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLGluedBraided.fusion_verlinde_sl2" },
});
