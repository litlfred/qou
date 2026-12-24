import QOU.Transcendental.Core.JacobiThetaLocatedCut.NormPartialSubTsumLe
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# `JacobiThetaLocatedCut`, step 2 of 7: `exists_pos_side_le`

Split from `QOU.Transcendental.Core.JacobiThetaLocatedCut` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_pos_side_le
-/

namespace QOU.Transcendental.JacobiThetaLocatedCut
open QOU.Core.LawvereCut QOU.Core.CutLimit MathlibExt.QPochhammerTheta

variable {t q : ℂ}

/-- Domination of the positive side past an explicit index. -/
theorem exists_pos_side_le (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ∃ K : ℕ, ∀ m : ℕ, ‖jacobiThetaTerm t q ((m + K : ℕ) : ℤ)‖ ≤ ‖q‖ ^ m := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have htn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (inv_pos.mpr htn) hq
  have hrs : ‖q‖ ^ N * ‖t‖ ≤ 1 := by
    have hmul := mul_le_mul_of_nonneg_right hN.le htn.le
    rwa [inv_mul_cancel₀ htn.ne'] at hmul
  refine ⟨2 * N + 2, fun m => ?_⟩
  set n := m + (2 * N + 2)
  rw [norm_jacobiThetaTerm, tri_natCast, zpow_natCast, zpow_natCast]
  have hexp : N * n + m ≤ n * (n + 1) / 2 := by
    have h2 : 2 * (N * n + m) ≤ n * (n + 1) := by dsimp [n]; nlinarith
    omega
  have hqpow : ‖q‖ ^ (n * (n + 1) / 2) ≤ ‖q‖ ^ (N * n + m) :=
    pow_le_pow_of_le_one hqn.le hq.le hexp
  calc ‖q‖ ^ (n * (n + 1) / 2) * ‖t‖ ^ n
      ≤ ‖q‖ ^ (N * n + m) * ‖t‖ ^ n :=
        mul_le_mul_of_nonneg_right hqpow (pow_nonneg htn.le n)
    _ = ‖q‖ ^ m * (‖q‖ ^ N * ‖t‖) ^ n := by rw [pow_add, pow_mul, mul_pow]; ring
    _ ≤ ‖q‖ ^ m * 1 :=
        mul_le_mul_of_nonneg_left (pow_le_one₀ (by positivity) hrs) (pow_nonneg hqn.le m)
    _ = ‖q‖ ^ m := mul_one _
end QOU.Transcendental.JacobiThetaLocatedCut
