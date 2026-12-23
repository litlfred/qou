import QOU.Transcendental.MathlibExt.SiegelRadii.LenAtPt

/-!
# The Gram–Schmidt lengths on a Siegel set, step 5 of 9: `norm_coord_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.norm_coord_le`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

variable {c : ℝ} {g : (RealPoints 𝕜 (Fin N))ˣ}

theorem norm_coord_le (h : IsSiegel (place 𝕜 N) c (pt g : RealPoints 𝕜 (Fin N))) (i : ι)
    (k l : Fin N) : ‖coord (stdVec (𝕜 i) N) (normSq (unitAt g⁻¹ i)) k l‖ ≤ 2 * c := by
  rw [← place_inverse_pt]
  let z := coordAt (place 𝕜 N i) k l (pt g : RealPoints 𝕜 (Fin N))
  have h₁ : |RCLike.re z| ≤ c := h (.inl (i, k, l, true))
  have h₂ : |RCLike.im z| ≤ c := h (.inl (i, k, l, false))
  have h₃ : ‖z‖ ≤ |RCLike.re z| + |RCLike.im z| := by
    refine (pow_le_pow_iff_left₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
    rw [RCLike.norm_sq_eq_def, ← abs_mul_abs_self (RCLike.re z), ← abs_mul_abs_self (RCLike.im z)]
    nlinarith [mul_nonneg (abs_nonneg (RCLike.re z)) (abs_nonneg (RCLike.im z))]
  exact h₃.trans ((add_le_add h₁ h₂).trans_eq (two_mul c).symm)

end MathlibExt.GeneralLinear
