import QOU.Transcendental.MathlibExt.ParallelogramContour
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# The residue theorem on a rectangle: `rectInt_integrable`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_integrable
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

/-- The integral of `f` around the rectangle `[a, b] × [c, d]`, counterclockwise. -/
noncomputable def rectInt (f : ℂ → ℂ) (a b c d : ℝ) : ℂ :=
  (∫ x : ℝ in a..b, f (x + c * I)) - (∫ x : ℝ in a..b, f (x + d * I)) +
    I * (∫ y : ℝ in c..d, f (b + y * I)) - I * (∫ y : ℝ in c..d, f (a + y * I))

/-- The boundary of the rectangle. -/
def rectFrame (a b c d : ℝ) : Set ℂ :=
  {z | z.re ∈ Icc a b ∧ z.im ∈ Icc c d ∧ (z.re = a ∨ z.re = b ∨ z.im = c ∨ z.im = d)}

theorem rectInt_integrable {f : ℂ → ℂ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    (hf : ContinuousOn f (rectFrame a b c d)) :
    IntervalIntegrable (fun x : ℝ => f (x + c * I)) volume a b ∧
    IntervalIntegrable (fun x : ℝ => f (x + d * I)) volume a b ∧
    IntervalIntegrable (fun y : ℝ => f (b + y * I)) volume c d ∧
    IntervalIntegrable (fun y : ℝ => f (a + y * I)) volume c d := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · refine ContinuousOn.intervalIntegrable (hf.comp (by fun_prop) fun x hx => ?_)
    first
    | rw [uIcc_of_le hab] at hx; simp [rectFrame, hx.1, hx.2, hab, hcd]
    | rw [uIcc_of_le hcd] at hx; simp [rectFrame, hx.1, hx.2, hab, hcd]

end MathlibExt.FigureEightGrowth
