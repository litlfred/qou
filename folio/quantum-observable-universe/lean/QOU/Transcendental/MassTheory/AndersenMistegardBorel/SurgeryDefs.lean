/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.Topology.Algebra.Polynomial
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- the kernel `e^{ikw²/(2πP)}` -/
noncomputable def gaussKernel (P k : ℕ) (w : ℂ) : ℂ := Complex.exp (I * k * w ^ 2 / (2 * π * P))

/-- `∏ sinh(w/p_j) / (4 sinh(w)^{n-2})` -/
noncomputable def Phi (p : Fin n → ℕ) (w : ℂ) : ℂ := 1 / 4 * (∏ j, sinh (w / p j)) * (sinh w ^ (n - 2))⁻¹

/-- the integrand with the poles `iπm/k` -/
noncomputable def levelIntegrand (p : Fin n → ℕ) (P k : ℕ) (w : ℂ) : ℂ := Phi p w * gaussKernel P k w * (1 - Complex.exp (-2 * k * w))⁻¹

/-- the finite surgery sum of Lawrence and Rozansky at level `k` -/
noncomputable def surgerySum (p : Fin n → ℕ) (k : ℕ) : ℂ :=
  (k : ℂ)⁻¹ * ∑ m ∈ (Finset.range (2 * (∏ j, p j) * k)).filter fun m => ¬ k ∣ m,
    Phi p (m * π * I / k) * Complex.exp (-(π * I * m ^ 2 / (2 * (∏ j, p j : ℕ) * k)))

/-- `−(m² mod 4P)/(4P)`, a representative of the Chern–Simons value `[−m²/4P]` -/
noncomputable def csRep (P : ℕ) (m : ℤ) : ℂ := -((m ^ 2 % (4 * P) : ℤ) : ℂ) / (4 * P)

/-- representatives of the non-zero complex Chern–Simons values: `[−m²/4P]` for `m` divisible by at most `n − 3` of the `p_j` -/
noncomputable def csSet (p : Fin n → ℕ) : Finset ℂ :=
  ((Finset.Ico (0 : ℤ) (2 * (∏ j, p j : ℕ))).filter fun m => divCount p m + 3 ≤ n ∧ m ^ 2 % (4 * (∏ j, p j : ℕ)) ≠ 0).image
    (csRep (∏ j, p j))

/-- the coefficients of `Z₀` from the Taylor coefficients of `Φ` -/
noncomputable def zeroCoeff (P : ℕ) (a : ℕ → ℂ) (l : ℕ) : ℂ :=
  (1 + I) / (π * I) * (a l * (1 + I) ^ (2 * l)) * ((Real.Gamma (l + 1 / 2) * ((π * P : ℝ)⁻¹) ^ (-((l : ℝ) + 1 / 2)) : ℝ) : ℂ)

end QOU.Mass.AndersenMistegard
