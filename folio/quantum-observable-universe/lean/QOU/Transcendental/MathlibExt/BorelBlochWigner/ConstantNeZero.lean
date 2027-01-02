import QOU.Transcendental.MathlibExt.BorelBlochWigner.ExistsApplyKRegulator

/-!
# Borel's regulator on K₃ is the Bloch–Wigner function, step 3 of 8: `constant_ne_zero`

The overview is in `QOU.Transcendental.MathlibExt.BorelBlochWigner`.

Archimedean step: T3 `IsNumberOrder.constant_ne_zero`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module QOU.Archimedean

instance (K : Type) [Field K] [NumberField K] : ManyUnits K := manyUnits_fraction (𝓞 K) K

/-- The constant between the volume form and the Bloch–Wigner function is not zero. -/
theorem constant_ne_zero {c : ℝ} (hc : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z) : c ≠ 0 := by
  rintro rfl
  let K := CyclotomicField 3 ℚ
  haveI : IsCyclotomicExtension {3} ℚ K := CyclotomicField.isCyclotomicExtension 3 ℚ
  have hK : InfinitePlace.nrRealPlaces K = 0 := IsCyclotomicExtension.Rat.nrRealPlaces_eq_zero (n := 3) K (by norm_num)
  obtain ⟨v⟩ : Nonempty (InfinitePlace K) := inferInstance
  have hv : v.IsComplex := (nrRealPlaces_eq_zero_iff.1 hK).isComplex v
  let w : {w : InfinitePlace K // w.IsComplex} := ⟨v, hv⟩
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq {w : InfinitePlace K // w.IsComplex}
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq K
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq (𝓞 K)
  have h₁ (N : ℕ) : levelStraight (placeHom (𝓞 K) K) N 3 (imAt w) = 0 := LinearMap.ext fun x => by
    refine (levelStraight_map (algebraMap (𝓞 K) K) (placeEmbedding K) N 3 _ x).symm.trans ?_
    rw [levelStraight_imAt (placeEmbedding K) hc w, zero_mul]
    rfl
  have h₂ := eq_zero_of_levelStraight (finite_placeHom_le (𝓞 K) K) one_le_two (stableRange_two (𝓞 K)) one_ne_zero
    (basicInjective (𝓞 K) K (2 * 1)) h₁ (z := fun v => match v with
      | .inl _ => (0 : ℝ)
      | .inr v => if v = w then Complex.I else 0) ?_
  · change Complex.im (if w = w then Complex.I else 0) = 0 at h₂
    rw [if_pos rfl, Complex.I_im] at h₂
    exact one_ne_zero h₂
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
