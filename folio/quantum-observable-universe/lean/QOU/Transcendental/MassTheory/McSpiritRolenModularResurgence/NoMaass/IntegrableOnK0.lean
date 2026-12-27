import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianUnique
import Mathlib.NumberTheory.Modular
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `integrableOn_K0`

A step of `NoMaass`.

Archimedean step: T2 integrableOn_K0
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

theorem integrableOn_K0 {x : ℝ} (hx : 0 < x) :
    IntegrableOn (fun t : ℝ => Real.exp (-x * Real.cosh t)) (Ioi 0) := by
  refine (integrableOn_Ioi_comp_mul_left_iff (fun t => Real.exp (-t)) 0
    (half_pos hx)).2 (by simpa using integrableOn_exp_neg_Ioi 0) |>.mono'
    (by fun_prop : Continuous _).aestronglyMeasurable ?_
  refine .of_forall fun t => ?_
  rw [Real.norm_of_nonneg (Real.exp_pos _).le, Real.exp_le_exp]
  have h1 : t ≤ 2 * Real.cosh t := by
    rw [Real.cosh_eq]; linarith [Real.add_one_le_exp t, Real.exp_pos (-t)]
  nlinarith

end QOU.MassTheory.McSpiritRolenModularResurgence
