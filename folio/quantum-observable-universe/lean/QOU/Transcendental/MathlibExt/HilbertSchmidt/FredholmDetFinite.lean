/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.FredholmMinor
import MathlibExt.DetOneAddMinors

/-!
# In finite dimension the Fredholm series is `det (1 + T)`

For a finite Hilbert basis `b` of `E` and a bounded operator `T`, the Fredholm series
`fredholmDet b T = ∑_S fredholmMinor b T S` equals `LinearMap.det (1 + T)`
(`fredholmDet_eq_det`).

The series is then a finite sum over the subsets `S`. The basis `b` is an orthonormal basis, whose
coordinates are `x ↦ ⟪bᵢ, x⟫`, so each Fredholm minor is the principal minor of `T` in this basis,
and the ring identity `det (1 + f) = ∑_S (minor of f on S)`
(`Module.Basis.det_one_add_eq_sum_minor`) finishes the proof. So the infinite-dimensional series extends the determinant.

Archimedean step: T3 fredholmDet_eq_det

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι] [Fintype ι]

theorem fredholmDet_eq_det (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] E) :
    fredholmDet b T = LinearMap.det (1 + (T : E →ₗ[𝕜] E)) := by
  set e := b.toOrthonormalBasis.toBasis
  have he : ∀ j, e j = b j := fun j => by simp [e, HilbertBasis.coe_toOrthonormalBasis]
  have hr : ∀ x i, e.repr x i = ⟪b i, x⟫_𝕜 := fun x i => by
    simp [e, OrthonormalBasis.coe_toBasis_repr_apply, OrthonormalBasis.repr_apply_apply,
      HilbertBasis.coe_toOrthonormalBasis]
  rw [Module.Basis.det_one_add_eq_sum_minor e, fredholmDet, tsum_fintype]
  refine Finset.sum_congr rfl fun S _ => ?_
  simp only [fredholmMinor, EuclideanSpace.basisFun_toBasis, PiLp.basisFun_eq_pi_basisFun,
    Module.Basis.det_map]
  congr 1
  funext j i
  simp [he, hr]

end MathlibExt
