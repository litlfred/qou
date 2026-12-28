import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-h1-theta-model",
  title: "Proof that the mod-two cohomology of the Bring map is the theta-characteristic model",
  lean: { ref: "qou:QOU.BringsSurface.BringH1ThetaModel.theta_model_every_item" },
  uses: ["prop:bring-h1-theta-model", "prop:bring-h1-mod-two", "prop:bring-h1-cup-form"],
});
