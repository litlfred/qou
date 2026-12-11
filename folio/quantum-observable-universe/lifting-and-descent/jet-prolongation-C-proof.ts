import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jet-prolongation-C",
  title: "Proof of Archimedean realisation of jet prolongation",
  uses: ["cor:jet-prolongation-C"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Torsion.jet_prolongation_C` returns the dimension-preservation field of a jet-prolongation record and does not formalise the differential-geometric construction; dimension preservation is a defining condition of that record." },
  ],
});
