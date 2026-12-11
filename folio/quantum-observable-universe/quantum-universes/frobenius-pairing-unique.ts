import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-pairing-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration frobeniusForm_unique_of_schur proves the case in which $A$ is a simple object and the unit is simple, in a preadditive category with kernels; under those hypotheses a nonzero form forces $A \\cong \\mathbf{1}$. The central symmetric case stated here, proved via $\\lambda_2 = \\lambda_1(a\\,\\cdot\\,)$ with $a$ central, is not formalised." },
    { kind: "note", date: "2026-12-11", body: "Narrative-Lean drain (fix b). The central symmetric case is now formalised in the sibling .lean, ring-first and sorry-free: frobeniusForm_unique_central_symmetric (new lean.ref) proves the algebraic core on B = τ(A): two R-linear forms λ₁, λ₂ : B → R with a ↦ λᵢ(a·) bijective (non-degeneracy), both symmetric, and centre R·1 (every central element is r·1, r ↦ r·1 injective) satisfy λ₂ = c·λ₁ with c ∈ Rˣ, by the twist-element argument of the proof block. eq_smul_of_faithful_linear proves the transport step: a faithful R-linear functor reflects g = c·f. The identification of the categorical forms on A with R-linear forms on B through the monoidal functor τ (τ𝟙 ≅ R) is not bundled into one theorem. The earlier caveat (2026-11-29) about frobeniusForm_unique_of_schur is superseded; that declaration is kept and proves the separate Schur case." },
  ],
  title: "Uniqueness of the Frobenius pairing",
  lean: { ref: "qou:QOU.frobeniusForm_unique_central_symmetric",
    validation: "not_checked",
  },
  uses: ["prop:frobenius-pairing-exists"],
  proofs: ["prf:frobenius-pairing-unique"],
  tags: ["uniqueness", "frobenius-pairing", "quantum-universe"],
});
