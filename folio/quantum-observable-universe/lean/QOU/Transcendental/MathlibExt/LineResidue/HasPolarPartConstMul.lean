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

Archimedean step: T3 `HasPolarPart.const_mul`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

variable {f g : ℂ → ℂ} {p : ℂ} {A B : ℂ[X]}

/-- Polar parts scale. -/
theorem HasPolarPart.const_mul (c : ℂ) (hf : HasPolarPart f p A) : HasPolarPart (fun z => c * f z) p (C c * A) := by
  obtain ⟨u, hu, he⟩ := hf
  exact ⟨fun z => c * u z, analyticAt_const.mul hu, by filter_upwards [he] with z h1; rw [h1, eval_mul, eval_C]; ring⟩

end Complex.LineResidue
