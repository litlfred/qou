import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.BranchEq
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TendstoInChart
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatSums
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ConnFormSymb
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TransitionSymb
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsDiff
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.LogMulDefect

/-!
# `LiWangRegulatorPeriods`, step 25 of 51: `flatSums_mul_right`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 flatSums_mul_right
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Additivity in the second entry. -/
theorem flatSums_mul_right (f g g' : HoloUnits X) : symb f (g * g') - symb f g - symb f g' ∈ flatSums X := by
  refine ⟨fun y l => f.1 y ^ turns (l (g * g') - l g - l g'), fun y l l' h h' => ?_, fun y L h1 h2 => ?_⟩
  · rw [(transition y l l').map_sub, toMul_sub, (transition y l l').map_sub, toMul_sub, transition_symb,
      transition_symb, transition_symb, div_eq_mul_inv, div_eq_mul_inv, ← zpow_neg, ← zpow_neg, ← zpow_add,
      ← zpow_add, ← zpow_add]
    congr 1
    refine turns_eq ?_
    have a1 := turns_diff h h' (g * g'); have a2 := turns_diff h h' g; have a3 := turns_diff h h' g'
    have a4 := log_mul_defect h g g'
    push_cast
    linear_combination a1 - a2 - a3 + a4
  · set n := turns (L y (g * g') - L y g - L y g') with hn
    have hc : ContinuousAt (fun x => L x (g * g') - L x g - L x g') y := ((h2 _).sub (h2 _)).sub (h2 _)
    have he : ∀ᶠ x in 𝓝 y, turns (L x (g * g') - L x g - L x g') = n := by
      have := branch_eq (f := fun _ => 1) hc continuousAt_const (Eventually.of_forall fun x => by
        rw [log_mul_defect (h1 x) g g', exp_int_mul_two_pi_mul_I])
      filter_upwards [this] with x hx
      rw [hx, div_self one_ne_zero, log_one, add_zero]
    have he' := (tendsto_inChart y).eventually he
    have d := (hasDerivAt_zpow n (f.1 y : ℂ) (Or.inl (f.1 y).ne_zero))
    rw [← inChart_chartPoint y (fun x => (f.1 x : ℂ))] at d
    have d2 := d.comp (chartPoint y) (f.2 y).hasDerivAt
    refine (d2.congr_of_eventuallyEq ?_).congr_deriv ?_
    · filter_upwards [he'] with w hw
      simp only [inChart, Function.comp]; rw [hw]; exact Units.val_zpow_eq_zpow_val _ _
    · rw [inChart_chartPoint, map_sub, map_sub, connForm_symb, connForm_symb, connForm_symb, zpow_sub_one₀
        (f.1 y).ne_zero]
      have a := log_mul_defect (h1 y) g g'
      rw [← hn] at a
      have := two_pi_I_ne
      unfold dlog
      rw [← sub_div, ← sub_div, ← sub_mul, ← sub_mul, a]
      rw [Units.val_zpow_eq_zpow_val]; field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
