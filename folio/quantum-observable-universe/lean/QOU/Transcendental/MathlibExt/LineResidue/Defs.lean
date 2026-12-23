/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Residues along horizontal lines
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- `f` has polar part `A((z - p)⁻¹)` at `p`, up to a function analytic at `p`. -/
def HasPolarPart (f : ℂ → ℂ) (p : ℂ) (A : ℂ[X]) : Prop :=
  ∃ g : ℂ → ℂ, AnalyticAt ℂ g p ∧ ∀ᶠ z in 𝓝[≠] p, f z = A.eval (z - p)⁻¹ + g z

/-- `x ↦ e^{αx} x / (1 - e^{-2x})`, continued to `0` -/
noncomputable def bernoulliFactor (α x : ℂ) : ℂ := Complex.exp (α * x) * (dslope (fun x => 1 - Complex.exp (-2 * x)) 0 x)⁻¹

/-- the local factor at a pole: a Gaussian times `1/(1 - e^{-2ku})` -/
noncomputable def localFactor (α β : ℂ) (k : ℕ) (u : ℂ) : ℂ :=
  Complex.exp (α * (k * u)) * Complex.exp (β * k * u ^ 2) * (1 - Complex.exp (-2 * (k * u)))⁻¹

end Complex.LineResidue
