/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.CupAlgebraNotNoetherian

/-!
# Zhang's direction over an algebraically closed field

The ring-first criterion of `MathlibExt.CupAlgebraNotNoetherian` needs an *isotropic flag*:
`α` with `αᵀEα = 0`, `β` with `βᵀEα = 0`, and a dual pair `u, v`. This file shows that the flag
exists for every cup form on `n ≥ 3` generators over an algebraically closed field
(`exists_flag`): an isotropic `α` is a root of one quadratic, and the left kernel of
`w ↦ wᵀEα` has dimension `≥ n − 1 ≥ 2`, so it holds a `β` independent of `α`.

Consequences (Zhang 1998, Thm. 0.2(1), the direction "not Noetherian for `n ≥ 3`"): the cup
algebra on `n ≥ 3` generators over an algebraically closed field is neither left
(`not_isNoetherianRing_of_three_le`) nor right (`not_isNoetherianRing_op_of_three_le`)
Noetherian, for every coefficient array `E`.

Field-bound in substance: the dimension count and the root of the quadratic need a field.
Everything else is over a commutative ring in the parent file. No measured value enters.
-/

namespace CupAlgebra

/-! ## Existence of the flag over an algebraically closed field, `n ≥ 3` -/

section Field

variable {K : Type*} [Field K] {n : ℕ}

/-- Over an algebraically closed field, every cup form on `n ≥ 2` generators has a nonzero
isotropic vector. -/
theorem exists_isotropic [IsAlgClosed K] (E : Fin n → Fin n → K) (i₀ i₁ : Fin n)
    (h : i₀ ≠ i₁) : ∃ α : Fin n → K, α ≠ 0 ∧ ∑ i, ∑ j, E i j * α i * α j = 0 := by
  by_cases h0 : E i₀ i₀ = 0
  · refine ⟨Pi.single i₀ 1, fun hz => by simpa using congrFun hz i₀, ?_⟩
    simp [Pi.single_apply, h0]
  · obtain ⟨t, ht⟩ := IsAlgClosed.exists_root
      (Polynomial.C (E i₀ i₀) * Polynomial.X ^ 2 + Polynomial.C (E i₀ i₁ + E i₁ i₀) * Polynomial.X
        + Polynomial.C (E i₁ i₁))
      (by rw [Polynomial.degree_quadratic h0]; decide)
    simp only [Polynomial.IsRoot, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
      Polynomial.eval_pow, Polynomial.eval_X] at ht
    refine ⟨Pi.single i₀ t + Pi.single i₁ 1, fun hz => ?_, ?_⟩
    · have := congrFun hz i₁
      simp [h.symm] at this
    · simp only [Pi.add_apply, Pi.single_apply, mul_add, add_mul, Finset.sum_add_distrib,
        mul_ite, ite_mul, mul_zero, zero_mul, mul_one, Finset.sum_ite_eq', Finset.mem_univ,
        if_true]
      linear_combination ht

/-- **The flag exists at `n ≥ 3`.** Over an algebraically closed field, any cup form on `n ≥ 3`
generators has an isotropic `α`, a `β` with `βᵀEα = 0` independent of `α`, and a dual pair. -/
theorem exists_flag [IsAlgClosed K] (E : Fin n → Fin n → K) (hn : 3 ≤ n) :
    ∃ α β u v : Fin n → K, ∑ i, ∑ j, E i j * α i * α j = 0 ∧
      ∑ i, ∑ j, E i j * β i * α j = 0 ∧ ∑ i, u i * α i = 1 ∧ ∑ i, u i * β i = 0 ∧
      ∑ i, v i * α i = 0 ∧ ∑ i, v i * β i = 1 := by
  obtain ⟨α, hα0, hα⟩ := exists_isotropic E ⟨0, by omega⟩ ⟨1, by omega⟩ (by simp)
  -- the functional `w ↦ wᵀ E α`
  let f : (Fin n → K) →ₗ[K] K :=
    { toFun := fun w => ∑ i, ∑ j, E i j * w i * α j
      map_add' := fun w w' => by
        simp only [Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib]
      map_smul' := fun r w => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl (fun _ _ => Finset.sum_congr rfl (fun _ _ => by ring)) }
  have hf : ∀ w, f w = ∑ i, ∑ j, E i j * w i * α j := fun _ => rfl
  -- its kernel has dimension at least `n − 1 ≥ 2`
  have hrk := LinearMap.finrank_range_add_finrank_ker f
  have hrange : Module.finrank K (LinearMap.range f) ≤ 1 := by
    simpa using Submodule.finrank_le (LinearMap.range f)
  rw [Module.finrank_fin_fun] at hrk
  have hker : 2 ≤ Module.finrank K (LinearMap.ker f) := by omega
  have hspan : Module.finrank K (K ∙ α) ≤ 1 := by
    rw [finrank_span_singleton hα0]
  obtain ⟨β, hβk, hβα⟩ : ∃ β ∈ LinearMap.ker f, β ∉ K ∙ α := by
    by_contra hcon
    push_neg at hcon
    have := Submodule.finrank_mono (show LinearMap.ker f ≤ K ∙ α from hcon)
    omega
  have hβ : ∑ i, ∑ j, E i j * β i * α j = 0 := by rw [← hf]; exact hβk
  -- `α, β` are independent: the map `(c₀, c₁) ↦ c₀ α + c₁ β` is injective
  let g₀ : (Fin 2 → K) →ₗ[K] (Fin n → K) :=
    { toFun := fun c => c 0 • α + c 1 • β
      map_add' := fun c c' => by simp only [Pi.add_apply, add_smul]; abel
      map_smul' := fun r c => by simp only [Pi.smul_apply, smul_eq_mul, mul_smul,
        RingHom.id_apply, smul_add] }
  have hinj : LinearMap.ker g₀ = ⊥ := by
    rw [LinearMap.ker_eq_bot']
    intro c hc
    change c 0 • α + c 1 • β = 0 at hc
    have h1 : c 1 = 0 := by
      by_contra h1
      apply hβα
      have hb : c 1 • β = -(c 0 • α) := eq_neg_of_add_eq_zero_right hc
      have : β = (-(c 1)⁻¹ * c 0) • α := by
        calc β = (c 1)⁻¹ • (c 1 • β) := by rw [smul_smul, inv_mul_cancel₀ h1, one_smul]
          _ = (-(c 1)⁻¹ * c 0) • α := by rw [hb, smul_neg, smul_smul, neg_mul, neg_smul]
      rw [this]
      exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self α)
    rw [h1, zero_smul, add_zero, smul_eq_zero] at hc
    have h0 : c 0 = 0 := hc.resolve_right hα0
    funext i
    fin_cases i
    · exact h0
    · exact h1
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective g₀ hinj
  have hgα : g α = ![1, 0] := by
    have := LinearMap.congr_fun hg ![1, 0]
    simpa [g₀] using this
  have hgβ : g β = ![0, 1] := by
    have := LinearMap.congr_fun hg ![0, 1]
    simpa [g₀] using this
  let e : Fin n → Fin n → K := fun i j => if i = j then 1 else 0
  refine ⟨α, β, fun i => g (e i) 0, fun i => g (e i) 1, hα, hβ, ?_, ?_, ?_, ?_⟩
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g α) 0
    rw [hgα] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g β) 0
    rw [hgβ] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g α) 1
    rw [hgα] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm
  · have := congrFun (LinearMap.pi_apply_eq_sum_univ g β) 1
    rw [hgβ] at this
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
    simpa [mul_comm] using this.symm

/-- **Zhang's direction (left ideals).** Over an algebraically closed field, the cup algebra on
`n ≥ 3` generators is not left Noetherian, for every coefficient array `E`. -/
theorem not_isNoetherianRing_of_three_le [IsAlgClosed K] (E : Fin n → Fin n → K)
    (hn : 3 ≤ n) : ¬ IsNoetherianRing (CupAlg E) := by
  obtain ⟨α, β, u, v, h1, h2, h3, h4, h5, h6⟩ := exists_flag E hn
  exact not_isNoetherianRing α β u v h1 h2 h3 h4 h5 h6

/-- **Zhang's direction (right ideals).** Over an algebraically closed field, the cup algebra on
`n ≥ 3` generators is not right Noetherian, for every coefficient array `E` (apply `exists_flag` to `Eᵀ`). -/
theorem not_isNoetherianRing_op_of_three_le [IsAlgClosed K] (E : Fin n → Fin n → K)
    (hn : 3 ≤ n) : ¬ IsNoetherianRing (CupAlg E)ᵐᵒᵖ := by
  obtain ⟨α, β, u, v, h1, h2, h3, h4, h5, h6⟩ := exists_flag (fun i j => E j i) hn
  refine not_isNoetherianRing_op α β u v ?_ ?_ h3 h4 h5 h6
  · rw [Finset.sum_comm]
    simpa [mul_comm, mul_left_comm, mul_assoc] using h1
  · rw [Finset.sum_comm]
    simpa [mul_comm, mul_left_comm, mul_assoc] using h2

/-- **Noetherian forces `n ≤ 2`.** Over an algebraically closed field, if the cup algebra on `n`
generators is left Noetherian then `n ≤ 2`. This is the "Noetherian ⇒ two generators" half of
Zhang's Thm. 0.2(1), with no Hilbert-series or growth hypothesis. -/
theorem le_two_of_isNoetherianRing [IsAlgClosed K] (E : Fin n → Fin n → K)
    (h : IsNoetherianRing (CupAlg E)) : n ≤ 2 := by
  by_contra hn
  exact not_isNoetherianRing_of_three_le E (by omega) h

end Field

end CupAlgebra
