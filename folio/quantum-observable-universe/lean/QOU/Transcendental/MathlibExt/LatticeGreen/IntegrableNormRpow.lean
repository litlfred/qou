import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Integrability.Basic

/-!
# An integrable power on the circle

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 integrable_norm_rpow
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

/-- `‖u‖^a` is integrable on the circle for `a > -1`. -/
theorem integrable_norm_rpow {a : ℝ} (ha : -1 < a) :
    Integrable fun u : UnitAddCircle => ‖u‖ ^ a := by
  have hm : Measurable fun u : UnitAddCircle => ‖u‖ ^ a := by fun_prop
  rw [← (UnitAddCircle.measurePreserving_mk (-1 / 2)).integrable_comp hm.aestronglyMeasurable]
  have h1 : IntervalIntegrable (fun x : ℝ => |x| ^ a) volume (-1 / 2) (1 / 2) := by
    have hp : IntervalIntegrable (fun x : ℝ => |x| ^ a) volume 0 (1 / 2) := by
      refine (intervalIntegral.intervalIntegrable_rpow' ha).congr fun x hx => ?_
      rw [uIoc_of_le (by norm_num)] at hx
      simp only [abs_of_pos hx.1]
    have hn : IntervalIntegrable (fun x : ℝ => |x| ^ a) volume (-1 / 2) 0 := by
      have := ((IntervalIntegrable.iff_comp_neg (by simp)).1 hp).symm
      simpa [neg_div] using this
    exact hn.trans hp
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num)] at h1
  rw [show (-1 / 2 : ℝ) + 1 = 1 / 2 by norm_num]
  refine (h1.congr_fun (fun x hI => ?_) measurableSet_Ioc)
  have h1 : ‖(x : UnitAddCircle)‖ = |x| :=
    (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).2 (by
      rw [abs_one, abs_le]; constructor <;> linarith [hI.1, hI.2])
  simp only [Function.comp, h1]

end LatticeGreen
