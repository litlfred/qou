import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSIntegrand
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPSMatrix
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPDMatrix
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPSeries

/-!
# The Coulomb dipole resolvent: `integrand_twoP`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integrand_twoP
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The 2p integrand** is `ratP` minus the series of the P levels, at every `z = p/κ` in `(0, 1)` except the 1s level `z = 1/2`. -/
theorem integrand_twoP {p z : ℝ} (hp : 0 < p) (h0 : 0 < z) (h1 : z < 1) (h2 : z ≠ 1 / 2) :
    HasSum (fun n : ℕ => gTwoP n z) (ratP z - p ^ 3 / z ^ 3 * sumTwoP p (p / z)) := by
  have hκ : p < p / z := by rw [lt_div_iff₀ h0]; nlinarith
  have h1s : p / z ≠ 2 * p := by
    intro h
    apply h2
    field_simp at h
    linarith
  have hy1 : 0 < 1 + z := by linarith
  have hy2 : 0 < 1 - z := by linarith
  have hw : 4 * z ^ 2 - 1 ≠ 0 := by
    intro h
    have : (2 * z - 1) * (2 * z + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact h2 (by linarith)
    · linarith
  have hw2 : 1 - z ^ 2 ≠ 0 := by nlinarith
  have hs := (integrand_two hp h0 h1).mul_left (z ^ 2 * (1 / (4 * z ^ 2 - 1) - 8 / (1 - z ^ 2)))
  have hs' := (hasSum_nat_add_iff' 1).2 hs
  convert hs' using 1
  · funext n
    have hn : (0:ℝ) ≤ n := Nat.cast_nonneg n
    have hD : (n:ℝ) + 3 - 2 * z ≠ 0 := by linarith
    have hD' : (n:ℝ) + 1 + 2 - 2 * z ≠ 0 := by linarith
    have hfac : 1 - z ^ 2 = (1 - z) * (1 + z) := by ring
    rw [gTwoP, gTwo, hfac]
    push_cast
    rw [show (n:ℝ) + 1 + 2 - 2 * z = n + 3 - 2 * z by ring]
    generalize qq z ^ (n + 1) = Q
    generalize (n:ℝ) + 3 - 2 * z = E at *
    generalize hW : 4 * z ^ 2 - 1 = w at *
    field_simp
    subst hW
    ring
  · rw [Finset.sum_range_one, matTwo_eq hp hκ, sumTwoP, matPS_eq hp hκ h1s, matPD_eq hp hκ]
    generalize matC (2 * p / (p / z)) p (p / z) = X
    have e1 : (p / z) ^ 2 - p ^ 2 = p ^ 2 * (1 - z ^ 2) / z ^ 2 := by field_simp
    have e2 : 4 * p ^ 2 - (p / z) ^ 2 = p ^ 2 * (4 * z ^ 2 - 1) / z ^ 2 := by field_simp
    have e3 : 3 * p ^ 2 - p ^ 2 * (1 - z ^ 2) / z ^ 2 = p ^ 2 * (4 * z ^ 2 - 1) / z ^ 2 := by
      field_simp; ring
    rw [e1, e2, e3, gTwo, ratP, ratTwo]
    have hfac : 1 - z ^ 2 = (1 - z) * (1 + z) := by ring
    have hz2 : 2 * z + 1 ≠ 0 := by positivity
    have hz3 : 2 * z - 1 ≠ 0 := fun h => h2 (by linarith)
    have hfac2 : 4 * z ^ 2 - 1 = (2 * z - 1) * (2 * z + 1) := by ring
    have hz4 : (2:ℝ) - 2 * z ≠ 0 := by linarith
    rw [hfac, hfac2]
    simp only [Nat.cast_zero, zero_add, pow_zero]
    rw [show (2:ℝ) - 2 * z = 2 * (1 - z) by ring]
    have h1' := hy1.ne'
    have h2' := hy2.ne'
    generalize hW : 2 * z - 1 = w at *
    field_simp
    subst hW
    ring

end QOU.Observations.CoulombDipoleResolvent
