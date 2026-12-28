import QOU.Core.CornerCoord
import QOU.Transcendental.PillowSolid.CornerPath

/-!
# The corners of a crossing in space

* `pillowCoord_slideStrand`: the places of the four corners in the coordinates `pillowCoord`. Let `τ = 4 i + k + u` be the half width of the pillow in the step `k` of
  the crossing `i`, and let `c`, `d` be the coordinates of the first moving corner. Then `τ c` and `τ d` are linear in `u` in each of the four steps.

Archimedean step: T3 `pillowCoord_slideStrand`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **The four corners of a crossing in space.** -/
theorem pillowCoord_slideStrand (b : Bool) {i u : ℝ} (i0 : 0 ≤ i) (u0 : 0 ≤ u) (u1 : u ≤ 1) {k : ℕ} (hk : k < 4) (j : Fin 4) :
    ∃ c d, slideP (4 * i + 1) ((k + u) / 4) = c ∧ slideR (4 * i + 1) ((k + u) / 4) = d ∧
      (4 * i + k + u) * c = ![4 * i + u, (4 * i + 1) * (1 - u), -(u * (4 * i + 3)), -(4 * i + 3 + u)] ⟨k, hk⟩ ∧
      (4 * i + k + u) * d = ![4 * i + u, (4 * i + 1) * (1 - u) + u * (2 * i + 1),
        (1 - u) * (2 * i + 1) + u * (4 * i + 3), 4 * i + 3 + u] ⟨k, hk⟩ ∧
      pillowCoord (slideStrand b (4 * i + 1) ((k + u) / 4) j) =
        if b then cornerCoord c d j else ((cornerCoord c d j).2.1, (cornerCoord c d j).1, (cornerCoord c d j).2.2) := by
  have values : ∃ c d, slideP (4 * i + 1) ((k + u) / 4) = c ∧ slideR (4 * i + 1) ((k + u) / 4) = d ∧ |c| ≤ d ∧ d ≤ 1 ∧
        (4 * i + k + u) * c = ![4 * i + u, (4 * i + 1) * (1 - u), -(u * (4 * i + 3)), -(4 * i + 3 + u)] ⟨k, hk⟩ ∧
        (4 * i + k + u) * d = ![4 * i + u, (4 * i + 1) * (1 - u) + u * (2 * i + 1),
          (1 - u) * (2 * i + 1) + u * (4 * i + 3), 4 * i + 3 + u] ⟨k, hk⟩ := by
    have e1 : 4 * (((k : ℝ) + u) / 4) - 1 = k + u - 1 := by ring
    have e2 : 4 * (((k : ℝ) + u) / 4) - 2 = k + u - 2 := by ring
    refine ⟨_, _, rfl, rfl, ?_⟩
    unfold slideP slideR slideU slideV
    rw [e1, e2]
    interval_cases k
    · rw [min_eq_right (by push_cast; linarith), max_eq_left (by push_cast; linarith), min_eq_right (by push_cast; linarith), max_eq_left (by push_cast; linarith)]
      have p : (4 * i + 1 + 0 + 0) ≠ 0 := by positivity
      have a1 : ((4 * i + 1) * (1 - 0) - 0 * (4 * i + 1 + 2)) / (4 * i + 1 + 0 + 0) = 1 := by rw [div_eq_one_iff_eq p]; ring
      have a2 : ((4 * i + 1) * (1 - 0) + (0 - 0) * ((4 * i + 1 + 1) / 2) + 0 * (4 * i + 1 + 2)) / (4 * i + 1 + 0 + 0) = 1 := by
        rw [div_eq_one_iff_eq p]; ring
      rw [a1, a2]
      refine ⟨by simp, le_rfl, ?_, ?_⟩ <;> simp
    · rw [min_eq_right (by push_cast; linarith), max_eq_right (by push_cast; linarith), min_eq_right (by push_cast; linarith), max_eq_left (by push_cast; linarith)]
      have e : 4 * i + 1 + ((1 : ℕ) + u - 1) + 0 = 4 * i + (1 : ℕ) + u := by push_cast; ring
      have p : 0 < 4 * i + (1 : ℕ) + u := by push_cast; linarith
      rw [e]
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [abs_div, abs_of_pos p]
        refine div_le_div_of_nonneg_right (abs_le.2 ⟨?_, ?_⟩) p.le <;> push_cast <;> nlinarith [mul_nonneg i0 u0]
      · rw [div_le_one p]; push_cast; nlinarith [mul_nonneg i0 u0]
      · rw [mul_div_cancel₀ _ p.ne']
        change _ = (4 * i + 1) * (1 - u)
        push_cast; ring
      · rw [mul_div_cancel₀ _ p.ne']
        change _ = (4 * i + 1) * (1 - u) + u * (2 * i + 1)
        push_cast; ring
    · rw [min_eq_left (by push_cast; linarith), max_eq_right zero_le_one, min_eq_right (by push_cast; linarith), max_eq_right (by push_cast; linarith)]
      have e : 4 * i + 1 + 1 + ((2 : ℕ) + u - 2) = 4 * i + (2 : ℕ) + u := by push_cast; ring
      have p : 0 < 4 * i + (2 : ℕ) + u := by push_cast; linarith
      rw [e]
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [abs_div, abs_of_pos p]
        refine div_le_div_of_nonneg_right (abs_le.2 ⟨?_, ?_⟩) p.le <;> push_cast <;> nlinarith [mul_nonneg i0 (sub_nonneg.2 u1), mul_nonneg i0 u0]
      · rw [div_le_one p]; push_cast; nlinarith [mul_nonneg i0 (sub_nonneg.2 u1)]
      · rw [mul_div_cancel₀ _ p.ne']
        change _ = -(u * (4 * i + 3))
        push_cast; ring
      · rw [mul_div_cancel₀ _ p.ne']
        change _ = (1 - u) * (2 * i + 1) + u * (4 * i + 3)
        push_cast; ring
    · rw [min_eq_left (by push_cast; linarith), max_eq_right zero_le_one, min_eq_left (by push_cast; linarith), max_eq_right zero_le_one]
      have p : (4 * i + 1 + 1 + 1) ≠ 0 := by positivity
      have a1 : ((4 * i + 1) * (1 - 1) - 1 * (4 * i + 1 + 2)) / (4 * i + 1 + 1 + 1) = -1 := by rw [div_eq_iff p]; ring
      have a2 : ((4 * i + 1) * (1 - 1) + (1 - 1) * ((4 * i + 1 + 1) / 2) + 1 * (4 * i + 1 + 2)) / (4 * i + 1 + 1 + 1) = 1 := by
        rw [div_eq_one_iff_eq p]; ring
      rw [a1, a2]
      refine ⟨by simp, le_rfl, ?_, ?_⟩
      · change _ = -(4 * i + 3 + u); push_cast; ring
      · change _ = 4 * i + 3 + u; push_cast; ring
  obtain ⟨c, d, hc, hd, h, h1, m1, m2⟩ := values
  refine ⟨c, d, hc, hd, m1, m2, ?_⟩
  generalize 4 * i + 1 = α at hc hd ⊢
  generalize ((k : ℝ) + u) / 4 = t at hc hd ⊢
  obtain ⟨-, -, -, -, -, -, swap, val⟩ := pillowCoord_props
  obtain ⟨c0, c1⟩ := abs_le.1 h
  have d0 : 0 ≤ d := (abs_nonneg c).trans h
  have ed : 1 - 2 * ((1 + d) / 2) = -d := by ring
  have key : pillowCoord (Pillowcase.mk (![(0, 0), (1, 0), ((1 - slideP α t) / 2, (1 + slideR α t) / 2),
    ((1 - slideP α t) / 2 - 1, (1 + slideR α t) / 2)] j)) = cornerCoord c d j := by
    rw [hc, hd]
    fin_cases j
    · refine (val 0 0 (by simp) le_rfl zero_le_one).trans ?_
      norm_num [cornerCoord]
    · refine (val 1 0 (by simp) le_rfl zero_le_one).trans ?_
      norm_num [cornerCoord]
    · have x0 : 0 ≤ (1 - c) / 2 := by linarith
      refine (val ((1 - c) / 2) ((1 + d) / 2) (by rw [abs_of_nonneg x0]; linarith) (by linarith) (by linarith)).trans ?_
      rw [if_pos x0, abs_of_nonneg x0, ed, abs_neg, abs_of_nonneg d0, show 1 - 2 * ((1 - c) / 2) = c by ring, min_eq_right (by linarith)]
      rfl
    · have x0 : (1 - c) / 2 - 1 ≤ 0 := by linarith
      refine (val ((1 - c) / 2 - 1) ((1 + d) / 2) (by rw [abs_of_nonpos x0]; linarith) (by linarith) (by linarith)).trans ?_
      rw [abs_of_nonpos x0, ed, abs_neg, abs_of_nonneg d0, show 1 - 2 * -((1 - c) / 2 - 1) = -c by ring, abs_neg, min_eq_right (by linarith)]
      split_ifs with h'
      · have : d = 1 := by linarith
        subst this
        change (-c, -1, (1 : ℝ) - 1) = (-c, -1, -(1 - 1))
        norm_num
      · rfl
  unfold slideStrand pillowFlip
  cases b
  · rw [if_neg Bool.false_ne_true, if_neg Bool.false_ne_true, swap, key]
  · rw [if_pos rfl, if_pos rfl, key]

end QOU.Core.SimplexGluing
