import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cp-image-mass-is-bar-image",
  of: "prop:cp-image-mass-is-bar-image",
  title: "Proof of the CP image of a three-strand particle word has the bar image of the particle's mass, so it has the particle's mass only if that mass is bar invariant",
  lean: { ref: "qou:QOU.StandardModel.AntiparticleCPImageMass.electron_cp_ne" },
  uses: ["prop:cp-image-mass-is-bar-image"],
});
