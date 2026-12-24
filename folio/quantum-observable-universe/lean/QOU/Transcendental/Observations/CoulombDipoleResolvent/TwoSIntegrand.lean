import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSReduce
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledSeries
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSSeries

/-!
# The Coulomb dipole resolvent: `integrand_two`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integrand_two
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The 2s integrand**, `½ (‖v‖² − k⟨v, (H − E + k)⁻¹v⟩) dk/dz`, is `ratTwo` minus the series of the levels. -/
theorem integrand_two {p z : ℝ} (hp : 0 < p) (h0 : 0 < z) (h1 : z < 1) :
    HasSum (fun n : ℕ => gTwo n z)
      (ratTwo z - p ^ 3 / z ^ 3 * (1 / (4 * p ^ 3) - ((p / z) ^ 2 - p ^ 2) * matTwo p (p / z))) := by
  have hκ : p < p / z := by rw [lt_div_iff₀ h0]; nlinarith
  have hκ0 : 0 < p / z := by positivity
  have hb : 2 * p / (p / z) = 2 * z := by field_simp
  have hy1 : 0 < 1 + z := by linarith
  have hy2 : 0 < 1 - z := by linarith
  have ht : tS p (p / z) ^ 2 = qq z := by
    unfold tS qq
    have : p + p / z ≠ 0 := by positivity
    field_simp
    ring
  have hq0 : 0 ≤ qq z := by unfold qq; positivity
  have hq1 : ‖qq z‖ < 1 := by
    rw [Real.norm_of_nonneg hq0, qq, div_pow, div_lt_one (by positivity)]; nlinarith
  have e1 : 1 - qq z = 4 * z / (1 + z) ^ 2 := by unfold qq; field_simp; ring
  have a0 := hasSum_geometric_of_norm_lt_one hq1
  have a1 := hasSum_choose_mul_geometric_of_norm_lt_one 1 hq1
  have a2 := hasSum_choose_mul_geometric_of_norm_lt_one 2 hq1
  have hS := matC_hasSum (β := 2 * p / (p / z)) hp hκ0 (by rw [hb]; linarith)
  have hd : (p / z) ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  have hA := ((hS.mul_left (4 * p ^ 3 / z ^ 3 * ((p / z) ^ 2 - p ^ 2))).sub
    ((((a2.mul_left 2).add (a1.mul_left (1 + 2 * z))).add (a0.mul_left (2 * z + 4 * z ^ 2))).mul_left
      (32 * (1 - z) / (1 + z) ^ 7)))
  convert hA using 1
  · funext n
    have c3 : (6:ℝ) * (((n + 3).choose 3 : ℕ) : ℝ) = (n + 1) * (n + 2) * (n + 3) := by
      have h := Nat.descFactorial_eq_factorial_mul_choose (n + 3) 3
      have h' : ((n + 3).descFactorial 3 : ℝ) = 6 * ((n + 3).choose 3 : ℝ) := by
        rw [h]; push_cast; norm_num [Nat.factorial]
      rw [← h']; simp [Nat.descFactorial]; ring
    have c1 : (((n + 1).choose 1 : ℕ) : ℝ) = n + 1 := by simp
    have c2 : (2:ℝ) * (((n + 2).choose 2 : ℕ) : ℝ) = (n + 2) * (n + 1) := by
      rw [Nat.cast_choose_two]; push_cast; ring
    have hD : (n:ℝ) + 2 - 2 * z ≠ 0 := by
      have : (0:ℝ) ≤ n := Nat.cast_nonneg n
      linarith
    have epk : p + p / z = p * (1 + z) / z := by field_simp; ring
    have epre : 4 * p ^ 3 / z ^ 3 * ((p / z) ^ 2 - p ^ 2) * (6 * (2 * (p / z)) ^ 3 / (p + p / z) ^ 8)
        = 6 * (32 * (1 - z) / (1 + z) ^ 7) := by rw [epk]; field_simp; ring
    rw [← mul_assoc, epre, ht, hb, c1, ← mul_assoc 2, c2, gTwo,
      show (n:ℝ) + (2 - 2 * z) = n + 2 - 2 * z by ring]
    have : 6 * (32 * (1 - z) / (1 + z) ^ 7) * (((n + 3).choose 3 : ℝ) * qq z ^ n / (n + 2 - 2 * z))
        = 32 * (1 - z) / (1 + z) ^ 7 * ((6 * ((n + 3).choose 3 : ℝ)) * qq z ^ n / (n + 2 - 2 * z)) := by
      ring
    rw [this, c3]
    generalize qq z ^ n = Q
    generalize hDd : (n:ℝ) + 2 - 2 * z = D at *
    have hn : (n:ℝ) = D - 2 + 2 * z := by linarith
    rw [hn]
    field_simp
    ring
  · rw [matTwo_eq hp hκ, e1, ratTwo]
    generalize matC (2 * p / (p / z)) p (p / z) = X
    have h3 : p ^ 3 / z ^ 3 * (1 / (4 * p ^ 3) - ((p / z) ^ 2 - p ^ 2)
        * (4 * X - 3 / (4 * p ^ 3 * ((p / z) ^ 2 - p ^ 2))))
        = 1 / z ^ 3 - 4 * p ^ 3 / z ^ 3 * ((p / z) ^ 2 - p ^ 2) * X := by
      generalize (p / z) ^ 2 - p ^ 2 = d at *
      field_simp
      ring
    rw [h3]
    generalize 4 * p ^ 3 / z ^ 3 * ((p / z) ^ 2 - p ^ 2) * X = Y
    simp only [div_pow, one_div_div, inv_div]
    norm_num
    field_simp
    ring

end QOU.Observations.CoulombDipoleResolvent
