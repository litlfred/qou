import QOU.Transcendental.MathlibExt.HarmonicInvariance.TranslateEqOfConnectedComponent

/-!
# Forms that are invariant under the identity component

Let `A` be isomorphic to the algebra with involution `∏ End(V i)`, for finite-dimensional inner
product spaces `V i` over `ℝ` or `ℂ`, and suppose that the cone of the elements `g g*` is connected.
A form of degree `n` on the cone that is invariant under the connected component of `Aˣ` is
invariant under `Aˣ`, if `2 n < dim V i` at the real places and `n ≤ dim V i` at the complex places.
At a real place the group `Aˣ` is not connected, and the bound excludes the forms of the type of the
Pfaffian, that change their sign.

* `HermitianSquares.formsρ_eq_of_translate`: invariance in terms of the components.
* `HermitianSquares.translate_eq_of_connectedComponent`: the components are constant.
* `HermitianSquares.mem_invariants_of_connectedComponent`: the invariance.

Archimedean step: T3 `HermitianSquares.mem_invariants_of_connectedComponent`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms SmoothVectors LieCohomology
open scoped Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [FiniteDimensional ℝ A] {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)]
  {V : ι → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

omit [FiniteDimensional ℝ A] in
/-- **Invariance under the identity component implies invariance under the group.** -/
theorem mem_invariants_of_connectedComponent (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    (hn : ∀ i, if Module.finrank ℝ (𝕜 i) = 1 then 2 * n < Module.finrank (𝕜 i) (V i)
      else n ≤ Module.finrank (𝕜 i) (V i)) (hc : IsPreconnected (cone A : Set (Herm A)))
    {τ : smoothForms F (cone A) n} (h : ∀ g ∈ connectedComponent (1 : Aˣ), ∀ (k : Aˣ) v,
      translate τ.1 v (g * k) = translate τ.1 v k) :
    τ ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants := fun a =>
  formsρ_eq_of_translate fun g v => by
    rw [← Units.val_mul, translate_eq_of_connectedComponent e hn hc h,
      translate_eq_of_connectedComponent e hn hc h]

end MathlibExt.HermitianSquares
