import QOU.MathlibExt.CurveRH.Statement

/-!
# Every ordering of the reciprocal roots

`exists_recipRoots` produces one family `α` of reciprocal roots of `L`. Here the same facts are
proved for every family `α` with `∏ (X - α_i) = X ^ (2 g) L(1 / X)`, whatever its index type:
the point counts, the pairing `α ↦ q / α`, and `|α_i|² = q` under the Riemann hypothesis.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section poly

variable {E : Type*} [Field E]

theorem reverse_one_sub_C_mul_X {a : E} (ha : a ≠ 0) : (1 - C a * X : E[X]).reverse = X - C a := by
  have h1 : (1 - C a * X : E[X]) = C (-a) * X + C 1 := by rw [C_neg, C_1]; ring
  have hd : (1 - C a * X : E[X]).natDegree = 1 := by
    rw [h1]; exact natDegree_linear (neg_ne_zero.2 ha)
  ext n
  rw [reverse, hd, coeff_reflect]
  rcases n with _ | _ | n
  · rw [revAt_le (by omega)]; simp [coeff_one, coeff_X]
  · rw [revAt_le (by omega)]; simp [coeff_one, coeff_X, coeff_C]
  · rw [revAt_eq_self_of_lt (by omega)]
    simp [coeff_one, coeff_X]

theorem reverse_prod_one_sub {ι : Type*} (s : Finset ι) (α : ι → E) (h : ∀ i, α i ≠ 0) :
    (∏ i ∈ s, (1 - C (α i) * X)).reverse = ∏ i ∈ s, (X - C (α i)) := by
  induction s using Finset.cons_induction with
  | empty => rw [Finset.prod_empty, Finset.prod_empty, ← C_1, reverse_C]
  | cons a s ha ih =>
    rw [Finset.prod_cons, Finset.prod_cons, reverse_mul_of_domain, ih,
      reverse_one_sub_C_mul_X (h a)]

theorem reverse_map_int [CharZero E] (P : ℤ[X]) :
    (P.map (Int.castRingHom E)).reverse = P.reverse.map (Int.castRingHom E) := by
  rw [reverse, reverse, natDegree_map_eq_of_injective (RingHom.injective_int _), reflect_map]

end poly

variable {k : Type*} [Field k] [Finite k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- Every family of complex numbers with `∏ (X - α_i) = X ^ (2 g) L(1 / X)` is a reindexing of the
one in `exists_recipRoots`. -/
theorem recipRoots_family {ι : Type*} [Fintype ι] {α : ι → ℂ}
    (hα : ∏ i, (X - C (α i)) = (lPoly k F).reverse.map (Int.castRingHom ℂ)) :
    (lPoly k F).map (Int.castRingHom ℂ) = ∏ i, (1 - C (α i) * X) ∧
    (∀ r, 0 < r → (placeCount k F r : ℂ) =
      (if constDeg k F ∣ r then (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ r) else 0) -
        ∑ i, α i ^ r) ∧
    ∃ σ : Equiv.Perm ι, ∀ i, α i * α (σ i) = Nat.card k := by
  obtain ⟨β, hβ, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hβ' : ∏ i, (X - C (β i)) = ∏ i, (X - C (α i)) := by
    rw [hα, ← reverse_map_int, hβ, reverse_prod_one_sub _ _ (ne_zero_of_pairing hσ)]
  have hcard : Fintype.card ι = Fintype.card (Fin (2 * genus k F)) := by
    have := congrArg natDegree hβ'
    rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _,
      natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _] at this
    simpa using this.symm
  obtain ⟨e⟩ : Nonempty (ι ≃ Fin (2 * genus k F)) := Fintype.card_eq.1 hcard
  have hms : Finset.univ.val.map (β ∘ e) = Finset.univ.val.map α := by
    have h1 : ∏ i, (X - C ((β ∘ e) i)) = ∏ i, (X - C (α i)) := by
      rw [← hβ']; exact e.prod_comp fun i => X - C (β i)
    have h2 := congrArg roots h1
    have h3 : ∀ γ : ι → ℂ, (∏ i, (X - C (γ i))).roots = Finset.univ.val.map γ := fun γ => by
      rw [← roots_multiset_prod_X_sub_C (Finset.univ.val.map γ), Multiset.map_map]; rfl
    rwa [h3, h3] at h2
  obtain ⟨τ, hτ⟩ := exists_perm_of_map_eq hms
  have hε : ∀ i, α i = β ((τ.symm.trans e) i) := fun i => by
    have := congrFun hτ (τ.symm i)
    simp only [Function.comp_apply, Equiv.apply_symm_apply] at this
    rw [← this]; rfl
  generalize τ.symm.trans e = ε at hε
  obtain rfl : α = fun i => β (ε i) := funext hε
  refine ⟨?_, fun r hr => ?_, (ε.trans σ).trans ε.symm, fun i => ?_⟩
  · rw [hβ]; exact (ε.prod_comp fun i => 1 - C (β i) * X).symm
  · rw [hN r hr]; congr 1; exact (ε.sum_comp fun i => β i ^ r).symm
  · simp only [Equiv.trans_apply, Equiv.apply_symm_apply]; exact hσ _

/-- A family as in `recipRoots_family` exists on every index type with `2 g` elements. -/
theorem exists_recipRoots_family {ι : Type*} [Fintype ι] (hι : Fintype.card ι = 2 * genus k F) :
    ∃ α : ι → ℂ, ∏ i, (X - C (α i)) = (lPoly k F).reverse.map (Int.castRingHom ℂ) := by
  obtain ⟨β, hβ, -, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  obtain ⟨e⟩ : Nonempty (ι ≃ Fin (2 * genus k F)) := Fintype.card_eq.1 (by simpa using hι)
  refine ⟨fun i => β (e i), ?_⟩
  rw [← reverse_map_int, hβ, reverse_prod_one_sub _ _ (ne_zero_of_pairing hσ)]
  exact e.prod_comp fun i => X - C (β i)

/-- **`|α_i|² = q`** for every such family, under the Riemann hypothesis. -/
theorem normSq_recipRoots_family {ι : Type*} [Fintype ι] {α : ι → ℂ}
    (hα : ∏ i, (X - C (α i)) = (lPoly k F).reverse.map (Int.castRingHom ℂ))
    (h : CurveRH k F) (i : ι) : Complex.normSq (α i) = Nat.card k := by
  obtain ⟨h1, -, σ, hσ⟩ := recipRoots_family hα
  exact (curveRH_iff_normSq (ne_zero_of_pairing hσ) h1).1 h i

end RiemannRoch
