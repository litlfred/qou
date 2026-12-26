import QOU.Transcendental.MathlibExt.PlacesDecomposition.IsPositiveTrace

/-!
# Equivariant forms for the general linear groups over the infinite places

Let `𝕜 i`, for `i` in a finite set, be fields equal to `ℝ` or `ℂ`, let `V i` be a finite-dimensional
inner product space over `𝕜 i`, and let `A` be isomorphic to the algebra with involution `∏ End(V
i)`. The sum of the real parts of the traces is a positive trace, and Matsushima's vanishing theorem
holds in the degrees `q` with `4 q < dim V i + 2` at the real places and `4 q < 2 dim V i` at the
complex places.  So the decomposition of equivariant forms with values in an orthogonal
representation of `Aˣ` holds in these degrees without further assumptions.

* `PlacesDecomposition.isPositiveTrace`: the positive trace.
* `PlacesDecomposition.exists_add_eq`: the decomposition.

Archimedean step: T3 `PlacesDecomposition.exists_add_eq`
-/

namespace MathlibExt.PlacesDecomposition

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open SmoothVectors EquivariantDecomposition CasimirDecomposition StarDecomposition LieCohomology
  PositiveTrace
open MeasureTheory
open scoped InnerProductSpace

variable {ι : Type*} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)] {V : ι → Type*}
  [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [FiniteDimensional ℝ A] {H : Type*} [NormedAddCommGroup H]
  [InnerProductSpace ℝ H] [CompleteSpace H] {π : Aˣ →* (H →L[ℝ] H)} {n : ℕ} {β α : Type*}
      [Fintype β]
  [Fintype α] {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)} {y : α → A} {K : LieSubalgebra ℝ A}
  [MeasurableSpace A] [BorelSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

/-- **Forms that are orthogonal to the codifferentials** are, up to limits of differentials of
smoothed forms, forms whose values are fixed by the connected component of the group. -/
theorem exists_add_eq (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i)) (hK : ∀ x, x ∈ K ↔ star x = -x)
    (hn : ∀ i, 4 * (n + 1) < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i))
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v)
    (hC : IsCasimirFamily (traceForm (placesTraceForm (fun i => RCLike.reLm (K := 𝕜 i)) e)) K
      (selfAdjoint.submodule ℝ A) y fun i => (b i : A))
    {ξ : Forms π b (n + 1) fun k => (act k : _ →ₗ[ℝ] selfAdjoint.submodule ℝ A)}
    (hξ : ∀ F ∈ coexact π b (n + 1) act, ⟪ξ, F⟫_ℝ = 0) :
    ∃ F ∈ closure (smoothedExact b n act (HaarUnits.haar μ) hπc),
      ∃ θ : Forms π b (n + 1) fun k => (act k : _ →ₗ[ℝ] selfAdjoint.submodule ℝ A),
        (∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x) ∧ F + θ = ξ :=
  StarDecomposition.exists_add_eq (isPositiveTrace e).1 hK hπ hπc hC
    (fun _ hθ hcas x v => ArchimedeanPlace.lie_eq_zero_of_casimir e hK (fun _ => Iff.rfl)
      (fun x u w => inner_lieHom_left hπ x u w) hC hθ hn hcas x v) hξ

end MathlibExt.PlacesDecomposition
