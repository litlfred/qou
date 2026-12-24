/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField
import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Analysis.Calculus.Deriv.Prod

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `IsEmbedding.quot_mul`

Archimedean step: T3 `IsEmbedding.quot_mul`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section relations

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X] {ι : Type*}
  {F : X → X → ι → ℂ} (h : IsEmbedding F)

theorem IsEmbedding.quot_mul {p : X} {l : ι} (hl : F p p l ≠ 0) (i j : ι) : h.quot i l * h.quot l j = h.quot i j :=
  MeroFun.ofMap_mul.trans (MeroFun.ofMap_eq.2 fun q => (h.eventually_coord_ne hl q).mono fun _ hx => div_mul_div_cancel₀ hx)

end relations

end RiemannSurfaceField
