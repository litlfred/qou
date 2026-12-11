import QOU.Core.QStepIdentities

/-!
# Transition weights of the Temperley–Lieb Bratteli walk

`prop:tl-bratteli-walk` (bean `qou-lkpr`, algebraic part).  Over an ordered field `K` with
`q > 1`, the weights `p_down(n) = B(n)/([2] B(n+1))` and `p_up(n) = B(n+2)/([2] B(n+1))` of the
walk on the two-row Bratteli diagram are nonnegative, add to `1`, vanish/are `1` at the vertex
`0`, and `p_down(n) ≥ 1/[2]²` for `n ≥ 1` (`p_down_ge`).  `dn` is `p_down` clipped to `[0, 1]`,
equal to `p_down` for `q > 1`; the probabilistic walk built from it is
`QOU/Transcendental/Probability/TLBratteliWalkReversals.lean`.

-- Ref: [leitner2026] quantum-observable-universe/stochastic-mechanics/tl-bratteli-walk.md
-/

namespace QOU.Core.QStepIdentities.BratteliProcess

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

/-- Down weight `p_down(n) = B(n)/([2] B(n+1))` at `t = [2] = q + q⁻¹`. -/
noncomputable def pDown (q : K) (n : ℕ) : K :=
  bal (q + q⁻¹) n / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1))

/-- Up weight `p_up(n) = B(n+2)/([2] B(n+1))`. -/
noncomputable def pUp (q : K) (n : ℕ) : K :=
  bal (q + q⁻¹) (n + 2) / ((q + q⁻¹) * bal (q + q⁻¹) (n + 1))

theorem pDown_nonneg (hq : 1 < q) (n : ℕ) : 0 ≤ pDown q n := by
  have hq0 : 0 < q := by linarith
  have hT : 0 < q + q⁻¹ := by positivity
  have hb1 := bal_pos_of_one_lt hq (n + 1) (by omega)
  have hb0 : 0 ≤ bal (q + q⁻¹) n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; simp [bal]
    · exact (bal_pos_of_one_lt hq n h).le
  unfold pDown; positivity

theorem pUp_nonneg (hq : 1 < q) (n : ℕ) : 0 ≤ pUp q n := by
  have hq0 : 0 < q := by linarith
  have hT : 0 < q + q⁻¹ := by positivity
  have hb1 := bal_pos_of_one_lt hq (n + 1) (by omega)
  have hb2 := bal_pos_of_one_lt hq (n + 2) (by omega)
  unfold pUp; positivity

theorem pDown_add_pUp (hq : 1 < q) (n : ℕ) : pDown q n + pUp q n = 1 := by
  have hq0 : 0 < q := by linarith
  have hT : 0 < q + q⁻¹ := by positivity
  have hb1 := bal_pos_of_one_lt hq (n + 1) (by omega)
  unfold pDown pUp
  rw [← add_div, add_comm, walk_sum, div_self (by positivity)]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem pDown_zero : pDown q 0 = 0 := by simp [pDown, bal]

/-- `p_down(n) ≥ 1/[2]²` on every vertex `n ≥ 1` (`p_down_ge`). -/
theorem pDown_ge (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) : 1 / (q + q⁻¹) ^ 2 ≤ pDown q n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  exact p_down_ge hq m

/-- The down weight clipped to `[0, 1]`, so that the kernel is Markov for every `q`; for `q > 1`
    it is `p_down` (`dn_eq`) and `1 − dn = p_up` (`one_sub_dn_eq`). -/
noncomputable def dn (q : K) (n : ℕ) : K := max 0 (min 1 (pDown q n))

omit [IsStrictOrderedRing K] in
theorem dn_nonneg (n : ℕ) : 0 ≤ dn q n := le_max_left _ _

theorem dn_le_one (n : ℕ) : dn q n ≤ 1 := max_le zero_le_one (min_le_left _ _)

theorem dn_eq (hq : 1 < q) (n : ℕ) : dn q n = pDown q n := by
  have h0 := pDown_nonneg hq n
  have h1 : pDown q n ≤ 1 := by linarith [pDown_add_pUp hq n, pUp_nonneg hq n]
  simp [dn, h0, h1]

theorem one_sub_dn_eq (hq : 1 < q) (n : ℕ) : 1 - dn q n = pUp q n := by
  rw [dn_eq hq]; linarith [pDown_add_pUp hq n]

theorem dn_zero : dn q 0 = 0 := by simp [dn, pDown_zero]

end QOU.Core.QStepIdentities.BratteliProcess
