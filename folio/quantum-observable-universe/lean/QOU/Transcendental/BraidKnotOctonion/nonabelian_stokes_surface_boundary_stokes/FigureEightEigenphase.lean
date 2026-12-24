import QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes.EigenvalueSumEqTrace
import QOU.Core.Braid.Eigenpair
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# `nonabelian_stokes_surface_boundary_stokes`, step 4 of 4: `figureEight_eigenphase`

Split from `QOU.Transcendental.BraidKnotOctonion.nonabelian_stokes_surface_boundary_stokes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 figureEight_eigenphase
-/


namespace QOU.BraidKnot.StokesSurfaceBoundary

open NonAbelianStokes


/-- **Full eigenphase certificate (PROVED, compile-pending).**  For the
    figure-eight operator `M = M_{4₁}` on `V_(2,1)` with `|tr M| ≤ 2`,
    there is a real q-Reeb phase `θ` whose unit-circle pair `e^{±iθ}` is
    the eigenvalue pair of `M`: product = `det M = 1`, sum = `tr M`.
    This is the rigorous form of the manuscript proof sketch
    (figure-eight-reeb-rotation.md:1-36): det = 1, real trace ⇒
    eigenvalues `e^{±iθ}`. -/
theorem figureEight_eigenphase (σ₁ σ₂ : HoefsmitGen ℝ)
    (htr : |(figureEightOp σ₁ σ₂).trace| ≤ 2) :
    ∃ θ : ℝ,
      Complex.exp (θ * Complex.I) * Complex.exp (-(θ * Complex.I)) = 1 ∧
      Complex.exp (θ * Complex.I) + Complex.exp (-(θ * Complex.I))
        = ((figureEightOp σ₁ σ₂).trace : ℂ) := by
  have hdet : (figureEightOp σ₁ σ₂).det = 1 := figureEightOp_det_one σ₁ σ₂
  obtain ⟨θ, hθ⟩ := eigenphase_exists (figureEightOp σ₁ σ₂) hdet htr
  refine ⟨θ, ?_, eigenvalue_sum_eq_trace _ θ hθ⟩
  have := eigenvalue_prod_eq_det (figureEightOp σ₁ σ₂) θ hdet
  rw [this, hdet]; norm_num


end QOU.BraidKnot.StokesSurfaceBoundary
