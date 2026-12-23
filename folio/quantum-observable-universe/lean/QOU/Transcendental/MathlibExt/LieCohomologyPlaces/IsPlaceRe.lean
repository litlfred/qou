import Mathlib.Analysis.RCLike.Basic
import MathlibExt.LieCohomology.UnitaryFormCount.HasCount

/-!
# The archimedean local fields as places over `ℝ`

The fields `ℝ` and `ℂ`, presented as `RCLike` fields, with their conjugation and real part are places over
`ℝ` in the sense of `LieCohomology.IsPlace`.

* `ArchimedeanPlace.toComplex`: the embedding in `ℂ`.

Archimedean step: T3 `ArchimedeanPlace.isPlace_re`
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

/-- **The fields `ℝ` and `ℂ` are places over `ℝ`.** -/
theorem isPlace_re (𝕜 : Type*) [RCLike 𝕜] : IsPlace (RCLike.reLm (K := 𝕜)) where
  map_one := RCLike.one_re
  two_mul_re s := (RCLike.add_conj s).symm
  isUnit_two := isUnit_iff_ne_zero.mpr two_ne_zero
  trivial_or_skew := by
    rcases RCLike.I_eq_zero_or_im_I_eq_one (K := 𝕜) with h | h
    · refine Or.inl fun s => RCLike.conj_eq_iff_im.mpr ?_
      rw [← RCLike.im_eq_zero h s]
    · exact Or.inr ⟨Units.mk0 RCLike.I fun h0 => by simp [h0] at h, RCLike.conj_I⟩

end MathlibExt.ArchimedeanPlace
