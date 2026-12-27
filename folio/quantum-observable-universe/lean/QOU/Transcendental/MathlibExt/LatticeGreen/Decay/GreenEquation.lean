import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation.EqGreenIff

/-!
# The Green equation, frames, and isotropic walks

`green` is the only solution of `∑ w(y) (f(x) - f(x + y)) = δ(x)` that tends to zero at infinity
(`eq_green_iff`). Every walk has a frame (`exists_frame`); for isotropic walks the length is
Euclidean (`tendsto_green_iso`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W}

/-- **Isotropic walks:** if `∑ w(y) (y · θ)² = c |θ|²` then
`|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 c π^(d/2))` with `|x|` the Euclidean length. -/
theorem tendsto_green_iso [DecidableEq ι] (hd : 3 ≤ Fintype.card ι) {c : ℝ} (hc : 0 < c)
    (h : ∀ θ, W.quad θ = c * sq θ) :
    Tendsto (fun x => √(sq (castVec x)) ^ (Fintype.card ι - 2) * W.green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * c * π ^ ((Fintype.card ι : ℝ) / 2)))) := by
  have hs := sqrt_pos.2 hc
  obtain ⟨F, hA, hB⟩ : ∃ F : W.Frame, (∀ θ, F.A θ = √c • θ) ∧ ∀ x, F.B x = (√c)⁻¹ • x :=
    ⟨isoFrame (Units.mk0 (√c) hs.ne') (fun θ => by rw [Units.val_mk0, sq_sqrt hc.le, h]),
      fun _ => rfl, fun _ => rfl⟩
  have h1 := (F.tendsto_green hd).const_mul (√c ^ (Fintype.card ι - 2))
  have hdet : LinearMap.det ((F.A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) :
      (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) = √c ^ Fintype.card ι := by
    have : ((F.A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) = √c • LinearMap.id :=
      LinearMap.ext hA
    rw [this, LinearMap.det_smul, LinearMap.det_id, mul_one, Module.finrank_fintype_fun_eq_card]
  have hrad (x : ι → ℤ) : √c * F.rad x = √(sq (castVec x)) := by
    rw [Frame.rad, hB, sq_smul, sqrt_mul (sq_nonneg _), sqrt_sq (inv_nonneg.2 hs.le),
      ← mul_assoc, mul_inv_cancel₀ hs.ne', one_mul]
  rw [hdet] at h1
  convert h1 using 1
  · funext x; rw [← hrad, mul_pow]; ring
  · congr 1
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show 2 ≤ Fintype.card ι by omega)
    rw [abs_of_pos (by positivity)]
    have h2 : √c ^ Fintype.card ι = √c ^ (Fintype.card ι - 2) * c := by
      rw [hk, Nat.add_sub_cancel_left, pow_add, sq_sqrt hc.le]; ring
    rw [h2]
    field_simp

end Walk

end LatticeWalk.Decay
