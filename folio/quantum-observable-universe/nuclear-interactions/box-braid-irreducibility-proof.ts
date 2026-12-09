import { proof } from "../../schema/builders";

export default proof({
  label: "prf:box-braid-irreducibility",
  title: "Proof that the $T_{3,5}$ box braid is minimal",
  uses: ["prop:box-braid-irreducibility", "rem:unmapped-torus-knots"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward link #rem:box-braid-irreducibility-interpretation" },
  ],
});
