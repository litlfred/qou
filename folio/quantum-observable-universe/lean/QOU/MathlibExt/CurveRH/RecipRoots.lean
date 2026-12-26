import QOU.MathlibExt.CurveZeta.Main

/-!
# Families of reciprocal roots over a commutative ring

A family `α` of elements of a commutative ring `E` is a family of reciprocal roots of a polynomial
`P` when `P = ∏ (1 - α_i X)`; reversing the coefficients, `X ^ n P(1 / X) = ∏ (X - α_i)`.

* `reverse_prod_one_sub`: the two forms agree over any commutative ring in which `∏ α_i ≠ 0`.
* `exists_equiv_of_prod_X_sub_C_eq`: over a domain two families with the same product
  `∏ (X - α_i)` are reindexings of one another. A domain is needed: over `ℤ / 8`,
  `(X - 1) (X - 7) = (X - 3) (X - 5)`.
* `forall_zero_iff_forall_recipRoot`: for a multiplicative map `N` from a domain to a commutative
  ring and invertible `α_i`, every zero `z` of `P` has `N z * q = 1` exactly when every `N α_i = q`.

The function-field statements that use them are in `CurveRH.Statement` and `CurveRH.LocalZeta`.
-/

set_option autoImplicit false

open Polynomial

namespace RiemannRoch

section ring

variable {E : Type*} [CommRing E]

theorem one_sub_C_mul_X_eq (a : E) : (1 - C a * X : E[X]) = C (-a) * X + C 1 := by
  rw [C_neg, C_1]; ring

theorem reverse_one_sub_C_mul_X {a : E} (ha : a ≠ 0) : (1 - C a * X : E[X]).reverse = X - C a := by
  have hd : (1 - C a * X : E[X]).natDegree = 1 := by
    rw [one_sub_C_mul_X_eq]; exact natDegree_linear (neg_ne_zero.2 ha)
  ext n
  rw [reverse, hd, coeff_reflect]
  rcases n with _ | _ | n
  · rw [revAt_le (by omega)]; simp [coeff_one, coeff_X]
  · rw [revAt_le (by omega)]; simp [coeff_one, coeff_X, coeff_C]
  · rw [revAt_eq_self_of_lt (by omega)]
    simp [coeff_one, coeff_X]

theorem leadingCoeff_one_sub_C_mul_X {a : E} (ha : a ≠ 0) :
    (1 - C a * X : E[X]).leadingCoeff = -a := by
  rw [one_sub_C_mul_X_eq]; exact leadingCoeff_linear (neg_ne_zero.2 ha)

/-- Reversing `∏ (1 - α_i X)` gives `∏ (X - α_i)` as soon as `∏ α_i ≠ 0`. -/
theorem reverse_prod_one_sub {ι : Type*} (s : Finset ι) (α : ι → E) (h : ∏ i ∈ s, α i ≠ 0) :
    (∏ i ∈ s, (1 - C (α i) * X)).reverse = ∏ i ∈ s, (X - C (α i)) := by
  suffices H : (∏ i ∈ s, (1 - C (α i) * X)).reverse = ∏ i ∈ s, (X - C (α i)) ∧
      (∏ i ∈ s, (1 - C (α i) * X)).leadingCoeff = ∏ i ∈ s, -α i from H.1
  induction s using Finset.cons_induction with
  | empty =>
    simp only [Finset.prod_empty, leadingCoeff_one, and_true]
    rw [← C_1, reverse_C]
  | cons a s ha ih =>
    rw [Finset.prod_cons] at h
    obtain ⟨h1, h2⟩ := ih (right_ne_zero_of_mul h)
    have hl := leadingCoeff_one_sub_C_mul_X (left_ne_zero_of_mul h)
    have hne : (1 - C (α a) * X).leadingCoeff *
        (∏ i ∈ s, (1 - C (α i) * X)).leadingCoeff ≠ 0 := by
      rw [hl, h2, Finset.prod_neg, neg_mul, mul_left_comm, neg_ne_zero]
      rcases neg_one_pow_eq_or E s.card with e | e <;> simpa [e] using h
    rw [Finset.prod_cons, Finset.prod_cons, Finset.prod_cons, reverse_mul hne,
      leadingCoeff_mul' hne, h1, h2, hl, reverse_one_sub_C_mul_X (left_ne_zero_of_mul h)]
    exact ⟨rfl, rfl⟩

theorem reverse_map_int [CharZero E] (P : ℤ[X]) :
    (P.map (Int.castRingHom E)).reverse = P.reverse.map (Int.castRingHom E) := by
  rw [reverse, reverse, natDegree_map_eq_of_injective (RingHom.injective_int _), reflect_map]

end ring

section domain

variable {E : Type*} [CommRing E] [IsDomain E]

/-- Over a domain, families with the same `∏ (X - α_i)` are reindexings of one another. -/
theorem exists_equiv_of_prod_X_sub_C_eq [DecidableEq E] {ι κ : Type*} [Fintype ι] [Fintype κ]
    {α : ι → E} {β : κ → E} (h : ∏ i, (X - C (α i)) = ∏ j, (X - C (β j))) :
    ∃ ε : ι ≃ κ, ∀ i, α i = β (ε i) := by
  have hcard : Fintype.card ι = Fintype.card κ := by
    have := congrArg natDegree h
    rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _,
      natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _] at this
    simpa using this
  obtain ⟨e⟩ : Nonempty (ι ≃ κ) := Fintype.card_eq.1 hcard
  have hms : Finset.univ.val.map α = Finset.univ.val.map (β ∘ e) := by
    have h1 : ∏ i, (X - C (α i)) = ∏ i, (X - C ((β ∘ e) i)) := by
      rw [h]; exact (e.prod_comp fun i => X - C (β i)).symm
    have h2 := congrArg roots h1
    have h3 : ∀ γ : ι → E, (∏ i, (X - C (γ i))).roots = Finset.univ.val.map γ := fun γ => by
      rw [← roots_multiset_prod_X_sub_C (Finset.univ.val.map γ), Multiset.map_map]; rfl
    rwa [h3, h3] at h2
  obtain ⟨τ, hτ⟩ := exists_perm_of_map_eq hms
  exact ⟨τ.trans e, fun i => congrFun hτ i⟩

/-- A zero of `∏ (1 - α_i X)` is an inverse of some `α_i`, and conversely. -/
theorem eval_eq_zero_iff_of_recipRoots {ι : Type*} [Fintype ι] {α : ι → E} {P : E[X]}
    (hα : P = ∏ i, (1 - C (α i) * X)) (z : E) : eval z P = 0 ↔ ∃ i, α i * z = 1 := by
  have h1 : eval z P = ∏ i, (1 - α i * z) := by rw [hα, eval_prod]; simp
  rw [h1, Finset.prod_eq_zero_iff]
  simp only [Finset.mem_univ, true_and, sub_eq_zero]
  exact exists_congr fun i => eq_comm

/-- For a multiplicative `N` and invertible reciprocal roots, `N z * q = 1` at every zero `z`
exactly when `N α_i = q` for every `i`. -/
theorem forall_zero_iff_forall_recipRoot {R : Type*} [CommRing R] (N : E →* R) (q : R)
    {ι : Type*} [Fintype ι] {α : ι → E} (h0 : ∀ i, IsUnit (α i)) {P : E[X]}
    (hα : P = ∏ i, (1 - C (α i) * X)) :
    (∀ z, eval z P = 0 → N z * q = 1) ↔ ∀ i, N (α i) = q := by
  constructor
  · intro h i
    obtain ⟨z, hz⟩ := (h0 i).exists_right_inv
    have h1 := h z ((eval_eq_zero_iff_of_recipRoots hα z).2 ⟨i, hz⟩)
    have h2 : N (α i) * N z = 1 := by rw [← map_mul, hz, map_one]
    calc N (α i) = N (α i) * (N z * q) := by rw [h1, mul_one]
      _ = q := by rw [← mul_assoc, h2, one_mul]
  · intro h z hz
    obtain ⟨i, hi⟩ := (eval_eq_zero_iff_of_recipRoots hα z).1 hz
    have := congrArg N hi
    rwa [map_mul, map_one, h i, mul_comm] at this

end domain

end RiemannRoch
