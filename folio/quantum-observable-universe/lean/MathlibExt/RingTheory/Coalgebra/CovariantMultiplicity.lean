import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Algebra.Module.BigOperators

/-!
# Eigenvalues of a left-covariant operator have high multiplicity

Let `A` be a coalgebra over a commutative ring and `u` a family with `n × n` entries and
`Δ u m k = ∑ l, u m l ⊗ u l k`. A linear map `T : A → A` is left covariant when
`Δ ∘ T = (id ⊗ T) ∘ Δ`. Such a map acts on the second index of `u` only
(`Coalgebra.covariant_apply`). For a square system `T i j` of left-covariant maps, which is an
operator on the free module of forms `ι → A`, one eigenvector in the span of the `u m k` therefore
gives `n` linearly independent ones with the same eigenvalue
(`Coalgebra.covariant_multiplicity`).

## References
- [woronowicz1989] left-covariant differential calculi
- [leitner2026] mechanics-of-the-aether/p1-spectral-sobolev
-/

set_option autoImplicit false

open TensorProduct

namespace Coalgebra

variable {R A κ : Type*} [CommRing R] [AddCommGroup A] [Module R A] [Coalgebra R A] [Fintype κ]

/-- A left-covariant map acts on the second index of a corepresentation. -/
theorem covariant_apply (u : κ → κ → A)
    (hu : ∀ m k, comul (R := R) (u m k) = ∑ l, u m l ⊗ₜ[R] u l k) (T : A →ₗ[R] A)
    (hT : comul (R := R) ∘ₗ T = T.lTensor A ∘ₗ comul) (m k : κ) :
    T (u m k) = ∑ l, counit (R := R) (T (u l k)) • u m l := by
  have h1 : (counit (R := R) (A := A)).lTensor A (comul (R := R) (T (u m k))) =
      T (u m k) ⊗ₜ[R] 1 := lTensor_counit_comul _
  have h2 : comul (R := R) (T (u m k)) = T.lTensor A (comul (R := R) (u m k)) :=
    LinearMap.congr_fun hT _
  rw [h2, hu] at h1
  have h3 := congrArg (TensorProduct.rid R A) h1
  simpa [map_sum] using h3.symm

/-- **One eigenvector in the block of `u` gives a full row of them.** -/
theorem covariant_multiplicity [IsDomain R] {ι : Type*} [Fintype ι] (u : κ → κ → A)
    (hu : ∀ m k, comul (R := R) (u m k) = ∑ l, u m l ⊗ₜ[R] u l k)
    (hli : LinearIndependent R fun p : κ × κ => u p.1 p.2) (T : ι → ι → A →ₗ[R] A)
    (hT : ∀ i j, comul (R := R) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul) (μ : R)
    (x : κ → κ → ι → R) (hx : x ≠ 0)
    (heig : ∀ i, ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) = μ • ∑ m, ∑ k, x m k i • u m k) :
    ∃ w : κ → ι → A, LinearIndependent R w ∧ ∀ m i, ∑ j, T i j (w m j) = μ • w m i := by
  have hli' : ∀ g : κ → κ → R, ∑ m, ∑ k, g m k • u m k = 0 → ∀ m k, g m k = 0 := fun g hg m k =>
    Fintype.linearIndependent_iff.mp hli (fun p => g p.1 p.2)
      (by rw [Fintype.sum_prod_type]; exact hg) (m, k)
  -- the matrix of the operator on the second index
  have act : ∀ (y : κ → ι → R) (m : κ) (i : ι), ∑ j, T i j (∑ k, y k j • u m k) =
      ∑ l, (∑ j, ∑ k, y k j * counit (R := R) (T i j (u l k))) • u m l := fun y m i => by
    simp only [map_sum, map_smul, Finset.sum_smul, mul_smul]
    rw [Finset.sum_comm (s := Finset.univ (α := κ)) (t := Finset.univ (α := ι))]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← Finset.smul_sum, ← covariant_apply u hu (T i j) (hT i j)]
  have coeff : ∀ m l i, ∑ j, ∑ k, x m k j * counit (R := R) (T i j (u l k)) = μ * x m l i := by
    intro m l i
    refine sub_eq_zero.mp (hli' (fun m l => (∑ j, ∑ k, x m k j * counit (R := R) (T i j (u l k)))
      - μ * x m l i) ?_ m l)
    have h1 : ∑ j, T i j (∑ m, ∑ k, x m k j • u m k) =
        ∑ m, ∑ j, T i j (∑ k, x m k j • u m k) := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ => map_sum _ _ _
    have h := h1.symm.trans (heig i)
    simp only [act] at h
    simp only [sub_smul, Finset.sum_sub_distrib, mul_smul, ← Finset.smul_sum]
    rw [h, sub_self]
  obtain ⟨m₀, k₀, i₀, h₀⟩ : ∃ m k i, x m k i ≠ 0 := by
    by_contra h
    push_neg at h
    exact hx (funext fun m => funext fun k => funext fun i => h m k i)
  refine ⟨fun m i => ∑ k, x m₀ k i • u m k, ?_, fun m i => ?_⟩
  · refine Fintype.linearIndependent_iff.mpr fun r hr m => ?_
    have h := congrFun hr i₀
    simp only [Finset.sum_apply, Pi.smul_apply, Finset.smul_sum, smul_smul, Pi.zero_apply] at h
    exact (mul_eq_zero.mp (hli' (fun m k => r m * x m₀ k i₀) h m k₀)).resolve_right h₀
  · rw [act (x m₀) m i, Finset.smul_sum]
    exact Finset.sum_congr rfl fun l _ => by rw [coeff, mul_smul]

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
