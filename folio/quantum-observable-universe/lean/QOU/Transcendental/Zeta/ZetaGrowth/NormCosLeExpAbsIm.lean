import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBound
import QOU.Transcendental.Zeta.ZetaGrowth
import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `ZetaGrowth`, step 3 of 8: `norm_cos_le_exp_abs_im`

Split from `QOU.Transcendental.Zeta.ZetaGrowth` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZetaGrowth.lean`, which holds step 1.

Archimedean step: T1 norm_cos_le_exp_abs_im
-/

open Complex Filter Topology MeasureTheory Set
namespace QOU.Transcendental.Zeta.ZetaGrowth
open QOU.Transcendental.Zeta.CarlsonReduction

/-- `‖cos z‖ ≤ exp |Im z|`. -/
theorem norm_cos_le_exp_abs_im (z : ℂ) : ‖cos z‖ ≤ Real.exp |z.im| := by
  have h2 : cos z = (exp (z * I) + exp (-z * I)) / 2 := by
    rw [← two_cos]; ring
  rw [h2, norm_div, Complex.norm_two]
  have ha : ‖exp (z * I)‖ ≤ Real.exp |z.im| := by
    rw [norm_exp]; exact Real.exp_le_exp.mpr (by simp; exact neg_le_abs _)
  have hb : ‖exp (-z * I)‖ ≤ Real.exp |z.im| := by
    rw [norm_exp]; exact Real.exp_le_exp.mpr (by simp; exact le_abs_self _)
  have := norm_add_le (exp (z * I)) (exp (-z * I))
  linarith

end QOU.Transcendental.Zeta.ZetaGrowth
