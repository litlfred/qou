import QOU.Transcendental.Observations.CoulombFormDomain
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# CoulombLaplace: `norm_kernel`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 norm_kernel
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `∫₀^∞ r^k e^{−zr} u(r) dr`. -/
noncomputable def lapl (u : L2) (k : ℕ) (z : ℂ) : ℂ :=
  ∫ r in Ioi (0 : ℝ), (r : ℂ) ^ k * Complex.exp (-(z * r)) * u r

variable {u : L2}

theorem norm_kernel (k : ℕ) (z : ℂ) {r : ℝ} (hr : 0 < r) :
    ‖(r : ℂ) ^ k * Complex.exp (-(z * r))‖ = expPoly z.re (X ^ k) r := by
  rw [norm_mul, norm_pow, Complex.norm_real, Complex.norm_exp, Real.norm_of_nonneg hr.le]
  simp [expPoly, mul_comm]

end QOU.Transcendental.Observations.CoulombLaplace
