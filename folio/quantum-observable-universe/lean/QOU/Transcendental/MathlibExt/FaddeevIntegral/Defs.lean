/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.HorizontalContour
import QOU.Transcendental.MathlibExt.RamanujanMaster.ExpDecay
import QOU.Transcendental.MathlibExt.VerticalLineShift
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Analysis.Complex.ReImTopology
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Analysis.Calculus.ParametricIntegral
import QOU.Transcendental.MathlibExt.QPochhammerTheta
import Mathlib.Analysis.NormedSpace.MultipliableUniformlyOn
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.Meromorphic.Order

/-!
# Faddeev's integral: definitions

The contour, the kernels `1/(e^{at}-1)`, the integral `∫ e^{wt}/((e^{bt}-1)(e^{t/b}-1)t) dt`, and its continuation in `w` by the shift equation. Definitions only.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift)

namespace Complex.Faddeev

/-- `1/(e^{at} - 1)`. -/
noncomputable def expInv (a t : ℂ) : ℂ := (exp (a * t) - 1)⁻¹

/-- The line at height `c` runs above `0` and below the other zeros of `e^{at} - 1`. -/
def LineBelow (c : ℝ) (a : ℂ) : Prop := 0 < c ∧ 0 < a.re ∧ c * normSq a < 2 * Real.pi * a.re

/-- A family of kernels on the line at height `c`, holomorphic in the parameter near `b₀`, bounded by
`κ min(1, e^{-ρ(b) x})`. -/
structure KernelFamily (H : ℂ → ℝ → ℂ) (ρ : ℂ → ℝ) (b₀ : ℂ) : Prop where
  cont : ∀ᶠ b in 𝓝 b₀, Continuous (H b)
  diff : ∀ᶠ b in 𝓝 b₀, ∀ x, DifferentiableAt ℂ (fun b => H b x) b
  bound : ∃ κ > 0, ∀ᶠ b in 𝓝 b₀, ∀ x, ‖H b x‖ ≤ κ ∧ ‖H b x‖ ≤ κ * Real.exp (-(ρ b * x))
  rho : ContinuousAt ρ b₀

/-- The period of `e^{at}` -/
noncomputable def expPeriod (a : ℂ) : ℂ := 2 * Real.pi * I / a

/-- `(s - Im P) e^{wt}/(e^{at}-1)` in the rotated coordinate, with the removable singularity removed -/
noncomputable def regIntegrand (a w s : ℂ) : ℂ :=
  exp (w * rotated (expPeriod a) s) / (a * I * dslope exp 0 (a * I * (s - (expPeriod a).im)))

/-- The open set on which `regIntegrand` is holomorphic -/
def regDomain (a : ℂ) : Set ℂ := {s | dslope exp 0 (a * I * (s - (expPeriod a).im)) ≠ 0}

/-- `∫ e^{wt}/((e^{at}-1) t) dt` -/
noncomputable def singleIntegral (c : ℝ) (a w : ℂ) : ℂ := ∫ x, exp (w * contour c x) * (expInv a (contour c x) * (contour c x)⁻¹)

/-- The Faddeev integral `∫ e^{wt}/((e^{bt}-1)(e^{t/b}-1) t) dt`. -/
noncomputable def faddeevIntegral (c : ℝ) (b w : ℂ) : ℂ :=
  ∫ x, exp (w * contour c x) * (expInv b (contour c x) * expInv b⁻¹ (contour c x) * (contour c x)⁻¹)

/-- `e^{-faddeevIntegral}` -/
noncomputable def expNegIntegral (c : ℝ) (b w : ℂ) : ℂ := exp (-faddeevIntegral c b w)

/-- `e^{2πi w b}` -/
noncomputable def expMul (b w : ℂ) : ℂ := exp (w * (2 * Real.pi * I * b))

/-- `q = e^{2πi b²}` -/
noncomputable def nome (b : ℂ) : ℂ := exp (2 * Real.pi * I * (b * b))

/-- `q̃ = e^{-2πi/b²}` -/
noncomputable def dualNome (b : ℂ) : ℂ := exp (-(2 * Real.pi * I * (b⁻¹ * b⁻¹)))

/-- A height admissible for `b` and `1/b` when `0 < Re b` -/
noncomputable def height (b : ℂ) : ℝ := Real.pi * min (b.re / normSq b) (b⁻¹.re / normSq b⁻¹)

/-- `e^{-faddeevIntegral}` at an admissible height -/
noncomputable def stripValue (b w : ℂ) : ℂ := expNegIntegral (height b) b w

/-- `n` steps to the right -/
noncomputable def shiftRight (n : ℕ) (b w : ℂ) : ℂ :=
  stripValue b (w - n * b) * ∏ j ∈ Finset.range n, (1 - expMul b (w - (j + 1) * b))

/-- The extension to `Re w > 0` -/
noncomputable def halfPlaneValue (b w : ℂ) : ℂ := shiftRight (⌈w.re / b.re⌉₊ - 1) b w

/-- The shear `(w, b) ↦ (w + r b, b)` -/
def shear (r : ℂ) (p : ℂ × ℂ) : ℂ × ℂ := (p.1 + r * p.2, p.2)

/-- `m` steps to the left -/
noncomputable def shiftLeft (m : ℕ) (b w : ℂ) : ℂ :=
  halfPlaneValue b (w + m * b) / ∏ j ∈ Finset.range m, (1 - expMul b (w + j * b))

/-- The least `m` with `0 < Re (w + m b)` when `0 < Re b` -/
noncomputable def leftSteps (b w : ℂ) : ℕ := (⌊-w.re / b.re⌋ + 1).toNat

/-- **The extension**: the least number of steps to the left -/
noncomputable def extension (b w : ℂ) : ℂ := shiftLeft (leftSteps b w) b w

/-- The principal square root -/
noncomputable def sqrtBranch (τ : ℂ) : ℂ := τ ^ (1 / 2 : ℂ)

end Complex.Faddeev
