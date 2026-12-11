import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `tlWeight_two_cos_mul_sin`

One link of `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights`:
Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 tlWeight_two_cos_mul_sin
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **`d_k(2 cos θ) sin θ = sin((k + 1) θ)`.** -/
theorem tlWeight_two_cos_mul_sin (θ : ℝ) (k : ℕ) :
    tlWeight (2 * cos θ) k * sin θ = sin ((k + 1) * θ) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp
    | 1, _ => simp; rw [show (1 + 1) * θ = 2 * θ by ring, sin_two_mul]; ring
    | k + 2, ih =>
      rw [tlWeight_succ_succ, sub_mul, mul_assoc, ih (k + 1) (by omega), ih k (by omega)]
      push_cast
      have e1 : ((k : ℝ) + 2 + 1) * θ = ((k : ℝ) + 1 + 1) * θ + θ := by ring
      have e2 : ((k : ℝ) + 1) * θ = ((k : ℝ) + 1 + 1) * θ - θ := by ring
      rw [e1, e2, sin_add, sin_sub]
      ring

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
