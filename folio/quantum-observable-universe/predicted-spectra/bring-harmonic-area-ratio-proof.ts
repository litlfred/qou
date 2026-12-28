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
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Lean: `photonZeroModeShiftP_eq` and `photonZeroModeShiftP_at_g4` carry out the arithmetic; the two inputs enter as the definitions `betti1` and `areaP`, and `areaP_eq_neg_two_p_chi` checks the second against the Euler characteristic." },
  ],
});
