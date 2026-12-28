import QOU.Transcendental.MathlibExt.Covariant.SymmetricMultiplicity

/-!
# Eigenvalues of a left-covariant operator: every item in one theorem

Items 1 and 2 hold over every commutative ring and over every domain. The last part is over the real
numbers, where a symmetric operator on a space of finite dimension has an eigenvector.

Archimedean step: T2 covariant_multiplicity_every_item
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace MathlibExt.Covariant

universe u₁ u₂ u₃ u₄ u₅

/-- **`prop:p1-spectral-sobolev`, every item.** Let `Δ u_{mk} = ∑ l, u_{ml} ⊗ u_{lk}` and let the components
`T_{ij}` be left covariant. (1) `T_{ij}(u_{mk}) = ∑ l, ε(T_{ij}(u_{lk})) u_{ml}`, so `T` maps the span of the
forms `u_{mk} ω_i` to itself. (2) Over a domain and for linearly independent `u_{mk}`, one nonzero eigenform
in that span gives `n` linearly independent eigenforms with the same eigenvalue.

The paragraph on the `q`-Laplacian: over `ℝ` let `S` be the operator with these components, symmetric for an
inner product, and let there be such an array of every size `d + 1`, with linearly independent entries. Then
`S` has an eigenvalue of multiplicity at least `d + 1` for every `d`. No injective linear map `U` satisfies
`U S = M U` for a linear operator `M` whose eigenspaces have real dimension at most `N`. A complex operator
with multiplicities at most two is the case `N = 4`. -/
theorem covariant_multiplicity_every_item :
    (∀ (R : Type u₁) (A : Type u₂) (κ : Type u₃) (ι : Type u₄) [CommRing R] [AddCommGroup A] [Module R A]
      [Coalgebra R A] [Fintype κ] [Fintype ι] (u : κ → κ → A),
      (∀ m k, comul (R := R) (u m k) = ∑ l, u m l ⊗ₜ[R] u l k) → ∀ T : ι → ι → A →ₗ[R] A,
      (∀ i j, comul (R := R) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul) →
      (∀ i j m k, T i j (u m k) = ∑ l, counit (R := R) (T i j (u l k)) • u m l) ∧
      (∀ x : κ → κ → ι → R, ∃ y : κ → κ → ι → R, ∀ i,
        ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = ∑ m, ∑ k, y m k i • u m k) ∧
      ∀ [IsDomain R], (LinearIndependent R fun p : κ × κ => u p.1 p.2) →
        ∀ (μ : R) (x : κ → κ → ι → R), x ≠ 0 →
          (∀ i, ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = μ • ∑ m, ∑ k, x m k i • u m k) →
          ∃ w : κ → ι → A, LinearIndependent R w ∧ ∀ m i, ∑ j, T i j (w m j) = μ • w m i) ∧
    ∀ (A : Type u₂) (ι : Type u₄) [AddCommGroup A] [Module ℝ A] [Coalgebra ℝ A] [Fintype ι] [Nonempty ι]
      (T : ι → ι → A →ₗ[ℝ] A), (∀ i j, comul (R := ℝ) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul) →
      ∀ S : (ι → A) →ₗ[ℝ] (ι → A), (∀ f i, S f i = ∑ j, T i j (f j)) →
      ∀ ip : InnerProductSpace.Core ℝ (ι → A), (∀ f g, ip.inner (S f) g = ip.inner f (S g)) →
      ∀ u : ∀ d : ℕ, Fin (d + 1) → Fin (d + 1) → A,
      (∀ d m k, comul (R := ℝ) (u d m k) = ∑ l, u d m l ⊗ₜ[ℝ] u d l k) →
      (∀ d, LinearIndependent ℝ fun p : Fin (d + 1) × Fin (d + 1) => u d p.1 p.2) →
      (∀ d : ℕ, ∃ (μ : ℝ) (w : Fin (d + 1) → ι → A), LinearIndependent ℝ w ∧ ∀ m, S (w m) = μ • w m) ∧
      ∀ (H : Type u₅) [AddCommGroup H] [Module ℝ H] (M : H →ₗ[ℝ] H) (N : ℕ),
        (∀ (μ : ℝ) (w : Fin (N + 1) → H), (∀ m, M (w m) = μ • w m) → ¬ LinearIndependent ℝ w) →
        ¬ ∃ U : (ι → A) →ₗ[ℝ] H, Function.Injective U ∧ ∀ f, U (S f) = M (U f) := by
  refine ⟨fun R A κ ι _ _ _ _ _ _ u hu T hT => covariant_every_item u hu T hT, ?_⟩
  intro A ι _ _ _ _ _ T hT S hS ip hsym u hu hli
  have h1 := fun d => symmetric_covariant T hT S hS ip hsym (u d) (hu d) (hli d)
  refine ⟨h1, fun H _ _ M N hM ⟨U, hU, hc⟩ => ?_⟩
  obtain ⟨μ, w, hw, he⟩ := h1 N
  exact hM μ (fun m => U (w m)) (fun m => by rw [← hc, he, map_smul])
    (hw.map' U (LinearMap.ker_eq_bot.2 hU))

end MathlibExt.Covariant
