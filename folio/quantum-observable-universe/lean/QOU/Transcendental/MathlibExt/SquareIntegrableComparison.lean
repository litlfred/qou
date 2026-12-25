import QOU.Transcendental.MathlibExt.SquareIntegrableComparison.ExistsMapSandwichLe

/-!
# Closed square-integrable forms are cohomologous to invariant forms

Let `A` be isomorphic to the algebra with involution `∏ End(V i)`, for finite-dimensional inner
product spaces `V i` over `ℝ` or `ℂ`, and let `U` be the cone of the elements `g g*`.  Let `Γ` be a
group with a homomorphism to `Aˣ` for which there is a cutoff function on `U`, let `Λ` be a subgroup
of `Aˣ` that contains the image of `Γ`, and let `ν` be an invariant finite measure on `Aˣ/Λ`.  Let
`η` be a closed form on `U` of degree `n + 1`, invariant under `Λ` and square-integrable modulo `Λ`,
where `4 (n + 1) < dim V i + 2` at the real places and `4 (n + 1) < 2 dim V i` at the complex
places.  Then `η` is the sum of a form that is invariant under `Aˣ` and the differential of a
`Γ`-invariant form.

* `SquareIntegrableForms.averagedCones`: straight simplices with vertices in orbits of a compact
  set.
* `SquareIntegrableForms.exists_invariant_add_d`: the theorem.

Archimedean step: T3 `SquareIntegrableForms.exists_invariant_add_d`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares
open scoped Topology ContDiff ENNReal NNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] [MeasurableSpace A] [BorelSpace A]
  {Γ : Type} [Group Γ]

variable {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [CompleteSpace E] {n : ℕ} {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)]
  {V : ι → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

/-- **A closed square-integrable form is the sum of an invariant form and the differential of a
`Γ`-invariant form.** -/
theorem exists_invariant_add_d [ν.IsOpenPosMeasure] (hν : ν ≠ 0)
    (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    (hn : ∀ i, 4 * (n + 1) < if Module.finrank ℝ (𝕜 i) = 1 then Module.finrank (𝕜 i) (V i) + 2
      else 2 * Module.finrank (𝕜 i) (V i)) (hA : Convex ℝ (cone A : Set (Herm A)))
    (f : Γ →* Aˣ) (hf : ∀ γ, f γ ∈ Λ) (c : Cutoff ((action A).comap f))
    {η : smoothForms E (cone A) (n + 1)} (hη : d η = 0) (h : IsSquareIntegrable Λ ν η) :
    ∃ τ ∈ ((action A).formsρ (1 : Aˣ →* (E →L[ℝ] E)) (n + 1)).invariants,
      ∃ ζ ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) n).invariants, η = τ + d ζ := by
  have hinv {k : ℕ} {φ : smoothForms E (cone A) k}
      (hφ : ∀ c ∈ Λ, ∀ (g : Aˣ) v, translate φ.1 v (c * g) = translate φ.1 v g) :
      φ ∈ (((action A).comap f).formsρ (1 : Γ →* (E →L[ℝ] E)) k).invariants := fun γ => by
    have h₁ := (action A).formsρ_comap (1 : Aˣ →* (E →L[ℝ] E)) f γ φ
    refine h₁.trans (formsρ_eq_of_translate fun g v => ?_)
    exact hφ _ (inv_mem (hf γ)) g v
  obtain ⟨τ, hτΛ, hτ, φ, hφ, hlim⟩ := exists_harmonic hν e hn hη h
  have hτi := mem_invariants_of_connectedComponent e (fun i => ?_) hA.isPreconnected hτ
  · obtain ⟨m, K, hm, hK, hKU, hm₁⟩ := exists_isCompact_measure_eq_one (A := A)
    obtain ⟨ζ, hζ, h₁⟩ := (averagedCones f hA hK hKU hm₁).exists_primitive_of_tendsto_lintegral
      (ν := m) (fun γ => exists_map_sandwich_le (f γ)) c n (η - τ) (by
        rw [map_sub, hη, d_eq_zero_of_invariant hτi, sub_zero])
      (Submodule.sub_mem _ (hinv h.invariant) (hinv hτΛ)) φ (fun i => hinv (hφ i))
      (fun C hC hCU => hlim m C hC hCU)
    exact ⟨τ, hτi, ζ, hζ, by rw [← h₁, add_sub_cancel]⟩
  · have h₁ := hn i
    split_ifs at h₁ ⊢ <;> omega

end MathlibExt.SquareIntegrableForms
