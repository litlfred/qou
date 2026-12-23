import MathlibExt.LieCohomology.UnitaryFormCount.Invariance
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.IsPlaceRe
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.IsStarBasis

/-!
# Low degree forms killed by the Lie algebra of `∏ U(V i)` are unitary invariant

This is `LieCohomology.mem_invAlt_places` for inner product spaces `V i` over `ℝ` or `ℂ`, with the adjoint as
the involution of `End(V i)`. The bounds are `2 n < dim V i` at the real places and `n ≤ dim V i` at the
complex ones. The bound `4 n < dim V i + 2` of Matsushima's theorem implies `2 n < dim V i` when
`dim V i > 0`.

Archimedean step: T3 `ArchimedeanPlace.mem_invAlt`
-/

set_option autoImplicit false

namespace MathlibExt.ArchimedeanPlace

open LieCohomology

universe u

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type u}
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]
variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

/-- **Low degree forms killed by the Lie algebra are unitary invariant.** -/
theorem mem_invAlt (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) {n : ℕ}
    (hn : ∀ i, if Module.finrank ℝ (𝕜 i) = 1 then 2 * n < Module.finrank (𝕜 i) (V i)
      else n ≤ Module.finrank (𝕜 i) (V i)) {F : Type u} [AddCommGroup F] [Module ℝ F]
    {f : selfAdjoint.submodule ℝ A [⋀^Fin n]→ₗ[ℝ] F} (hf : ∀ d ∈ commDer ℝ A, sumUpdate d f = 0) :
    f ∈ invAlt ℝ (commDer ℝ A) (unitarySubst ℝ A) n F :=
  mem_invAlt_places (fun i => isStarBasis_toBasis (stdOrthonormalBasis (𝕜 i) (V i)))
    (fun i => isPlace_re (𝕜 i)) e
    (fun j hj _ => isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hj.pos.ne'))
    (fun i => by rw [Fintype.card_fin]; exact hn i) (fun i => toComplex (𝕜 i)) Complex.reLm
    Complex.one_re hf

end MathlibExt.ArchimedeanPlace
