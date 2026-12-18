import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quasi-spin-seniority-energy",
  title: "Proof of Racah's seniority energy from the quasi-spin relations",
  uses: ["lem:quasi-spin-seniority-energy"],
  lean: {
    ref: "qou:QOU.Nuclear.QuasiSpinSeniorityStaggering.pairing_eigen",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"In Lean the three steps are `number_iterate`, `lower_iterate_succ` and `pairing_eigen` in `QOU.Nuclear.QuasiSpinSeniorityStaggering`; each induction step there is a single rewrite with the commutation relation followed by the `module` normaliser.\"" },
  ],
});
