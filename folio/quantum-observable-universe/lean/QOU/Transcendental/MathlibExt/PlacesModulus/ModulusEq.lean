import QOU.Transcendental.MathlibExt.PlacesModulus.DetMulLeftEndAlgebra

/-!
# The determinant of an element of `GL_n` at the archimedean places, step 2 of 6: `modulus_eq`

The overview is in `QOU.Transcendental.MathlibExt.PlacesModulus`.

Archimedean step: T3 `GeneralLinear.modulus_eq`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus DiscreteLinearGroup

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

theorem modulus_eq (x : (RealPoints 𝕜 κ)ˣ) : modulus ℝ x =
    (∏ i, |Algebra.norm ℝ (opDet ((x : RealPoints 𝕜 κ) i))|) ^ Fintype.card κ := by
  have h : LinearMap.mulLeft ℝ (x : RealPoints 𝕜 κ) =
      EndDeterminant.piMap fun i => LinearMap.mulLeft ℝ ((x : RealPoints 𝕜 κ) i) := rfl
  rw [modulus, h, EndDeterminant.det_piMap, Finset.abs_prod, ← Finset.prod_pow]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [det_mulLeft_endAlgebra, map_pow, abs_pow]

end MathlibExt.GeneralLinear
