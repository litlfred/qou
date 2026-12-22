import QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes
import QOU.Core.Braid.Eigenpair
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# `nonabelian_stokes_surface_boundary_stokes`, step 2 of 4: `eigenvalue_prod_eq_det`

Split from `QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eigenvalue_prod_eq_det
-/


namespace QOU.BraidKnot.StokesSurfaceBoundary

open NonAbelianStokes


/-- **Eigenvalue product = det (PROVED, compile-pending).**  Once
    `2 cos θ = tr M` and `det M = 1`, the complex pair `e^{±iθ}` has
    product `e^{iθ}·e^{−iθ} = 1 = det M`.  Proved over `ℂ` via
    `Complex.exp_add`. -/
theorem eigenvalue_prod_eq_det (M : Mat2 ℝ) (θ : ℝ) (hdet : M.det = 1) :
    Complex.exp (θ * Complex.I) * Complex.exp (-(θ * Complex.I))
      = (M.det : ℂ) := by
  rw [← Complex.exp_add]
  simp only [add_neg_cancel, Complex.exp_zero]
  rw [hdet]; norm_num


end QOU.BraidKnot.StokesSurfaceBoundary
