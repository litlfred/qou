import QOU.Core.SubRealNonzero
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# The functions `1 / (z - x)` depend continuously on `z`

Archimedean step: T1 norm_res_sub_le
-/

set_option autoImplicit false

namespace MeasureTheory.CauchyTransform

open BoundedContinuousFunction Filter Topology

/-- The function `x ↦ 1 / (z - x)` on the real line, for `z` off the real axis. It is bounded by `1 / |im z|`. -/
noncomputable def res (z : ℂ) (hz : z.im ≠ 0) : ℝ →ᵇ ℂ :=
  BoundedContinuousFunction.ofNormedAddCommGroup (fun x : ℝ => (z - x)⁻¹)
    ((continuous_const.sub Complex.continuous_ofReal).inv₀ (Complex.sub_ofReal_ne_zero hz)) |z.im|⁻¹ fun x => by
      rw [norm_inv]
      exact inv_anti₀ (abs_pos.2 hz) (by simpa using Complex.abs_im_le_norm (z - x))

theorem norm_res_sub_le {z w : ℂ} (hz : z.im ≠ 0) (hw : w.im ≠ 0) :
    ‖res w hw - res z hz‖ ≤ ‖w - z‖ * (|w.im|⁻¹ * |z.im|⁻¹) := by
  have norm_inv_le : ∀ {z : ℂ} (hz : z.im ≠ 0) (x : ℝ), ‖(z - x)⁻¹‖ ≤ |z.im|⁻¹ := fun {z} hz x => by
    rw [norm_inv]
    exact inv_anti₀ (abs_pos.2 hz) (by simpa using Complex.abs_im_le_norm (z - x))
  refine (BoundedContinuousFunction.norm_le (by positivity)).2 fun x => ?_
  have h1 := Complex.sub_ofReal_ne_zero hz x
  have h2 := Complex.sub_ofReal_ne_zero hw x
  have e : (w - x)⁻¹ - (z - x)⁻¹ = -(w - z) * ((w - x)⁻¹ * (z - x)⁻¹) := by field_simp; ring
  rw [BoundedContinuousFunction.sub_apply, show res w hw x = (w - x)⁻¹ from rfl, show res z hz x = (z - x)⁻¹ from rfl, e, norm_mul, norm_neg, norm_mul]
  gcongr
  · exact norm_inv_le hw x
  · exact norm_inv_le hz x

end MeasureTheory.CauchyTransform
