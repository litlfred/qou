import QOU.Transcendental.Observations.CoulombDipoleResolvent.MatrixElementSeries

/-!
# The Coulomb dipole resolvent: `integrand_eq`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integrand_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The link.** With `y = p/κ`, the integrand of the low-energy shift, `‖v‖² − k⟨v, (H − E + k)⁻¹v⟩` times `2p³/y³`, is the sum of the terms `gq k y` of the 1S series. -/
theorem integrand_eq {p y : ℝ} (hp : 0 < p) (h0 : 0 < y) (h1 : y < 1) :
    HasSum (fun n : ℕ => gq (n + 1) y)
      (2 * p ^ 3 / y ^ 3 * (1 / (4 * p ^ 3) - ((p / y) ^ 2 - p ^ 2) * matS p (p / y))) := by
  have hκ : p < 2 * (p / y) := by
    rw [mul_div_assoc', lt_div_iff₀ h0]; nlinarith
  have hy1 : 0 < 1 + y := by linarith
  have hy2 : 0 < 1 - y := by linarith
  have hsq : 1 - y ^ 2 ≠ 0 := by nlinarith
  have ht : tS p (p / y) ^ 2 = qq y := by
    unfold tS qq
    have : p + p / y ≠ 0 := by positivity
    field_simp
    ring
  have hqdef : qq y * (1 + y) ^ 2 = (1 - y) ^ 2 := by unfold qq; field_simp
  have hq0 : 0 ≤ qq y := by unfold qq; positivity
  have hq1 : ‖qq y‖ < 1 := by
    rw [Real.norm_of_nonneg hq0, qq, div_pow, div_lt_one (by positivity)]; nlinarith
  -- the closed sum
  have hA : HasSum (fun n : ℕ => 16 / (1 - y ^ 2) ^ 3 * (((n:ℝ) + 1) * ((n:ℝ) + 1 - y) * qq y ^ (n + 1)))
      (1 / (2 * y ^ 3)) := by
    have a1 := hasSum_choose_mul_geometric_of_norm_lt_one 1 hq1
    have a2 := hasSum_choose_mul_geometric_of_norm_lt_one 2 hq1
    have := ((a2.mul_left 2).sub (a1.mul_left (1 + y))).mul_left (16 / (1 - y ^ 2) ^ 3 * qq y)
    convert this using 1
    · funext n
      have c1 : (((n + 1).choose 1 : ℕ) : ℝ) = n + 1 := by simp
      have c2 : (2:ℝ) * (((n + 2).choose 2 : ℕ) : ℝ) = (n + 2) * (n + 1) := by
        have := Nat.triangle_succ (n + 1)
        rw [Nat.cast_choose_two]; push_cast; ring
      rw [c1, ← mul_assoc 2, c2]; ring
    · have e1 : 1 - qq y = 4 * y / (1 + y) ^ 2 := by unfold qq; field_simp; ring
      have e2 : 1 - y ^ 2 = (1 - y) * (1 + y) := by ring
      have e3 : qq y = (1 - y) ^ 2 / (1 + y) ^ 2 := by unfold qq; rw [div_pow]
      rw [e1, e2, e3, show 1 + 1 = 2 from rfl, show 2 + 1 = 3 from rfl]
      have n1 := hy1.ne'
      have n2 := hy2.ne'
      have e4 : (1 + y) * (1 / (4 * y / (1 + y) ^ 2) ^ 2)
          = (1 + y) ^ 5 / (16 * y ^ 2) := by
        rw [div_pow, one_div_div]; field_simp; ring
      have e5 : 2 * (1 / (4 * y / (1 + y) ^ 2) ^ 3) = (1 + y) ^ 6 / (32 * y ^ 3) := by
        rw [div_pow, one_div_div]; field_simp; ring
      rw [e4, e5]
      have e6 : (1 + y) ^ 6 / (32 * y ^ 3) - (1 + y) ^ 5 / (16 * y ^ 2)
          = (1 + y) ^ 5 * (1 - y) / (32 * y ^ 3) := by field_simp; ring
      rw [e6]
      generalize 1 - y = a at *
      generalize 1 + y = b at *
      field_simp
      ring
  have hB := (matS_hasSum hp hκ).mul_left (2 * p ^ 3 / y ^ 3 * ((p / y) ^ 2 - p ^ 2))
  -- shift: the k = 1 term of the matrix element is zero
  set f : ℕ → ℝ := fun n => 16 / (1 - y ^ 2) ^ 3 * qq y ^ (n + 1)
    * ((((n:ℝ) + 1) ^ 3 - ((n:ℝ) + 1)) / ((n:ℝ) + 1 - y)) with hf
  have hf0 : f 0 = 0 := by simp [hf]
  have hBf : HasSum f (2 * p ^ 3 / y ^ 3 * ((p / y) ^ 2 - p ^ 2) * matS p (p / y)) := by
    rw [← hasSum_nat_add_iff' 1]
    simp only [Finset.range_one, Finset.sum_singleton, hf0, sub_zero]
    convert hB using 1
    funext n
    have c3 : (6:ℝ) * (((n + 3).choose 3 : ℕ) : ℝ) = (n + 1) * (n + 2) * (n + 3) := by
      have h := Nat.descFactorial_eq_factorial_mul_choose (n + 3) 3
      have h' : ((n + 3).descFactorial 3 : ℝ) = 6 * ((n + 3).choose 3 : ℝ) := by
        rw [h]; push_cast; norm_num [Nat.factorial]
      rw [← h']; simp [Nat.descFactorial]; ring
    have hd : (n:ℝ) + 2 - y ≠ 0 := by
      have : (0:ℝ) ≤ n := Nat.cast_nonneg n
      linarith
    have hd' : (n:ℝ) + (2 - p / (p / y)) = n + 2 - y := by
      rw [div_div_cancel₀ hp.ne']; ring
    rw [ht, hd']
    have e2 : 1 - y ^ 2 = (1 - y) * (1 + y) := by ring
    have ek : ((n:ℝ) + 1 + 1) ^ 3 - ((n:ℝ) + 1 + 1) = 6 * ((n + 3).choose 3 : ℝ) := by rw [c3]; ring
    have epk : p + p / y = p * (1 + y) / y := by field_simp; ring
    simp only [hf]
    push_cast
    rw [ek, epk, show n + 1 + 1 = n + 2 from rfl, pow_add (qq y) n 2,
      show (n:ℝ) + 1 + 1 - y = n + 2 - y by ring]
    generalize qq y ^ n = Q at *
    have hqq : qq y = (1 - y) ^ 2 / (1 + y) ^ 2 := by unfold qq; rw [div_pow]
    rw [hqq, e2]
    generalize ((n + 3).choose 3 : ℝ) = N at *
    generalize (n:ℝ) + 2 - y = D at *
    field_simp
    ring
  convert hA.sub hBf using 1
  · funext n
    have hd : (n:ℝ) + 1 - y ≠ 0 := by
      have : (0:ℝ) ≤ n := Nat.cast_nonneg n
      linarith
    have hl := level_term ((n:ℝ) + 1) y
    simp only [hf, gq]
    push_cast
    generalize qq y ^ (n + 1) = Q at *
    generalize (n:ℝ) + 1 = k at *
    field_simp
    linear_combination (16:ℝ) * hl
  · field_simp
    ring

end QOU.Observations.CoulombDipoleResolvent
