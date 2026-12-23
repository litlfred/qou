/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Residues along horizontal lines

Archimedean step: T3 `HasPolarPart.congr`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

variable {f g : ℂ → ℂ} {p : ℂ} {A B : ℂ[X]}

/-- A polar part only depends on the values near the point. -/
theorem HasPolarPart.congr (h : HasPolarPart f p A) (e : ∀ᶠ z in 𝓝[≠] p, g z = f z) : HasPolarPart g p A := by
  obtain ⟨u, hu, he⟩ := h
  exact ⟨u, hu, by filter_upwards [he, e] with z h1 h2; rw [h2, h1]⟩

end Complex.LineResidue
