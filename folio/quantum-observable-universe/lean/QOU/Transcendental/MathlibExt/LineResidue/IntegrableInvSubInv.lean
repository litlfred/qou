/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import MathlibExt.HorizontalLineSubNeZero
import QOU.Transcendental.MathlibExt.LineResidue.IntegrableOfBound
import QOU.Transcendental.MathlibExt.LineResidue.NormInvSubInvLe

/-!
# Residues along horizontal lines

Archimedean step: T3 `integrable_inv_sub_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- A difference of simple poles is integrable on a line. -/
theorem integrable_inv_sub_inv {a b : ℂ} {y : ℝ} (ha : a.im ≠ y) (hb : b.im ≠ y) :
    MeasureTheory.Integrable fun x : ℝ => ((x : ℂ) + y * I - a)⁻¹ - ((x : ℂ) + y * I - b)⁻¹ := by
  obtain ⟨C, X, h⟩ := norm_inv_sub_inv_le (a := a) (b := b)
  refine integrable_of_bound (C := C) (X := X) ?_ fun x hx => by simpa using h ((x : ℂ) + y * I) (by simpa using hx)
  exact ((by fun_prop : Continuous fun x : ℝ => (x : ℂ) + y * I - a).inv₀ (line_sub_ne ha)).sub
    ((by fun_prop : Continuous fun x : ℝ => (x : ℂ) + y * I - b).inv₀ (line_sub_ne hb))

end Complex.LineResidue
