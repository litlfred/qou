import Mathlib.Analysis.InnerProductSpace.Adjoint
import MathlibExt.LieCohomology.UnitaryFormCount.HasCount

/-!
# Orthonormal bases are star bases

In an orthonormal basis of a finite-dimensional inner product space the adjoint is the conjugate transpose.

Archimedean step: T3 `ArchimedeanPlace.isStarBasis_toBasis`
-/

set_option autoImplicit false

namespace MathlibExt.ArchimedeanPlace

open LieCohomology

/-- **An orthonormal basis is a star basis.** -/
theorem isStarBasis_toBasis {𝕜 V κ : Type*} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    [FiniteDimensional 𝕜 V] [Fintype κ] (b : OrthonormalBasis κ 𝕜 V) : IsStarBasis b.toBasis :=
  fun X k l => by
    rw [b.coe_toBasis, b.coe_toBasis_repr_apply, b.coe_toBasis_repr_apply, b.repr_apply_apply,
      b.repr_apply_apply, LinearMap.star_eq_adjoint, LinearMap.adjoint_inner_right]
    exact (inner_conj_symm _ _).symm

end MathlibExt.ArchimedeanPlace
