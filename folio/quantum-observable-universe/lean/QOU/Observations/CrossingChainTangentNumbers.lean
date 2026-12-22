import QOU.Observations.QCltMarkovTopWindowCumulant
import QOU.Observations.TangentNumberChordRecursion

/-!
# Crossing chains of chords are counted by the tangent numbers

A *crossing chain* is a word on `k` letters, each used twice, in which the chords of consecutive letters
interleave (`IsCrossChain`, `QCltMarkovTopWindow`). Its count `N_k = crossChain k` is the last factor
left open in the top window of the q-CLT cumulants, `W_{2k}(k) = (-1)^{k-1} (1 - ε²) N_k`.

## Main results

* `crossChain_tangent`: **`2^m N_{m+1} = (m + 1) T_{2m+1}`**, `T` the tangent numbers (the odd Euler
  zigzag numbers of the Seidel–Entringer triangle, `zigzag`).
* `crossChain_eq_topCoeff`: `N_k = k T_{2k-1} / 2^{k-1}` for every `k ≥ 1`, which was checked by exact
  computation for `k ≤ 11` before.
* `topWindow_tangent`: hence `W_{2k}(k) = (-1)^{k-1} (1 - ε²) k T_{2k-1} / 2^{k-1}` when `δ ε = 1`.

## Why it holds

Take away the last chord of a chain. What is left is a shorter chain, and the last chord can be put back
in exactly the places where it separates the two ends of the chord before it. If the last chord has `j`
end points between its ends and `r + p` outside, the number of ways depends only on `j`: a new end
inside and a new end outside are chosen freely. Summing over the choices gives the recursion `chord` of
`TangentNumberChordRecursion` (`cc_succ`, `cc_eq_chord`). A linear word is a circular chain with a cut,
and the symmetry `j ↔ 2k - j` turns the number of cuts into the factor `k + 1` (`crossChain_eq`). The
recursion is solved there by the functional equation of `tanh`.

`-- Ref:` the count is OEIS A002105 times `k`; the triangle is Seidel's (1877) and Entringer's (1966).
-/

namespace QOU.Observations.CrossingChainTangentNumbers

open Finset
open QOU.Observations.QCltMarkovTopWindow
open QOU.Observations.TangentNumberChordRecursion

section Words

open QOU.Observations.QCltMarkovCumulantsAllOrders

theorem wsum_append' {ι : Type*} [Fintype ι] (a b : ℕ) (f : List ι → ℤ) :
    wsum (a + b) f = wsum a (fun x => wsum b (fun y => f (x ++ y))) := by
  induction a generalizing f with
  | zero => simp [wsum]
  | succ a ih => rw [show a + 1 + b = (a + b) + 1 by omega]; simp only [wsum, ih, List.cons_append]

/-- **Splitting at the first occurrence of `t`.** -/
theorem wsum_first {ι : Type*} [Fintype ι] [DecidableEq ι] (t : ι) (N : ℕ) (g : List ι → ℤ)
    (hg : ∀ l, t ∉ l → g l = 0) :
    wsum N g = ∑ p ∈ range N, wsum p (fun A => wsum (N - 1 - p)
      (fun D => if t ∈ A then 0 else g (A ++ t :: D))) := by
  induction N generalizing g with
  | zero => simp [wsum, hg]
  | succ N ih =>
    rw [sum_range_succ']
    have h0 : wsum 0 (fun A => wsum (N + 1 - 1 - 0)
        (fun D => if t ∈ A then 0 else g (A ++ t :: D))) = wsum N (fun D => g (t :: D)) := by
      simp [wsum]
    rw [h0, show wsum (N + 1) g = ∑ b, wsum N (fun l => g (b :: l)) from rfl,
      ← add_sum_erase univ _ (mem_univ t), add_comm]
    congr 1
    have h1 : ∀ p ∈ range N, wsum (p + 1) (fun A => wsum (N + 1 - 1 - (p + 1))
        (fun D => if t ∈ A then 0 else g (A ++ t :: D)))
        = ∑ b ∈ univ.erase t, wsum p (fun A => wsum (N - 1 - p)
            (fun D => if t ∈ A then 0 else g (b :: (A ++ t :: D)))) := by
      intro p _
      rw [show N + 1 - 1 - (p + 1) = N - 1 - p by omega]
      simp only [wsum]
      rw [← add_sum_erase univ _ (mem_univ t)]
      have : wsum p (fun l => wsum (N - 1 - p)
          (fun D => if t ∈ t :: l then 0 else g (t :: l ++ t :: D))) = 0 := by
        simp only [List.mem_cons_self, if_true, wsum_eq_zero _ (fun _ _ => rfl)]
      rw [this, zero_add]
      refine sum_congr rfl (fun b hb => ?_)
      have hb' : t ≠ b := fun h => (mem_erase.mp hb).1 h.symm
      simp only [List.mem_cons, hb', false_or, List.cons_append]
    rw [sum_congr rfl h1, sum_comm]
    refine sum_congr rfl (fun b hb => ?_)
    have hb' : t ≠ b := fun h => (mem_erase.mp hb).1 h.symm
    exact ih _ (fun l hl => hg _ (by simp [hb', hl]))

variable {n : ℕ}

/-- `l` is a crossing chain on the first `k` letters of `Fin n`. -/
def Ch (k : ℕ) (l : List (Fin n)) : Prop :=
  (∀ i : Fin n, l.count i = if i.val < k then 2 else 0) ∧
    ∀ i j : Fin n, j.val = i.val + 1 → j.val < k → crosses l i j = true

instance (k : ℕ) (l : List (Fin n)) : Decidable (Ch k l) := by unfold Ch; infer_instance

theorem filter_pair {s t : Fin n} (A : List (Fin n)) (h : t ∉ A) :
    A.filter (fun x => decide (x = s) || decide (x = t)) = List.replicate (A.count s) s := by
  rw [← List.filter_beq]
  refine List.filter_congr (fun x hx => ?_)
  have : x ≠ t := fun e => h (e ▸ hx)
  by_cases hs : x = s <;> simp [this, hs]

/-- Two chords cross exactly when one end of the first lies strictly inside the second. -/
theorem crosses_iff {s t : Fin n} (hst : s ≠ t) (A B C : List (Fin n))
    (hA : t ∉ A) (hB : t ∉ B) (hC : t ∉ C) (h2 : (A ++ B ++ C).count s = 2) :
    crosses (A ++ t :: (B ++ t :: C)) s t = true ↔ B.count s = 1 := by
  have e : (A ++ t :: (B ++ t :: C)).filter (fun x => decide (x = s) || decide (x = t))
      = List.replicate (A.count s) s ++ t :: (List.replicate (B.count s) s
          ++ t :: List.replicate (C.count s) s) := by
    simp only [List.filter_append, List.filter_cons, decide_true, Bool.or_true, if_true,
      filter_pair A hA, filter_pair B hB, filter_pair C hC]
  simp only [crosses, e]
  simp only [List.count_append] at h2
  generalize A.count s = a at *
  generalize B.count s = b at *
  generalize C.count s = c at *
  have ha : a ≤ 2 := by omega
  have hb : b ≤ 2 := by omega
  obtain rfl : c = 2 - a - b := by omega
  have hts : t ≠ s := hst.symm
  interval_cases a <;> interval_cases b <;> simp_all [List.replicate]

/-- Removing the last chord. -/
theorem Ch_insert (k : ℕ) (s t : Fin n) (hs : s.val = k) (ht : t.val = k + 1)
    (A B C : List (Fin n)) :
    Ch (k + 2) (A ++ t :: (B ++ t :: C)) ↔ Ch (k + 1) (A ++ B ++ C) ∧ B.count s = 1 := by
  have hst : s ≠ t := fun h => by rw [h] at hs; omega
  have hcount : ∀ i, (A ++ t :: (B ++ t :: C)).count i
      = (A ++ B ++ C).count i + if i = t then 2 else 0 := by
    intro i
    simp only [List.count_append, List.count_cons, beq_iff_eq]
    by_cases h : i = t
    · subst h; simp; omega
    · simp [h, Ne.symm h]; omega
  have hcr : ∀ i j : Fin n, i ≠ t → j ≠ t →
      crosses (A ++ t :: (B ++ t :: C)) i j = crosses (A ++ B ++ C) i j := by
    intro i j hi hj
    simp only [crosses, List.filter_append, List.filter_cons, Ne.symm hi, Ne.symm hj, decide_false,
      Bool.or_self, Bool.false_eq_true, if_false, List.append_assoc]
  constructor
  · rintro ⟨h1, h2⟩
    have hc : ∀ i : Fin n, (A ++ B ++ C).count i = if i.val < k + 1 then 2 else 0 := by
      intro i
      have := h1 i
      rw [hcount] at this
      by_cases h : i = t
      · subst h; rw [if_pos rfl, if_pos (by omega)] at this; rw [if_neg (by omega)]; omega
      · have h' : i.val ≠ k + 1 := fun e => h (Fin.ext (by omega))
        rw [if_neg h] at this
        rw [add_zero] at this
        rw [this]; exact if_congr (by omega) rfl rfl
    have ht0 := hc t
    rw [if_neg (by omega), List.count_eq_zero] at ht0
    simp only [List.mem_append, not_or] at ht0
    refine ⟨⟨hc, fun i j hij hj => ?_⟩, ?_⟩
    · rw [← hcr i j (fun e => by rw [e] at hij; omega) (fun e => by rw [e] at hj; omega)]
      exact h2 i j hij (by omega)
    · exact (crosses_iff hst A B C ht0.1.1 ht0.1.2 ht0.2 (by rw [hc s, if_pos (by omega)])).mp
        (h2 s t (by omega) (by omega))
  · rintro ⟨⟨h1, h2⟩, h3⟩
    have ht0 := h1 t
    rw [if_neg (by omega), List.count_eq_zero] at ht0
    simp only [List.mem_append, not_or] at ht0
    refine ⟨fun i => ?_, fun i j hij hj => ?_⟩
    · rw [hcount, h1]
      by_cases h : i = t
      · subst h; rw [if_neg (by omega), if_pos rfl, if_pos (by omega)]
      · have h' : i.val ≠ k + 1 := fun e => h (Fin.ext (by omega))
        rw [if_neg h, add_zero]; exact if_congr (by omega) rfl rfl
    · by_cases h : j = t
      · obtain rfl : i = s := Fin.ext (by rw [h] at hij; omega)
        rw [h]
        exact (crosses_iff hst A B C ht0.1.1 ht0.1.2 ht0.2 (by rw [h1, if_pos (by omega)])).mpr h3
      · have h' : j.val ≠ k + 1 := fun e => h (Fin.ext (by omega))
        rw [hcr i j (fun e => by rw [e] at hij; omega) h]
        exact h2 i j hij (by omega)

/-- The number of crossing chains with `p`, `j`, `r` letters before, between and after the two
occurrences of the last letter `t`. -/
def cc (k : ℕ) (t : Fin n) (p j r : ℕ) : ℤ :=
  wsum p (fun A => wsum j (fun B => wsum r (fun C =>
    if Ch (k + 1) (A ++ t :: (B ++ t :: C)) then 1 else 0)))

/-- With `s` occurring twice in `A ++ B ++ C`, one occurrence in `B` leaves the other in `A` or `C`. -/
theorem split_indicator (k : ℕ) (s : Fin n) (hs : s.val = k) (A B C : List (Fin n)) :
    (if Ch (k + 1) (A ++ B ++ C) ∧ B.count s = 1 then (1 : ℤ) else 0)
      = (if Ch (k + 1) (A ++ B ++ C) ∧ s ∈ A ∧ s ∈ B then 1 else 0)
        + (if Ch (k + 1) (A ++ B ++ C) ∧ s ∈ B ∧ s ∈ C then 1 else 0) := by
  by_cases h : Ch (k + 1) (A ++ B ++ C)
  · have h2 := h.1 s
    rw [if_pos (by omega)] at h2
    simp only [List.count_append] at h2
    simp only [h, true_and, ← List.count_pos_iff]
    split_ifs <;> first | rfl | (exfalso; omega)
  · simp only [h, false_and, if_false, add_zero]

/-- A chain word with `s` in the first slot more than once is not a chain. -/
theorem not_Ch_of_three (k : ℕ) (s : Fin n) (hs : s.val = k) (A B C : List (Fin n)) (h : s ∈ A) :
    ¬ Ch (k + 1) (A ++ s :: (B ++ s :: C)) := by
  intro hc
  have h2 := hc.1 s
  rw [if_pos (by omega)] at h2
  have := List.count_pos_iff.mpr h
  simp only [List.count_append, List.count_cons_self] at h2
  omega

theorem not_Ch_of_three' (k : ℕ) (s : Fin n) (hs : s.val = k) (A B C : List (Fin n)) (h : s ∈ B) :
    ¬ Ch (k + 1) (A ++ s :: (B ++ s :: C)) := by
  intro hc
  have h2 := hc.1 s
  rw [if_pos (by omega)] at h2
  have := List.count_pos_iff.mpr h
  simp only [List.count_append, List.count_cons_self] at h2
  omega

/-- The second-last chord has one end before and one end inside the last chord. -/
theorem case_before (k : ℕ) (s : Fin n) (hs : s.val = k) (p j r : ℕ) :
    wsum p (fun A => wsum j (fun B => wsum r (fun C =>
        if Ch (k + 1) (A ++ B ++ C) ∧ s ∈ A ∧ s ∈ B then (1 : ℤ) else 0)))
      = ∑ i ∈ range p, ∑ b ∈ range j, cc k s i (p - 1 - i + b) (j - 1 - b + r) := by
  rw [wsum_first s p _ (fun A hA => by simp only [hA, false_and, and_false, if_false,
    wsum_eq_zero _ (fun _ _ => rfl)])]
  refine sum_congr rfl (fun i _ => ?_)
  simp only [cc, wsum_append']
  rw [← wsum_sum]
  refine wsum_congr _ (fun A1 _ => ?_)
  rw [← wsum_sum]
  refine wsum_congr _ (fun A2 _ => ?_)
  by_cases h1 : s ∈ A1
  · rw [if_pos h1]
    exact (sum_eq_zero (fun b _ => wsum_eq_zero _ (fun B1 _ => wsum_eq_zero _ (fun B2 _ =>
      wsum_eq_zero _ (fun C _ => if_neg (not_Ch_of_three k s hs A1 _ _ h1)))))).symm
  rw [if_neg h1, wsum_first s j _ (fun B hB => by simp only [hB, and_false, if_false,
    wsum_eq_zero _ (fun _ _ => rfl)])]
  refine sum_congr rfl (fun b _ => wsum_congr _ (fun B1 _ => wsum_congr _ (fun B2 _ => ?_)))
  by_cases h2 : s ∈ B1
  · rw [if_pos h2]
    exact (wsum_eq_zero _ (fun C _ => if_neg (not_Ch_of_three' k s hs A1 _ _ (by simp [h2])))).symm
  rw [if_neg h2]
  refine wsum_congr _ (fun C _ => if_congr ?_ rfl rfl)
  simp [List.append_assoc]

/-- The second-last chord has one end inside and one end after the last chord. -/
theorem case_after (k : ℕ) (s : Fin n) (hs : s.val = k) (p j r : ℕ) :
    wsum p (fun A => wsum j (fun B => wsum r (fun C =>
        if Ch (k + 1) (A ++ B ++ C) ∧ s ∈ B ∧ s ∈ C then (1 : ℤ) else 0)))
      = ∑ b ∈ range j, ∑ i ∈ range r, cc k s (p + b) (j - 1 - b + i) (r - 1 - i) := by
  simp only [cc, wsum_append']
  have : ∀ A : List (Fin n), wsum j (fun B => wsum r (fun C =>
        if Ch (k + 1) (A ++ B ++ C) ∧ s ∈ B ∧ s ∈ C then (1 : ℤ) else 0))
      = ∑ b ∈ range j, ∑ i ∈ range r, wsum b (fun B1 => wsum (j - 1 - b) (fun B2 =>
          wsum i (fun C1 => wsum (r - 1 - i) (fun C2 =>
            if Ch (k + 1) (A ++ B1 ++ s :: (B2 ++ C1 ++ s :: C2)) then (1 : ℤ) else 0)))) := by
    intro A
    rw [wsum_first s j _ (fun B hB => by simp only [hB, false_and, and_false, if_false,
      wsum_eq_zero _ (fun _ _ => rfl)])]
    refine sum_congr rfl (fun b _ => ?_)
    rw [← wsum_sum]
    refine wsum_congr _ (fun B1 _ => ?_)
    rw [← wsum_sum]
    refine wsum_congr _ (fun B2 _ => ?_)
    by_cases h1 : s ∈ B1
    · rw [if_pos h1]
      exact (sum_eq_zero (fun i _ => wsum_eq_zero _ (fun C1 _ => wsum_eq_zero _ (fun C2 _ =>
        if_neg (not_Ch_of_three k s hs (A ++ B1) _ _ (by simp [h1])))))).symm
    rw [if_neg h1, wsum_first s r _ (fun C hC => by simp only [hC, and_false, if_false])]
    refine sum_congr rfl (fun i _ => wsum_congr _ (fun C1 _ => wsum_congr _ (fun C2 _ => ?_)))
    by_cases h2 : s ∈ C1
    · rw [if_pos h2, if_neg (not_Ch_of_three' k s hs (A ++ B1) _ _ (by simp [h2]))]
    rw [if_neg h2]
    refine if_congr ?_ rfl rfl
    simp [List.append_assoc]
  simp only [this, wsum_sum]

/-- **One chord at a time.** -/
theorem cc_succ (k : ℕ) (s t : Fin n) (hs : s.val = k) (ht : t.val = k + 1) (p j r : ℕ) :
    cc (k + 1) t p j r
      = ∑ i ∈ range p, ∑ b ∈ range j, cc k s i (p - 1 - i + b) (j - 1 - b + r)
        + ∑ b ∈ range j, ∑ i ∈ range r, cc k s (p + b) (j - 1 - b + i) (r - 1 - i) := by
  rw [← case_before k s hs, ← case_after k s hs]
  simp only [← wsum_add]
  refine wsum_congr _ (fun A _ => wsum_congr _ (fun B _ => wsum_congr _ (fun C _ => ?_)))
  rw [← split_indicator k s hs A B C]
  exact if_congr (Ch_insert k s t hs ht A B C) rfl rfl

/-- **The refined count depends only on the inner length**, and is the chord recursion. -/
theorem cc_eq_chord (k : ℕ) (t : Fin n) (ht : t.val = k) (p j r : ℕ) (h : p + j + r = 2 * k) :
    cc k t p j r = chord k j := by
  induction k generalizing t p j r with
  | zero =>
    obtain ⟨rfl, rfl, rfl⟩ : p = 0 ∧ j = 0 ∧ r = 0 := by omega
    have : Ch 1 ([] ++ t :: ([] ++ t :: [])) := by
      refine ⟨fun i => ?_, fun i j hij hj => by omega⟩
      by_cases hi : i = t
      · subst hi; rw [if_pos (by omega)]; simp
      · rw [if_neg (fun h => hi (Fin.ext (by omega)))]
        simp [Ne.symm hi]
    simp only [cc, wsum, chord, if_pos this, if_true]
  | succ k ih =>
    have hk : k < n := by have := t.isLt; omega
    rw [cc_succ k ⟨k, hk⟩ t rfl ht, chord]
    have e1 : ∑ i ∈ range p, ∑ b ∈ range j, cc k ⟨k, hk⟩ i (p - 1 - i + b) (j - 1 - b + r)
        = ∑ d ∈ range j, ∑ e ∈ range p, chord k (d + (r + e)) := by
      rw [sum_comm, ← sum_range_reflect]
      refine sum_congr rfl (fun d hd => sum_congr rfl (fun i hi => ?_))
      rw [mem_range] at hd hi
      rw [ih _ rfl _ _ _ (by omega), ← chord_symm k _ (by omega)]
      congr 1; omega
    have e2 : ∑ b ∈ range j, ∑ i ∈ range r, cc k ⟨k, hk⟩ (p + b) (j - 1 - b + i) (r - 1 - i)
        = ∑ d ∈ range j, ∑ e ∈ range r, chord k (d + e) := by
      rw [← sum_range_reflect]
      refine sum_congr rfl (fun d hd => sum_congr rfl (fun i hi => ?_))
      rw [mem_range] at hd hi
      rw [ih _ rfl _ _ _ (by omega)]
      congr 1; omega
    rw [e1, e2, add_comm, ← sum_add_distrib]
    refine sum_congr rfl (fun d _ => ?_)
    rw [show 2 * k + 2 - j = r + p by omega, sum_range_add]

theorem Ch_iff_isCrossChain {k : ℕ} (l : List (Fin (k + 1))) : IsCrossChain l ↔ Ch (k + 1) l := by
  refine and_congr (forall_congr' fun i => by rw [if_pos i.isLt])
    (forall_congr' fun i => forall_congr' fun j => ?_)
  exact ⟨fun h hij _ => h hij, fun h hij => h hij j.isLt⟩

/-- `N_{k+1} = (k + 1) S_k`: a linear word is a circular chain with a cut. -/
theorem crossChain_eq (k : ℕ) : crossChain (k + 1) = (k + 1) * chordTotal k := by
  have hs : (Fin.last k).val = k := rfl
  have h1 : crossChain (k + 1)
      = ∑ p ∈ range (2 * k + 2), ∑ j ∈ range (2 * k + 1 - p), chord k j := by
    rw [crossChain, show 2 * (k + 1) = 2 * k + 2 by ring, wsum_first (Fin.last k)]
    · refine sum_congr rfl (fun p hp => ?_)
      rw [mem_range] at hp
      have : ∀ A : List (Fin (k + 1)), wsum (2 * k + 2 - 1 - p) (fun D =>
            if Fin.last k ∈ A then (0 : ℤ)
            else if IsCrossChain (A ++ Fin.last k :: D) then 1 else 0)
          = ∑ j ∈ range (2 * k + 1 - p), wsum j (fun B => wsum (2 * k - p - j) (fun C =>
              if Ch (k + 1) (A ++ Fin.last k :: (B ++ Fin.last k :: C)) then (1 : ℤ) else 0)) := by
        intro A
        by_cases hA : Fin.last k ∈ A
        · simp only [if_pos hA]
          rw [wsum_eq_zero _ (fun _ _ => rfl)]
          exact (sum_eq_zero (fun j _ => wsum_eq_zero _ (fun B _ => wsum_eq_zero _ (fun C _ =>
            if_neg (not_Ch_of_three k _ hs A _ _ hA))))).symm
        simp only [if_neg hA]
        rw [wsum_first (Fin.last k)]
        · refine sum_congr (by congr 1) (fun j _ => wsum_congr _ (fun B _ => ?_))
          rw [show 2 * k + 2 - 1 - p - 1 - j = 2 * k - p - j by omega]
          refine wsum_congr _ (fun C _ => ?_)
          by_cases hB : Fin.last k ∈ B
          · rw [if_pos hB, if_neg (not_Ch_of_three' k _ hs A _ _ hB)]
          · rw [if_neg hB]; exact if_congr (Ch_iff_isCrossChain _) rfl rfl
        · intro D hD
          refine if_neg (fun h => ?_)
          have := h.1 (Fin.last k)
          simp [List.count_eq_zero.mpr hA, List.count_eq_zero.mpr hD] at this
      simp only [this, wsum_sum]
      refine sum_congr rfl (fun j hj => ?_)
      rw [mem_range] at hj
      exact cc_eq_chord k (Fin.last k) hs p j (2 * k - p - j) (by omega)
    · intro l hl
      refine if_neg (fun h => ?_)
      have := h.1 (Fin.last k)
      rw [List.count_eq_zero.mpr hl] at this
      omega
  have h2 : ∑ p ∈ range (2 * k + 2), ∑ j ∈ range (2 * k + 1 - p), chord k j
      = ∑ j ∈ range (2 * k + 1), ((2 * k + 1 - j : ℕ) : ℤ) * chord k j := by
    rw [sum_comm' (t' := range (2 * k + 1)) (s' := fun j => range (2 * k + 1 - j))
      (by intro p j; simp only [mem_range]; omega)]
    exact sum_congr rfl (fun j _ => by rw [sum_const, card_range, nsmul_eq_mul])
  have h3 : ∑ j ∈ range (2 * k + 1), ((2 * k + 1 - j : ℕ) : ℤ) * chord k j
      = ∑ j ∈ range (2 * k + 1), ((j + 1 : ℕ) : ℤ) * chord k j := by
    rw [← sum_range_reflect]
    refine sum_congr rfl (fun j hj => ?_)
    rw [mem_range] at hj
    rw [show 2 * k + 1 - 1 - j = 2 * k - j by omega, chord_symm k j (by omega),
      show 2 * k + 1 - (2 * k - j) = j + 1 by omega]
  have h4 : 2 * crossChain (k + 1) = 2 * ((k + 1) * chordTotal k) := by
    rw [h1, h2, two_mul]
    nth_rewrite 2 [h3]
    rw [← sum_add_distrib, chordTotal, mul_sum, mul_sum]
    refine sum_congr rfl (fun j hj => ?_)
    rw [mem_range] at hj
    push_cast [show j ≤ 2 * k + 1 by omega]
    ring
  exact mul_left_cancel₀ two_ne_zero h4

/-- **Crossing chains are counted by the tangent numbers**: `2^m N_{m+1} = (m + 1) T_{2m+1}`. -/
theorem crossChain_tangent (m : ℕ) :
    2 ^ m * crossChain (m + 1) = (m + 1) * (zigzag (2 * m + 1) : ℤ) := by
  rw [crossChain_eq, ← chordTotal_eq]; ring

/-- **The top-window coefficient**: `N_k = k T_{2k-1} / 2^{k-1}` for every `k ≥ 1`. -/
theorem crossChain_eq_topCoeff (m : ℕ) : crossChain (m + 1) = (topCoeff (m + 1) : ℤ) := by
  have h := crossChain_tangent m
  have h' : ((m + 1) * zigzag (2 * m + 1) : ℕ) = (2 ^ m * crossChain (m + 1) : ℤ) := by
    rw [h]; push_cast; ring
  rw [topCoeff, show 2 * (m + 1) - 1 = 2 * m + 1 by omega, Nat.add_sub_cancel]
  push_cast
  push_cast at h'
  rw [h', Int.mul_ediv_cancel_left _ (by positivity)]

end Words

/-- **The top window of the q-CLT cumulants in closed form**, at `δ ε = 1`. -/
theorem topWindow_tangent {K : Type*} [Field K] {δ ε : K}
    (T : QOU.MathlibExt.TemperleyLiebMarkov.MarkovTower δ ε) (hε : δ * ε = 1) (m : ℕ) :
    topWindow T (m + 1) = (-1) ^ m * (1 - ε ^ 2) * (topCoeff (m + 1) : K) := by
  rw [topWindow_eq_crossChain T hε m, crossChain_eq_topCoeff, Int.cast_natCast]

end QOU.Observations.CrossingChainTangentNumbers
