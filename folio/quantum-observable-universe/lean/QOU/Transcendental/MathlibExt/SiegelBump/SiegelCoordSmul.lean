import QOU.Transcendental.MathlibExt.SiegelBump.IsSiegelNormCoordAtLe

/-!
# A bump function on a Siegel set, step 6 of 12: `siegelCoord_smul`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.siegelCoord_smul`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Scaling

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖)
include hπ

/-- The coordinates do not change under homotheties. -/
theorem siegelCoord_smul {r : ℝ} (hr : r ≠ 0) {x : A} (hx : IsUnit x) (j : SiegelIndex ι N) :
    siegelCoord π j (r • x) = siegelCoord π j x := by
  have h₀ : Ring.inverse (r • x) = r⁻¹ • Ring.inverse x := by
    obtain ⟨u, rfl⟩ := hx
    have h₁ : (r • (u : A)) = ↑(Units.mk0 r hr • u) := rfl
    rw [h₁, Ring.inverse_unit, Ring.inverse_unit]
    rfl
  have h₁ (i : ι) : gram (stdVec (𝕜 i) N) (π i (Ring.inverse (r • x))) = fun k l =>
      ((r⁻¹ : ℝ) : 𝕜 i) * gram (stdVec (𝕜 i) N) (π i (Ring.inverse x)) k l := by
    funext k l
    have h₂ : Continuous (π i) := AddMonoidHomClass.continuous_of_bound (π i) 1 fun a => by
      rw [one_mul]
      exact hπ i a
    let m : A →+ 𝕜 i :=
      { toFun y := gram (stdVec (𝕜 i) N) (π i y) k l
        map_zero' := by simp [gram]
        map_add' y z := by simp [gram, inner_add_right] }
    have hm : Continuous m := continuous_const.inner (h₂.clm_apply continuous_const)
    rw [h₀]
    exact (map_real_smul m hm r⁻¹ (Ring.inverse x)).trans (RCLike.real_smul_eq_coe_mul _ _)
  have hr' := inv_ne_zero hr
  have hu (i : ι) : IsUnit ((r⁻¹ : ℝ) : 𝕜 i) :=
    isUnit_iff_ne_zero.2 (RCLike.ofReal_ne_zero.2 hr')
  have hs (i : ι) : star ((r⁻¹ : ℝ) : 𝕜 i) = ((r⁻¹ : ℝ) : 𝕜 i) := RCLike.conj_ofReal _
  have h₃ (i : ι) (k l : ℕ) : coordAt (π i) k l (r • x) = coordAt (π i) k l x := by
    rw [coordAt, coord, h₁, gramRow_mul (hu i) (hs i), gramRow_mul (hu i) (hs i), mul_inv,
        mul_mul_mul_comm,
      inv_mul_cancel₀ (RCLike.ofReal_ne_zero.2 hr'), one_mul]
    rfl
  have h₄ (i : ι) (k : ℕ) : lenAt (π i) k (r • x) = r⁻¹ * lenAt (π i) k x := by
    rw [lenAt, len, h₁, gramRow_mul (hu i) (hs i), RCLike.re_ofReal_mul]
    rfl
  match j with
  | .inl (i, k, l, true) => rw [siegelCoord, siegelCoord, h₃]
  | .inl (i, k, l, false) => rw [siegelCoord, siegelCoord, h₃]
  | .inr (i, i', p) =>
    rw [siegelCoord, siegelCoord, h₄, h₄, mul_div_mul_left _ _ hr']

end Scaling

end MathlibExt.GramCoordinates
