import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightTwoCosMulSin
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.SinPiDivPos

/-!
# `tlWeight_rootOfUnity`

One link of `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`:
Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 tlWeight_rootOfUnity
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- The weight at `q = e^{iπ/m}` is the quantum integer `sin((k+1)π/m) / sin(π/m)`. -/
theorem tlWeight_rootOfUnity {m : ℕ} (hm : 2 ≤ m) (k : ℕ) :
    tlWeight (2 * cos (π / m)) k = sin ((k + 1) * (π / m)) / sin (π / m) := by
  rw [eq_div_iff (sin_pi_div_pos hm).ne', tlWeight_two_cos_mul_sin]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
