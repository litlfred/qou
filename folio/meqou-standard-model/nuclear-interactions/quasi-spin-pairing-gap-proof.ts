import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quasi-spin-pairing-gap",
  title: "Proof that the odd–even pairing gap is $G\\Omega/2$ at every filling",
  uses: ["prop:quasi-spin-pairing-gap", "lem:quasi-spin-seniority-energy"],
  lean: {
    ref: "qou:QOU.Nuclear.QuasiSpinSeniorityStaggering.quasi_spin_pairing_gap_package",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The algebra stays in the ring, so the Lean statement records $2\\Delta^{(3)} = G\\Omega$ without dividing by $2$: `pairing_staggering` is the identity above (one `ring` call after unfolding $E_v$), and `quasi_spin_pairing_gap_package` bundles it with the three eigenvector statements from `pairing_eigen`.\"" },
  ],
});
