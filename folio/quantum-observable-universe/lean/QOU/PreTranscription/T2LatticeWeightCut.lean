import Mathlib.Algebra.Polynomial.Laurent

/-!
# The cut at dimension four, from the error order of the lattice action

Row N63 keeps the local operators of dimension at most four. Row N64 says that the long-wavelength
action holds up to an error of order `(a/L)²`, with `a` the lattice spacing and `L` the wavelength.
This file compares the two over an arbitrary commutative ring `R`.

An operator of dimension `D` enters at wavelength `L` with the factor `ε ^ (D - 4)`, where
`ε = a/L`. Here `ε` is the variable `T` of the Laurent polynomials over `R`, so no size of `ε`
and no order on `R` is used.

* `kinetic_marginal_iff`: the dimensions of the fields are fixed by the quadratic actions.
* `agrees_iff`: for couplings in `R`, agreement up to `ε²` with an action cut at dimension four
  holds exactly when the couplings up to dimension four agree and those of dimension five vanish.
* `term_small_iff`: if a coupling may itself depend on `ε`, this is the exact condition on it.
* `second_length_survives`: a coupling that carries a second length defeats the cut.
* `insertions_small`: products of couplings, as in tree diagrams, keep the order.

Loop corrections are not treated here.
-/

namespace QOU.PreTranscription.LatticeWeightCut

open LaurentPolynomial

variable {R : Type*} [CommRing R]

/-! ## Dimensions of the fields -/

/-- Twice the dimension of a term with two equal fields of doubled dimension `x` and `k`
derivatives, each derivative counting one. -/
def quadWeight (x k : ℕ) : ℕ := 2 * x + 2 * k

/-- In four dimensions a quadratic action is scale free exactly when the field has dimension `1`
for two derivatives and `3/2` for one derivative. Dimensions are doubled. -/
theorem kinetic_marginal_iff (x : ℕ) :
    (quadWeight x 2 = 8 ↔ x = 2) ∧ (quadWeight x 1 = 8 ↔ x = 3) := by
  unfold quadWeight; omega

/-! ## Orders in `ε` -/

/-- `f` has order at least `n` in `ε`: every coefficient below `n` vanishes. -/
def OrderGE (n : ℤ) (f : R[T;T⁻¹]) : Prop := ∀ m < n, f.coeff m = 0

theorem OrderGE.mono {m n : ℤ} {f : R[T;T⁻¹]} (h : OrderGE n f) (hmn : m ≤ n) : OrderGE m f :=
  fun k hk => h k (lt_of_lt_of_le hk hmn)

theorem coeff_mul_T (f : R[T;T⁻¹]) (d m : ℤ) : (f * T d : R[T;T⁻¹]).coeff m = f.coeff (m - d) := by
  exact (AddMonoidAlgebra.coeff_mul_single_eq_coeff_mul (r := (1 : R)) (m - d)
    fun k _ => eq_sub_iff_add_eq.symm).trans (mul_one _)

theorem orderGE_mul_T_iff (f : R[T;T⁻¹]) (d n : ℤ) :
    OrderGE n (f * T d) ↔ OrderGE (n - d) f := by
  constructor
  · intro h m hm
    have := h (m + d) (by omega)
    rwa [coeff_mul_T, add_sub_cancel_right] at this
  · intro h m hm
    rw [coeff_mul_T]
    exact h _ (by omega)

theorem coeff_C (r : R) (m : ℤ) : (C r : R[T;T⁻¹]).coeff m = if m = 0 then r else 0 :=
  C_apply r m

/-- A constant has order at least `n` exactly when `n ≤ 0` or it is zero. -/
theorem orderGE_C_iff (r : R) (n : ℤ) : OrderGE n (C r) ↔ n ≤ 0 ∨ r = 0 := by
  constructor
  · intro h
    by_cases hn : n ≤ 0
    · exact Or.inl hn
    · right
      have := h 0 (by omega)
      simpa [coeff_C] using this
  · rintro (h | h) m hm
    · rw [coeff_C, if_neg (by omega)]
    · simp [h]

theorem OrderGE.mul {m n : ℤ} {f g : R[T;T⁻¹]} (hf : OrderGE m f) (hg : OrderGE n g) :
    OrderGE (m + n) (f * g) := by
  intro k hk
  have key := AddMonoidAlgebra.coeff_mul f g k
  rw [key]
  refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => ?_
  show (if i + j = k then f.coeff i * g.coeff j else 0) = 0
  split_ifs with hij
  · rcases lt_or_ge i m with hi | hi
    · rw [hf i hi, zero_mul]
    · rw [hg j (by omega), mul_zero]
  · rfl

/-! ## The cut -/

/-- The factor with which a coupling `f` of an operator of dimension `D` enters at wavelength
`L`, in units of `ε = a/L`. -/
noncomputable def term (f : R[T;T⁻¹]) (D : ℕ) : R[T;T⁻¹] := f * T ((D : ℤ) - 4)

/-- **Exact condition on one coupling.** An operator of dimension `D` is of order `ε ^ n`
exactly when its coupling has order at least `n + 4 - D`. -/
theorem term_small_iff (f : R[T;T⁻¹]) (D : ℕ) (n : ℤ) :
    OrderGE n (term f D) ↔ OrderGE (n + 4 - D) f := by
  unfold term
  rw [orderGE_mul_T_iff]
  constructor <;> intro h <;> convert h using 1 <;> ring

/-- A coupling in `R` gives a term of order `ε²` exactly when the operator has dimension at
least six or the coupling is zero. -/
theorem const_term_small_iff (c : R) (D : ℕ) :
    OrderGE 2 (term (C c) D) ↔ 6 ≤ D ∨ c = 0 := by
  rw [term_small_iff, orderGE_C_iff]
  constructor <;> rintro (h | h)
  · left; omega
  · exact Or.inr h
  · left; omega
  · exact Or.inr h

/-- **The cut from the error order.** Let `c` give the couplings of a local action, in lattice
units, to operators `ι` of dimension `D`, all in `R`. Let `c'` be an action cut at dimension
four. They agree up to order `ε²`, operator by operator, exactly when the couplings of dimension
at most four agree and those of dimension five vanish. Dimension six and higher is free. -/
theorem agrees_iff {ι : Type*} (D : ι → ℕ) (c c' : ι → R) (hc' : ∀ i, 4 < D i → c' i = 0) :
    (∀ i, OrderGE 2 (term (C (c i)) (D i) - term (C (c' i)) (D i))) ↔
      (∀ i, D i ≤ 4 → c i = c' i) ∧ ∀ i, D i = 5 → c i = 0 := by
  have h1 : ∀ i, OrderGE 2 (term (C (c i)) (D i) - term (C (c' i)) (D i)) ↔
      (6 ≤ D i ∨ c i - c' i = 0) := by
    intro i
    rw [← const_term_small_iff]
    unfold term
    rw [map_sub, sub_mul]
  simp only [h1]
  constructor
  · intro h
    refine ⟨fun i hi => ?_, fun i hi => ?_⟩
    · rcases h i with h | h
      · omega
      · exact sub_eq_zero.mp h
    · rcases h i with h | h
      · omega
      · rw [hc' i (by omega), sub_zero] at h; exact h
  · rintro ⟨h4, h5⟩ i
    rcases Nat.lt_or_ge (D i) 6 with h | h
    · right
      rcases Nat.lt_or_ge 4 (D i) with h' | h'
      · rw [hc' i h', h5 i (by omega), sub_zero]
      · rw [h4 i h', sub_self]
    · exact Or.inl h

/-- The action cut at dimension four is determined: two cut actions that both agree with `c`
up to order `ε²` are equal. -/
theorem cut_unique {ι : Type*} (D : ι → ℕ) (c c₁ c₂ : ι → R)
    (h₁ : ∀ i, 4 < D i → c₁ i = 0) (h₂ : ∀ i, 4 < D i → c₂ i = 0)
    (a₁ : ∀ i, OrderGE 2 (term (C (c i)) (D i) - term (C (c₁ i)) (D i)))
    (a₂ : ∀ i, OrderGE 2 (term (C (c i)) (D i) - term (C (c₂ i)) (D i))) : c₁ = c₂ := by
  funext i
  rcases Nat.lt_or_ge 4 (D i) with h | h
  · rw [h₁ i h, h₂ i h]
  · rw [← ((agrees_iff D c c₁ h₁).mp a₁).1 i h, ((agrees_iff D c c₂ h₂).mp a₂).1 i h]

/-! ## What the premise excludes -/

/-- **A second length defeats the cut.** If a coupling of an operator of dimension `D` may carry
the factor `(L/a) ^ (D - 4)`, the operator enters at order zero, whatever `D` is. So the cut needs
the couplings, in lattice units, not to grow with the wavelength. -/
theorem second_length_survives [Nontrivial R] (D : ℕ) :
    term (T (4 - (D : ℤ)) : R[T;T⁻¹]) D = 1 ∧
      ¬ OrderGE 1 (term (T (4 - (D : ℤ)) : R[T;T⁻¹]) D) := by
  have h : term (T (4 - (D : ℤ)) : R[T;T⁻¹]) D = 1 := by
    unfold term
    rw [← T_add, show (4 - (D : ℤ)) + ((D : ℤ) - 4) = 0 by ring, T_zero]
  refine ⟨h, fun hn => ?_⟩
  rw [h, ← map_one (C : R →+* R[T;T⁻¹]), orderGE_C_iff] at hn
  rcases hn with hn | hn
  · omega
  · exact one_ne_zero hn

/-- **Products of couplings.** If the terms of `L` have order at least zero and those of `S` have
order at least two, the product has order at least twice the length of `S`. This covers tree
diagrams with that many insertions of operators above the cut. -/
theorem insertions_small (L S : List R[T;T⁻¹]) (hL : ∀ f ∈ L, OrderGE 0 f)
    (hS : ∀ f ∈ S, OrderGE 2 f) : OrderGE (2 * (S.length : ℤ)) (L.prod * S.prod) := by
  have h1 : OrderGE 0 L.prod := by
    induction L with
    | nil => rw [List.prod_nil, ← map_one (C : R →+* R[T;T⁻¹]), orderGE_C_iff]; exact Or.inl le_rfl
    | cons f L ih =>
      rw [List.prod_cons]
      simpa using (hL f (by simp)).mul (ih fun g hg => hL g (by simp [hg]))
  have h2 : OrderGE (2 * (S.length : ℤ)) S.prod := by
    induction S with
    | nil => rw [List.prod_nil, ← map_one (C : R →+* R[T;T⁻¹]), orderGE_C_iff]; simp
    | cons f S ih =>
      rw [List.prod_cons]
      refine ((hS f (by simp)).mul (ih fun g hg => hS g (by simp [hg]))).mono ?_
      rw [List.length_cons]; push_cast; omega
  simpa using h1.mul h2

/-- **The cut at dimension four from the error order**, collected: the dimensions of the fields,
the cut for couplings in `R`, the exact condition on a coupling that depends on `ε`, the failure
of the cut with a second length, and the order of products. -/
theorem lattice_weight_cut [Nontrivial R] :
    (∀ x, (quadWeight x 2 = 8 ↔ x = 2) ∧ (quadWeight x 1 = 8 ↔ x = 3)) ∧
    (∀ (ι : Type) (D : ι → ℕ) (c c' : ι → R), (∀ i, 4 < D i → c' i = 0) →
      ((∀ i, OrderGE 2 (term (C (c i)) (D i) - term (C (c' i)) (D i))) ↔
        (∀ i, D i ≤ 4 → c i = c' i) ∧ ∀ i, D i = 5 → c i = 0)) ∧
    (∀ (f : R[T;T⁻¹]) (D : ℕ) (n : ℤ), OrderGE n (term f D) ↔ OrderGE (n + 4 - D) f) ∧
    (∀ D : ℕ, term (T (4 - (D : ℤ)) : R[T;T⁻¹]) D = 1 ∧
      ¬ OrderGE 1 (term (T (4 - (D : ℤ)) : R[T;T⁻¹]) D)) ∧
    ∀ L S : List R[T;T⁻¹], (∀ f ∈ L, OrderGE 0 f) → (∀ f ∈ S, OrderGE 2 f) →
      OrderGE (2 * (S.length : ℤ)) (L.prod * S.prod) :=
  ⟨kinetic_marginal_iff, fun _ D c c' h => agrees_iff D c c' h, term_small_iff,
    second_length_survives, insertions_small⟩

end QOU.PreTranscription.LatticeWeightCut
