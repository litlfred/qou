import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-self-duality",
  title: "Proof of self-duality of the algebraic layer",
  uses: [
    "thm:aether-self-duality",
    "def:rigid-dualizing-complex",
    "def:frobenius-pairing",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean, the linear isomorphism is `selfDual` (Mathlib's passage from a non-degenerate bilinear form on a finite-dimensional space to its dual), the bimodule identity is `selfDual_bimodule`, proved by the reassociation and the single use of symmetry above, and the twisted form is `selfDual_nakayama`." },
  ],
});
