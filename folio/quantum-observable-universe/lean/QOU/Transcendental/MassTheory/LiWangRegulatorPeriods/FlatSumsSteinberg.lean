import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SteinbergSectionNeZero
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SteinbergSectionShift
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SteinbergSectionCompHasDerivAt
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartContinuousAt
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatSums
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ConnFormSymb
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TransitionSymb
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsDiff

/-!
# `LiWangRegulatorPeriods`, step 26 of 51: `flatSums_steinberg`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 flatSums_steinberg
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The Steinberg relation. -/
theorem flatSums_steinberg (f g : HoloUnits X) (h : ∀ y, (f.1 y : ℂ) + g.1 y = 1) : symb f g ∈ flatSums X := by
  rw [← neg_neg (symb f g)]
  refine (flatSums X).neg_mem ?_
  have hg : ∀ y, (g.1 y : ℂ) = 1 - f.1 y := fun y => by rw [← h y]; ring
  refine ⟨fun y l => Units.mk0 (steinbergSection (f.1 y) (l g)) (steinbergSection_ne_zero (f.1 y).ne_zero),
      fun y l l' h1 h2 => ?_, fun y L h1 h2 => ?_⟩
  · apply Units.ext
    rw [map_neg, toMul_neg, transition_symb]
    simp only [Units.val_mk0, Units.val_mul, ← zpow_neg, Units.val_zpow_eq_zpow_val]
    exact steinbergSection_shift (f.1 y).ne_zero (by rw [h1 g, hg]) (by rw [← turns_diff h1 h2 g]; ring)
  · have d := steinbergSection_comp_hasDerivAt (F := inChart y fun x => (f.1 x : ℂ)) (B :=
      inChart y fun x => L x g) (w := chartPoint y)
      (by rw [inChart_chartPoint]; exact (f.1 y).ne_zero) (f.2 y).hasDerivAt (inChart_continuousAt (h2 g))
      (Eventually.of_forall fun w => by unfold inChart; rw [h1 _ g, hg])
    refine d.congr_deriv ?_
    rw [inChart_chartPoint, inChart_chartPoint, map_neg,
        connForm_symb]; simp only [Units.val_mk0]; unfold dlog; ring

end QOU.MassTheory.LiWangRegulatorPeriods
