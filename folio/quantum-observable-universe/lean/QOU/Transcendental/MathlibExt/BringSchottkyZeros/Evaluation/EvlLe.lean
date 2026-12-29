import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Evaluation.EvlEq

/-!
# Evaluation of convergent series: `evl_le`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `evl_le`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- A series that begins with the exponent `N` is `O(z ^ N)`. -/
theorem evl_le {f : convS} {N : ℕ} (h : X ^ N ∣ (f : PowerSeries ℤ)) :
    ∃ C, ∀ z : ℂ, ∀ hz : ‖z‖ < 1, ‖z‖ ≤ 1 / 2 → ‖evl z hz f‖ ≤ C * ‖z‖ ^ N := by
  obtain ⟨f, F, hF⟩ := f
  have ha : ∀ n < N, coeff n f = 0 := X_pow_dvd_iff.1 h
  have hr : ‖(1 / 2 : ℂ)‖ < 1 := by norm_num
  have hs := (hF _ hr).summable.norm
  refine ⟨(∑' n, ‖((coeff n f : ℤ) : ℂ) * (1 / 2) ^ n‖) * 2 ^ N,
    fun z hz h2 => ?_⟩
  have hv : HasSum (fun n => ((coeff n f : ℤ) : ℂ) * z ^ n) (evl z hz ⟨f, F, hF⟩) := by
    rw [evl_eq hz hF]; exact hF z hz
  have hle : ∀ n, ‖((coeff n f : ℤ) : ℂ) * z ^ n‖ ≤
      ‖((coeff n f : ℤ) : ℂ) * (1 / 2) ^ n‖ * (2 ^ N * ‖z‖ ^ N) := fun n => by
    rcases lt_or_ge n N with hn | hn
    · simp [ha n hn]
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
      have h3 : ‖z‖ ^ m ≤ (1 / 2) ^ m := pow_le_pow_left₀ (norm_nonneg _) h2 m
      have e : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
      rw [norm_mul, norm_mul, norm_pow, norm_pow, e, mul_assoc]
      refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
      have h4 : (1 / 2 : ℝ) ^ (N + m) * (2 ^ N * ‖z‖ ^ N) = ‖z‖ ^ N * (1 / 2) ^ m := by
        rw [pow_add, show (1 / 2 : ℝ) ^ N * (1 / 2) ^ m * (2 ^ N * ‖z‖ ^ N) =
          (1 / 2 * 2) ^ N * (‖z‖ ^ N * (1 / 2) ^ m) by rw [mul_pow]; ring]
        norm_num
      rw [h4, pow_add]
      exact mul_le_mul_of_nonneg_left h3 (by positivity)
  rw [← hv.tsum_eq, mul_assoc, ← tsum_mul_right]
  exact tsum_of_norm_bounded (hs.mul_right _).hasSum hle

end

end MathlibExt.BringSchottkyZeros
