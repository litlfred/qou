import QOU.Transcendental.MathlibExt.PerronSum.NormCpowSubLe
import MathlibExt.HalfPlaneNorm

/-!
# Interpolated bound for the weight

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 norm_cpow_sub_div_le
-/

set_option autoImplicit false

namespace PerronSum

open Complex

/-- Interpolating the two bounds. -/
theorem norm_cpow_sub_div_le {a δ x : ℝ} (ha : 0 < a) (hδ : 0 ≤ δ) (hδ1 : δ ≤ 1) (hx : 0 < x)
    {s : ℂ} (hs : s.re = a) :
    ‖(((x : ℂ) + 1) ^ (s + 1) - (x : ℂ) ^ (s + 1)) * (s * (s + 1))⁻¹‖ ≤
      2 * ((1 + a) / a) ^ (1 + δ) * (x + 1) ^ (a + δ) * (1 + |s.im|) ^ (-1 - δ) := by
  obtain ⟨h1, h2⟩ := norm_cpow_sub_le hx (hs ▸ ha.le : 0 ≤ s.re)
  rw [hs] at h1 h2
  set N := ‖((x : ℂ) + 1) ^ (s + 1) - (x : ℂ) ^ (s + 1)‖
  have hN : 0 ≤ N := norm_nonneg _
  have hX : 0 < x + 1 := by linarith
  have hX1 : 1 ≤ x + 1 := by linarith
  have hT : 0 < 1 + |s.im| := by positivity
  set m := a / (1 + a)
  have hm : 0 < m := by positivity
  have g1 : m * (1 + |s.im|) ≤ ‖s‖ := norm_ge ha hs.ge
  have g2 : m * (1 + |s.im|) ≤ ‖s + 1‖ := by
    simpa using norm_ge ha (s := s + 1) (by simp; linarith)
  have hs0 : 0 < ‖s‖ := (by positivity : 0 < m * (1 + |s.im|)).trans_le g1
  have hs1 : 0 < ‖s + 1‖ := (by positivity : 0 < m * (1 + |s.im|)).trans_le g2
  have hN2 : N ≤ (‖s + 1‖ * (x + 1) ^ a) ^ (1 - δ) * (2 * (x + 1) ^ (a + 1)) ^ δ := by
    calc N = N ^ (1 - δ) * N ^ δ := by
          rw [← Real.rpow_add_of_nonneg hN (by linarith) hδ]; simp
      _ ≤ _ := by gcongr; try linarith
  have h2δ : (2 : ℝ) ^ δ ≤ 2 := by
    simpa using Real.rpow_le_rpow_of_exponent_le one_le_two hδ1
  have e : (‖s + 1‖ * (x + 1) ^ a) ^ (1 - δ) * (2 * (x + 1) ^ (a + 1)) ^ δ
      = 2 ^ δ * (x + 1) ^ (a + δ) * ‖s + 1‖ ^ (1 - δ) := by
    rw [Real.mul_rpow hs1.le (by positivity), Real.mul_rpow (by norm_num) (by positivity),
      ← Real.rpow_mul hX.le, ← Real.rpow_mul hX.le]
    have : (x + 1) ^ (a + δ) = (x + 1) ^ (a * (1 - δ)) * (x + 1) ^ ((a + 1) * δ) := by
      rw [← Real.rpow_add hX]; ring_nf
    rw [this]; ring
  rw [norm_mul, norm_inv, norm_mul]
  calc N * (‖s‖ * ‖s + 1‖)⁻¹
      ≤ (2 * (x + 1) ^ (a + δ) * ‖s + 1‖ ^ (1 - δ)) * (‖s‖ * ‖s + 1‖)⁻¹ := by
        gcongr; exact hN2.trans (e.le.trans (by gcongr))
    _ = 2 * (x + 1) ^ (a + δ) * (‖s‖⁻¹ * ‖s + 1‖ ^ (-δ)) := by
        rw [show 1 - δ = -δ + 1 by ring, Real.rpow_add_one hs1.ne']; field_simp
    _ ≤ 2 * (x + 1) ^ (a + δ) * ((m * (1 + |s.im|))⁻¹ * (m * (1 + |s.im|)) ^ (-δ)) := by
        gcongr ?_ * (?_ * ?_)
        · exact inv_anti₀ (by positivity) g1
        · exact Real.rpow_le_rpow_of_nonpos (by positivity) g2 (by linarith)
    _ = _ := by
        have : ((1 + a) / a) = m⁻¹ := by simp only [m, inv_div]
        rw [this, ← Real.rpow_neg_one (m * _), ← Real.rpow_add (by positivity),
          Real.mul_rpow hm.le hT.le, Real.inv_rpow hm.le, ← Real.rpow_neg hm.le]
        ring_nf

end PerronSum
