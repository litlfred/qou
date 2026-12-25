import HeckeTemperleyLieb.RowWordsGather

/-!
# An invertible value of the form at the row vector

`gap l` is the list of differences `l₁ − l₂, l₂ − l₃, …` of a list of row lengths. If the sums
`1 + Q + ⋯ + Q^{m−1}` are units for all `m` up to these differences, and `Q` is a unit, then there is
a product `h` of Hecke operators with `⟨h ζ_l, ζ_l⟩` a unit (`isUnit_value`).

The product `h = hL l` gathers the ends of the rows, and does the same again on the shorter list
`l₂, l₃, …`. The value of `⟨h ζ_l, ζ_l⟩` is then a unit times the product of the quantum factorials
`[l_j − l_{j+1}]!`, once for each `j` and each of the first `j` steps.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, §4
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RowWords

open Finset

variable {K : Type*} [CommRing K] (Q : K)

/-! ### Rows of distinct letters with the smallest sum -/

theorem sum_range_le_sum (n : ℕ) : ∀ S : Finset ℕ, S.card = n →
    ∑ i ∈ range n, i ≤ ∑ i ∈ S, i ∧ (∑ i ∈ S, i = ∑ i ∈ range n, i → S = range n) := by
  induction n with
  | zero => intro S h; simp [Finset.card_eq_zero.1 h]
  | succ n ih =>
    intro S h
    have hne : S.Nonempty := Finset.card_pos.1 (by omega)
    set M := S.max' hne
    have hM : M ∈ S := S.max'_mem hne
    have hle : n ≤ M := by
      have h1 : S ⊆ range (M + 1) := fun x hx => mem_range.2 (Nat.lt_succ_of_le (S.le_max' x hx))
      have := card_le_card h1
      rw [card_range] at this; omega
    obtain ⟨h1, h2⟩ := ih (S.erase M) (by rw [card_erase_of_mem hM]; omega)
    have h3 := add_sum_erase S (fun i => i) hM
    beta_reduce at h3
    rw [sum_range_succ]
    refine ⟨by omega, fun e => ?_⟩
    have h4 := h2 (by omega)
    have h5 : M = n := by omega
    rw [← insert_erase hM, h4, h5, range_add_one]

/-- `w` lists `{0, …, l₁ − 1}`, then `{0, …, l₂ − 1}`, and so on. -/
def IsTab : List ℕ → List ℕ → Prop
  | [], w => w = []
  | a :: l, w => (w.take a : Multiset ℕ) = Multiset.range a ∧ IsTab l (w.drop a)

instance : ∀ l w, Decidable (IsTab l w)
  | [], w => inferInstanceAs (Decidable (w = []))
  | a :: l, w => by
      letI := instDecidableIsTab l (w.drop a)
      exact inferInstanceAs (Decidable (_ ∧ _))

theorem zeta_eq_ite : ∀ l w, zeta (K := K) l w = if IsTab l w then 1 else 0
  | [], w => rfl
  | a :: l, w => by
    rw [zeta, chi, zeta_eq_ite l]
    by_cases h1 : (w.take a : Multiset ℕ) = Multiset.range a <;>
    by_cases h2 : IsTab l (w.drop a) <;> simp [IsTab, h1, h2]

/-- Every row has distinct letters. -/
def RowsNodup : List ℕ → List ℕ → Prop
  | [], _ => True
  | a :: l, w => (w.take a).Nodup ∧ RowsNodup l (w.drop a)

theorem wd_cons (a : ℕ) (l : List ℕ) : wd (a :: l) = dn a ++ wd l := rfl

theorem wd_length : ∀ l, (wd l).length = l.sum
  | [] => rfl
  | a :: l => by rw [wd_cons, List.length_append, dn_length, wd_length l, List.sum_cons]

theorem sum_dn (a : ℕ) : (dn a).sum = ∑ i ∈ range a, i := by
  rw [← Multiset.sum_coe, coe_dn]; simp [Finset.sum]

theorem rowsNodup_sum : ∀ l w, w.length = l.sum → RowsNodup l w →
    (wd l).sum ≤ w.sum ∧ (w.sum = (wd l).sum → IsTab l w)
  | [], w, hw, _ => by
    have : w = [] := List.length_eq_zero_iff.1 hw
    subst this; exact ⟨le_rfl, fun _ => rfl⟩
  | a :: l, w, hw, h => by
    rw [List.sum_cons] at hw
    have hlen : (w.take a).length = a := by rw [List.length_take]; omega
    obtain ⟨h1, h2⟩ := rowsNodup_sum l (w.drop a) (by rw [List.length_drop]; omega) h.2
    have hS : ∑ i ∈ (w.take a).toFinset, i = (w.take a).sum := by
      rw [List.sum_toFinset _ h.1, List.map_id']
    obtain ⟨h3, h4⟩ := sum_range_le_sum a (w.take a).toFinset
      (by rw [List.toFinset_card_of_nodup h.1, hlen])
    have h5 : w.sum = (w.take a).sum + (w.drop a).sum := by
      rw [← List.sum_append, List.take_append_drop]
    rw [wd_cons, List.sum_append, sum_dn]
    rw [hS] at h3 h4
    refine ⟨by omega, fun e => ⟨?_, h2 (by omega)⟩⟩
    have h6 := h4 (by omega)
    rw [← Finset.range_val, ← h6, List.toFinset_val, h.1.dedup]

variable {Q}

theorem Rows.eq_of_isTab : ∀ (l w : List ℕ) (Y : List ℕ → K), w.length = l.sum → Rows Q 0 l Y →
    IsTab l w → Y w = Y (wd l)
  | [], w, Y, _, _, h => by rw [show w = [] from h]; rfl
  | a :: l, w, Y, hw, hY, h => by
    rw [List.sum_cons] at hw
    have hlen : (w.take a).length = a := by rw [List.length_take]; omega
    have h1 : (w.take a).Perm (dn a) := Multiset.coe_eq_coe.1 (h.1.trans (coe_dn a).symm)
    have h2 := Row.perm h1 (u := Y) (by rw [hlen]; exact hY.1) (w.drop a)
    rw [List.take_append_drop] at h2
    rw [h2, wd_cons]
    exact Rows.eq_of_isTab l (w.drop a) (fun r => Y (dn a ++ r)) (by rw [List.length_drop]; omega)
      (Rows.shift (by rw [dn_length]; exact hY.2)) h.2

theorem Rows.eq_zero : ∀ (l w : List ℕ) (Y : List ℕ → K), w.length = l.sum → Rows Q 0 l Y →
    ¬ RowsNodup l w → Y w = 0
  | [], _, _, _, _, h => (h trivial).elim
  | a :: l, w, Y, hw, hY, h => by
    rw [List.sum_cons] at hw
    have hlen : (w.take a).length = a := by rw [List.length_take]; omega
    by_cases h1 : (w.take a).Nodup
    · have := Rows.eq_zero l (w.drop a) (fun r => Y (w.take a ++ r)) (by rw [List.length_drop]; omega)
        (Rows.shift (by rw [hlen]; exact hY.2)) fun h2 => h ⟨h1, h2⟩
      beta_reduce at this
      rwa [List.take_append_drop] at this
    · have := Row.eq_zero h1 (u := Y) (by rw [hlen]; exact hY.1) (w.drop a)
      rwa [List.take_append_drop] at this

/-- On the words with the content of `ζ_l`, a function with the row conditions is a multiple of
`ζ_l`. -/
theorem Rows.eq_mul_zeta (l w : List ℕ) (Y : List ℕ → K) (hY : Rows Q 0 l Y) (h : w.Perm (wd l)) :
    Y w = Y (wd l) * zeta l w := by
  have hw : w.length = l.sum := by rw [h.length_eq, wd_length]
  rw [zeta_eq_ite]
  by_cases ht : IsTab l w
  · rw [if_pos ht, mul_one, Rows.eq_of_isTab l w Y hw hY ht]
  · rw [if_neg ht, mul_zero]
    exact Rows.eq_zero l w Y hw hY fun hn => ht ((rowsNodup_sum l w hw hn).2 h.sum_eq)

variable (Q)

theorem isTab_wd : ∀ l : List ℕ, IsTab l (wd l)
  | [] => rfl
  | a :: l => by
    have h := dn_length a
    refine ⟨?_, ?_⟩
    · rw [wd_cons, List.take_append_of_le_length h.ge, List.take_of_length_le h.le, coe_dn]
    · rw [wd_cons, List.drop_append_of_le_length h.ge, List.drop_of_length_le h.le, List.nil_append]
      exact isTab_wd l

theorem IsTab.perm : ∀ {l w : List ℕ}, IsTab l w → w.Perm (wd l)
  | [], w, h => by rw [show w = [] from h]; exact List.Perm.refl _
  | a :: l, w, h => by
    rw [wd_cons, ← List.take_append_drop a w]
    exact (Multiset.coe_eq_coe.1 (h.1.trans (coe_dn a).symm)).append (IsTab.perm h.2)

/-! ### Sums over words -/

theorem sumW_append (d n : ℕ) : ∀ (m : ℕ) (u : List ℕ → K),
    sumW d (m + n) u = sumW d m fun l => sumW d n fun r => u (l ++ r)
  | 0, u => by rw [Nat.zero_add]; rfl
  | m + 1, u => by
    rw [show m + 1 + n = (m + n) + 1 by omega]
    exact sum_congr rfl fun a _ => sumW_append d n m fun l => u (a :: l)

/-- The number of pairs `x ≤ y` with `x` in the first word and `y` in the second. -/
def cross (l r : List ℕ) : ℕ := (l.map fun a => r.countP (a ≤ ·)).sum

theorem gw_append (l r : List ℕ) : gw Q (l ++ r) = Q ^ cross l r * (gw Q l * gw Q r) := by
  induction l with
  | nil => simp [cross, gw]
  | cons a l ih =>
    have h : cross (a :: l) r = r.countP (a ≤ ·) + cross l r := by simp [cross]
    rw [List.cons_append, gw, ih, gw, List.countP_append, h, pow_add, pow_add]
    ring

theorem cross_perm {l l' r r' : List ℕ} (h : l.Perm l') (h' : r.Perm r') :
    cross l r = cross l' r' := by
  unfold cross
  simp only [h'.countP_eq]
  exact (h.map _).sum_eq

/-- `1 + Q + ⋯ + Q^{m−1}`. -/
def qn (m : ℕ) : K := ∑ i ∈ range m, Q ^ i

theorem sum_pow_card_gt (S : Finset ℕ) :
    ∑ a ∈ S, Q ^ (S.filter (a < ·)).card = qn Q S.card := by
  induction S using Finset.induction_on_max with
  | empty => simp [qn]
  | insert a s h ih =>
    have ha : a ∉ s := fun h' => lt_irrefl _ (h a h')
    rw [sum_insert ha, card_insert_of_notMem ha, qn, sum_range_succ']
    have h1 : (insert a s).filter (a < ·) = ∅ := by
      refine filter_eq_empty_iff.2 fun x hx => ?_
      rcases mem_insert.1 hx with rfl | hx
      · exact lt_irrefl _
      · exact not_lt_of_gt (h x hx)
    have h2 : ∑ x ∈ s, Q ^ ((insert a s).filter (x < ·)).card = Q * qn Q s.card := by
      rw [← ih, mul_sum]
      refine sum_congr rfl fun x hx => ?_
      rw [filter_insert, if_pos (h x hx), card_insert_of_notMem fun h' => ha (mem_filter.1 h').1,
        pow_succ']
    rw [h1, h2, card_empty, pow_zero, add_comm, qn, mul_sum]
    simp only [pow_succ']

theorem sum_chi (d : ℕ) : ∀ (n : ℕ) (S : Finset ℕ), S.card = n → S ⊆ range d →
    sumW d n (fun w => gw Q w * chi S.val w) = ∏ k ∈ range n, qn Q (k + 1)
  | 0, S, h, _ => by simp [sumW, gw, chi, Finset.card_eq_zero.1 h]
  | n + 1, S, h, hS => by
    have h1 : ∀ a ∈ range d, sumW d n (fun w => gw Q (a :: w) * chi S.val (a :: w))
        = if a ∈ S then Q ^ (S.filter (a < ·)).card * ∏ k ∈ range n, qn Q (k + 1) else 0 := by
      intro a _
      split_ifs with ha
      · rw [← sum_chi d n (S.erase a) (by rw [card_erase_of_mem ha]; omega)
          ((erase_subset _ _).trans hS), ← sumW_mul]
        refine sumW_congr fun w _ => ?_
        rw [chi_cons, if_pos (Finset.mem_def.1 ha), ← Finset.erase_val, gw]
        by_cases hw : (w : Multiset ℕ) = (S.erase a).val
        · have h2 : w.countP (a ≤ ·) = (S.filter (a < ·)).card := by
            rw [← Multiset.coe_countP, hw, Multiset.countP_eq_card_filter, ← Finset.filter_val,
              Finset.card_val]
            congr 1
            ext x
            simp only [mem_filter, mem_erase]
            constructor
            · rintro ⟨⟨h3, h4⟩, h5⟩; exact ⟨h4, lt_of_le_of_ne h5 (Ne.symm h3)⟩
            · rintro ⟨h4, h5⟩; exact ⟨⟨h5.ne', h4⟩, h5.le⟩
          rw [h2]; ring
        · rw [chi, if_neg hw]; ring
      · rw [← sumW_zero d n]
        refine sumW_congr fun w _ => ?_
        rw [chi_cons, if_neg (fun h' => ha (Finset.mem_def.2 h')), mul_zero]
    rw [sumW, sum_congr rfl h1, ← sum_filter, filter_mem_eq_inter, inter_eq_right.2 hS, ← sum_mul,
      sum_pow_card_gt, h, prod_range_succ, mul_comm]

/-- The differences `l₁ − l₂, l₂ − l₃, …, l_r`. -/
def gap : List ℕ → List ℕ
  | [] => []
  | [a] => [a]
  | a :: b :: l => (a - b) :: gap (b :: l)

/-- The sum of `front` over all words is the product of the quantum factorials of the gaps. -/
theorem sum_front (d : ℕ) : ∀ (l : List ℕ) (a : ℕ), (a :: l).Pairwise (· ≥ ·) → a ≤ d →
    sumW d a (fun w => gw Q w * front (a :: l) w)
      = ((gap (a :: l)).map fun z => ∏ k ∈ range z, qn Q (k + 1)).prod
  | [], a, _, hd => by
    have := sum_chi Q d a (range a) (card_range a) (range_subset_range.2 hd)
    simpa [gap, front] using this
  | b :: l, a, hl, hd => by
    have hab : b ≤ a := (List.pairwise_cons.1 hl).1 b (by simp)
    have hl' := (List.pairwise_cons.1 hl).2
    rw [gap, List.map_cons, List.prod_cons, ← sum_front d l b hl' (hab.trans hd),
      ← sum_chi Q d (a - b) (Finset.Ico b a) (by simp)
        fun x hx => mem_range.2 ((mem_Ico.1 hx).2.trans_le hd)]
    conv_lhs => rw [show sumW d a = sumW (K := K) d (a - b + b) by rw [Nat.sub_add_cancel hab]]
    rw [sumW_append, mul_comm, ← sumW_mul]
    refine sumW_congr fun p hp => ?_
    rw [mul_comm, ← sumW_mul]
    refine sumW_congr fun x hx => ?_
    rw [front, List.take_append_of_le_length hp.ge, List.take_of_length_le hp.le,
      List.drop_append_of_le_length hp.ge, List.drop_of_length_le hp.le, List.nil_append, gw_append]
    by_cases h1 : (p : Multiset ℕ) = Multiset.Ico b a
    · by_cases h2 : front (K := K) (b :: l) x = 0
      · rw [h2]; ring
      · have h3 := front_support l b x hl' hx h2
        have h4 : cross p x = 0 := by
          unfold cross
          refine List.sum_eq_zero fun y hy => ?_
          obtain ⟨z, hz, rfl⟩ := List.mem_map.1 hy
          refine List.countP_eq_zero.2 fun t ht => ?_
          have h5 : z ∈ Multiset.Ico b a := h1 ▸ Multiset.mem_coe.2 hz
          have h6 : t ∈ Multiset.range b := h3 ▸ Multiset.mem_coe.2 ht
          have := (Multiset.mem_Ico.1 h5).1
          have := Multiset.mem_range.1 h6
          simp; omega
        rw [h4, pow_zero]
        show _ = gw Q p * chi (Multiset.Ico b a) p * _
        ring
    · show _ = gw Q p * chi (Multiset.Ico b a) p * _
      rw [chi, if_neg h1]; ring

/-! ### The value -/

/-- Gather the ends of the rows, then do the same after the front. -/
def hL (p : ℕ) : List ℕ → List ℕ
  | [] => []
  | a :: l => hL (p + a) l ++ gL p (a :: l)

theorem hL_map (n : ℕ) : ∀ (l : List ℕ) (p : ℕ), (hL p l).map (· + n) = hL (p + n) l
  | [], _ => rfl
  | a :: l, p => by
    rw [hL, hL, List.map_append, hL_map n l, gL_map, show p + a + n = p + n + a by omega]

theorem act_zeta_eq_zero (L l w : List ℕ) (h : ¬ w.Perm (wd l)) : act Q L (zeta (K := K) l) w = 0 := by
  have h1 := act_congr Q L (zeta l) (fun _ => 0 * 0) w fun w' hw' => by
    rw [zeta_eq_ite, if_neg fun ht => h (hw'.symm.trans (IsTab.perm ht)), zero_mul]
  rw [h1, act_smul]; simp

/-- **`⟨h ζ_l, ζ_l⟩` is a unit** when `Q` and the sums `1 + Q + ⋯ + Q^{m−1}`, for `m` up to the
differences of the row lengths, are units. -/
theorem isUnit_value (hQ : IsUnit Q) (d : ℕ) : ∀ l : List ℕ, l.Pairwise (· ≥ ·) → (∀ a ∈ l, a ≤ d) →
    (∀ z ∈ gap l, ∀ m, 1 ≤ m → m ≤ z → IsUnit (qn Q m)) →
    IsUnit (pair Q d l.sum (act Q (hL 0 l) (zeta l)) (zeta l))
  | [], _, _, _ => by simp [pair, sumW, hL, act, zeta, gw]
  | a :: l, hl, hd, hu => by
    have hl' := (List.pairwise_cons.1 hl).2
    have hgap : ∀ z ∈ gap l, z ∈ gap (a :: l) := by
      intro z hz
      match l, hz with
      | b :: l, hz => exact List.mem_cons_of_mem _ hz
    have ih := isUnit_value hQ d l hl' (fun x hx => hd x (by simp [hx])) fun z hz =>
      hu z (hgap z hz)
    obtain ⟨c, hc, hZ⟩ := gather_eval hQ l a hl
    set Z := act Q (gL 0 (a :: l)) (zeta (K := K) (a :: l)) with hZdef
    have hrows : Rows Q (0 + a) l Z := rows_gather l a 0 _ hl (zeta_rows Q (a :: l))
    -- the sum over the part after the front
    have h1 : ∀ f : List ℕ, f.length = a →
        pair Q d l.sum (act Q (hL 0 l) fun r => Z (f ++ r)) (zeta l)
          = c * front (a :: l) f * pair Q d l.sum (act Q (hL 0 l) (zeta l)) (zeta l) := by
      intro f hf
      rw [pair_act, pair_act, ← hZ f hf, pair, pair, ← sumW_mul]
      refine sumW_congr fun w _ => ?_
      by_cases hw : w.Perm (wd l)
      · have h2 := Rows.eq_mul_zeta (Q := Q) l w (fun r => Z (f ++ r))
          (Rows.shift (by rw [hf]; exact hrows)) hw
        beta_reduce at h2
        rw [h2]; ring
      · rw [act_zeta_eq_zero Q _ l w hw]; ring
    have h3 : pair Q d (a :: l).sum (act Q (hL 0 (a :: l)) (zeta (a :: l))) (zeta (a :: l))
        = Q ^ cross (dn a) (wd l) * c * pair Q d l.sum (act Q (hL 0 l) (zeta l)) (zeta l)
          * sumW d a fun f => gw Q f * front (a :: l) f := by
      rw [hL, act_append, ← hZdef, pair, List.sum_cons, sumW_append, ← sumW_mul]
      refine sumW_congr fun f hf => ?_
      have h4 : ∀ r, act Q (hL (0 + a) l) Z (f ++ r) = act Q (hL 0 l) (fun r => Z (f ++ r)) r := by
        intro r
        rw [← hL_map, ← hf]; exact act_shift Q f _ Z r
      by_cases hfr : (f : Multiset ℕ) = Multiset.range a
      · have h5 : sumW d l.sum (fun r => gw Q (f ++ r) * act Q (hL (0 + a) l) Z (f ++ r)
              * zeta (a :: l) (f ++ r))
            = Q ^ cross (dn a) (wd l) * gw Q f
              * pair Q d l.sum (act Q (hL 0 l) fun r => Z (f ++ r)) (zeta l) := by
          rw [pair, ← sumW_mul]
          refine sumW_congr fun r _ => ?_
          rw [zeta_append a l f r hf, chi, if_pos hfr, h4, gw_append, zeta_eq_ite]
          split_ifs with hr
          · rw [cross_perm (Multiset.coe_eq_coe.1 (hfr.trans (coe_dn a).symm)) hr.perm]; ring
          · ring
        rw [h5, h1 f hf]; ring
      · have h5 : front (K := K) (a :: l) f = 0 := by
          by_contra hc; exact hfr (front_support l a f hl hf hc)
        rw [h5, mul_zero, mul_zero, ← sumW_zero d l.sum]
        refine sumW_congr fun r _ => ?_
        rw [zeta_append a l f r hf, chi, if_neg hfr]; ring
    rw [h3, sum_front Q d l a hl (hd a (by simp))]
    refine (((hQ.pow _).mul hc).mul ih).mul (List.prod_isUnit_iff.2 fun x hx => ?_)
    obtain ⟨z, hz, rfl⟩ := List.mem_map.1 hx
    refine IsUnit.prod_iff.2 fun k hk => ?_
    exact hu z hz (k + 1) (by omega) (mem_range.1 hk)

end QOU.BraidKnot.RowWords
