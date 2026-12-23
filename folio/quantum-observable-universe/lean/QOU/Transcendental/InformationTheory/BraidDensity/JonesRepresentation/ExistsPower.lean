import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.NormExpSubOne

/-!
# exists power

A power of the ratio of the eigenvalues at an angle below `π / 3`, and not one.

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `exists_power`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Jones

variable {r : ℕ}

/-- A power of the ratio of the eigenvalues at an angle below `π / 3`, and not one. -/
theorem exists_power (h5 : 5 ≤ r) (h6 : r ≠ 6) (h10 : r ≠ 10) {q : ℂ} (hq : IsRoot r q) :
    ∃ k : ℕ, q ^ k ≠ (-q⁻¹) ^ k ∧ ‖(-q⁻¹) ^ k - q ^ k‖ < 1 := by
  have hπ := Real.pi_pos
  have hr0 : (0 : ℝ) < r := by exact_mod_cast (by omega : 0 < r)
  obtain ⟨k, z, t, ht0, ht1, hk⟩ : ∃ (k : ℕ) (z : ℤ) (t : ℝ), 0 < t ∧ t < Real.pi / 3 ∧
      k * (2 * Real.pi / r) = t + Real.pi * (k + 2 * z) := by
    have hlt : ∀ x : ℝ, 3 * x < r → Real.pi * x / r < Real.pi / 3 := fun x hx => by
      rw [div_lt_div_iff₀ hr0 (by norm_num)]; nlinarith
    have hcases : (∃ j, 3 ≤ j ∧ r = 2 * j + 1) ∨ (∃ j, 2 ≤ j ∧ r = 4 * j) ∨ 14 ≤ r ∨ r = 5 := by
      by_cases h : r = 5
      · exact Or.inr (Or.inr (Or.inr h))
      by_cases h1 : r % 2 = 1
      · exact Or.inl ⟨r / 2, by omega, by omega⟩
      by_cases h2 : r % 4 = 0
      · exact Or.inr (Or.inl ⟨r / 4, by omega, by omega⟩)
      · exact Or.inr (Or.inr (Or.inl (by omega)))
    rcases hcases with
      ⟨j, hj, h⟩ | ⟨j, hj, h⟩ | h | h
    · refine ⟨2 * j + 2, -j, Real.pi * 2 / r, by positivity, hlt 2 (by
        exact_mod_cast (by omega : 3 * 2 < r)), ?_⟩
      have : (r : ℝ) = 2 * j + 1 := by exact_mod_cast h
      field_simp; push_cast; rw [this]; ring
    · refine ⟨2 * j + 1, -j, Real.pi * 2 / r, by positivity, hlt 2 (by
        exact_mod_cast (by omega : 3 * 2 < r)), ?_⟩
      have : (r : ℝ) = 4 * j := by exact_mod_cast h
      field_simp; push_cast; rw [this]; ring
    · refine ⟨2, -1, Real.pi * 4 / r, by positivity, hlt 4 (by
        exact_mod_cast (by omega : 3 * 4 < r)), ?_⟩
      push_cast; ring
    · refine ⟨3, -1, Real.pi * 1 / r, by positivity, hlt 1 (by
        exact_mod_cast (by omega : 3 * 1 < r)), ?_⟩
      have : (r : ℝ) = 5 := by exact_mod_cast h
      rw [this]; push_cast; ring
  have h0 : q ≠ 0 := fun h0 => by
    have := norm_of_isRoot hq; rw [h0, norm_zero] at this; norm_num at this
  obtain ⟨s, hs, h⟩ := hq
  have key : (-q⁻¹) ^ k = q ^ k * Complex.exp (Complex.I * (-(s * t) : ℝ)) := by
    have e1 : (-1 : ℂ) ^ k = Complex.exp ((s * (Real.pi * (k + 2 * z)) : ℝ) * Complex.I) := by
      have e2 : ∀ N : ℤ, Complex.exp ((Real.pi * N : ℝ) * Complex.I) = (-1) ^ N := fun N => by
        rw [← Complex.exp_pi_mul_I, ← Complex.exp_int_mul]; congr 1; push_cast; ring
      rcases hs with rfl | rfl
      · rw [show (1 * (Real.pi * (k + 2 * z)) : ℝ) = Real.pi * ((k + 2 * z : ℤ) : ℝ) by
          push_cast; ring, e2, zpow_add₀ (by norm_num), zpow_mul, zpow_natCast]
        norm_num
      · rw [show (-1 * (Real.pi * (k + 2 * z)) : ℝ) = Real.pi * ((-(k + 2 * z) : ℤ) : ℝ) by
          push_cast; ring, e2, zpow_neg, zpow_add₀ (by norm_num), zpow_mul, zpow_natCast]
        norm_num
        rcases neg_one_pow_eq_or ℂ k with e | e <;> rw [e] <;> norm_num
    have e3 : (q ^ 2) ^ k * Complex.exp (Complex.I * (-(s * t) : ℝ)) = (-1) ^ k := by
      rw [e1, h, ← Complex.exp_nat_mul, ← Complex.exp_add]
      congr 1
      have : (k * (s * (2 * Real.pi / r)) + -(s * t) : ℝ) = s * (Real.pi * (k + 2 * z)) := by
        linear_combination s * hk
      rw [← this]; push_cast; ring
    rw [neg_pow, ← e3, inv_pow]
    field_simp
    ring
  have hn : ‖(-q⁻¹) ^ k - q ^ k‖ = 2 * Real.sin (t / 2) := by
    have hq1 : ‖q‖ = 1 := norm_of_isRoot ⟨s, hs, h⟩
    rw [key, show q ^ k * Complex.exp (Complex.I * (-(s * t) : ℝ)) - q ^ k =
      q ^ k * (Complex.exp (Complex.I * (-(s * t) : ℝ)) - 1) by ring, norm_mul, norm_pow, hq1,
      one_pow, one_mul, norm_exp_sub_one, Real.norm_eq_abs, abs_mul, abs_two]
    have hp : 0 < Real.sin (t / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    rcases hs with rfl | rfl
    · rw [show (-(1 * t) / 2 : ℝ) = -(t / 2) by ring, Real.sin_neg, abs_neg, abs_of_pos hp]
    · rw [show (-(-1 * t) / 2 : ℝ) = t / 2 by ring, abs_of_pos hp]
  have h1 : Real.sin (t / 2) < 1 / 2 := by
    rw [← Real.sin_pi_div_six]
    exact Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  have h2 : 0 < Real.sin (t / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  refine ⟨k, fun e => ?_, by rw [hn]; linarith⟩
  rw [e, sub_self, norm_zero] at hn; linarith

end Jones

end QOU.PathTower
