import QOU.Transcendental.Zeta.CarlsonTheorem.SEqZeroIff

/-!
# `CarlsonTheorem`: `sin(π z)` is isolated-zero around each integer `k`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834, bean `qou-tnz0`).

Archimedean step: T3 eventually_S_ne
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem eventually_S_ne (k : ℤ) : ∀ᶠ z in 𝓝 (k : ℂ), z ≠ (k : ℂ) → sinPi z ≠ 0 := by
  filter_upwards [Metric.ball_mem_nhds (k : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)] with z hz hzk hS
  obtain ⟨m, rfl⟩ := S_eq_zero_iff.1 hS
  rw [Metric.mem_ball, Complex.dist_eq, ← Int.cast_sub, Complex.norm_intCast] at hz
  have hmk : m - k ≠ 0 := fun h => hzk (by rw [sub_eq_zero.1 h])
  have : (1 : ℝ) ≤ |((m - k : ℤ) : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hmk
  linarith

end QOU.Transcendental.Zeta.CarlsonTheorem
