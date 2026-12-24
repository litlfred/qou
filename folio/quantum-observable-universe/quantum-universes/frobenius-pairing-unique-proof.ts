import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-pairing-unique",
  title: "Proof of uniqueness of the Frobenius pairing",
  uses: ["prop:frobenius-pairing-unique", "def:frobenius-pairing"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.FrobeniusHopfData.frobeniusForm_unique_of_schur` proves a different case: in a preadditive category with kernels, with $A$ simple and the unit simple, two nonzero forms $A \\to \\mathbf{1}$ are both isomorphisms and therefore differ by an automorphism of $\\mathbf{1}$. The central symmetric case argued here is not formalised." },
    { kind: "note", date: "2026-12-11", body: "Supersedes the 2026-12-09 note: the central symmetric case argued here is now formalised as `QOU.frobeniusForm_unique_central_symmetric` (bijective twist, symmetry of both forms, centre equal to the image of $R$, injective structure map), bundled with faithfulness of $\\tau$ in `QOU.frobenius_pairing_unique`, the block's `lean.ref`. `frobeniusForm_unique_of_schur` remains the separate simple-object case." },
  ],
});
