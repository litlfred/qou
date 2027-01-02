import QOU.Nuclear.NeutronTransitionLegs

/-! # The lowering operator and the pivotal weight: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.NeutronTransitionLegs

/-- **The lowering operator and the pivotal weight, every item.** Let `q qi = 1` in a commutative
ring, `K = diag(q, qi)`, and `F e₁ = e₂`, `F e₂ = 0`. Then `K F K⁻¹ = q⁻² F` and
`K Fᵀ K⁻¹ = q² Fᵀ`. (a) On `V ⊗ V*`, where `K ⊗ (K⁻¹)ᵀ` acts, `F ⊗ 1` is scaled by `q⁻²` and
`F ⊗ Fᵀ` by `q⁻⁴`. (b) On `V ⊗ V`, where `K ⊗ K` acts, `F ⊗ Fᵀ` commutes with it. -/
theorem lowering_operator_every_item {R : Type*} [CommRing R] {q qi : R} (h : q * qi = 1) :
    (opMul (K q qi) (K qi q) = opOne ∧
      opMul (opMul (K q qi) (F : Fin 2 → Fin 2 → R)) (K qi q) = (qi ^ 2) • F ∧
      opMul (opMul (K q qi) (opTrans (F : Fin 2 → Fin 2 → R))) (K qi q) = (q ^ 2) • opTrans F) ∧
    (opMul (opMul (opKron (K q qi) (opTrans (K qi q)))
          (opKron (F : Fin 2 → Fin 2 → R) opOne)) (opKron (K qi q) (opTrans (K q qi)))
        = (qi ^ 2) • opKron F opOne ∧
      opMul (opMul (opKron (K q qi) (opTrans (K qi q)))
          (opKron (F : Fin 2 → Fin 2 → R) (opTrans F))) (opKron (K qi q) (opTrans (K q qi)))
        = (qi ^ 4) • opKron F (opTrans F)) ∧
    opMul (opKron (K q qi) (K q qi)) (opKron (F : Fin 2 → Fin 2 → R) (opTrans F))
      = opMul (opKron F (opTrans F)) (opKron (K q qi) (K q qi)) := by
  have hE : opTrans (F : Fin 2 → Fin 2 → R) = E := by
    funext i j; fin_cases i <;> fin_cases j <;> rfl
  refine ⟨⟨K_mul_K_inv q qi h, ad_F q qi, by rw [hE]; exact ad_E q qi⟩, ⟨?_, ?_⟩, ?_⟩
  · simpa using one_leg q qi h
  · rw [dual_both_legs]; congr 1; ring
  · rw [hE, opMul_opKron, opMul_opKron]
    have h1 : opMul (K q qi) (F : Fin 2 → Fin 2 → R) = qi • F := by
      funext i j; fin_cases i <;> fin_cases j <;> simp [opMul, K, F]
    have h2 : opMul (F : Fin 2 → Fin 2 → R) (K q qi) = q • F := by
      funext i j; fin_cases i <;> fin_cases j <;> simp [opMul, K, F]
    have h3 : opMul (K q qi) (E : Fin 2 → Fin 2 → R) = q • E := by
      funext i j; fin_cases i <;> fin_cases j <;> simp [opMul, K, E]
    have h4 : opMul (E : Fin 2 → Fin 2 → R) (K q qi) = qi • E := by
      funext i j; fin_cases i <;> fin_cases j <;> simp [opMul, K, E]
    rw [h1, h2, h3, h4]
    simp only [smul_opKron, opKron_smul, smul_smul, mul_comm]

end QOU.Nuclear.NeutronTransitionLegs
