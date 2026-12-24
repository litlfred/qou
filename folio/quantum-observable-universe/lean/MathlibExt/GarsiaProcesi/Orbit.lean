import MathlibExt.GarsiaProcesi.Tanisaki
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Words with given content

`Words n ρ` is the set of words of length `n` in which the letter `i` occurs `ρ i` times. It is the
orbit of the symmetric group used by De Concini and Procesi: the Garsia–Procesi ring is the
associated graded ring of its coordinate ring.

* `card_words`: there are as many words as monomials of Garsia and Procesi;
* `exists_lower`: on the words, a generator `e_r(S)` of the Tanisaki ideal agrees with a
  combination of the `e_s(S)` with `s < r`, whose coefficients do not depend on the word.
-/

open scoped BigOperators
open Finset

namespace GarsiaProcesi

/-- The number of occurrences of `i` in the word `f`. -/
def content {M n : ℕ} (f : Fin n → Fin M) (i : Fin M) : ℕ := #{s | f s = i}

/-- The words with content `ρ`. -/
def Words {M : ℕ} (n : ℕ) (ρ : Fin M → ℕ) : Type := {f : Fin n → Fin M // content f = ρ}

instance {M n : ℕ} (ρ : Fin M → ℕ) : Fintype (Words n ρ) :=
  inferInstanceAs (Fintype {f : Fin n → Fin M // content f = ρ})

/-- The column lengths of the partition with parts `ρ`. -/
def colsOf {M : ℕ} (ρ : Fin M → ℕ) (j : ℕ) : ℕ := #{i | j < ρ i}

lemma content_cons {M n : ℕ} (a : Fin M) (f : Fin n → Fin M) :
    content (Fin.cons a f : Fin (n + 1) → Fin M) =
      Function.update (content f) a (content f a + 1) := by
  funext i
  unfold content
  rw [Fin.univ_succ, filter_cons]
  simp only [Fin.cons_zero, filter_map, Function.comp_def, Function.Embedding.coeFn_mk,
    Fin.cons_succ]
  rcases eq_or_ne a i with rfl | h
  · rw [Function.update_self]
    simp
  · rw [Function.update_of_ne h.symm]
    simp [h]

lemma sum_content {M n : ℕ} (f : Fin n → Fin M) : ∑ i, content f i = n := by
  have h := card_eq_sum_card_fiberwise (f := f) (s := univ) (t := univ)
    fun _ _ => mem_coe.2 (mem_univ _)
  rw [card_univ, Fintype.card_fin] at h
  exact h.symm

/-- Words by their first letter. -/
def wordsEquiv {M n : ℕ} (ρ : Fin M → ℕ) :
    Words (n + 1) ρ ≃
      Σ i : {i : Fin M // 0 < ρ i}, Words n (Function.update ρ i.1 (ρ i.1 - 1)) where
  toFun f := ⟨⟨f.1 0,
      (card_pos.2 ⟨0, by simp⟩ : 0 < content f.1 (f.1 0)).trans_eq (congrFun f.2 _)⟩,
    ⟨Fin.tail f.1, by
      have h : ρ = _ := f.2.symm.trans (by rw [← Fin.cons_self_tail f.1, content_cons])
      funext i
      have hi := congrFun h i
      dsimp only
      rcases eq_or_ne i (f.1 0) with rfl | hne
      · rw [Function.update_self] at hi ⊢; omega
      · rw [Function.update_of_ne hne] at hi ⊢; exact hi.symm⟩⟩
  invFun p := ⟨Fin.cons p.1.1 p.2.1, by
    rw [content_cons, p.2.2]
    have := p.1.2
    funext i
    rcases eq_or_ne i p.1.1 with rfl | hi
    · rw [Function.update_self, Function.update_self]; omega
    · rw [Function.update_of_ne hi, Function.update_of_ne hi]⟩
  left_inv f := Subtype.ext (Fin.cons_self_tail f.1)
  right_inv p := by
    obtain ⟨⟨i, hi⟩, ⟨f, hf⟩⟩ := p
    rfl

lemma colsOf_dec {M : ℕ} (ρ : Fin M → ℕ) (i : Fin M) (hi : 0 < ρ i) :
    colsOf (Function.update ρ i (ρ i - 1)) = dec (colsOf ρ) (ρ i - 1) := by
  funext j
  unfold colsOf dec
  rcases eq_or_ne j (ρ i - 1) with rfl | hj
  · rw [Function.update_self, ← card_erase_of_mem (a := i) (by simp; omega)]
    congr 1
    ext k
    rcases eq_or_ne k i with rfl | hk
    · simp
    · simp [hk]
  · rw [Function.update_of_ne hj]
    congr 1
    ext k
    rcases eq_or_ne k i with rfl | hk
    · simp; omega
    · simp [hk]

lemma card_part_eq {M : ℕ} (ρ : Fin M → ℕ) (j : ℕ) :
    #{i | ρ i = j + 1} = colsOf ρ j - colsOf ρ (j + 1) := by
  have h : ({i | j + 1 < ρ i} : Finset (Fin M)) ⊆ ({i | j < ρ i} : Finset (Fin M)) := fun i hi => by
    simp only [mem_filter, mem_univ, true_and] at hi ⊢; omega
  unfold colsOf
  rw [← card_sdiff_of_subset h]
  congr 1
  ext i
  simp only [mem_filter, mem_univ, true_and, mem_sdiff]
  omega

lemma length_mons_cons {σ : Type*} (a : σ) (l : List σ) (c : ℕ → ℕ) :
    (mons (a :: l) c).length =
      ∑ j ∈ range (l.length + 1), (c j - c (j + 1)) * (mons l (dec c j)).length := by
  simp only [mons, List.length_flatMap, List.length_map, List.map_const', List.sum_replicate,
    List.length_range', smul_eq_mul]
  rfl

/-- **There are as many words as monomials of Garsia and Procesi.** -/
theorem card_words {σ : Type*} {M : ℕ} : ∀ (l : List σ) (ρ : Fin M → ℕ), ∑ i, ρ i = l.length →
    Fintype.card (Words l.length ρ) = (mons l (colsOf ρ)).length
  | [], ρ, h => by
    have h0 : ρ = 0 := by
      funext i
      exact (sum_eq_zero_iff.1 (h : ∑ i, ρ i = 0)) i (mem_univ i)
    exact Fintype.card_eq_one_iff.2 ⟨(⟨fun i => i.elim0, by rw [h0]; funext i; rfl⟩ : Words 0 ρ),
      fun f => Subtype.ext (funext fun i => i.elim0)⟩
  | a :: l, ρ, h => by
    have h' : ∑ i, ρ i = l.length + 1 := h
    show Fintype.card (Words (l.length + 1) ρ) = _
    rw [Fintype.card_congr (wordsEquiv ρ), Fintype.card_sigma, length_mons_cons]
    have h1 : ∀ i : {i : Fin M // 0 < ρ i},
        Fintype.card (Words l.length (Function.update ρ i.1 (ρ i.1 - 1))) =
          (mons l (dec (colsOf ρ) (ρ i.1 - 1))).length := fun i => by
      rw [← colsOf_dec ρ i.1 i.2]
      refine card_words l _ ?_
      have h2 := sum_update_of_mem (mem_univ i.1) ρ (ρ i.1 - 1)
      have h3 := add_sum_erase univ ρ (mem_univ i.1)
      rw [sdiff_singleton_eq_erase] at h2
      have := i.2
      omega
    rw [Fintype.sum_congr _ _ h1,
      ← sum_subtype (univ.filter fun i : Fin M => 0 < ρ i) (by simp)
        (fun i => (mons l (dec (colsOf ρ) (ρ i - 1))).length),
      ← sum_fiberwise_of_maps_to (g := fun i => ρ i - 1) (t := range (l.length + 1))
        fun i hi => mem_range.2 (by
          have := single_le_sum (f := ρ) (fun _ _ => Nat.zero_le _) (mem_univ i)
          have h0 := (mem_filter.1 hi).2
          show ρ i - 1 < l.length + 1
          omega)]
    refine sum_congr rfl fun j _ => ?_
    rw [← card_part_eq, ← smul_eq_mul, ← sum_const]
    refine sum_congr (by ext i; simp; omega) fun i hi => ?_
    have : ρ i = j + 1 := (mem_filter.1 hi).2
    rw [this, Nat.add_sub_cancel]

section Vanishing

open Polynomial

/-- The number of cells to the right of column `m`. -/
lemma sum_sub_eq {M : ℕ} (ρ : Fin M → ℕ) (m : ℕ) :
    ∑ i, (ρ i - m) + csum (colsOf ρ) m = ∑ i, ρ i := by
  induction m with
  | zero => simp [csum]
  | succ m ih =>
    rw [← ih, csum_succ, add_comm (csum _ _), ← add_assoc]
    congr 1
    unfold colsOf
    rw [card_filter, ← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    split_ifs <;> omega

/-- The common divisor of the polynomials `∏_{s ∈ S} (T + f s)` for the words `f`. -/
noncomputable def G {M : ℕ} (R : Type*) [CommRing R] (ρ : Fin M → ℕ) (m : ℕ) : R[X] :=
  ∏ i : Fin M, (X + C ((i : ℕ) : R)) ^ (ρ i - m)

variable {R : Type*} [CommRing R]

lemma G_monic {M : ℕ} (ρ : Fin M → ℕ) (m : ℕ) : (G R ρ m).Monic :=
  monic_prod_of_monic _ _ fun _ _ => (monic_X_add_C _).pow _

lemma G_natDegree [Nontrivial R] {M : ℕ} (ρ : Fin M → ℕ) (m : ℕ) :
    (G R ρ m).natDegree = ∑ i, (ρ i - m) := by
  rw [G, natDegree_prod_of_monic _ _ fun i _ => (monic_X_add_C _).pow _]
  exact sum_congr rfl fun i _ => by
    rw [(monic_X_add_C _).natDegree_pow, natDegree_X_add_C, mul_one]

lemma G_dvd {M n : ℕ} {ρ : Fin M → ℕ} (f : Words n ρ) (S : Finset (Fin n)) :
    G R ρ (n - #S) ∣ ∏ s ∈ S, (X + C (((f.1 s : Fin M) : ℕ) : R)) := by
  rw [← prod_fiberwise_of_maps_to (g := f.1) (t := univ) fun _ _ => mem_univ _]
  refine prod_dvd_prod_of_dvd _ _ fun i _ => ?_
  rw [prod_congr rfl (g := fun _ => X + C ((i : ℕ) : R)) fun s hs => by rw [(mem_filter.1 hs).2],
    prod_const]
  refine pow_dvd_pow _ ?_
  have h1 : ρ i = content f.1 i := by rw [f.2]
  have h2 : ({s | f.1 s = i} : Finset (Fin n)) ⊆ ({s ∈ S | f.1 s = i}) ∪ Sᶜ := fun s hs => by
    simp only [mem_union, mem_filter, mem_compl, mem_univ, true_and] at hs ⊢
    tauto
  have h3 := (card_le_card h2).trans (card_union_le _ _)
  rw [card_compl, Fintype.card_fin] at h3
  rw [h1, content]
  omega

/-- The value of `e_r(S)` at a word. -/
def eval_E {n : ℕ} (x : Fin n → R) (S : Finset (Fin n)) (r : ℕ) : R :=
  ∑ t ∈ S.powersetCard r, ∏ i ∈ t, x i

lemma coeff_prod {n : ℕ} (x : Fin n → R) (S : Finset (Fin n)) {k : ℕ} (hk : k ≤ #S) :
    (∏ s ∈ S, (X + C (x s))).coeff k = eval_E x S (#S - k) := by
  rw [Finset.prod_X_add_C_coeff _ _ hk]; rfl

/-- **On the words, `e_r(S)` is a combination of the `e_s(S)`, `s < r`**, when Tanisaki's
condition holds. -/
theorem exists_lower [Nontrivial R] {M n : ℕ} {ρ : Fin M → ℕ} (hρ : ∑ i, ρ i = n)
    (S : Finset (Fin n)) {r : ℕ} (h : csum (colsOf ρ) (n - #S) < r + (n - #S)) :
    ∃ a : ℕ → R, ∀ f : Words n ρ, eval_E (fun s => (((f.1 s : Fin M) : ℕ) : R)) S r =
      ∑ s ∈ range r, a s * eval_E (fun s => (((f.1 s : Fin M) : ℕ) : R)) S s := by
  have hS : #S ≤ n := by simpa using card_le_univ S
  by_cases hr : #S < r
  · exact ⟨0, fun f => by rw [eval_E, powersetCard_eq_empty.2 hr]; simp⟩
  rw [not_lt] at hr
  set g := G R ρ (n - #S) with hg
  have hgm : g.Monic := G_monic ρ _
  have hgd : #S - r < g.natDegree := by
    have := sum_sub_eq ρ (n - #S)
    rw [hg, G_natDegree]; omega
  refine ⟨fun s => -((X ^ (#S - s) %ₘ g).coeff (#S - r)), fun f => ?_⟩
  set P : R[X] := ∏ s ∈ S, (X + C (((f.1 s : Fin M) : ℕ) : R)) with hP
  have h0 : (P %ₘ g).coeff (#S - r) = 0 := by
    rw [(modByMonic_eq_zero_iff_dvd hgm).2 (G_dvd f S), coeff_zero]
  have hdeg : P.natDegree < #S + 1 := by
    rw [hP, natDegree_prod_of_monic _ _ fun i _ => monic_X_add_C _]
    exact (sum_congr rfl fun i _ => natDegree_X_add_C _).trans_lt (by simp)
  have h1 : (P %ₘ g).coeff (#S - r) =
      ∑ k ∈ range (#S + 1), P.coeff k * (X ^ k %ₘ g).coeff (#S - r) := by
    conv_lhs => rw [P.as_sum_range' _ hdeg]
    show (modByMonicHom g _).coeff _ = _
    rw [map_sum, finset_sum_coeff]
    refine sum_congr rfl fun k _ => ?_
    rw [← C_mul_X_pow_eq_monomial, ← smul_eq_C_mul, map_smul, coeff_smul, smul_eq_mul]
    rfl
  rw [h1, ← sum_range_reflect] at h0
  have h2 : ∀ s ∈ range (#S + 1),
      P.coeff (#S + 1 - 1 - s) * (X ^ (#S + 1 - 1 - s) %ₘ g).coeff (#S - r) =
      eval_E (fun s => (((f.1 s : Fin M) : ℕ) : R)) S s * (X ^ (#S - s) %ₘ g).coeff (#S - r) := by
    intro s hs
    have := mem_range.1 hs
    rw [Nat.add_sub_cancel, hP, coeff_prod _ _ (Nat.sub_le _ _), Nat.sub_sub_self (by omega)]
  have h3 : ∀ s, r ≤ s → s ≤ #S → (X ^ (#S - s) %ₘ g).coeff (#S - r) = if s = r then 1 else 0 := by
    intro s hs hs'
    rw [(modByMonic_eq_self_iff hgm).2 (by
      rw [degree_X_pow, degree_eq_natDegree hgm.ne_zero]; exact_mod_cast (by omega)), coeff_X_pow]
    exact if_congr (by omega) rfl rfl
  rw [sum_congr rfl h2, ← sum_range_add_sum_Ico _ (show r ≤ #S + 1 by omega),
    sum_congr (s₁ := Ico r (#S + 1)) rfl fun s hs => by
      rw [h3 s (mem_Ico.1 hs).1 (by have := (mem_Ico.1 hs).2; omega)]] at h0
  simp only [mul_ite, mul_one, mul_zero] at h0
  rw [sum_ite_eq' (Ico r (#S + 1)) r, if_pos (mem_Ico.2 ⟨le_rfl, by omega⟩)] at h0
  rw [eq_neg_of_add_eq_zero_right h0, ← sum_neg_distrib]
  exact sum_congr rfl fun s _ => by ring

end Vanishing

end GarsiaProcesi
