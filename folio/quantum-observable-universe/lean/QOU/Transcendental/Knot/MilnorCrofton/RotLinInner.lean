import QOU.Transcendental.Knot.MilnorCrofton.PreimageLune
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# `MilnorCrofton`, step 6 of 30: `rotLin_inner`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 rotLin_inner
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-! ## 2. Rotation in a plane -/

section Rotation

variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

/-- The unit vector at angle `t` in the plane of `e₁, e₂`. -/
noncomputable def dir (e₁ e₂ : V) (t : ℝ) : V := cos t • e₁ + sin t • e₂

/-- Rotation by `t` in the plane of `e₁, e₂`, the identity on its orthogonal complement. -/
noncomputable def rotLin (e₁ e₂ : V) (t : ℝ) : V →ₗ[ℝ] V where
  toFun v := v + ((cos t - 1) * ⟪v, e₁⟫ - sin t * ⟪v, e₂⟫) • e₁
    + (sin t * ⟪v, e₁⟫ + (cos t - 1) * ⟪v, e₂⟫) • e₂
  map_add' v w := by
    simp only [inner_add_left]
    module
  map_smul' c v := by
    simp only [inner_smul_left, conj_trivial, RingHom.id_apply]
    module

include h₁ h₂ h₁₂ in
theorem rotLin_inner (t : ℝ) (v w : V) :
    ⟪rotLin e₁ e₂ t v, rotLin e₁ e₂ t w⟫ = ⟪v, w⟫ := by
  have e11 : ⟪e₁, e₁⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₁]; norm_num
  have e22 : ⟪e₂, e₂⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₂]; norm_num
  have e21 : ⟪e₂, e₁⟫ = 0 := by rw [real_inner_comm]; exact h₁₂
  have hcs := sin_sq_add_cos_sq t
  simp only [rotLin, LinearMap.coe_mk, AddHom.coe_mk, inner_add_left, inner_add_right,
    inner_smul_left, inner_smul_right, conj_trivial, e11, e22, h₁₂, e21,
    real_inner_comm w e₁, real_inner_comm w e₂]
  linear_combination (⟪v, e₁⟫ * ⟪w, e₁⟫ + ⟪v, e₂⟫ * ⟪w, e₂⟫) * hcs
end Rotation
end QOU.Transcendental.Knot.MilnorCrofton
