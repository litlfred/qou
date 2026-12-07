import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tl-bratteli-walk",
  of: "prop:tl-bratteli-walk",
  title: "Proof of the Bratteli walk proposition",
  uses: ["prop:tl-bratteli-walk"],
  cites: ["mathlib2020"],
  lean: { ref: "qou:QOU.Core.QStepIdentities.tl_bratteli_walk" },
});
