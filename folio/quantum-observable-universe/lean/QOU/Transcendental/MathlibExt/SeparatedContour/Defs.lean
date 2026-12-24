/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# A contour that separates two families of poles: definitions

A meromorphic function has a *left* and a *right* family of poles, and one integrates along a contour with the left
family on its left. No straight line need do that. So `separatedIntegral` is a line integral plus `2πi` times the
residues of the left poles that lie to the right of the line.

The line is `s ↦ m + s D`. A point `u` is on its left when `side m D u > 0`.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial

namespace Complex.SeparatedContour
open Complex.LineResidue

open Classical in
/-- The residue: the coefficient of `(z - p)⁻¹` in the polar part, and `0` if there is none. -/
noncomputable def residue (f : ℂ → ℂ) (p : ℂ) : ℂ :=
  if h : ∃ A, HasPolarPart f p A then h.choose.coeff 1 else 0

/-- Positive on the left of the line through `m` in the direction `D`, negative on its right. -/
noncomputable def side (m D u : ℂ) : ℝ := ((u - m) / D).im

/-- The integral of `f` along the line through `m` in the direction `D`. -/
noncomputable def lineIntegral (f : ℂ → ℂ) (m D : ℂ) : ℂ := ∫ s : ℝ, f (m + s * D) * D

/-- The integral of `f` along a contour with the points of `L` on its left. -/
noncomputable def separatedIntegral (f : ℂ → ℂ) (L : Set ℂ) (m D : ℂ) : ℂ :=
  lineIntegral f m D + 2 * Real.pi * I * ∑ᶠ p ∈ {p | p ∈ L ∧ side m D p < 0}, residue f p

end Complex.SeparatedContour
