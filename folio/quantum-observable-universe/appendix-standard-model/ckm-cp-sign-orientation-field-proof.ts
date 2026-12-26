import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ckm-cp-sign-orientation-field",
  of: "prop:ckm-cp-sign-orientation-field",
  title: "Proof of reversing the orientation of the CKM coupling keeps every field of the Hodge-dual premise except the orientation field, and negates the Jarlskog plaquette",
  lean: { ref: "qou:QOU.StandardModel.CkmPhaseSignOrientationField.reflection_conj_multJ" },
  uses: ["prop:ckm-cp-sign-orientation-field"],
});
