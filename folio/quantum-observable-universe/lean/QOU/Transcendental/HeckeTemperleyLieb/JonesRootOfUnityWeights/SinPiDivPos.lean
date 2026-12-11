import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightTwoCosMulSin

/-!
# `sin_pi_div_pos`

One link of `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`:
Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 sin_pi_div_pos
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

lemma sin_pi_div_pos {m : ℕ} (hm : 2 ≤ m) : 0 < sin (π / m) := by
  have hm0 : (0 : ℝ) < m := by positivity
  apply sin_pos_of_pos_of_lt_pi (by positivity)
  rw [div_lt_iff₀ hm0]
  have : (2 : ℝ) ≤ m := by exact_mod_cast hm
  nlinarith [pi_pos]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
