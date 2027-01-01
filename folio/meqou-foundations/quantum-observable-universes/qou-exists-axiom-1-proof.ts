import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-exists-axiom-1",
  title: "Proof of axiom W1 (Frobenius pairing) for QOU existence",
  uses: ["lem:qou-exists-axiom-1", "def:quantum-observable-universe"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The first step is `radical_trivial`, the second `truncPairing_nondegenerate`, and the isomorphism of the third is `exists_axiom_1_frobenius`, Mathlib's passage from a non-degenerate bilinear form on a finite-dimensional space to its dual; `exists_axiom_1_holds` packages all three." },
  ],
});
