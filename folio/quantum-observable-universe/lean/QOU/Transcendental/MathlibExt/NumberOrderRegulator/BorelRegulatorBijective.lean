import QOU.Transcendental.MathlibExt.NumberOrderRegulator.BasicInjective

/-!
# Borel's regulator, step 4 of 5: `borelRegulator_bijective`

The overview is in `QOU.Transcendental.MathlibExt.NumberOrderRegulator`.

Archimedean step: T3 `IsNumberOrder.borelRegulator_bijective`
-/

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K] [Algebra R K]
  [IsFractionRing R K]

/-- **Borel's regulator** on `K_{2 m + 1}(R) ⊗ ℚ`. -/
noncomputable def borelRegulator (m : ℕ) :
    RationalK R (2 * m + 1) →ₗ[ℚ] signedPart (fun w : Places K => PlaceField w) m :=
  let _ := decidableEq R
  @kRegulator R _ (Places K) _ (fun w => PlaceField w) _ (placeHom R K) (finite_placeHom_le R K) _ 2 one_le_two
    (stableRange_two R) m

/-- **Borel's regulator is an isomorphism after tensoring with the real numbers.** -/
theorem borelRegulator_bijective {m : ℕ} (hm : m ≠ 0) :
    Function.Bijective ((borelRegulator R K m).liftBaseChange ℝ) := by
  let _ := decidableEq R
  have h₁ : Function.Surjective ((borelRegulator R K m).liftBaseChange ℝ) := by
    unfold borelRegulator
    exact liftBaseChange_kRegulator_surjective _ _ hm (basicInjective R K (2 * m))
  have h₂ := (borelRankTheorem R).2 (m + 1) (by omega)
  rw [show 2 * (m + 1) - 1 = 2 * m + 1 by omega] at h₂
  have := h₂.1
  refine ⟨(LinearMap.injective_iff_surjective_of_finrank_eq_finrank ?_).2 h₁, h₁⟩
  let _ := Fintype.ofFinite {w : InfinitePlace K // w.IsReal}
  let _ := Fintype.ofFinite {w : InfinitePlace K // w.IsComplex}
  rw [finrank_baseChange, h₂.2, finrank_signedPart, ← ComplexHoms.realCount_eq R K,
    ← ComplexHoms.pairCount_eq R K, (ComplexHoms.counts_eq_places _ inferInstance).1,
    (ComplexHoms.counts_eq_places _ inferInstance).2]
  have h (α : Type) (i j : Fintype α) : @Fintype.card α i = @Fintype.card α j := by
    rw [Subsingleton.elim i j]
  exact congrArg₂ _ (h _ _ _) (h _ _ _)

end IsNumberOrder
