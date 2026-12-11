import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightTwoCosMulSin
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.SinPiDivPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnity

/-!
# `tlWeight_rootOfUnity_pos`

One link of `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`:
Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 tlWeight_rootOfUnity_pos
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **Positivity below the level:** `d_k(2 cos(π/m)) > 0` for `k + 1 < m`. -/
theorem tlWeight_rootOfUnity_pos {m : ℕ} (hm : 2 ≤ m) {k : ℕ} (hk : k + 1 < m) :
    0 < tlWeight (2 * cos (π / m)) k := by
  rw [tlWeight_rootOfUnity hm]
  apply div_pos _ (sin_pi_div_pos hm)
  have hm0 : (0 : ℝ) < m := by positivity
  apply sin_pos_of_pos_of_lt_pi (by positivity)
  have : ((k : ℝ) + 1) < m := by exact_mod_cast hk
  rw [mul_div_assoc', div_lt_iff₀ hm0]
  nlinarith [pi_pos]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
