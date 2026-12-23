/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Residues along horizontal lines

Archimedean step: T3 `norm_inv_sub_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- bound for `(s - a)⁻¹` far out -/
theorem norm_inv_sub_le {a s : ℂ} (h : 2 * |a.re| + 1 ≤ |s.re|) : ‖(s - a)⁻¹‖ ≤ 2 / |s.re| := by
  have h0 : 0 < |s.re| := by have := abs_nonneg a.re; linarith
  have h1 : |s.re| / 2 ≤ ‖s - a‖ := by
    have h2 := abs_re_le_norm (s - a)
    have h3 := abs_sub_abs_le_abs_sub s.re a.re
    rw [sub_re] at h2; linarith
  rw [norm_inv, ← inv_div]
  exact inv_anti₀ (by positivity) h1

end Complex.LineResidue
