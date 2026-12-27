import QOU.Transcendental.MathlibExt.MurakamiYokota.Factors.ThreeMulLeSin

/-!
# The factors of the sum: `fac_near`

Bounds for the factors at `t = (i + 1/2)/(N + i + 1/2)`.

Archimedean step: T3 fac_near
-/

set_option autoImplicit false

open Filter Topology

namespace MathlibExt.MurakamiYokota

/-- The factors near the start. The product of sines is the factor (`fac_eq_sin`). -/
theorem fac_near {N : ℕ} (hN : 0 < N) {a : ℝ} (ha : 0 < a) {j : ℕ}
    (hj : (j : ℝ) + 1 + a ≤ (N + a) / 6) :
    36 / (N + a) ^ 2 * (|(j : ℝ) + 1 - a| * (j + 1 + a)) ≤
      |4 * Real.sin (Real.pi * ((j + 1 - a) / (N + a))) *
      Real.sin (Real.pi * ((j + 1 + a) / (N + a)))| := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hL : 0 < N + a := by positivity
  have hs1 : ((j : ℝ) + 1 + a) / (N + a) ≤ 1 / 6 := by rw [div_le_iff₀ hL]; linarith
  have hs2 : |(j : ℝ) + 1 - a| / (N + a) ≤ 1 / 6 := by
    refine le_trans ?_ hs1
    gcongr
    rw [abs_le]; constructor <;> linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have h1 := three_mul_le_sin (by positivity) hs1
  have h2 := three_mul_le_sin (by positivity) hs2
  have h3 : |Real.sin (Real.pi * (((j : ℝ) + 1 - a) / (N + a)))| =
      Real.sin (Real.pi * (|(j : ℝ) + 1 - a| / (N + a))) := by
    have h0 : 0 ≤ Real.sin (Real.pi * (|(j : ℝ) + 1 - a| / (N + a))) := by
      refine le_trans ?_ h2; positivity
    rcases abs_cases ((j : ℝ) + 1 - a) with ⟨h, -⟩ | ⟨h, -⟩
    · rw [h] at h0 ⊢; exact abs_of_nonneg h0
    · rw [h] at h0 ⊢
      rw [show Real.pi * (((j : ℝ) + 1 - a) / (N + a)) =
        -(Real.pi * (-((j : ℝ) + 1 - a) / (N + a))) by ring, Real.sin_neg, abs_neg]
      exact abs_of_nonneg h0
  have h4 : 0 ≤ Real.sin (Real.pi * (((j : ℝ) + 1 + a) / (N + a))) := by
    refine le_trans ?_ h1; positivity
  rw [abs_mul, abs_mul, h3, abs_of_nonneg h4,
    abs_of_pos (by norm_num : (0:ℝ) < 4)]
  calc 36 / (N + a) ^ 2 * (|(j : ℝ) + 1 - a| * (j + 1 + a))
      = 4 * (3 * (|(j : ℝ) + 1 - a| / (N + a))) * (3 * (((j : ℝ) + 1 + a) / (N + a))) := by
        field_simp; ring
    _ ≤ _ := by
        have h0 := (by positivity : 0 ≤ 3 * (|(j : ℝ) + 1 - a| / (N + a))).trans h2
        gcongr

end MathlibExt.MurakamiYokota
