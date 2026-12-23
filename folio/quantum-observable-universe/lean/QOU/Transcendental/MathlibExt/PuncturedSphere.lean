import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.UnitInterval

/-!
# The punctured space retracts onto the sphere

In a real normed space, `x ↦ x/‖x‖` and the inclusion are inverse homotopy equivalences between
`{0}ᶜ` and the unit sphere (`homotopyEquiv`), by the straight-line homotopy
`((1 - t)/‖x‖ + t) • x`, whose coefficient stays positive.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PuncturedSphere

open Set Metric unitInterval

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Radial projection of the punctured space onto the unit sphere. -/
def radial : C(({0}ᶜ : Set F), sphere (0 : F) 1) where
  toFun x := ⟨‖(x : F)‖⁻¹ • (x : F), by
    have hx : (x : F) ≠ 0 := x.2
    simp [norm_smul, hx]⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.smul ?_ continuous_subtype_val) _
    exact (continuous_norm.comp continuous_subtype_val).inv₀ fun x => norm_ne_zero_iff.2 x.2

/-- The inclusion of the unit sphere into the punctured space. -/
def incl : C(sphere (0 : F) 1, ({0}ᶜ : Set F)) where
  toFun x := ⟨x, ne_zero_of_mem_unit_sphere x⟩
  continuous_toFun := continuous_subtype_val.subtype_mk _

omit [NormedSpace ℝ F] in
theorem coef_pos (t : I) (x : ({0}ᶜ : Set F)) : 0 < (1 - (t : ℝ)) * ‖(x : F)‖⁻¹ + t := by
  have hx : 0 < ‖(x : F)‖⁻¹ := inv_pos.2 (norm_pos_iff.2 x.2)
  have ht0 : 0 ≤ (t : ℝ) := t.2.1
  have ht1 : (t : ℝ) ≤ 1 := t.2.2
  rcases eq_or_lt_of_le ht1 with h | h
  · rw [h]; norm_num
  · nlinarith

/-- **The punctured space deformation retracts onto the unit sphere.** -/
def homotopyEquiv : ContinuousMap.HomotopyEquiv ({0}ᶜ : Set F) (sphere (0 : F) 1) where
  toFun := radial
  invFun := incl
  left_inv := ⟨{
    toFun := fun p => ⟨((1 - (p.1 : ℝ)) * ‖(p.2 : F)‖⁻¹ + p.1) • (p.2 : F),
      smul_ne_zero (coef_pos p.1 p.2).ne' p.2.2⟩
    continuous_toFun := by
      refine Continuous.subtype_mk (Continuous.smul ?_ (continuous_subtype_val.comp
        continuous_snd)) _
      refine ((continuous_const.sub (continuous_subtype_val.comp continuous_fst)).mul ?_).add
        (continuous_subtype_val.comp continuous_fst)
      exact (continuous_norm.comp (continuous_subtype_val.comp continuous_snd)).inv₀
        fun p => norm_ne_zero_iff.2 p.2.2
    map_zero_left := fun x => Subtype.ext (by simp [radial, incl])
    map_one_left := fun x => Subtype.ext (by simp) }⟩
  right_inv := by
    have h : radial.comp incl = ContinuousMap.id (sphere (0 : F) 1) := by
      ext x
      simp [radial, incl, norm_eq_of_mem_sphere x]
    rw [h]

end MathlibExt.PuncturedSphere
