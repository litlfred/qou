import QOU.EightfoldWay.NeutralLeptonFixesCharges

/-!
# One neutral lepton fixes the charges: every item in one theorem

`neutral_lepton_every_item` states together the items of the page, over a commutative ring with
`6 s = 1` (so `1/2 = 3 s`, `1/3 = 2 s`, `2/3 = 4 s`). Only the sign of the root in the trace
condition needs an integral domain, and there `5 ≠ 0`, because the trace condition reads
`360 α² = 10`.
-/

namespace QOU.EightfoldWay.NeutralLeptonFixesCharges

open QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant

/-- **One neutral lepton fixes the charges.** `Q α` is the list of charges on `5`, on `5̄` they are
`-Q α i`, on `Λ² 5` they are `Q α i + Q α j` with `i < j`. -/
theorem neutral_lepton_every_item {K : Type*} [CommRing K] (s : K) (hs : 6 * s = 1)
    (T : Fin 5 → K) (hT : T = ![0, 0, 0, 3 * s, -(3 * s)]) (Q : K → Fin 5 → K)
    (hQ : ∀ α, Q α = fun i => T i + α * (![-2, -2, -2, 3, 3] : Fin 5 → K) i) :
    (∀ α, (-Q α 3 = 0 ∨ -Q α 4 = 0) ↔ α = s ∨ α = -s) ∧
    (IsDomain K → (5 : K) ≠ 0 → ∀ α, (-Q α 3 = 0 ∨ -Q α 4 = 0) ↔
      8 * (∑ i, (-T i) ^ 2 + ∑ i, ∑ j, if i < j then (T i + T j) ^ 2 else 0) =
        3 * (∑ i, (-Q α i) ^ 2 + ∑ i, ∑ j, if i < j then (Q α i + Q α j) ^ 2 else 0)) ∧
    ((∀ i : Fin 5, i.1 < 3 → -Q s i = 2 * s) ∧ -Q s 3 = -1 ∧ -Q s 4 = 0 ∧
      (∀ i j : Fin 5, i.1 < 3 → j.1 < 3 → Q s i + Q s j = -(4 * s)) ∧
      (∀ i : Fin 5, i.1 < 3 → Q s i + Q s 3 = 4 * s ∧ Q s i + Q s 4 = -(2 * s)) ∧
      Q s 3 + Q s 4 = 1) ∧
    (∀ α i, Q (-α) i = -Q α (Equiv.swap 3 4 i)) ∧
    ∀ α, α = s ∨ α = -s → (∃ m n k : ℤ, -Q α 3 = m ∧ -Q α 4 = n ∧ Q α 3 + Q α 4 = k) ∧
      ∀ i : Fin 5, i.1 < 3 → Q α i = -(2 * s) ∨ Q α i = 2 * s := by
  have h0 : ∀ α, ∀ i : Fin 5, i.1 < 3 → Q α i = -2 * α := fun α i hi => by
    subst hT
    rw [hQ]
    fin_cases i
    · change 0 + α * -2 = _; ring
    · change 0 + α * -2 = _; ring
    · change 0 + α * -2 = _; ring
    · exact absurd hi (by decide)
    · exact absurd hi (by decide)
  have h3 : ∀ α, Q α 3 = 3 * s + 3 * α := fun α => by
    subst hT; rw [hQ]; change 3 * s + α * 3 = _; ring
  have h4 : ∀ α, Q α 4 = -(3 * s) + 3 * α := fun α => by
    subst hT; rw [hQ]; change -(3 * s) + α * 3 = _; ring
  have key : ∀ α, (-Q α 3 = 0 ∨ -Q α 4 = 0) ↔ α = s ∨ α = -s := fun α => by
    rw [h3, h4, or_comm]
    refine or_congr ⟨fun h => ?_, ?_⟩ ⟨fun h => ?_, ?_⟩
    · linear_combination (-2 * s) * h - (α - s) * hs
    · rintro rfl; ring
    · linear_combination (-2 * s) * h - (α + s) * hs
    · rintro rfl; ring
  have e0 := fun α => h0 α 0 (by decide)
  have e1 := fun α => h0 α 1 (by decide)
  have e2 := fun α => h0 α 2 (by decide)
  refine ⟨key, fun _ h5 α => ?_, ⟨fun i hi => ?_, ?_, ?_, fun i j hi hj => ?_, fun i hi => ⟨?_, ?_⟩,
    ?_⟩, fun α i => ?_, ?_⟩
  · rw [key]
    have tr : 8 * (∑ i, (-T i) ^ 2 + ∑ i, ∑ j, if i < j then (T i + T j) ^ 2 else 0) -
        3 * (∑ i, (-Q α i) ^ 2 + ∑ i, ∑ j, if i < j then (Q α i + Q α j) ^ 2 else 0) =
        10 * (1 - 6 * α * (6 * α)) := by
      simp only [Fin.sum_univ_five, e0, e1, e2, h3, h4]
      subst hT
      simp [Fin.lt_def]
      linear_combination (60 * s + 10) * hs
    refine Iff.trans ?_ sub_eq_zero
    rw [tr]
    have h10 : (10 : K) ≠ 0 := fun h => h5 (by linear_combination 3 * s * h - 5 * hs)
    rw [mul_eq_zero, or_iff_right h10, show 1 - 6 * α * (6 * α) = (1 - 6 * α) * (1 + 6 * α) by ring,
      mul_eq_zero]
    refine or_congr ⟨?_, fun h => ?_⟩ ⟨?_, fun h => ?_⟩
    · rintro rfl; linear_combination -hs
    · linear_combination (-s) * h - α * hs
    · rintro rfl; linear_combination -hs
    · linear_combination s * h - α * hs
  · rw [h0 _ i hi]; ring
  · rw [h3]; linear_combination -hs
  · rw [h4]; ring
  · rw [h0 _ i hi, h0 _ j hj]; ring
  · rw [h0 _ i hi, h3]; ring
  · rw [h0 _ i hi, h4]; ring
  · rw [h3, h4]; linear_combination hs
  · fin_cases i
    · change Q (-α) 0 = -Q α 0; rw [e0, e0]; ring
    · change Q (-α) 1 = -Q α 1; rw [e1, e1]; ring
    · change Q (-α) 2 = -Q α 2; rw [e2, e2]; ring
    · change Q (-α) 3 = -Q α 4; rw [h3, h4]; ring
    · change Q (-α) 4 = -Q α 3; rw [h3, h4]; ring
  · rintro α (rfl | rfl)
    · refine ⟨⟨-1, 0, 1, ?_, ?_, ?_⟩, fun i hi => Or.inl ?_⟩
      · rw [h3]; push_cast; linear_combination -hs
      · rw [h4]; push_cast; ring
      · rw [h3, h4]; push_cast; linear_combination hs
      · rw [h0 _ i hi]; ring
    · refine ⟨⟨0, 1, -1, ?_, ?_, ?_⟩, fun i hi => Or.inr ?_⟩
      · rw [h3]; push_cast; ring
      · rw [h4]; push_cast; linear_combination hs
      · rw [h3, h4]; push_cast; linear_combination -hs
      · rw [h0 _ i hi]; ring

end QOU.EightfoldWay.NeutralLeptonFixesCharges
