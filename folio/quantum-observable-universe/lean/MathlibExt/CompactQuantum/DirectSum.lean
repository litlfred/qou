import MathlibExt.CompactQuantum.Fell
import MathlibExt.CompactQuantum.Coamenable

/-!
# Direct sums of unitary corepresentations

* `UnitaryCorep.directSum`: the direct sum of two unitary corepresentations.
* `HaarAlgebra.exists_corep`: finitely many elements of the algebra of coefficients are combinations
  of the coefficients of one unitary corepresentation.
* `PositiveHaarAlgebra.tame_of_mem_span`: a combination of coefficients of `u` moves almost
  invariant vectors of `u` by almost its counit; `exists_common_defect` does this for finitely many
  at once.
* `HaarAlgebra.counit_star_all`: the counit respects the involution.

With these a statement about a compact matrix quantum group extends to all compact quantum groups:
any finite set of elements lives in the matrix quantum group of one corepresentation.

-- Ref: [kyed2008-l2-betti-coamenable] Section 4; Woronowicz, Compact quantum groups (1998)
-/

set_option autoImplicit false

open Finset TensorProduct Coalgebra

namespace MathlibExt

universe u v w

variable {R : Type*} [CommRing R] [StarRing R] {A : Type u} [Ring A] [StarRing A] [Bialgebra R A]
  [StarModule R A]

/-- The direct sum of two unitary corepresentations. -/
def UnitaryCorep.directSum {ι κ : Type w} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
    (u : UnitaryCorep R A ι) (v : UnitaryCorep R A κ) : UnitaryCorep R A (ι ⊕ κ) where
  mat
    | .inl i, .inl j => u.mat i j
    | .inr i, .inr j => v.mat i j
    | _, _ => 0
  comul_mat i j := by
    rw [Fintype.sum_sum_type]
    rcases i with i | i <;> rcases j with j | j <;> simp [u.comul_mat, v.comul_mat]
  star_mul_mat i j := by
    rw [Fintype.sum_sum_type]
    rcases i with i | i <;> rcases j with j | j <;> simp [u.star_mul_mat, v.star_mul_mat]
  mat_mul_star i j := by
    rw [Fintype.sum_sum_type]
    rcases i with i | i <;> rcases j with j | j <;> simp [u.mat_mul_star, v.mat_mul_star]

/-- The combinations of the coefficients of `u`. -/
def Corep.coeffs {ι : Type w} [Fintype ι] (u : Corep R A ι) : Submodule R A :=
  Submodule.span R {x | ∃ i j, x = u.mat i j}

omit [StarRing R] [StarModule R A] in
theorem UnitaryCorep.coeffs_le_left {ι κ : Type w} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (u : UnitaryCorep R A ι) (v : UnitaryCorep R A κ) :
    u.coeffs ≤ (u.directSum v).coeffs := by
  refine Submodule.span_mono ?_
  rintro _ ⟨i, j, rfl⟩
  exact ⟨.inl i, .inl j, rfl⟩

omit [StarRing R] [StarModule R A] in
theorem UnitaryCorep.coeffs_le_right {ι κ : Type w} [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (u : UnitaryCorep R A ι) (v : UnitaryCorep R A κ) :
    v.coeffs ≤ (u.directSum v).coeffs := by
  refine Submodule.span_mono ?_
  rintro _ ⟨i, j, rfl⟩
  exact ⟨.inr i, .inr j, rfl⟩

namespace HaarAlgebra

variable (G : HaarAlgebra.{u, v, w} R A)
include G

omit [StarModule R A] in
/-- An element is a combination of the coefficients of one unitary corepresentation. -/
theorem exists_corep_single (a : A) : ∃ (ι : Type w) (_ : Fintype ι) (_ : DecidableEq ι)
    (u : UnitaryCorep R A ι), a ∈ u.coeffs := by
  induction G.basis.mem_span a using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨⟨c, i, j⟩, rfl⟩ := h
    exact ⟨G.J c, inferInstance, inferInstance, G.irr c,
      Submodule.subset_span ⟨i, j, G.basis_apply c i j⟩⟩
  | zero => exact ⟨G.J G.triv, inferInstance, inferInstance, G.irr G.triv, Submodule.zero_mem _⟩
  | add a b _ _ ha hb =>
    obtain ⟨ι, _, _, u, hu⟩ := ha
    obtain ⟨κ, _, _, v, hv⟩ := hb
    exact ⟨ι ⊕ κ, inferInstance, inferInstance, u.directSum v,
      Submodule.add_mem _ (u.coeffs_le_left v hu) (u.coeffs_le_right v hv)⟩
  | smul c a _ ha =>
    obtain ⟨ι, _, _, u, hu⟩ := ha
    exact ⟨ι, inferInstance, inferInstance, u, Submodule.smul_mem _ c hu⟩

omit [StarModule R A] in
/-- Finitely many elements are combinations of the coefficients of one unitary corepresentation. -/
theorem exists_corep (T : Finset A) : ∃ (ι : Type w) (_ : Fintype ι) (_ : DecidableEq ι)
    (u : UnitaryCorep R A ι), ∀ a ∈ T, a ∈ u.coeffs := by
  induction T using Finset.cons_induction_on with
  | empty => exact ⟨G.J G.triv, inferInstance, inferInstance, G.irr G.triv, by simp⟩
  | cons a T _ ih =>
    obtain ⟨ι, _, _, u, hu⟩ := ih
    obtain ⟨κ, _, _, v, hv⟩ := G.exists_corep_single a
    refine ⟨ι ⊕ κ, inferInstance, inferInstance, u.directSum v, fun b hb => ?_⟩
    rcases Finset.mem_cons.1 hb with rfl | hb
    · exact u.coeffs_le_right v hv
    · exact u.coeffs_le_left v (hu b hb)

end HaarAlgebra

namespace PositiveHaarAlgebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra K R]
  [RealPart K R] (G : PositiveHaarAlgebra.{u, v, w} K R A)
  {ι : Type w} [Fintype ι] [DecidableEq ι] {u : UnitaryCorep R A ι}

theorem tame_of_mem_span {a : A} (ha : a ∈ u.coeffs) : G.Tame u a := by
  induction ha using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨i, j, rfl⟩ := hx
    exact Tame.mat G u i j
  | zero =>
    have := Tame.algebraMap G u 0
    rwa [map_zero] at this
  | add x y _ _ hx hy => exact hx.add G hy
  | smul c x _ hx =>
    rw [Algebra.smul_def]
    exact (Tame.algebraMap G u c).mul G hx

/-- One bound on the defect of `u` controls finitely many elements at once. -/
theorem exists_common_defect (T : Finset A) (hT : ∀ a ∈ T, G.Tame u a) (η m : K) (hη : 0 < η)
    (hm : 0 < m) : ∃ δ n : K, 0 < δ ∧ 0 < n ∧ ∀ x : A,
      n * (Fintype.card ι * G.nsq x - G.re x (u.character * x)) ≤ δ * G.nsq x →
        ∀ a ∈ T, m * G.nsq (a * x - counit (R := R) a • x) ≤ η * G.nsq x := by
  induction T using Finset.cons_induction_on with
  | empty => exact ⟨1, 1, one_pos, one_pos, by simp⟩
  | cons a T _ ih =>
    obtain ⟨δ, n, hδ, hn, h1⟩ := ih fun b hb => hT b (Finset.mem_cons_of_mem hb)
    obtain ⟨δ', n', hδ', hn', h2⟩ := (hT a (Finset.mem_cons_self a T)).2 η m hη hm
    obtain ⟨e, k, he, hk, h3⟩ := common_bound hδ hδ' hn hn'
    refine ⟨e, k, he, hk, fun x hx b hb => ?_⟩
    have h4 := h3 _ _ (G.nsq_nonneg x) hx
    rcases Finset.mem_cons.1 hb with rfl | hb
    · exact h2 x h4.2
    · exact h1 x h4.1 b hb

include G in
/-- The counit respects the involution. -/
theorem counit_star_all (a : A) : counit (R := R) (star a) = star (counit (R := R) a) := by
  haveI := G.faithful
  refine CompactQuantum.counit_star (X := Set.range G.basis) ?_ ?_ a
  · refine top_unique fun x _ => ?_
    have h : Submodule.span R (Set.range G.basis) ≤
        (StarAlgebra.adjoin R (Set.range G.basis)).toSubalgebra.toSubmodule :=
      Submodule.span_le.2 (StarAlgebra.subset_adjoin R _)
    exact h (G.basis.mem_span x)
  · rintro _ ⟨⟨c, i, j⟩, rfl⟩
    rw [G.basis_apply, counit_star_mat, (G.irr c).counit_mat]
    split_ifs <;> simp

end PositiveHaarAlgebra

end MathlibExt
