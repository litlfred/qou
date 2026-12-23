import QOU.Transcendental.MathlibExt.FormGrowth

/-!
# The growth of the invariant primitive, step 1 of 5: `growth_constForm`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveGrowth`.

Archimedean step: T3 `SmoothForms.growth_constForm`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

theorem growth_constForm (ho : o ∈ U) (hH : ∀ x, 1 ≤ H x) (y : F) :
    Growth a ha o H 0 (constForm y : smoothForms F U 0) := fun j => by
  let z : E [⋀^Fin 0]→L[ℝ] F := ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) y
  refine ⟨‖z‖, norm_nonneg _, fun x => ?_⟩
  have he : (pull (a x) (a x).contDiff.contDiffOn (ha x) (constForm y : smoothForms F U 0)).1
      =ᶠ[𝓝 o] fun _ => z := by
    filter_upwards [U.isOpen.mem_nhds ho] with w hw
    rw [pull_apply _ _ _ hw, show (constForm y : smoothForms F U 0).1 (a x w) = z from
      ofFun_apply contDiffOn_const (ha x hw)]
    rfl
  rw [(he.iteratedFDeriv ℝ j).eq_of_nhds]
  refine le_trans ?_ (le_mul_of_one_le_right (norm_nonneg z) (one_le_pow₀ (hH x)))
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · exact norm_iteratedFDeriv_zero.le
  · rw [iteratedFDeriv_const_of_ne hj.ne', Pi.zero_apply, norm_zero]
    exact norm_nonneg z

end MathlibExt.SmoothForms
