import QOU.Transcendental.MathlibExt.SiegelRadii.NormCoordLe

/-!
# The Gram–Schmidt lengths on a Siegel set, step 6 of 9: `radii_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.radii_le`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

variable {c : ℝ} {g : (RealPoints 𝕜 (Fin N))ˣ}

theorem radii_le (h : IsSiegel (place 𝕜 N) c (pt g : RealPoints 𝕜 (Fin N))) {ρ : ℝ} (hc : c ≤ ρ)
    (hρ : 1 ≤ ρ) (i i' : ι) {k l : Fin N} (hkl : k ≤ l) :
    radii (↑g⁻¹ : RealPoints 𝕜 (Fin N)) i k ≤ ρ * radii (↑g⁻¹ : RealPoints 𝕜 (Fin N)) i' l := by
  have h₁ := (le_abs_self _).trans (h (.inr (i, i', ⟨(k, l), hkl⟩)))
  change lenAt (place 𝕜 N i) k _ / lenAt (place 𝕜 N i') l _ ≤ c at h₁
  have h₂ := radii_pos g⁻¹ i' l
  rw [lenAt_pt, lenAt_pt, div_le_iff₀ (pow_pos h₂ 2)] at h₁
  refine (pow_le_pow_iff_left₀ (radii_pos g⁻¹ i k).le (by positivity) two_ne_zero).1
    (h₁.trans ?_)
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_right (by nlinarith) (sq_nonneg _)

end MathlibExt.GeneralLinear
