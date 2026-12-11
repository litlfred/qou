import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons

/-!
# `antitoneOn_exp_neg_mul_sq`

One link of `QOU.Transcendental.MathlibExt.GaussianSumBounds`:
GaussianSumBounds.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 antitoneOn_exp_neg_mul_sq
-/

namespace MathlibExt
open Real MeasureTheory Set

/-- `x ↦ e^{−a x²}` is antitone on `[0, ∞)` for `a ≥ 0`. -/
theorem antitoneOn_exp_neg_mul_sq {a : ℝ} (ha : 0 ≤ a) (s : Set ℝ) (hs : s ⊆ Ici 0) :
    AntitoneOn (fun x : ℝ => Real.exp (-a * x ^ 2)) s := by
  intro x hx y hy hxy
  have hx0 : 0 ≤ x := hs hx
  apply Real.exp_le_exp.mpr
  have : x ^ 2 ≤ y ^ 2 := by nlinarith
  nlinarith

end MathlibExt
