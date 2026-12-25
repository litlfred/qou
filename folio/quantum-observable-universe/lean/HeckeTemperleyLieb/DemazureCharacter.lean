import MathlibExt.DemazureOperator
import HeckeTemperleyLieb.Matsumoto
import HeckeTemperleyLieb.PermLength
import HeckeTemperleyLieb.RSSYTSchur
import Mathlib.Combinatorics.Young.SemistandardTableau

/-!
# Demazure characters, and the Schur polynomial at the longest permutation

For `w ∈ S_{n+1}` with a reduced word `s_{i₁} ⋯ s_{i_k}` the Demazure operator is
`π_w = π_{i₁} ⋯ π_{i_k}` on `ℤ[x₀, …, xₙ]`. By Matsumoto's theorem and the braid relations it does
not depend on the word (`demWord_eq_demPerm`). The Demazure character of a partition `λ` is
`D_w(λ) = π_w(x^λ)`.

* `demPerm_longest_mul`: `π_{w₀} f` times the Vandermonde alternant is the alternating sum of
  `x^δ f`, for every `f` (Weyl's character formula).
* `demChar_longest`: `D_{w₀}(λ)` is the sum of `x^T` over the semistandard tableaux `T` of shape
  `λ` with entries in `{0, …, n}`.
-/

set_option autoImplicit false

namespace Demazure

open MvPolynomial Equiv CoxeterMatrix
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.Inversions
open QOU.IwahoriHecke.Matsumoto QOU.IwahoriHecke.BraidWord

variable {n : ℕ}

/-- The product of the Demazure operators along a word. -/
noncomputable def demWord : List (Fin n) → MvPolynomial (Fin (n + 1)) ℤ →
    MvPolynomial (Fin (n + 1)) ℤ
  | [], f => f
  | i :: l, f => dem i.castSucc i.succ (demWord l f)

theorem demWord_append (u v : List (Fin n)) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    demWord (u ++ v) f = demWord u (demWord v f) := by
  induction u with
  | nil => rfl
  | cons i t ih => rw [List.cons_append, demWord, ih, demWord]

theorem castSucc_ne_succ' (i : Fin n) : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne

/-- The two sides of a braid move give the same operator. -/
theorem demWord_altWord (i j : Fin n) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    demWord (altWord i j ((CoxeterMatrix.A n) i j)) f = demWord (altWord j i ((CoxeterMatrix.A n) j i)) f := by
  have key : ∀ {i j : Fin n}, (i : ℕ) + 1 = j → ∀ f : MvPolynomial (Fin (n + 1)) ℤ,
      dem i.castSucc i.succ (dem j.castSucc j.succ (dem i.castSucc i.succ f)) =
        dem j.castSucc j.succ (dem i.castSucc i.succ (dem j.castSucc j.succ f)) := by
    intro i j hij f
    have e : j.castSucc = i.succ := Fin.ext hij.symm
    rw [e]
    have h1 : i.succ ≠ j.succ := fun h => by
      have := congrArg Fin.val h; simp only [Fin.val_succ] at this; omega
    have h2 : i.castSucc ≠ j.succ := fun h => by
      have := congrArg Fin.val h; simp only [Fin.val_succ, Fin.coe_castSucc] at this; omega
    exact dem_braid (castSucc_ne_succ' i) h2 h1 f
  rw [(CoxeterMatrix.A n).symmetric j i]
  by_cases hij : i = j
  · rw [hij]
  by_cases hadj : (j : ℕ) + 1 = i ∨ (i : ℕ) + 1 = j
  · have h3 : (CoxeterMatrix.A n) i j = 3 := by simp [CoxeterMatrix.A, hij, hadj]
    rw [h3]
    simp only [altWord_succ, altWord_zero, demWord]
    rcases hadj with h | h
    · exact (key h f).symm
    · exact key h f
  · have h2 : (CoxeterMatrix.A n) i j = 2 := by simp [CoxeterMatrix.A, hij, hadj]
    rw [h2]
    simp only [altWord_succ, altWord_zero, demWord]
    push_neg at hadj
    have hv : (i : ℕ) ≠ j := fun h => hij (Fin.ext h)
    refine dem_comm (castSucc_ne_succ' i) (castSucc_ne_succ' j) ?_ ?_ ?_ ?_ f <;>
      · intro h
        have := congrArg Fin.val h
        simp only [Fin.val_succ, Fin.coe_castSucc] at this
        omega

theorem demWord_eq_of_braidEquiv {u v : List (Fin n)}
    (h : BraidEquiv (fun a b => (CoxeterMatrix.A n) a b) u v) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    demWord u f = demWord v f := by
  induction h with
  | refl => rfl
  | tail _ hs ih =>
    rw [ih]
    cases hs with
    | move l₁ l₂ i j => rw [demWord_append, demWord_append, demWord_append, demWord_append,
        demWord_altWord]

/-- Reduced words of the same permutation give the same operator. -/
theorem demWord_eq {u v : List (Fin n)} (hu : (permCoxeterSystem n).IsReduced u)
    (hv : (permCoxeterSystem n).IsReduced v)
    (h : (permCoxeterSystem n).wordProd u = (permCoxeterSystem n).wordProd v)
    (f : MvPolynomial (Fin (n + 1)) ℤ) : demWord u f = demWord v f :=
  demWord_eq_of_braidEquiv (matsumoto_An _ hu hv h) f

/-- **The Demazure operator `π_w`.** -/
noncomputable def demPerm (w : Perm (Fin (n + 1))) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    MvPolynomial (Fin (n + 1)) ℤ :=
  demWord ((permCoxeterSystem n).exists_reduced_word' w).choose f

/-- `π_w` is the product of the `π_i` along any reduced word of `w`. -/
theorem demWord_eq_demPerm {u : List (Fin n)} (hu : (permCoxeterSystem n).IsReduced u)
    (f : MvPolynomial (Fin (n + 1)) ℤ) :
    demWord u f = demPerm ((permCoxeterSystem n).wordProd u) f := by
  have h := ((permCoxeterSystem n).exists_reduced_word' ((permCoxeterSystem n).wordProd u)).choose_spec
  exact demWord_eq hu h.1 h.2 f

/-! ## The longest permutation -/

/-- The longest permutation reverses the order. -/
def longest (n : ℕ) : Perm (Fin (n + 1)) := Fin.revPerm

theorem invCount_le_longest (w : Perm (Fin (n + 1))) : invCount w ≤ invCount (longest n) := by
  refine Finset.card_le_card fun p hp => ?_
  simp only [invSet, Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
  exact ⟨hp.1, Fin.rev_lt_rev.2 hp.1⟩

/-- Every `s_i` shortens the longest permutation. -/
theorem length_simple_mul_longest (i : Fin n) :
    (permCoxeterSystem n).length ((permCoxeterSystem n).simple i * longest n) + 1 =
      (permCoxeterSystem n).length (longest n) := by
  have h := invCount_le_longest ((permCoxeterSystem n).simple i * longest n)
  rw [← length_eq_invCount, ← length_eq_invCount] at h
  rcases (permCoxeterSystem n).length_simple_mul (longest n) i with h1 | h1 <;> omega

/-- `π_i π_{w₀} = π_{w₀}`. -/
theorem dem_demPerm_longest (i : Fin n) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    dem i.castSucc i.succ (demPerm (longest n) f) = demPerm (longest n) f := by
  obtain ⟨u, hu, hw⟩ := (permCoxeterSystem n).exists_reduced_word'
    ((permCoxeterSystem n).simple i * longest n)
  have hprod : (permCoxeterSystem n).wordProd (i :: u) = longest n := by
    rw [CoxeterSystem.wordProd_cons, ← hw, CoxeterSystem.simple_mul_simple_cancel_left]
  have hred : (permCoxeterSystem n).IsReduced (i :: u) := by
    have h1 := length_simple_mul_longest i
    rw [CoxeterSystem.IsReduced, hprod, ← h1, hw, show (permCoxeterSystem n).length _ = _ from hu,
      List.length_cons]
  have h := demWord_eq_demPerm hred f
  rw [hprod] at h
  rw [← h, demWord, dem_dem (castSucc_ne_succ' i)]

/-- The values of `π_{w₀}` are symmetric polynomials. -/
theorem act_demPerm_longest (σ : Perm (Fin (n + 1))) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    act σ (demPerm (longest n) f) = demPerm (longest n) f := by
  obtain ⟨u, -, rfl⟩ := (permCoxeterSystem n).exists_reduced_word' σ
  induction u with
  | nil => rw [CoxeterSystem.wordProd_nil, act_one]
  | cons i t ih =>
    rw [CoxeterSystem.wordProd_cons, act_mul, ih, permCox_simple, s_eq_swap]
    have h := swap_dem (castSucc_ne_succ' i) (demPerm (longest n) f)
    rwa [dem_demPerm_longest] at h

/-- The staircase monomial `x₀ⁿ x₁ⁿ⁻¹ ⋯ xₙ⁰`. -/
noncomputable def xdelta (n : ℕ) : MvPolynomial (Fin (n + 1)) ℤ :=
  ∏ k : Fin (n + 1), X k ^ (n - (k : ℕ))

theorem xdelta_eq (i : Fin n) : ∃ m : MvPolynomial (Fin (n + 1)) ℤ,
    xdelta n = X i.castSucc * m ∧ act (swap i.castSucc i.succ) m = m := by
  have hne := castSucc_ne_succ' i
  let e : Fin (n + 1) → ℕ := fun k => if k = i.castSucc then n - (i : ℕ) - 1 else n - (k : ℕ)
  have he : e i.castSucc = e i.succ := by
    simp only [e, if_pos rfl, if_neg hne.symm, Fin.val_succ]; omega
  refine ⟨∏ k, X k ^ e k, ?_, ?_⟩
  · rw [xdelta, ← Finset.mul_prod_erase _ _ (Finset.mem_univ i.castSucc),
      ← Finset.mul_prod_erase _ (fun k => (X k : MvPolynomial (Fin (n + 1)) ℤ) ^ e k)
        (Finset.mem_univ i.castSucc), ← mul_assoc, ← pow_succ']
    congr 1
    · congr 1
      have := i.2
      simp only [e, if_pos rfl, Fin.coe_castSucc]; omega
    · refine Finset.prod_congr rfl fun k hk => ?_
      simp only [e, if_neg (Finset.ne_of_mem_erase hk)]
  · rw [map_prod, ← Equiv.prod_comp (swap i.castSucc i.succ)
      (fun k => (X k : MvPolynomial (Fin (n + 1)) ℤ) ^ e k)]
    refine Finset.prod_congr rfl fun k _ => ?_
    rw [map_pow, act_X]
    congr 1
    rcases eq_or_ne k i.castSucc with rfl | h1
    · rw [swap_apply_left, he]
    · rcases eq_or_ne k i.succ with rfl | h2
      · rw [swap_apply_right, he]
      · rw [swap_apply_of_ne_of_ne h1 h2]

theorem antisymm_demWord (u : List (Fin n)) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    antisymm (xdelta n * demWord u f) = antisymm (xdelta n * f) := by
  induction u with
  | nil => rfl
  | cons i t ih =>
    obtain ⟨m, hm, hs⟩ := xdelta_eq i
    rw [demWord, ← ih, hm]
    exact antisymm_mul_dem (castSucc_ne_succ' i) hs _

/-- **Weyl's character formula for `π_{w₀}`**: `a_δ · π_{w₀} f = Σ_σ sgn σ · σ(x^δ f)`. -/
theorem demPerm_longest_mul (f : MvPolynomial (Fin (n + 1)) ℤ) :
    antisymm (xdelta n) * demPerm (longest n) f = antisymm (xdelta n * f) := by
  rw [← antisymm_mul_of_symm _ fun σ => act_demPerm_longest σ f]
  exact antisymm_demWord _ f

/-! ## The Schur polynomial -/

open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur MajStandardization

/-- The alternating sum of a monomial is an alternant. -/
theorem antisymm_prod_pow (a : Fin (n + 1) → ℕ) :
    antisymm (∏ k, X k ^ a k) = alt (X : Fin (n + 1) → MvPolynomial (Fin (n + 1)) ℤ) a := by
  rw [alt_eq_sum, antisymm]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_prod, zsmul_eq_mul]
  simp only [map_pow, act_X]

theorem alt_stair_ne_zero :
    alt (X : Fin (n + 1) → MvPolynomial (Fin (n + 1)) ℤ) (stair (n + 1)) ≠ 0 :=
  alt_stair_ne_zero_of_injective X_injective

/-- The monomial `x^λ` of the shape `μ`: the exponent of `x_i` is the length of row `i`. -/
noncomputable def xpow (n : ℕ) (μ : YoungDiagram) : MvPolynomial (Fin (n + 1)) ℤ :=
  ∏ k : Fin (n + 1), X k ^ μ.rowLen k

/-- **The Demazure character** `D_w(λ) = π_w(x^λ)`. -/
noncomputable def demChar (w : Perm (Fin (n + 1))) (μ : YoungDiagram) :
    MvPolynomial (Fin (n + 1)) ℤ :=
  demPerm w (xpow n μ)

/-- `D_{w₀}(λ)` is the sum over the reverse semistandard tableaux. -/
theorem demChar_longest_eq_bsum (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1) :
    demChar (longest n) μ = bsum μ (n + 1) X := by
  have h := demPerm_longest_mul (xpow n μ)
  rw [xpow, xdelta, ← Finset.prod_mul_distrib] at h
  simp only [← pow_add] at h
  rw [antisymm_prod_pow, antisymm_prod_pow] at h
  have e1 : (fun k : Fin (n + 1) => n - (k : ℕ)) ∘ Fin.revPerm = stair (n + 1) := by
    funext j; simp only [Function.comp, Fin.revPerm_apply, Fin.val_rev, stair]; omega
  have e2 : (fun k : Fin (n + 1) => n - (k : ℕ) + μ.rowLen k) ∘ Fin.revPerm =
      fun j => seq (n + 1) μ j + stair (n + 1) j := by
    funext j
    simp only [Function.comp, Fin.revPerm_apply, Fin.val_rev, stair, seq]
    rw [show n + 1 - ((j : ℕ) + 1) = n + 1 - 1 - j by omega, add_comm]
    congr 1; have := j.2; omega
  have h1 := alt_perm (X : Fin (n + 1) → MvPolynomial (Fin (n + 1)) ℤ) Fin.revPerm fun k : Fin (n + 1) => n - (k : ℕ)
  have h2 := alt_perm (X : Fin (n + 1) → MvPolynomial (Fin (n + 1)) ℤ) Fin.revPerm fun k : Fin (n + 1) => n - (k : ℕ) + μ.rowLen k
  rw [e1] at h1
  rw [e2, alt_add_stair _ _ (seq_monotone _ _), ← h, ← mul_assoc, ← h1] at h2
  rw [bsum_eq_schur _ _ hμ]
  exact (mul_left_cancel₀ alt_stair_ne_zero h2).symm

/-- The semistandard tableaux of shape `μ` with entries below `N` are finitely many. -/
theorem finite_tableaux (μ : YoungDiagram) (N : ℕ) :
    {T : SemistandardYoungTableau μ | ∀ i j, (i, j) ∈ μ → T i j < N}.Finite := by
  let f : {T : SemistandardYoungTableau μ | ∀ i j, (i, j) ∈ μ → T i j < N} → Cell μ → Fin N :=
    fun T c => ⟨T.1 c.1.1 c.1.2, T.2 _ _ c.2⟩
  refine Set.finite_coe_iff.1 (Finite.of_injective f fun T T' h => ?_)
  apply Subtype.ext
  ext i j
  by_cases hc : (i, j) ∈ μ
  · exact congrArg Fin.val (congrFun h ⟨(i, j), hc⟩)
  · rw [T.1.zeros hc, T'.1.zeros hc]

/-- The semistandard tableaux of shape `μ` with entries below `N`. -/
noncomputable def tableaux (μ : YoungDiagram) (N : ℕ) : Finset (SemistandardYoungTableau μ) :=
  (finite_tableaux μ N).toFinset

theorem mem_tableaux {μ : YoungDiagram} {N : ℕ} {T : SemistandardYoungTableau μ} :
    T ∈ tableaux μ N ↔ ∀ i j, (i, j) ∈ μ → T i j < N := by
  simp [tableaux]

/-- The semistandard tableau with the entries `N − 1 − T(c)`. -/
def ofBT {μ : YoungDiagram} {N : ℕ} (T : Cell μ → Fin N) (hT : IsBT T) :
    SemistandardYoungTableau μ where
  entry i j := if h : (i, j) ∈ μ then N - 1 - T ⟨(i, j), h⟩ else 0
  row_weak' {i j1 j2} hj h := by
    have h1 : (i, j1) ∈ μ := μ.up_left_mem le_rfl hj.le h
    rw [dif_pos h, dif_pos h1]
    have h2 : (T ⟨(i, j2), h⟩ : ℕ) ≤ T ⟨(i, j1), h1⟩ := hT.1 ⟨(i, j1), h1⟩ ⟨(i, j2), h⟩ rfl hj
    omega
  col_strict' {i1 i2 j} hi h := by
    have h1 : (i1, j) ∈ μ := μ.up_left_mem hi.le le_rfl h
    rw [dif_pos h, dif_pos h1]
    have h2 : (T ⟨(i2, j), h⟩ : ℕ) < T ⟨(i1, j), h1⟩ := hT.2 ⟨(i1, j), h1⟩ ⟨(i2, j), h⟩ rfl hi
    have h3 := (T ⟨(i1, j), h1⟩).2
    omega
  zeros' h := dif_neg h

theorem ofBT_apply {μ : YoungDiagram} {N : ℕ} (T : Cell μ → Fin N) (hT : IsBT T) {i j : ℕ}
    (h : (i, j) ∈ μ) : ofBT T hT i j = N - 1 - T ⟨(i, j), h⟩ := dif_pos h

/-- Subtracting every entry from `N − 1` turns semistandard tableaux into reverse semistandard
ones. -/
theorem bsum_eq_sum_tableaux {R : Type*} [CommRing R] (μ : YoungDiagram) (N : ℕ) (x : ℕ → R) :
    bsum μ N (fun k => x (N - 1 - k)) =
      ∑ T ∈ tableaux μ N, ∏ c ∈ μ.cells, x (T c.1 c.2) := by
  symm
  refine Finset.sum_bij' (fun T hT c => ⟨N - 1 - T c.1.1 c.1.2, ?_⟩) (fun T hT => ofBT T ?_)
    (fun T hT => ?_) (fun T hT => ?_) (fun T hT => ?_) (fun T hT => ?_) (fun T hT => ?_)
  · have := mem_tableaux.1 hT _ _ c.2; omega
  · simpa using hT
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨fun c c' h1 h2 => ?_, fun c c' h1 h2 => ?_⟩
    · have h3 := T.row_weak h2 (i := c.1.1) (h1 ▸ c'.2)
      rw [h1] at h3
      show N - 1 - T c'.1.1 c'.1.2 ≤ N - 1 - T c.1.1 c.1.2
      rw [h1]; omega
    · have h3 := T.col_strict h2 (j := c.1.2) (h1 ▸ c'.2)
      have h4 : T c'.1.1 c'.1.2 < N := mem_tableaux.1 hT _ _ c'.2
      show N - 1 - T c'.1.1 c'.1.2 < N - 1 - T c.1.1 c.1.2
      rw [h1] at h3 ⊢; omega
  · rw [mem_tableaux]
    intro i j h
    rw [ofBT_apply T _ h]
    have := (T ⟨(i, j), h⟩).2; omega
  · ext i j
    by_cases h : (i, j) ∈ μ
    · rw [ofBT_apply _ _ h]
      have := mem_tableaux.1 hT _ _ h
      show N - 1 - (N - 1 - T i j) = T i j
      omega
    · rw [T.zeros h, (ofBT _ _).zeros h]
  · funext c
    apply Fin.ext
    show N - 1 - ofBT T _ c.1.1 c.1.2 = T c
    rw [ofBT_apply T _ c.2]
    have := (T c).2
    show N - 1 - (N - 1 - (T c : ℕ)) = T c
    omega
  · rw [← Finset.prod_coe_sort μ.cells]
    refine Finset.prod_congr rfl fun c _ => ?_
    have : T c.1.1 c.1.2 < N := mem_tableaux.1 hT _ _ c.2
    congr 1
    show T c.1.1 c.1.2 = N - 1 - (N - 1 - T c.1.1 c.1.2)
    omega

/-- **`D_{w₀}(λ) = s_λ` as a sum over tableaux.** At any elements `x₀, …, xₙ` of a commutative
ring, the Demazure character of the longest permutation is the sum of `∏_c x_{T(c)}` over the
semistandard tableaux `T` of shape `λ` with entries in `{0, …, n}`. -/
theorem demChar_longest {R : Type*} [CommRing R] (μ : YoungDiagram) (hμ : μ.colLen 0 ≤ n + 1)
    (x : ℕ → R) : aeval (fun i : Fin (n + 1) => x i) (demChar (longest n) μ) =
      ∑ T ∈ tableaux μ (n + 1), ∏ c ∈ μ.cells, x (T c.1 c.2) := by
  rw [← bsum_eq_sum_tableaux]
  have h : act Fin.revPerm (demChar (longest n) μ) = demChar (longest n) μ :=
    act_demPerm_longest _ _
  rw [← h, demChar_longest_eq_bsum μ hμ, act, aeval_rename]
  simp only [bsum, map_sum, map_prod, aeval_X]
  refine Finset.sum_congr rfl fun T _ => Finset.prod_congr rfl fun c _ => ?_
  simp only [Function.comp, Fin.revPerm_apply, Fin.val_rev]
  congr 1; omega

end Demazure
