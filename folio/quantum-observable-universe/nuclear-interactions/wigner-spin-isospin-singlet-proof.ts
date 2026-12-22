import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:wigner-spin-isospin-singlet",
  of: "prop:wigner-spin-isospin-singlet",
  title: "Proof of the four-nucleon spin-isospin singlet",
  uses: ["prop:wigner-spin-isospin-singlet"],
  lean: { ref: "qou:QOU.BraidsAndKnots.wigner_spin_isospin_singlet" },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
