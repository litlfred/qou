import Mathlib.Analysis.InnerProductSpace.Adjoint
import MathlibExt.LieCohomology.UnitaryFormCount.HasCount

/-!
# The infinite places

The fields `ℝ` and `ℂ`, presented as `RCLike` fields, with their conjugation and real part are places over
`ℝ` in the sense of `LieCohomology.IsPlace`. In an orthonormal basis of a finite-dimensional inner product
space the adjoint is the conjugate transpose, so the results of `MathlibExt.LieCohomology.UnitaryFormCount`
and `MathlibExt.LieCohomology.VanishingPlaces` apply to the adjoint.

* `ArchimedeanPlace.toComplex`: the embedding in `ℂ`.
* `ArchimedeanPlace.isPlace_re`: the structure of a place.
* `ArchimedeanPlace.starBasis`: an orthonormal basis, as a star basis.
-/

set_option autoImplicit false

namespace MathlibExt.ArchimedeanPlace

open LieCohomology

/-- The embedding of `ℝ` or `ℂ` in `ℂ`. -/
noncomputable def toComplex (𝕜 : Type*) [RCLike 𝕜] : 𝕜 →ₐ[ℝ] ℂ :=
  AlgHom.ofLinearMap
    { toFun := fun z => ⟨RCLike.re z, RCLike.im z⟩
      map_add' := fun z w => Complex.ext (map_add _ z w) (map_add _ z w)
      map_smul' := fun r z => Complex.ext ((RCLike.smul_re r z).trans (by simp))
        ((RCLike.smul_im r z).trans (by simp)) }
    (Complex.ext RCLike.one_re RCLike.one_im)
    fun z w => Complex.ext (RCLike.mul_re z w) (RCLike.mul_im z w)

/-- The fields `ℝ` and `ℂ` are places over `ℝ`. -/
instance isPlace_re (𝕜 : Type*) [RCLike 𝕜] : IsPlace (RCLike.reLm (K := 𝕜)) where
  map_one := RCLike.one_re
  two_mul_re s := (RCLike.add_conj s).symm
  isUnit_two := isUnit_iff_ne_zero.mpr two_ne_zero
  trivial_or_skew := by
    rcases RCLike.I_eq_zero_or_im_I_eq_one (K := 𝕜) with h | h
    · refine Or.inl fun s => RCLike.conj_eq_iff_im.mpr ?_
      rw [← RCLike.im_eq_zero h s]
    · exact Or.inr ⟨Units.mk0 RCLike.I fun h0 => by simp [h0] at h, RCLike.conj_I⟩

/-- An orthonormal basis, as a star basis for the adjoint. -/
noncomputable def starBasis {𝕜 V κ : Type*} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    [FiniteDimensional 𝕜 V] [Fintype κ] (b : OrthonormalBasis κ 𝕜 V) :
    {c : Module.Basis κ 𝕜 V // IsStarBasis c} :=
  ⟨b.toBasis, fun X k l => by
    rw [b.coe_toBasis, b.coe_toBasis_repr_apply, b.coe_toBasis_repr_apply, b.repr_apply_apply,
      b.repr_apply_apply, LinearMap.star_eq_adjoint, LinearMap.adjoint_inner_right]
    exact (inner_conj_symm _ _).symm⟩

end MathlibExt.ArchimedeanPlace
