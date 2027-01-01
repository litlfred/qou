import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-harmonic-area-ratio",
  of: "prop:bring-harmonic-area-ratio",
  title: "Proof of the harmonic-form area ratio",
  uses: ["prop:bring-harmonic-area-ratio"],
  cites: ["martelli2016", "farkas-kra1992"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "The Lean lemmas `photonZeroModeShiftP_eq` and `photonZeroModeShiftP_at_g4` carry out only the final arithmetic; the two inputs enter as the definitions `betti1` and `areaP`, and `areaP_eq_neg_two_p_chi` checks the second against the Euler characteristic." },
  ],
});
