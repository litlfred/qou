import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightTwoCosMulSin
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.SinPiDivPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnity
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityVanish

/-!
# `tlWeight_rootOfUnity_last`

One link of `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`:
Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 tlWeight_rootOfUnity_last
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **One step past the level:** `d_m(2 cos(π/m)) = -1`. -/
theorem tlWeight_rootOfUnity_last {m : ℕ} (hm : 2 ≤ m) :
    tlWeight (2 * cos (π / m)) m = -1 := by
  rw [tlWeight_rootOfUnity hm]
  have : ((m : ℝ) + 1) * (π / m) = π / m + π := by
    field_simp; ring
  rw [this, sin_add_pi, neg_div, div_self (sin_pi_div_pos hm).ne']

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
