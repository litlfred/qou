import QOU.Transcendental.MathlibExt.UnitaryFormCount.NormOne

/-!
# Unitary invariant forms on a product of places

Let `𝕜 i`, for `i` in a finite set, be fields equal to `ℝ` or `ℂ`, and `V i` a finite-dimensional
inner product space over `𝕜 i`. The algebra `A = ∏ End(V i)` is an algebra with involution over `ℝ`.
Its self-adjoint elements are the tangent space at `1` of the product of the cones of positive
definite operators, on which `∏ GL(V i)` acts. Let `r₁` and `r₂` be the numbers of real and complex
`𝕜 i`, and let `N` be at most every `dim V i`.

* `finrank_invAlt_places`: the alternating `n`-forms on this space with values in a real vector
  space `F`, invariant under the product of the unitary groups and its Lie algebra, form a space of
  dimension `c n · dim F` for `n ≤ N`, where `c n` is the coefficient of `Xⁿ` in
  `(∏_j (1 + X^{4j+1}))^{r₁} (∏_j (1 + X^{2j+1}))^{r₂}`.
* `finrank_basicAlt_places`: the same for the forms that vanish on the real scalars, with one factor
  `1 + X` removed.

Archimedean step: T3 finrank_invAlt_places (through `hasCount_unitary_pi`).

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type*) [∀ i, RCLike (𝕜 i)] (V : ι → Type u)
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]
variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
variable (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))

variable {𝕜 V} in
include e in
/-- **The dimension of the space of unitary invariant forms.** -/
theorem finrank_invAlt_places {N : ℕ} (hN : ∀ i, N ≤ Module.finrank (𝕜 i) (V i)) {n : ℕ}
    (hn : n ≤ N) (F : Type u) [AddCommGroup F] [Module ℝ F] [Module.Finite ℝ F] :
    Module.Finite ℝ (invAlt ℝ (commDer ℝ A) (unitarySubst ℝ A) n F) ∧
      Module.finrank ℝ (invAlt ℝ (commDer ℝ A) (unitarySubst ℝ A) n F) =
        PowerSeries.coeff n (placesSeries (realCount 𝕜) (complexCount 𝕜) N) *
          Module.finrank ℝ F :=
  ((hasCount_unitary_pi e hN).finrank_invAlt hn F).2

end LieCohomology
