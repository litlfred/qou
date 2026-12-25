import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:wigner-spin-isospin-singlet",
  of: "prop:wigner-spin-isospin-singlet",
  title: "Proof of the four-nucleon spin-isospin singlet",
  uses: ["prop:wigner-spin-isospin-singlet"],
  lean: { ref: "qou:QOU.BraidsAndKnots.wigner_spin_isospin_singlet" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The Lean proof counts these subsets directly; the wedge-basis fact itself is standard linear algebra and is not formalised." },
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
  ],
});
