import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-h1-cup-form",
  title: "Proof of the cup form on the first cohomology of the Bring map in characteristic two",
  lean: { ref: "qou:QOU.BringsSurface.BringH1Cup.cup_form_every_item" },
  uses: ["prop:bring-h1-cup-form", "prop:bring-h1-mod-two"],
});
