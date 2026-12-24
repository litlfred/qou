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

Archimedean step: T3 `HasPolarPart.add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

variable {f g : ℂ → ℂ} {p : ℂ} {A B : ℂ[X]}

/-- Polar parts add. -/
theorem HasPolarPart.add (hf : HasPolarPart f p A) (hg : HasPolarPart g p B) :
    HasPolarPart (fun z => f z + g z) p (A + B) := by
  obtain ⟨u, hu, he⟩ := hf
  obtain ⟨v, hv, hf⟩ := hg
  exact ⟨fun z => u z + v z, hu.add hv, by filter_upwards [he, hf] with z h1 h2; rw [h1, h2, eval_add]; ring⟩

end Complex.LineResidue
