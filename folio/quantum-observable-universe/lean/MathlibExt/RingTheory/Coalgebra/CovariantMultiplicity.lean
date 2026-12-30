import MathlibContrib.LinearAlgebra.RingTheory.Coalgebra.CovariantMultiplicity

/-!
# `MathlibExt.RingTheory.Coalgebra.CovariantMultiplicity` (import shim)

This module moved to `MathlibContrib.LinearAlgebra.RingTheory.Coalgebra.CovariantMultiplicity` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import MathlibExt.RingTheory.Coalgebra.CovariantMultiplicity` lines keep working.
-/

set_option autoImplicit false
open TensorProduct
namespace Coalgebra
variable {R A κ : Type*} [CommRing R] [AddCommGroup A] [Module R A] [Coalgebra R A] [Fintype κ]
/-- **`prop:p1-spectral-sobolev`, every item.** Let `Δ u_{mk} = ∑ l, u_{ml} ⊗ u_{lk}` and let the
components `T_{ij}` be left covariant. (1) `T_{ij}(u_{mk}) = ∑ l, ε(T_{ij}(u_{lk})) u_{ml}`, so `T` maps
the span of the forms `u_{mk} ω_i` to itself. (2) Over a domain and for linearly independent `u_{mk}`,
one nonzero eigenform in that span gives `n` linearly independent eigenforms with the same
eigenvalue. -/
theorem covariant_every_item {ι : Type*} [Fintype ι] (u : κ → κ → A)
    (hu : ∀ m k, comul (R := R) (u m k) = ∑ l, u m l ⊗ₜ[R] u l k) (T : ι → ι → A →ₗ[R] A)
    (hT : ∀ i j, comul (R := R) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul) :
    (∀ i j m k, T i j (u m k) = ∑ l, counit (R := R) (T i j (u l k)) • u m l) ∧
    (∀ x : κ → κ → ι → R, ∃ y : κ → κ → ι → R, ∀ i,
      ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = ∑ m, ∑ k, y m k i • u m k) ∧
    ∀ [IsDomain R], (LinearIndependent R fun p : κ × κ => u p.1 p.2) →
      ∀ (μ : R) (x : κ → κ → ι → R), x ≠ 0 →
        (∀ i, ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = μ • ∑ m, ∑ k, x m k i • u m k) →
        ∃ w : κ → ι → A, LinearIndependent R w ∧ ∀ m i, ∑ j, T i j (w m j) = μ • w m i := by
  have h1 : ∀ i j m k, T i j (u m k) = ∑ l, counit (R := R) (T i j (u l k)) • u m l :=
    fun i j m k => covariant_apply u hu (T i j) (hT i j) m k
  refine ⟨h1, fun x => ⟨fun m l i => ∑ j, ∑ k, x m k j * counit (R := R) (T i j (u l k)), fun i => ?_⟩,
    fun hli μ x hx heig => covariant_multiplicity u hu hli T hT μ x hx heig⟩
  simp only [map_sum, map_smul, Finset.sum_smul, mul_smul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [Finset.sum_comm (s := Finset.univ (α := κ)) (t := Finset.univ (α := ι))]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← Finset.smul_sum, ← h1]

end Coalgebra

