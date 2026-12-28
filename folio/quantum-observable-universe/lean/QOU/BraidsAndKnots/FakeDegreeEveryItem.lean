import QOU.BraidsAndKnots.FakeDegreeParity

/-! # The fake degree at `-1` is not concentrated: the whole statement -/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.FakeDegreeParity

/-- When every row has at most one box, a word is forced: the next letter is the next row. -/
theorem forced_of_rows_le_one (lam : List ℕ) (h1 : ∀ r, row lam r ≤ 1) :
    ∀ (w : List ℕ) (j : ℕ), stepsOK lam (List.range j) w = true → w = List.range' j w.length := by
  intro w
  induction w with
  | nil => simp
  | cons a w ih =>
    intro j h
    simp only [stepsOK, Bool.and_eq_true, stepOK, decide_eq_true_eq, Bool.or_eq_true] at h
    obtain ⟨⟨⟨_, h2⟩, h3⟩, h4⟩ := h
    have c : ∀ x, (List.range j).count x = if x < j then 1 else 0 := fun x => by
      rw [List.Nodup.count List.nodup_range]; simp
    have ha : a = j := by
      have := h1 a
      rw [c] at h2
      have h5 : ¬ a < j := fun h => by rw [if_pos h] at h2; omega
      rcases h3 with h3 | h3
      · omega
      · rw [c, c, if_neg h5] at h3
        by_contra hne
        rw [if_neg (by omega)] at h3
        omega
    subst ha
    rw [← List.range_succ] at h4
    rw [List.length_cons, List.range'_succ, ← ih _ h4]

/-- If two tableaux of the same shape differ, the shape has two rows and a first row of length two. -/
theorem shape_of_two_tableaux (lam : List ℕ) (hanti : ∀ r, row lam (r + 1) ≤ row lam r)
    {v w : List ℕ} (hv : Tableau lam v) (hw : Tableau lam w) (hvw : v ≠ w) :
    2 ≤ row lam 0 ∧ 1 ≤ row lam 1 := by
  have hlen : ∀ {u : List ℕ}, Tableau lam u →
      u.length = ∑ r ∈ Finset.range lam.length, row lam r := fun {u} hu => by
    have hc := hu.2
    simp only [complete, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hc
    rw [length_eq_sum_count _ u (stepsOK_letters lam [] u hu.1)]
    exact Finset.sum_congr rfl fun r hr => hc r (Finset.mem_range.mp hr)
  have hcount : ∀ {u : List ℕ}, Tableau lam u → ∀ r, r < lam.length → u.count r = row lam r :=
    fun {u} hu r hr => by
      have hc := hu.2
      simp only [complete, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hc
      exact hc r hr
  refine ⟨?_, ?_⟩
  · by_contra h
    have hle : ∀ r, row lam r ≤ 1 := fun r => by
      induction r with
      | zero => omega
      | succ r ih => exact (hanti r).trans ih
    refine hvw ?_
    rw [forced_of_rows_le_one lam hle v 0 (by simpa using hv.1),
      forced_of_rows_le_one lam hle w 0 (by simpa using hw.1), hlen hv, hlen hw]
  · by_contra h
    have h0 : ∀ r, 1 ≤ r → row lam r = 0 := fun r hr => by
      induction r, hr using Nat.le_induction with
      | base => omega
      | succ r _ ih => have := hanti r; omega
    have hz : ∀ {u : List ℕ}, Tableau lam u → u = List.replicate u.length 0 := fun {u} hu => by
      refine List.eq_replicate_iff.2 ⟨rfl, fun a ha => ?_⟩
      by_contra ha0
      have := hcount hu a (stepsOK_letters lam [] u hu.1 a ha)
      rw [h0 a (by omega)] at this
      exact absurd ha (List.count_eq_zero.1 this)
    exact hvw (by rw [hz hv, hz hw, hlen hv, hlen hw])

/-- **The fake degree at `-1`, every item.** Let `lam` be a partition (positive, weakly decreasing
rows), and let the tableaux be given by their row words with the major index `maj`. There is more
than one tableau exactly when `lam` has at least two rows and a first row of length at least two.
Suppose so. (1) If `lam ≠ (2,2)`, there are tableaux of both parities of the major index, so
`|Σ (-1)^maj| < #tableaux` and the sum is not `(-1)^N #tableaux` for any `N`. (2) For `(2,2)` the two
tableaux have major index `2` and `4`, and the sum is `2 = (-1)² · 2`. -/
theorem fake_degree_every_item (lam : List ℕ) (hpos : ∀ a ∈ lam, 0 < a)
    (hanti : ∀ r, row lam (r + 1) ≤ row lam r) :
    (1 < (tableaux lam).card ↔ 1 ≤ row lam 1 ∧ 2 ≤ row lam 0) ∧
    (1 ≤ row lam 1 → 2 ≤ row lam 0 → lam ≠ [2, 2] →
      (∃ v ∈ tableaux lam, maj v % 2 = 0) ∧ (∃ w ∈ tableaux lam, maj w % 2 = 1) ∧
      |∑ w ∈ tableaux lam, (-1 : ℤ) ^ maj w| < (tableaux lam).card ∧
      ∀ N : ℕ, ∑ w ∈ tableaux lam, (-1 : ℤ) ^ maj w ≠ (-1) ^ N * (tableaux lam).card) ∧
    (tableaux [2, 2] = {[0, 0, 1, 1], [0, 1, 0, 1]} ∧ maj [0, 0, 1, 1] = 2 ∧ maj [0, 1, 0, 1] = 4 ∧
      ∑ w ∈ tableaux [2, 2], (-1 : ℤ) ^ maj w = 2 ∧ (tableaux [2, 2]).card = 2) := by
  have h22 : tableaux [2, 2] = {[0, 0, 1, 1], [0, 1, 0, 1]} := by decide
  have hopp : 1 ≤ row lam 1 → 2 ≤ row lam 0 → lam ≠ [2, 2] → ∃ v w, v ∈ tableaux lam ∧
      w ∈ tableaux lam ∧ (maj v + maj w) % 2 = 1 := fun h1 h0 hne => by
    obtain ⟨v, w, hv, hw, h⟩ := opposite_parity_tableaux lam hpos hanti h0 h1 hne
    exact ⟨v, w, (mem_tableaux _ _).2 hv, (mem_tableaux _ _).2 hw, h⟩
  refine ⟨⟨fun h => ?_, fun ⟨h1, h0⟩ => ?_⟩, fun h1 h0 hne => ?_, h22, rfl, rfl, ?_, ?_⟩
  · obtain ⟨v, hv, w, hw, hvw⟩ := Finset.one_lt_card.1 h
    exact (shape_of_two_tableaux lam hanti ((mem_tableaux _ _).1 hv) ((mem_tableaux _ _).1 hw)
      hvw).symm
  · by_cases hne : lam = [2, 2]
    · rw [hne, h22]; decide
    · obtain ⟨v, w, hv, hw, h⟩ := hopp h1 h0 hne
      exact Finset.one_lt_card.2 ⟨v, hv, w, hw, fun e => by rw [e] at h; omega⟩
  · obtain ⟨v, w, hv, hw, h⟩ := hopp h1 h0 hne
    refine ⟨?_, ?_, abs_sum_sign_lt_card _ maj v w hv hw h,
      euler_tableaux_ne_concentrated lam hpos hanti h0 h1 hne⟩
    · rcases Nat.mod_two_eq_zero_or_one (maj v) with e | e
      · exact ⟨v, hv, e⟩
      · exact ⟨w, hw, by omega⟩
    · rcases Nat.mod_two_eq_zero_or_one (maj v) with e | e
      · exact ⟨w, hw, by omega⟩
      · exact ⟨v, hv, e⟩
  · rw [h22]; decide
  · rw [h22]; decide

end QOU.BraidsAndKnots.FakeDegreeParity
