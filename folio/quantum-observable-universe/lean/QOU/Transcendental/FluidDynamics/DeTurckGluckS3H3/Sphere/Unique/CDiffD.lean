import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.ContDiffFrame
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.ContDiffOnRay

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `D`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `D`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The derivative along a frame vector is of class `Cᵐ`. -/
lemma CDiff.D {V : S3 → E} {m n : ℕ∞} (h : CDiff n V) (hmn : m + 1 ≤ n) (b : T3) : CDiff m fun y => D V y b := by
  have h1 : ContDiffOn ℝ m (fderiv ℝ fun x => V (ray x)) {0}ᶜ :=
    ContDiffOn.fderiv_of_isOpen h isOpen_compl_singleton (by exact_mod_cast hmn)
  exact (h1.comp (contDiffOn_ray m) fun x _ => (ray x).v_ne_zero).clm_apply ((contDiff_frame m b).comp_contDiffOn (contDiffOn_ray m))

end QOU.FluidDynamics.S3
