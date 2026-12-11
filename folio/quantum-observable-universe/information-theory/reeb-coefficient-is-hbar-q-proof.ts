import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-coefficient-is-hbar-q",
  title: "Proof that the Reeb coefficient of the Dirac operator is the quantum Planck constant",
  uses: ["prop:reeb-coefficient-is-hbar-q", "def:planck-time"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.QBeta.GramSignature.reeb_coefficient_eq_hbar_q" },
  ],
});
