import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBoundOfOneLt
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBound

/-!
# `norm_cos_le_exp_abs_im`

One link of `QOU.Transcendental.Zeta.ZetaGrowth`:
Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
