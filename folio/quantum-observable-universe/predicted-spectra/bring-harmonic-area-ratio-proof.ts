import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-harmonic-area-ratio",
  of: "prop:bring-harmonic-area-ratio",
  title: "Proof of the harmonic-form area ratio",
  uses: ["prop:bring-harmonic-area-ratio"],
  lean: {
    ref: "qou:QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq",
    validation: "not_checked",
  },
});
