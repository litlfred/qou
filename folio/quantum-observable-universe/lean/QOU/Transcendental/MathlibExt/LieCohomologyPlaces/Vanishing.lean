import MathlibExt.LieCohomology.VanishingPlaces
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.Archimedean

/-!
# Matsushima's vanishing theorem over the infinite places

This is `LieCohomology.lie_eq_zero_of_casimir_places` for inner product spaces `V i` over `ℝ` or `ℂ`, with
the adjoint as the involution of `End(V i)`, and with values in a real inner product space `W`, not
necessarily complete. The bounds are `4 n < dim V i + 2` at the real places and `4 n < 2 dim V i` at the
complex ones.

Reference: Y. Matsushima, *On Betti numbers of compact, locally symmetric Riemannian manifolds*,
Osaka Math. J. 14 (1962), 1–20.

Archimedean step: T3 `ArchimedeanPlace.lie_eq_zero_of_casimir`
-/

set_option autoImplicit false

namespace MathlibExt.ArchimedeanPlace

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open LieCohomology
open scoped InnerProductSpace

variable {ι : Type*} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type*}
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W] [LieRingModule A W]
variable [LieModule ℝ A W]

/-- **Matsushima's vanishing theorem**, for `∏ End(V i)` over real and complex places. -/
theorem lie_eq_zero_of_casimir (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    {K : LieSubalgebra ℝ A} {P : Submodule ℝ A} (hK : ∀ x, x ∈ K ↔ star x = -x)
    (hP : ∀ x, x ∈ P ↔ star x = x) (hskew : ∀ (x : A) (u w : W), ⟪⁅x, u⁆, w⟫_ℝ = -⟪u, ⁅x, w⁆⟫_ℝ)
    {α β : Type*} [Fintype α] [Fintype β] {y : α → A} {p : β → A}
    (hyp : IsCasimirFamily (traceForm (placesTraceForm (fun i => RCLike.reLm (K := 𝕜 i)) e)) K P y p)
    {n : ℕ} {θ : P [⋀^Fin n]→ₗ[ℝ] W} (hθ : IsEquivariant K θ)
    (hn : ∀ i, 4 * n < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i))
    (hcas : ∀ v, casimir W (R := ℝ) y p (θ v) = 0) (x : A) (v : Fin n → P) : ⁅x, θ v⁆ = 0 := by
  have hinv : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  refine lie_eq_zero_of_casimir_places (g := innerₗ _)
    (fun i => (starBasis (stdOrthonormalBasis (𝕜 i) (V i))).2) (fun i => isPlace_re (𝕜 i)) e
    (fun i => ?_) hK hP hskew (fun w => real_inner_self_nonneg)
    (fun w hw => inner_self_eq_zero.mp hw) hyp hθ (fun i => ?_) hcas x v
  · by_cases h : (RCLike.I : 𝕜 i) = 0
    · exact Or.inl ((isPlace_re (𝕜 i)).finrank_eq_one fun s => RCLike.conj_eq_iff_im.mpr
        (RCLike.im_eq_zero h s))
    · exact Or.inr ⟨RCLike.I, RCLike.conj_I, RCLike.I_mul_I_of_nonzero h⟩
  · rw [Fintype.card_fin]
    exact hn i

end MathlibExt.ArchimedeanPlace
