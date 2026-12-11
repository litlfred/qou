import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightTwoCosMulSin
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.SinPiDivPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnity
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityVanish
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityLast

/-!
# `tlWeight_neg_between`

One link of `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`:
Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 tlWeight_neg_between
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **No positivity between Jones values:** for `π/(m+1) < θ < π/m` (`m ≥ 1`), the weight
`d_m(2 cos θ)` is negative. -/
theorem tlWeight_neg_between {m : ℕ} (hm : 1 ≤ m) {θ : ℝ} (h1 : π / (m + 1) < θ)
    (h2 : θ < π / m) : tlWeight (2 * cos θ) m < 0 := by
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hθ0 : 0 < θ := lt_trans (by positivity) h1
  have hθπ : θ < π := lt_of_lt_of_le h2 (by rw [div_le_iff₀ hm0]; nlinarith [pi_pos])
  have hs : 0 < sin θ := sin_pos_of_pos_of_lt_pi hθ0 hθπ
  have key := tlWeight_two_cos_mul_sin θ m
  -- `(m+1)θ ∈ (π, 2π)`
  have hlo : π < ((m : ℝ) + 1) * θ := by
    rw [div_lt_iff₀ (by positivity)] at h1; linarith
  have hhi : ((m : ℝ) + 1) * θ < 2 * π := by
    rw [lt_div_iff₀ hm0] at h2; nlinarith [pi_pos]
  have hneg : sin (((m : ℝ) + 1) * θ) < 0 := by
    have : sin (((m : ℝ) + 1) * θ) = -sin (((m : ℝ) + 1) * θ - π) := by
      rw [sin_sub_pi]; ring
    rw [this, neg_lt_zero]
    exact sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  by_contra hc
  push_neg at hc
  have : 0 ≤ tlWeight (2 * cos θ) m * sin θ := mul_nonneg hc hs.le
  linarith

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
