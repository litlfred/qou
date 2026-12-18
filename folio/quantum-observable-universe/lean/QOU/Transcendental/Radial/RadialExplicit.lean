import QOU.Transcendental.Radial.RadialBound

/-!
# The radial FCC sum with an explicit power error

For `R = v¹⁰ ≥ 1` (so `v = R^{1/10}`),
`|∑_{a ∈ FCC} max(R − |a|, 0) − πR⁴/6| ≤ 6400 v¹⁹ = 6400 R^{19/10}`.
Take `η = 1/v`, `δ = 1/v⁵`, `H = ⌈v⌉₊` in `radial_bound`. The three error terms `ηR²`, `R²/H` and
`H η⁻³ R^{3/2}` then balance at `R^{19/10}`. The statement is written in `v`, so no real power
appears.

Archimedean step: T3 radial_explicit
-/

open Real Finset

namespace QOU.Radial

set_option maxHeartbeats 4000000 in
/-- **Radial FCC sum, explicit rate**: error at most `6400 R^{19/10}`, `R = v¹⁰`. -/
theorem radial_explicit (v : ℝ) (hv : 1 ≤ v) :
    |∑ x ∈ Ioc (2 * -(⌈v ^ 10⌉₊ : ℤ)) (2 * ⌈v ^ 10⌉₊), ∑ y ∈ Ioc (2 * -(⌈v ^ 10⌉₊ : ℤ)) (2 * ⌈v ^ 10⌉₊),
        ∑ z ∈ Ioc (2 * -(⌈v ^ 10⌉₊ : ℤ)) (2 * ⌈v ^ 10⌉₊), (if (x + y + z) % 2 = 0 then
          max (v ^ 10 - Real.sqrt ((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2)) 0 else 0) -
      π * (v ^ 10) ^ 4 / 6| ≤ 6400 * v ^ 19 := by
  have hv0 : 0 < v := by linarith
  have hR : (1 : ℝ) ≤ v ^ 10 := one_le_pow₀ hv
  have hη : 0 < 1 / v := by positivity
  have hη1 : 1 / v ≤ 1 := by rw [div_le_one hv0]; exact hv
  have hδ : 0 < 1 / v ^ 5 := by positivity
  have hδ1 : 1 / v ^ 5 ≤ 1 := by rw [div_le_one (by positivity)]; exact one_le_pow₀ hv
  refine (radial_bound (v ^ 10) (1 / v) (1 / v ^ 5) ⌈v⌉₊ hR hη hη1 hδ hδ1).trans ?_
  have hH1 : v ≤ (⌈v⌉₊ : ℝ) + 1 := by linarith [Nat.le_ceil v]
  have hH2 : (⌈v⌉₊ : ℝ) + 1 ≤ 2 * v + 1 := by linarith [Nat.ceil_lt_add_one hv0.le]
  have hsq : Real.sqrt (v ^ 10) = v ^ 5 := by
    rw [show v ^ 10 = (v ^ 5) ^ 2 by ring]; exact Real.sqrt_sq (by positivity)
  rw [hsq]
  have hHp : (0 : ℝ) < (⌈v⌉₊ : ℝ) + 1 := by positivity
  have t1 : 33 / ((⌈v⌉₊ : ℝ) + 1) ≤ 33 / v := div_le_div_of_nonneg_left (by norm_num) hv0 hH1
  have e1 : (18 * (1 / v ^ 5) + 66 * (1 / v) + 33 / ((⌈v⌉₊ : ℝ) + 1)) * (v ^ 10) ^ 2 ≤
      18 * v ^ 15 + 99 * v ^ 19 := by
    have h : (18 * (1 / v ^ 5) + 66 * (1 / v) + 33 / ((⌈v⌉₊ : ℝ) + 1)) ≤
        18 * (1 / v ^ 5) + 99 * (1 / v) := by
      have : 33 / v = 33 * (1 / v) := by ring
      linarith
    calc _ ≤ (18 * (1 / v ^ 5) + 99 * (1 / v)) * (v ^ 10) ^ 2 :=
          mul_le_mul_of_nonneg_right h (by positivity)
      _ = 18 * v ^ 15 + 99 * v ^ 19 := by field_simp
  have e2 : 1960 * ((⌈v⌉₊ : ℝ) + 1) / (1 / v) ^ 3 * (v ^ 5) ^ 3 ≤ 1960 * (2 * v + 1) * v ^ 18 := by
    have : 1960 * ((⌈v⌉₊ : ℝ) + 1) / (1 / v) ^ 3 * (v ^ 5) ^ 3 =
        1960 * ((⌈v⌉₊ : ℝ) + 1) * v ^ 18 := by field_simp
    rw [this]; gcongr
  have e3 : (89 * (1 + 1 / (1 / v ^ 5)) + 145) * v ^ 10 = 234 * v ^ 10 + 89 * v ^ 15 := by
    field_simp; ring
  rw [e3]
  have p10 : v ^ 10 ≤ v ^ 19 := pow_le_pow_right₀ hv (by norm_num)
  have p15 : v ^ 15 ≤ v ^ 19 := pow_le_pow_right₀ hv (by norm_num)
  have p18 : v ^ 18 ≤ v ^ 19 := pow_le_pow_right₀ hv (by norm_num)
  have p0 : 1 ≤ v ^ 19 := one_le_pow₀ hv
  have e4 : 1960 * (2 * v + 1) * v ^ 18 = 3920 * v ^ 19 + 1960 * v ^ 18 := by ring
  nlinarith

end QOU.Radial
