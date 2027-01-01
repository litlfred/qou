import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

/-!
# Generic diagonal eigenvalues over an infinite domain

The upper bounds on Lie ranks use one regular diagonal element, whose eigenvalues must avoid
finitely many linear relations. Over a field of characteristic zero the eigenvalues
`1, 2, 3, …` do. Over any infinite field the same choice exists: each relation is a nonzero
polynomial, a finite product of nonzero polynomials is nonzero, and a nonzero polynomial over
an infinite field has a point where it does not vanish (`MvPolynomial.funext`).

* `exists_eval_ne_zero_all`: finitely many polynomials, each with a non-root, have a common
  non-root. `exists_eval_ne_zero_all_of_card` is the same for homogeneous polynomials over a
  domain with at least as many elements as the total degree (finite fields included).
* `exists_injective_sum_zero`: distinct eigenvalues with sum zero (for `𝔰𝔩`), when `2 ≠ 0`.
* `exists_injective_add_ne_zero`: distinct eigenvalues with `dᵢ + dⱼ ≠ 0` for all `i, j` (for
  `𝔰𝔭` and `𝔰𝔬`), when `2 ≠ 0`.

`2 ≠ 0` is needed: in characteristic two `𝔰𝔩₂` has no element with distinct eigenvalues `±t`.

Each existence statement has a `_of_card` form that needs only an explicit lower bound on the
number of elements (`n²` for `𝔰𝔩`, `2n²` for `𝔰𝔭`/`𝔰𝔬`, with `n` the number of eigenvalues),
so it covers finite fields `𝔽_q` with `q` at least that bound.

Tier: proved.
-/

namespace QOU.Atomicity.GenericDiagonal

open MvPolynomial

variable {K : Type*} [CommRing K] [IsDomain K]

open Cardinal

/-- Finitely many homogeneous polynomials, each with a non-root, have a common non-root once
the domain has at least as many elements as their total degree. -/
theorem exists_eval_ne_zero_all_of_card {σ α : Type*} [Fintype α] (p : α → MvPolynomial σ K)
    (n : α → ℕ) (hh : ∀ a, (p a).IsHomogeneous (n a)) (hp : ∀ a, ∃ x, eval x (p a) ≠ 0)
    (hK : ((∑ a, n a : ℕ) : Cardinal) ≤ #K) : ∃ x : σ → K, ∀ a, eval x (p a) ≠ 0 := by
  have hne : ∀ a, p a ≠ 0 := by
    intro a h
    obtain ⟨x, hx⟩ := hp a
    exact hx (by rw [h, map_zero])
  have hP : (∏ a, p a) ≠ 0 := Finset.prod_ne_zero_iff.mpr fun a _ => hne a
  have hhom : (∏ a, p a).IsHomogeneous (∑ a, n a) :=
    IsHomogeneous.prod _ _ _ fun a _ => hh a
  by_contra hcon
  push_neg at hcon
  apply hP
  refine hhom.eq_zero_of_forall_eval_eq_zero_of_le_card (fun x => ?_) hK
  obtain ⟨a, ha⟩ := hcon x
  rw [map_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ a) ha

omit [CommRing K] [IsDomain K] in
theorem nat_le_mk_of_infinite [Infinite K] (N : ℕ) : ((N : ℕ) : Cardinal) ≤ #K :=
  (Cardinal.natCast_lt_aleph0 (n := N)).le.trans (Cardinal.aleph0_le_mk K)

section Infinite

variable [Infinite K]

/-- Finitely many polynomials, each with a non-root, have a common non-root. -/
theorem exists_eval_ne_zero_all {σ α : Type*} [Fintype α] (p : α → MvPolynomial σ K)
    (hp : ∀ a, ∃ x, eval x (p a) ≠ 0) : ∃ x : σ → K, ∀ a, eval x (p a) ≠ 0 := by
  have hne : ∀ a, p a ≠ 0 := by
    intro a h
    obtain ⟨x, hx⟩ := hp a
    exact hx (by rw [h, map_zero])
  have hP : (∏ a, p a) ≠ 0 := Finset.prod_ne_zero_iff.mpr fun a _ => hne a
  by_contra hcon
  push_neg at hcon
  apply hP
  apply MvPolynomial.funext
  intro x
  obtain ⟨a, ha⟩ := hcon x
  rw [map_prod, map_zero]
  exact Finset.prod_eq_zero (Finset.mem_univ a) ha

end Infinite

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Distinct eigenvalues `dᵢ` with `Σ dᵢ = 0`, when `2 ≠ 0` and the domain has at least
`(#ι)²` elements. -/
theorem exists_injective_sum_zero_of_card (h2 : (2 : K) ≠ 0)
    (hK : ((Fintype.card ι ^ 2 : ℕ) : Cardinal) ≤ #K) :
    ∃ d : ι → K, Function.Injective d ∧ ∑ i, d i = 0 := by
  rcases isEmpty_or_nonempty ι with hι | ⟨⟨i₀⟩⟩
  · exact ⟨fun _ => 0, fun i => isEmptyElim i, by simp⟩
  -- coordinates `x_k` for `k ≠ i₀`, and `d_{i₀} = −Σ_{k ≠ i₀} x_k`
  let L : ι → MvPolynomial ι K := fun i =>
    if i = i₀ then -∑ k ∈ Finset.univ.erase i₀, X k else X i
  let Lv : (ι → K) → ι → K := fun x i =>
    if i = i₀ then -∑ k ∈ Finset.univ.erase i₀, x k else x i
  have hL : ∀ x i, eval x (L i) = Lv x i := by
    intro x i; by_cases h : i = i₀ <;> simp [L, Lv, h]
  let p : ι × ι → MvPolynomial ι K := fun ij => if ij.1 = ij.2 then 1 else L ij.1 - L ij.2
  have hsum1 : ∀ j, j ≠ i₀ → ∑ k ∈ Finset.univ.erase i₀, (Pi.single j (1 : K) : ι → K) k = 1 := by
    intro j hj
    rw [Finset.sum_eq_single j (fun k _ hk => by simp [hk])
      (fun h => absurd (Finset.mem_erase.mpr ⟨hj, Finset.mem_univ j⟩) h)]
    simp
  have hp : ∀ ij, ∃ x, eval x (p ij) ≠ 0 := by
    rintro ⟨i, j⟩
    by_cases hij : i = j
    · exact ⟨0, by simp [p, hij]⟩
    simp only [p, hij, if_false, map_sub, hL]
    by_cases hi : i = i₀
    · subst hi
      refine ⟨Pi.single j 1, ?_⟩
      simp only [Lv, if_true, if_neg (Ne.symm hij), hsum1 j (Ne.symm hij), Pi.single_eq_same]
      intro h; apply h2; linear_combination -h
    by_cases hj : j = i₀
    · subst hj
      refine ⟨Pi.single i 1, ?_⟩
      simp only [Lv, if_true, if_neg hi, hsum1 i hi, Pi.single_eq_same]
      intro h; apply h2; linear_combination h
    · refine ⟨Pi.single i 1, ?_⟩
      simp [Lv, hi, hj, Ne.symm hij]
  let n : ι × ι → ℕ := fun ij => if ij.1 = ij.2 then 0 else 1
  have hLh : ∀ i, (L i).IsHomogeneous 1 := by
    intro i
    by_cases h : i = i₀
    · simp only [L, h, if_true]
      exact (IsHomogeneous.sum _ _ _ fun k _ => isHomogeneous_X _ _).neg
    · simp only [L, h, if_false]; exact isHomogeneous_X _ _
  have hh : ∀ ij, (p ij).IsHomogeneous (n ij) := by
    rintro ⟨i, j⟩
    by_cases hij : i = j
    · simp only [p, n, hij, if_true]; exact isHomogeneous_one _ _
    · simp only [p, n, hij, if_false]; exact (hLh i).sub (hLh j)
  have hsum : ∑ ij, n ij ≤ Fintype.card ι ^ 2 := by
    calc ∑ ij, n ij ≤ ∑ _ij : ι × ι, 1 :=
          Finset.sum_le_sum fun ij _ => by simp only [n]; split_ifs <;> omega
      _ = Fintype.card ι ^ 2 := by simp [Fintype.card_prod, sq]
  obtain ⟨x, hx⟩ := exists_eval_ne_zero_all_of_card p n hh hp
    ((Nat.cast_le.mpr hsum).trans hK)
  refine ⟨Lv x, fun i j hij => ?_, ?_⟩
  · by_contra hne
    have := hx (i, j)
    simp only [p, hne, if_false, map_sub, hL, hij, sub_self] at this
    exact this rfl
  · rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i₀)]
    simp only [Lv, if_true]
    rw [Finset.sum_congr rfl fun k hk => if_neg (Finset.ne_of_mem_erase hk)]
    ring

/-- Distinct eigenvalues `dᵢ` with `Σ dᵢ = 0`, over an infinite domain with `2 ≠ 0`. -/
theorem exists_injective_sum_zero [Infinite K] (h2 : (2 : K) ≠ 0) :
    ∃ d : ι → K, Function.Injective d ∧ ∑ i, d i = 0 :=
  exists_injective_sum_zero_of_card h2 (nat_le_mk_of_infinite _)

/-- Distinct eigenvalues with `dᵢ + dⱼ ≠ 0` for all `i, j` (so `(d, −d)` is injective and
`d` vanishes nowhere), when `2 ≠ 0` and the domain has at least `2 (#ι)²` elements. -/
theorem exists_injective_add_ne_zero_of_card (h2 : (2 : K) ≠ 0)
    (hK : ((2 * Fintype.card ι ^ 2 : ℕ) : Cardinal) ≤ #K) :
    ∃ d : ι → K, Function.Injective d ∧ ∀ i j, d i + d j ≠ 0 := by
  let p : ι × ι → MvPolynomial ι K := fun ij =>
    (X ij.1 + X ij.2) * (if ij.1 = ij.2 then 1 else X ij.1 - X ij.2)
  have hp : ∀ ij, ∃ x, eval x (p ij) ≠ 0 := by
    rintro ⟨i, j⟩
    by_cases hij : i = j
    · subst hij
      refine ⟨fun _ => 1, ?_⟩
      simp only [p, if_true, mul_one, map_add, eval_X]
      intro h; apply h2; linear_combination h
    · refine ⟨Pi.single i 1, ?_⟩
      simp [p, hij, Ne.symm hij]
  let n : ι × ι → ℕ := fun ij => if ij.1 = ij.2 then 1 else 2
  have hh : ∀ ij, (p ij).IsHomogeneous (n ij) := by
    rintro ⟨i, j⟩
    have hs : (X i + X j : MvPolynomial ι K).IsHomogeneous 1 :=
      (isHomogeneous_X _ _).add (isHomogeneous_X _ _)
    by_cases hij : i = j
    · simp only [p, n, hij, if_true, mul_one]; exact (isHomogeneous_X _ _).add (isHomogeneous_X _ _)
    · simp only [p, n, hij, if_false]
      exact hs.mul ((isHomogeneous_X _ _).sub (isHomogeneous_X _ _))
  have hsum : ∑ ij, n ij ≤ 2 * Fintype.card ι ^ 2 := by
    calc ∑ ij, n ij ≤ ∑ _ij : ι × ι, 2 :=
          Finset.sum_le_sum fun ij _ => by simp only [n]; split_ifs <;> omega
      _ = 2 * Fintype.card ι ^ 2 := by simp [Fintype.card_prod, sq, mul_comm]
  obtain ⟨x, hx⟩ := exists_eval_ne_zero_all_of_card p n hh hp
    ((Nat.cast_le.mpr hsum).trans hK)
  refine ⟨x, fun i j hij => ?_, fun i j h => ?_⟩
  · by_contra hne
    have := hx (i, j)
    simp only [p, hne, if_false, map_mul, map_add, map_sub, eval_X, hij, sub_self,
      mul_zero] at this
    exact this rfl
  · have := hx (i, j)
    simp only [p, map_mul, map_add, eval_X, h, zero_mul] at this
    exact this rfl

/-- Distinct eigenvalues with `dᵢ + dⱼ ≠ 0` for all `i, j`, over an infinite domain with
`2 ≠ 0`. -/
theorem exists_injective_add_ne_zero [Infinite K] (h2 : (2 : K) ≠ 0) :
    ∃ d : ι → K, Function.Injective d ∧ ∀ i j, d i + d j ≠ 0 :=
  exists_injective_add_ne_zero_of_card h2 (nat_le_mk_of_infinite _)

end QOU.Atomicity.GenericDiagonal
