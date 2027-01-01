import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su2-emergence-dagger-unitarity",
  title: "Proof: Matrices that preserve the standard pairing are unitary",
  uses: ["lem:su2-emergence-dagger-unitarity"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `su2_emergence_dagger_unitarity` proves exactly this lemma, by the same evaluation on standard basis vectors." },
  ],
});
