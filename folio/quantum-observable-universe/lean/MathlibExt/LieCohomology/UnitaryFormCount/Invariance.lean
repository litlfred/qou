import MathlibExt.LieCohomology.UnitaryFormCount.HasCount
import MathlibExt.LieCohomology.UnitaryInvariance

/-!
# Low degree forms killed by the Lie algebra of `∏ U(V i)` are unitary invariant

Let `𝕜 i`, for `i` in a finite set, be fields equal to `ℝ` or `ℂ`, and `V i` a finite-dimensional
inner product space over `𝕜 i`. Let `A ≃ ∏ End(V i)` be an algebra with involution. An alternating
form of degree `m ≤ n` on the self-adjoint elements of `A` that is killed by `y ↦ x y - y x` for all
`x* = -x` is fixed by `y ↦ u y u*` for every unitary `u`, provided that

* `2 n < dim V i` if `𝕜 i` is real,
* `n ≤ dim V i` if `𝕜 i` is complex.

The coefficients are any real vector space (`compLinearMap_unitary_eq`). At a real place the
orthogonal group has two components, so this is more than integration of the Lie algebra action. The
bound `4 n < dim V i + 2` of Matsushima's theorem implies `2 n < dim V i` when `dim V i > 0`.
-/

set_option autoImplicit false

namespace LieCohomology

open scoped InnerProductSpace

universe u

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type u}
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

omit [Fintype ι] in
/-- **One place.** -/
theorem derDetermines_unitary (i : ι) {n : ℕ}
    (hn : if Module.finrank ℝ (𝕜 i) = 1 then 2 * n < Module.finrank (𝕜 i) (V i)
      else n ≤ Module.finrank (𝕜 i) (V i)) :
    DerDetermines ℂ (commDer ℝ (Module.End (𝕜 i) (V i))) (unitarySubst ℝ (Module.End (𝕜 i) (V i)))
      n := by
  rcases RCLike.I_eq_zero_or_im_I_eq_one (K := 𝕜 i) with h | hI
  · rw [if_pos (finrank_eq_one_of_I_eq_zero h)] at hn
    obtain ⟨c, hc⟩ := exists_isOrthonormalBasis_reInnerForm (V i) h
    exact derDetermines_herm_symmetric ℂ hc (isUnit_iff_ne_zero.mpr two_ne_zero)
      (endRestrictScalars (V i) h) (reInnerForm_star (V i) h)
      (fun j hj _ => isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hj.pos.ne'))
      (hn.trans_eq (Fintype.card_fin _).symm)
  · rw [if_neg (finrank_ne_one_of_im_I_eq_one hI)] at hn
    exact (derDetermines_herm_quadratic (V := V i) (isQuadratic_I fun h => by simp [h] at hI)
      (Module.finBasis (𝕜 i) (V i)) (hn.trans_eq (Fintype.card_fin _).symm)).of_algHom
        (toComplexAlgHom hI)

variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

/-- **Low degree forms killed by the Lie algebra are unitary invariant.** -/
theorem derDetermines_unitary_pi (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) {n : ℕ}
    (hn : ∀ i, if Module.finrank ℝ (𝕜 i) = 1 then 2 * n < Module.finrank (𝕜 i) (V i)
      else n ≤ Module.finrank (𝕜 i) (V i)) :
    DerDetermines ℝ (commDer ℝ A) (unitarySubst ℝ A) n := by
  let _ : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have : StarModule ℝ (∀ i, Module.End (𝕜 i) (V i)) :=
    Pi.instStarModuleForall (f := fun i => Module.End (𝕜 i) (V i)) (R := ℝ)
  exact ((DerDetermines.herm_pi fun i => derDetermines_unitary i (hn i)).herm_congr e).descend
    Complex.reLm Complex.one_re

/-- The same, for one form with values in a real vector space. -/
theorem compLinearMap_unitary_eq (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) {n : ℕ}
    (hn : ∀ i, if Module.finrank ℝ (𝕜 i) = 1 then 2 * n < Module.finrank (𝕜 i) (V i)
      else n ≤ Module.finrank (𝕜 i) (V i)) {F : Type u} [AddCommGroup F] [Module ℝ F]
    {f : selfAdjoint.submodule ℝ A [⋀^Fin n]→ₗ[ℝ] F} (hf : ∀ d ∈ commDer ℝ A, sumUpdate d f = 0) :
    f ∈ invAlt ℝ (commDer ℝ A) (unitarySubst ℝ A) n F :=
  ⟨hf, derDetermines_unitary_pi e hn n le_rfl F f hf⟩

end LieCohomology
