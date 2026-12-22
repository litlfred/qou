import QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes.EigenvalueProdEqDet
import QOU.Core.Braid.Eigenpair
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# `nonabelian_stokes_surface_boundary_stokes`, step 3 of 4: `eigenvalue_sum_eq_trace`

Split from `QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eigenvalue_sum_eq_trace
-/


namespace QOU.BraidKnot.StokesSurfaceBoundary

open NonAbelianStokes


/-- **Eigenvalue sum = trace (PROVED, compile-pending).**  Once
    `2 cos θ = tr M`, the complex pair `e^{±iθ}` has sum
    `e^{iθ} + e^{−iθ} = 2 cos θ = tr M`.  Proved over `ℂ` from
    `Complex.exp_mul_I` (Euler) and `Complex.cos`/`Complex.sin`
    parity. -/
theorem eigenvalue_sum_eq_trace (M : Mat2 ℝ) (θ : ℝ)
    (hθ : 2 * Real.cos θ = M.trace) :
    Complex.exp (θ * Complex.I) + Complex.exp (-(θ * Complex.I))
      = (M.trace : ℂ) := by
  -- Euler: `exp(±θ·I) = cos θ ± i sin θ`, so the sum is `2 cos θ`.
  -- `Complex.exp_mul_I : exp (z * I) = cos z + sin z * I`.
  have e₁ : Complex.exp ((θ : ℂ) * Complex.I)
      = Complex.cos (θ : ℂ) + Complex.sin (θ : ℂ) * Complex.I :=
    Complex.exp_mul_I (θ : ℂ)
  have e₂ : Complex.exp (-((θ : ℂ) * Complex.I))
      = Complex.cos (θ : ℂ) - Complex.sin (θ : ℂ) * Complex.I := by
    have : (-((θ : ℂ) * Complex.I)) = ((-θ : ℝ) : ℂ) * Complex.I := by
      push_cast; ring
    rw [this, Complex.exp_mul_I]
    push_cast
    rw [Complex.cos_neg, Complex.sin_neg]
    ring
  rw [e₁, e₂]
  -- (cos + i sin) + (cos − i sin) = 2 cos θ = ↑(M.trace)
  have : Complex.cos (θ : ℂ) + Complex.sin (θ : ℂ) * Complex.I
        + (Complex.cos (θ : ℂ) - Complex.sin (θ : ℂ) * Complex.I)
      = 2 * Complex.cos (θ : ℂ) := by ring
  rw [this, ← Complex.ofReal_cos]
  rw [show (2 : ℂ) * ((Real.cos θ : ℝ) : ℂ) = (((2 * Real.cos θ : ℝ)) : ℂ) by
        push_cast; ring]
  rw [hθ]


end QOU.BraidKnot.StokesSurfaceBoundary
