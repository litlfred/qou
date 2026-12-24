import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-exists-axiom-4",
  title: "Proof of the volume constraint (condition 5) for the determinant form",
  uses: ["lem:qou-exists-axiom-4"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The three properties are `volumeForm_self`, `volumeForm_basis` and `volumeForm_mulVec` (the last closed by `ring` after expanding the matrix\u2013vector products); `exists_axiom_4_volume` rewrites with the scaling identity and $\\det g = 1$, and `exists_axiom_4_volume_statement` conjoins the three." },
  ],
});
