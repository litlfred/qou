import QOU.Transcendental.Core.JacobiThetaLocatedCut.ExistsPosSideLe
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# `JacobiThetaLocatedCut`, step 3 of 7: `exists_neg_side_le`

Split from `QOU.Transcendental.Core.JacobiThetaLocatedCut` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_neg_side_le
-/

namespace QOU.Transcendental.JacobiThetaLocatedCut
open QOU.Core.LawvereCut QOU.Core.CutLimit MathlibExt.QPochhammerTheta
variable {t q : ℂ}

/-- Domination of the negative side past an explicit index. -/
theorem exists_neg_side_le (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ∃ K : ℕ, ∀ m : ℕ, ‖jacobiThetaTerm t q (-((m + K : ℕ) : ℤ) - 1)‖ ≤ ‖q‖ ^ m := by
  have hqn : 0 < ‖q‖ := norm_pos_iff.mpr hq0
  have htn : 0 < ‖t‖ := norm_pos_iff.mpr ht
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one htn hq
  have hrs : ‖q‖ ^ M * ‖t‖⁻¹ ≤ 1 := by
    have hmul := mul_le_mul_of_nonneg_right hM.le (inv_nonneg.mpr htn.le)
    rwa [mul_inv_cancel₀ htn.ne'] at hmul
  refine ⟨2 * M + 2, fun m => ?_⟩
  set d := m + (2 * M + 2)
  rw [norm_jacobiThetaTerm, tri_neg_sub_one, tri_natCast, zpow_natCast]
  have hneg_t : ‖t‖ ^ (-((d : ℕ) : ℤ) - 1) = (‖t‖⁻¹) ^ (d + 1) := by
    rw [show -((d : ℕ) : ℤ) - 1 = -((d + 1 : ℕ) : ℤ) by push_cast; ring,
      zpow_neg, zpow_natCast, inv_pow]
  rw [hneg_t]
  have hexp : M * (d + 1) + m ≤ d * (d + 1) / 2 := by
    have h2 : 2 * (M * (d + 1) + m) ≤ d * (d + 1) := by dsimp [d]; nlinarith
    omega
  have hqpow : ‖q‖ ^ (d * (d + 1) / 2) ≤ ‖q‖ ^ (M * (d + 1) + m) :=
    pow_le_pow_of_le_one hqn.le hq.le hexp
  calc ‖q‖ ^ (d * (d + 1) / 2) * (‖t‖⁻¹) ^ (d + 1)
      ≤ ‖q‖ ^ (M * (d + 1) + m) * (‖t‖⁻¹) ^ (d + 1) :=
        mul_le_mul_of_nonneg_right hqpow (pow_nonneg (inv_nonneg.mpr htn.le) _)
    _ = ‖q‖ ^ m * (‖q‖ ^ M * ‖t‖⁻¹) ^ (d + 1) := by rw [pow_add, pow_mul, mul_pow]; ring
    _ ≤ ‖q‖ ^ m * 1 :=
        mul_le_mul_of_nonneg_left (pow_le_one₀ (by positivity) hrs) (pow_nonneg hqn.le m)
    _ = ‖q‖ ^ m := mul_one _
end QOU.Transcendental.JacobiThetaLocatedCut
