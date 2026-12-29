import BraidKnotOctonion.CompositionEigenPower
import BraidKnotOctonion.MurphyCellularSimple
import HeckeTemperleyLieb.RowWordsHecke

/-!
# Murphy's `x_λ` on words

The Hecke algebra `H_{n+1}(q)` acts on functions of words (`RowWords.rep`). Let `c` be a composition
of `n + 1` and `x_c = Σ T_w` the sum over its Young subgroup.

* `rep_xComp_single`: `x_c` sends the word `[c₁ − 1, …, 0], [c₂ − 1, …, 0], …` to the row vector
  `ζ_c`.
* `rows_rep_xComp`: `x_c u` is symmetric in each row, and `0` on words with a repeated letter in a
  row, for every `u`.
* `rep_idealAbove`: the ideal `H^{>λ}` kills the words with the content of `ζ_λ`. A shape above `λ`
  has a row that is too long for distinct letters.
* `gw_mul_kappa`: so `g(w_λ)·κ(x_λ h x_λ) = ⟨h ζ_λ, ζ_λ⟩`, for every `h`. The Gram form of the cell
  module `S^λ` is the invariant form on words.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Ch. 3
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyWords

open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionEigenPower
open QOU.BraidKnot.CompositionMurphy (xComp mem_youngOfComp_sw)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeMurphy
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_hstar)
open QOU.BraidKnot.MurphySpanning (idealAbove hstar_xComp)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.MurphySandwich
open QOU.BraidKnot.PartitionLex (partitionLexGt)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.Inversions
open QOU.BraidKnot.CompositionMinimal (index_apply_of_mem)
open QOU.BraidKnot.RowWords
open Equiv

variable {n : ℕ}

/-! ### The letters of the descending word -/

theorem dn_getD : ∀ (m j : ℕ), j < m → (dn m).getD j 0 = m - 1 - j
  | 0, _, h => by omega
  | m + 1, 0, _ => by simp [dn]
  | m + 1, j + 1, h => by
    rw [dn, List.getD_cons_succ, dn_getD m j (by omega)]; omega

theorem wd_getD : ∀ (l : List ℕ) (k j : ℕ), j < l.getD k 0 →
    (wd l).getD ((l.take k).sum + j) 0 = l.getD k 0 - 1 - j
  | [], _, _, h => by simp at h
  | a :: l, 0, j, h => by
    rw [List.getD_cons_zero] at h ⊢
    rw [wd_cons, List.take_zero, List.sum_nil, Nat.zero_add,
      List.getD_append _ _ _ _ (by rwa [dn_length]), dn_getD a j h]
  | a :: l, k + 1, j, h => by
    rw [List.getD_cons_succ] at h ⊢
    rw [wd_cons, List.take_succ_cons, List.sum_cons,
      List.getD_append_right _ _ _ _ (by rw [dn_length]; omega), dn_length,
      show a + (l.take k).sum + j - a = (l.take k).sum + j by omega, wd_getD l k j h]

/-- The letter at position `k` of the word `[c₁ − 1, …, 0], [c₂ − 1, …, 0], …`. -/
def letter (c : Composition (n + 1)) (k : Fin (n + 1)) : ℕ := (wd c.blocks).getD k 0

theorem letter_lt (c : Composition (n + 1)) {i j : Fin (n + 1)} (h : c.index i = c.index j)
    (hij : i < j) : letter c j < letter c i := by
  have key : ∀ i : Fin (n + 1), ∃ t, (i : ℕ) = (c.blocks.take (c.index i)).sum + t ∧
      t < c.blocks.getD (c.index i) 0 := by
    intro i
    have h1 := c.sizeUpTo_index_le i
    have h2 := c.lt_sizeUpTo_index_succ i
    rw [Fin.val_succ, c.sizeUpTo_succ (c.index i).2] at h2
    refine ⟨i - c.sizeUpTo (c.index i), ?_, ?_⟩
    · show (i : ℕ) = c.sizeUpTo (c.index i) + _; omega
    · rw [List.getD_eq_getElem _ _ (c.index i).2]; omega
  obtain ⟨s, hs, hs'⟩ := key i
  obtain ⟨t, ht, ht'⟩ := key j
  rw [letter, letter, hs, ht, wd_getD _ _ _ hs', wd_getD _ _ _ ht', h]
  rw [h] at hs hs'
  have : (i : ℕ) < j := hij
  omega

theorem letter_injOn (c : Composition (n + 1)) {i j : Fin (n + 1)} (h : c.index i = c.index j)
    (e : letter c i = letter c j) : i = j := by
  rcases lt_trichotomy i j with hij | hij | hij
  · exact absurd e (letter_lt c h hij).ne'
  · exact hij
  · exact absurd e (letter_lt c h.symm hij).ne

theorem ofFn_letter (c : Composition (n + 1)) : List.ofFn (letter c) = wd c.blocks := by
  have hlen : (wd c.blocks).length = n + 1 := by rw [wd_length, c.blocks_sum]
  refine List.ext_getElem (by simp [hlen]) fun i h1 h2 => ?_
  rw [List.getElem_ofFn, letter, List.getD_eq_getElem _ _ h2]

/-- A word split at two neighbouring positions, and the word with the two letters interchanged. -/
theorem ofFn_split (f : Fin (n + 1) → ℕ) (i : Fin n) : ∃ p r : List ℕ, p.length = i ∧
    List.ofFn f = p ++ f i.castSucc :: f i.succ :: r ∧
    List.ofFn (f ∘ sw i) = p ++ f i.succ :: f i.castSucc :: r := by
  have hi := i.2
  refine ⟨(List.ofFn f).take i, (List.ofFn f).drop (i + 2), by simp; omega, ?_, ?_⟩
  · refine List.ext_getElem (by simp; omega) fun k h1 h2 => ?_
    rw [List.getElem_append]
    split_ifs with hk
    · simp
    · rw [List.length_take, List.length_ofFn, Nat.min_eq_left (by omega)] at hk
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hk)
      match m with
      | 0 => simp [-List.ofFn_succ, Fin.castSucc, Fin.castAdd, Fin.castLE, Nat.min_eq_left (show (i : ℕ) ≤ n + 1 by omega)]
      | 1 => simp [-List.ofFn_succ, Fin.succ, Nat.min_eq_left (show (i : ℕ) ≤ n + 1 by omega)]
      | m + 2 =>
        simp only [List.length_take, List.length_ofFn, Nat.min_eq_left (show (i : ℕ) ≤ n + 1 by omega),
          show (i : ℕ) + (m + 2) - i = m + 2 by omega, List.getElem_cons_succ, List.getElem_drop,
          List.getElem_ofFn]
        congr 2; omega
  · refine List.ext_getElem (by simp; omega) fun k h1 h2 => ?_
    rw [List.length_ofFn] at h1
    have hs : ∀ k : Fin (n + 1), (k : ℕ) ≠ i → (k : ℕ) ≠ i + 1 → sw i k = k := fun k h3 h4 =>
      Equiv.swap_apply_of_ne_of_ne (fun e => h3 (by rw [e]; rfl)) fun e => h4 (by rw [e]; rfl)
    rw [List.getElem_ofFn, Function.comp_apply, List.getElem_append]
    split_ifs with hk
    · rw [List.length_take, List.length_ofFn, Nat.min_eq_left (by omega)] at hk
      rw [hs _ (by simp; omega) (by simp; omega)]
      simp [-List.ofFn_succ]
    · rw [List.length_take, List.length_ofFn, Nat.min_eq_left (by omega)] at hk
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hk)
      match m with
      | 0 =>
        rw [show (⟨(i : ℕ) + 0, by omega⟩ : Fin (n + 1)) = i.castSucc from rfl,
          Equiv.swap_apply_left]
        simp [Nat.min_eq_left (show (i : ℕ) ≤ n + 1 by omega)]
      | 1 =>
        rw [show (⟨(i : ℕ) + 1, by omega⟩ : Fin (n + 1)) = i.succ from rfl,
          Equiv.swap_apply_right]
        simp [Nat.min_eq_left (show (i : ℕ) ≤ n + 1 by omega)]
      | m + 2 =>
        rw [hs _ (by simp) (by simp)]
        simp only [List.length_take, List.length_ofFn, Nat.min_eq_left (show (i : ℕ) ≤ n + 1 by omega),
          show (i : ℕ) + (m + 2) - i = m + 2 by omega, List.getElem_cons_succ, List.getElem_drop,
          List.getElem_ofFn]
        congr 2; omega

/-! ### `x_c` is symmetric in the rows -/

variable (K : Type*) [CommRing K] (q : K)

/-- `x_c = (1 + σ_i)·y` for `i`, `i + 1` in one part of `c`. -/
theorem xComp_eq_add (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] (i : Fin n)
    (hi : c.index i.castSucc = c.index i.succ) :
    ∃ y : QOU.Hecke.IwahoriHecke K q n, xComp K q c = y + σ K q n i * y := by
  have hsw : sw i ∈ youngOfComp c := mem_youngOfComp_sw.2 hi
  set S : Finset (Perm (Fin (n + 1))) := {w | w ∈ youngOfComp c} with hS
  refine ⟨∑ w ∈ S.filter (fun w => w i.castSucc < w i.succ), Tw K q n w, ?_⟩
  rw [xComp, murphySum, ← Finset.sum_filter_add_sum_filter_not S (fun w => w i.castSucc < w i.succ),
    Finset.mul_sum]
  congr 1
  refine Finset.sum_nbij' (fun w => w * sw i) (fun w => w * sw i) ?_ ?_ ?_ ?_ ?_
  · intro w hw
    simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and] at hw ⊢
    refine ⟨mul_mem hw.1 hsw, ?_⟩
    rw [mul_sw_castSucc, mul_sw_succ]
    exact lt_of_le_of_ne (not_lt.1 hw.2) fun h => (Fin.castSucc_lt_succ (i := i)).ne (w.injective h).symm
  · intro w hw
    simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and] at hw ⊢
    refine ⟨mul_mem hw.1 hsw, ?_⟩
    rw [mul_sw_castSucc, mul_sw_succ]
    exact not_lt.2 hw.2.le
  · intro w _; exact mul_sw_sw w i
  · intro w _; exact mul_sw_sw w i
  · intro w hw
    simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and] at hw
    rw [σ_mul_Tw_of_lt K q n i (w * sw i), mul_sw_sw]
    rw [mul_sw_castSucc, mul_sw_succ]
    exact lt_of_le_of_ne (not_lt.1 hw.2) fun h => (Fin.castSucc_lt_succ (i := i)).ne (w.injective h).symm

theorem rows_of_half : ∀ (l : List ℕ) (p : ℕ) (u : List ℕ → K),
    (∀ k i, i + 1 < l.getD k 0 → Half q (p + (l.take k).sum + i) u) → Rows q p l u
  | [], _, _, _ => trivial
  | a :: l, p, u, h => by
    refine ⟨fun i hi => by simpa using h 0 i (by simpa using hi),
      rows_of_half l (p + a) u fun k i hi => ?_⟩
    have := h (k + 1) i (by simpa using hi)
    rwa [List.take_succ_cons, List.sum_cons, ← Nat.add_assoc] at this

/-- `x_c u` satisfies the row conditions for the parts of `c`. -/
theorem rows_rep_xComp (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    (u : List ℕ → K) : Rows q 0 c.blocks (rep K q n (xComp K q c) u) := by
  refine rows_of_half K q _ _ _ fun k i hi => ?_
  have hk : k < c.blocks.length := by
    by_contra hc
    rw [List.getD_eq_default _ _ (not_lt.1 hc)] at hi; omega
  rw [List.getD_eq_getElem _ _ hk] at hi
  let k' : Fin c.length := ⟨k, hk⟩
  have hle : c.sizeUpTo k + c.blocks[k] ≤ n + 1 := by
    rw [← c.sizeUpTo_succ hk]; exact c.sizeUpTo_le _
  let j : Fin n := ⟨c.sizeUpTo k + i, by omega⟩
  have e1 : j.castSucc = c.embedding k' ⟨i, by show i < c.blocks[k]; omega⟩ := Fin.ext (by
    simp [j, k'])
  have e2 : j.succ = c.embedding k' ⟨i + 1, hi⟩ := Fin.ext (by simp [j, k']; omega)
  obtain ⟨y, hy⟩ := xComp_eq_add K q c j (by rw [e1, e2, c.index_embedding, c.index_embedding])
  rw [hy, map_add, map_mul, rep_σ, Nat.zero_add]
  exact half_add_gen (q := q) (n := n) _ (rep K q n y u)

/-! ### The descending word and the row vector -/

/-- `T_v` rearranges the descending word, for `v` in the Young subgroup. -/
theorem rep_Tw_single (c : Composition (n + 1)) {v : Perm (Fin (n + 1))} (hv : v ∈ youngOfComp c) :
    rep K q n (Tw K q n v) (single (wd c.blocks)) = single (List.ofFn (letter c ∘ v)) := by
  generalize hk : (permCoxeterSystem n).length v = k
  induction k using Nat.strong_induction_on generalizing v with
  | _ k ih =>
    by_cases hone : v = 1
    · subst hone
      rw [Tw_one, map_one, ← ofFn_letter]; rfl
    · obtain ⟨i, hi⟩ := (permCoxeterSystem n).exists_rightDescent_of_ne_one hone
      have hlt : (permCoxeterSystem n).length (v * sw i) < (permCoxeterSystem n).length v := by
        rw [← simple_eq_sw]
        have h := (permCoxeterSystem n).isRightDescent_iff.mp hi
        omega
      have hdesc : v i.succ < v i.castSucc := by
        rcases invCount_mul_swap v i with ⟨-, hup⟩ | ⟨hdown, -⟩
        · rw [length_eq_invCount, length_eq_invCount, sw, hup] at hlt; omega
        · exact hdown
      have hblock : c.index i.castSucc = c.index i.succ := descent_index_eq hv hdesc
      have hv' : v * sw i ∈ youngOfComp c := mul_mem hv (mem_youngOfComp_sw.2 hblock)
      have hasc : (v * sw i) i.castSucc < (v * sw i) i.succ := by
        rw [mul_sw_castSucc, mul_sw_succ]; exact hdesc
      have hTw : Tw K q n v = σ K q n i * Tw K q n (v * sw i) := by
        rw [σ_mul_Tw_of_lt K q n i _ hasc, mul_sw_sw]
      have hidx : c.index ((v * sw i) i.castSucc) = c.index ((v * sw i) i.succ) := by
        rw [index_apply_of_mem hv', index_apply_of_mem hv', hblock]
      obtain ⟨p, r, hp, h1, h2⟩ := ofFn_split (letter c ∘ (v * sw i)) i
      have hfun : (letter c ∘ (v * sw i)) ∘ sw i = letter c ∘ v := by
        funext x
        show letter c ((v * sw i * sw i) x) = letter c (v x)
        rw [mul_sw_sw]
      rw [hfun] at h2
      rw [hTw, map_mul]
      show rep K q n (σ K q n i) (rep K q n (Tw K q n (v * sw i)) (single (wd c.blocks))) = _
      have hof : OfLength (n + 1) (single (K := K) (List.ofFn (letter c ∘ (v * sw i)))) :=
        fun w hw => if_neg fun h => hw (by rw [h, List.length_ofFn])
      rw [ih _ (hk ▸ hlt) hv' rfl, rep_σ, hof.gen_eq, h1, h2, ← hp]
      exact T_single q (letter_lt c hidx hasc) r p

/-- **`x_c` sends the descending word to the row vector `ζ_c`.** -/
theorem rep_xComp_single (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] :
    rep K q n (xComp K q c) (single (wd c.blocks)) = zeta c.blocks := by
  have hone : rep K q n (xComp K q c) (single (wd c.blocks)) (wd c.blocks) = 1 := by
    have h1 : rep K q n (xComp K q c) (single (wd c.blocks)) (wd c.blocks)
        = ∑ v ∈ ({w | w ∈ youngOfComp c} : Finset (Perm (Fin (n + 1)))),
            single (K := K) (List.ofFn (letter c ∘ v)) (wd c.blocks) := by
      rw [xComp, murphySum, map_sum, LinearMap.sum_apply, Finset.sum_apply]
      refine Finset.sum_congr rfl fun v hv => ?_
      rw [rep_Tw_single K q c (Finset.mem_filter.1 hv).2]
    rw [h1, Finset.sum_eq_single 1]
    · rw [← ofFn_letter]; exact if_pos rfl
    · intro v hv hne
      refine if_neg fun h => hne ?_
      rw [← ofFn_letter] at h
      have h2 := List.ofFn_injective h
      ext1 k
      exact (letter_injOn c (index_apply_of_mem (Finset.mem_filter.1 hv).2 k)
        (congrFun h2 k).symm)
    · intro h; exact absurd (Finset.mem_filter.2 ⟨Finset.mem_univ _, one_mem _⟩) h
  funext w
  by_cases hw : w.Perm (wd c.blocks)
  · rw [Rows.eq_mul_zeta _ w _ (rows_rep_xComp K q c _) hw, hone, one_mul]
  · have h0 : ∀ w' : List ℕ, w'.Perm w → single (K := K) (wd c.blocks) w' = 0 := by
      intro w' hw'
      unfold single
      rw [if_neg]
      rintro rfl; exact hw hw'.symm
    rw [rep_eq_zero _ _ w h0, zeta_eq_ite, if_neg fun h => hw h.perm]

/-! ### The ideal above `λ` -/

/-- If the rows of lengths `μ` have distinct letters, and the word has the content of `ζ_λ`, then
`μ` is not lexicographically larger than `λ`. -/
theorem not_lex_of_rowsNodup : ∀ (i : ℕ) (μ l w : List ℕ), l.Pairwise (· ≥ ·) → w.length = μ.sum →
    RowsNodup μ w → w.Perm (wd l) → (∀ s < i, μ.getD s 0 = l.getD s 0) → ¬ l.getD i 0 < μ.getD i 0
  | _, [], _, _, _, _, _, _, _, h => by simp at h
  | 0, a :: μ, l, w, hl, hw, hn, hp, _, h => by
    rw [List.getD_cons_zero] at h
    rw [List.sum_cons] at hw
    have hlen : (w.take a).length = a := by rw [List.length_take]; omega
    have hsub : (w.take a).toFinset ⊆ Finset.range (l.getD 0 0) := by
      intro x hx
      have hx' : x ∈ wd l := hp.subset (List.mem_of_mem_take (List.mem_toFinset.1 hx))
      rw [wd, List.mem_flatten] at hx'
      obtain ⟨r, hr, hxr⟩ := hx'
      obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hr
      have hxb := mem_dn.1 hxr
      refine Finset.mem_range.2 (hxb.trans_le ?_)
      match l, hl, hb with
      | d :: l, hl, hb =>
        rcases List.mem_cons.1 hb with rfl | hb
        · simp
        · simpa using (List.pairwise_cons.1 hl).1 b hb
    have := Finset.card_le_card hsub
    rw [List.toFinset_card_of_nodup hn.1, hlen, Finset.card_range] at this
    omega
  | i + 1, a :: μ, [], w, _, hw, _, hp, _, h => by
    have h0 : w = [] := List.perm_nil.1 hp
    subst h0
    rw [List.getD_cons_succ] at h
    rw [List.length_nil, List.sum_cons] at hw
    by_cases hi : i < μ.length
    · rw [List.getD_eq_getElem _ _ hi] at h
      have := List.single_le_sum (fun x _ => Nat.zero_le x) _ (List.getElem_mem hi)
      omega
    · rw [List.getD_eq_default _ _ (not_lt.1 hi)] at h; omega
  | i + 1, a :: μ, b :: l, w, hl, hw, hn, hp, hs, h => by
    have hab : a = b := by simpa using hs 0 (by omega)
    subst hab
    rw [List.sum_cons] at hw
    have hlen : (w.take a).length = a := by rw [List.length_take]; omega
    have hsub : (w.take a).toFinset ⊆ Finset.range a := by
      intro x hx
      have hx' : x ∈ wd (a :: l) := hp.subset (List.mem_of_mem_take (List.mem_toFinset.1 hx))
      rw [wd, List.mem_flatten] at hx'
      obtain ⟨r, hr, hxr⟩ := hx'
      obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hr
      have hxb := mem_dn.1 hxr
      refine Finset.mem_range.2 (hxb.trans_le ?_)
      rcases List.mem_cons.1 hb with rfl | hb
      · exact le_rfl
      · exact (List.pairwise_cons.1 hl).1 b hb
    have heq := Finset.eq_of_subset_of_card_le hsub
      (by rw [List.toFinset_card_of_nodup hn.1, hlen, Finset.card_range])
    have h1 : (w.take a).Perm (dn a) := by
      refine Multiset.coe_eq_coe.1 ?_
      rw [coe_dn, ← Finset.range_val, ← heq, List.toFinset_val, hn.1.dedup]
    have h2 : (w.drop a).Perm (wd l) := by
      have h3 : (w.take a ++ w.drop a).Perm (dn a ++ wd l) := by
        rw [List.take_append_drop]; exact hp
      exact (List.perm_append_left_iff (dn a)).1 ((h1.symm.append_right _).trans h3)
    exact not_lex_of_rowsNodup i μ l (w.drop a) (List.pairwise_cons.1 hl).2
      (by rw [List.length_drop]; omega) hn.2 h2
      (fun s hs' => by simpa using hs (s + 1) (by omega)) (by simpa using h)

theorem rowLens_getD (μ : YoungDiagram) (i : ℕ) : μ.rowLens.getD i 0 = μ.rowLen i := by
  by_cases h : i < μ.rowLens.length
  · rw [List.getD_eq_getElem _ _ h, YoungDiagram.get_rowLens]
  · rw [List.getD_eq_default _ _ (not_lt.1 h)]
    rw [YoungDiagram.length_rowLens] at h
    by_contra hne
    have : (i, 0) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero (Ne.symm hne))
    exact h (YoungDiagram.mem_iff_lt_colLen.1 this)

theorem rowLens_pairwise (μ : YoungDiagram) : μ.rowLens.Pairwise (· ≥ ·) :=
  μ.rowLens_sorted.pairwise

variable {K q}

/-- **`H^{>λ}` kills the words with the content of `ζ_λ`.** -/
theorem rep_idealAbove (μ : PartOf (n + 1)) {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : y ∈ idealAbove K q μ) : ∀ (u : List ℕ → K) (w : List ℕ), w.Perm (wd μ.1.rowLens) →
    rep K q n y u w = 0 := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨ν, ⟨i, h1, h2⟩, X, Y, rfl⟩ := hy
      intro u w hw
      rw [mul_assoc, map_mul]
      refine rep_eq_zero X _ w fun w' hw' => ?_
      rw [map_mul]
      have hp : w'.Perm (wd μ.1.rowLens) := hw'.trans hw
      have hlen : w'.length = ν.1.rowLens.sum := by
        rw [hp.length_eq, wd_length]
        exact (rowComp μ.1 μ.2).blocks_sum.trans (rowComp ν.1 ν.2).blocks_sum.symm
      refine Rows.eq_zero ν.1.rowLens w' _ hlen (rows_rep_xComp K q (rowComp ν.1 ν.2) _) fun hn => ?_
      refine not_lex_of_rowsNodup i ν.1.rowLens μ.1.rowLens w' (rowLens_pairwise _) hlen hn hp
        (fun s hs => ?_) ?_
      · rw [rowLens_getD, rowLens_getD]; exact h1 s hs
      · rw [rowLens_getD, rowLens_getD]; exact h2
  | zero => intro u w _; rw [map_zero]; rfl
  | add a b _ _ ha hb =>
      intro u w hw
      rw [map_add]
      show rep K q n a u w + rep K q n b u w = 0
      rw [ha u w hw, hb u w hw, add_zero]
  | smul c a _ ha =>
      intro u w hw
      rw [map_smul]
      show c * rep K q n a u w = 0
      rw [ha u w hw, mul_zero]

/-! ### The Gram form on words -/

variable [Invertible q]

/-- The row lengths of the shape of `p`. -/
abbrev rows (p : Nat.Partition (n + 1)) : List ℕ := (shape p).1.rowLens

theorem rows_sum (p : Nat.Partition (n + 1)) : (rows p).sum = n + 1 :=
  (rowComp (shape p).1 (shape p).2).blocks_sum

/-- `κ(x_λ h x_λ)` is a value of `x_λ h ζ_λ`. -/
theorem kappa_eq (p : Nat.Partition (n + 1)) (a : QOU.Hecke.IwahoriHecke K q n) :
    kappa K q p (xl K q p * a * xl K q p)
      = rep K q n (xl K q p) (rep K q n a (zeta (rows p))) (wd (rows p)) := by
  have hx := rep_xComp_single K q (rowComp (shape p).1 (shape p).2)
  rw [rowComp_blocks] at hx
  have h := rep_idealAbove (shape p) (sandwich K q p a) (single (wd (rows p))) (wd (rows p))
    (List.Perm.refl _)
  rw [map_sub, map_smul, map_mul, map_mul] at h
  have h' : rep K q n (xl K q p) (rep K q n a (rep K q n (xl K q p) (single (wd (rows p)))))
        (wd (rows p))
      - kappa K q p (xl K q p * a * xl K q p)
        * rep K q n (xl K q p) (single (wd (rows p))) (wd (rows p)) = 0 := h
  rw [hx, zeta_eq_ite, if_pos (isTab_wd _), mul_one] at h'
  exact (sub_eq_zero.1 h').symm

/-- **The Gram form of `S^λ` is the invariant form on words**:
`g(w_λ)·κ(x_λ h x_λ) = ⟨h ζ_λ, ζ_λ⟩`. -/
theorem gw_mul_kappa (p : Nat.Partition (n + 1)) (a : QOU.Hecke.IwahoriHecke K q n) {d : ℕ}
    (hd : ∀ x ∈ wd (rows p), x < d) :
    gw q (wd (rows p)) * kappa K q p (xl K q p * a * xl K q p)
      = pair q d (n + 1) (rep K q n a (zeta (rows p))) (zeta (rows p)) := by
  have hx := rep_xComp_single K q (rowComp (shape p).1 (shape p).2)
  rw [rowComp_blocks] at hx
  have h1 : pair q d (n + 1) (rep K q n a (zeta (rows p))) (zeta (rows p))
      = pair q d (n + 1) (rep K q n (xl K q p) (rep K q n a (zeta (rows p))))
          (single (wd (rows p))) := by
    rw [pair_rep d (xl K q p), hstar_xComp, hx]
  have hlen : (wd (rows p)).length = n + 1 := by rw [wd_length, rows_sum]
  rw [h1, kappa_eq, pair, ← hlen, sumW_single d _
    (fun w => gw q w * rep K q n (xl K q p) (rep K q n a (zeta (rows p))) w) hd]

end QOU.BraidKnot.MurphyWords
