import QOU.Transcendental.MathlibExt.BlochWignerRegulator.EqZeroOfLevelStraight

/-!
# The values of the Bloch–Wigner function at the complex places, step 5 of 6: `eq_zero_of_sum_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.BlochWignerRegulator`.

Archimedean step: T3 `IsNumberOrder.eq_zero_of_sum_eq_zero`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (K : Type) [Field K] [NumberField K]

/-- The embedding at a complex place. -/
noncomputable def complexEmbedding (w : {w : InfinitePlace K // w.IsComplex}) : K →+* ℂ := complexHomAt (placeEmbedding K) w

/-- **The values of the Bloch–Wigner function at the complex places are independent on the indecomposable `K₃`.** -/
theorem eq_zero_of_sum_eq_zero [Fintype {w : InfinitePlace K // w.IsComplex}] [ManyUnits K] [DecidableEq K] {r : {w : InfinitePlace K // w.IsComplex} → ℝ}
    (h : ∀ y : RationalKInd K 3, ∑ w, r w * dilogRat (complexEmbedding K w) (SuslinTheorem.indBloch K y) = 0) : r = 0 := by
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq {w : InfinitePlace K // w.IsComplex}
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq (𝓞 K)
  have h₁ (N : ℕ) : levelStraight (placeHom (𝓞 K) K) N 3 (∑ w, r w • imAt w) = 0 := LinearMap.ext fun x => by
    refine (levelStraight_map (algebraMap (𝓞 K) K) (placeEmbedding K) N 3 _ x).symm.trans ?_
    rw [levelStraight_eq_zero (placeEmbedding K) r h N]
    rfl
  funext w
  have h₂ := eq_zero_of_levelStraight (finite_placeHom_le (𝓞 K) K) one_le_two (stableRange_two (𝓞 K)) one_ne_zero
    (basicInjective (𝓞 K) K (2 * 1)) h₁ (z := fun v => match v with
      | .inl _ => (0 : ℝ)
      | .inr v => if v = w then Complex.I else 0) ?_
  · rw [LinearMap.sum_apply, Finset.sum_eq_single w (fun v _ hv => ?_) fun h => absurd (Finset.mem_univ _) h] at h₂
    · change r w * Complex.im (if w = w then Complex.I else 0) = 0 at h₂
      rwa [if_pos rfl, Complex.I_im, mul_one] at h₂
    · change r v * Complex.im (if v = w then Complex.I else 0) = 0
      rw [if_neg hv, Complex.zero_im, mul_zero]
  · change star _ = (-1 : ℤˣ) ^ 1 • _
    rw [pow_one, Units.neg_smul, one_smul]
    funext v
    match v with
    | .inl v => exact (star_zero ℝ).trans neg_zero.symm
    | .inr v =>
      change star (if v = w then Complex.I else 0) = -(if v = w then Complex.I else 0)
      split_ifs
      · exact Complex.conj_I
      · exact (star_zero ℂ).trans neg_zero.symm

end IsNumberOrder
