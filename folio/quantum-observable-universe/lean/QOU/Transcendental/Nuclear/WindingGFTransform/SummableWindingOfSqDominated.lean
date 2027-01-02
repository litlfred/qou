import QOU.Transcendental.Nuclear.WindingGFTransform.SummableSqDominatedNat
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# `WindingGFTransform`, step 6 of 8: `summable_winding_of_sq_dominated`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 summable_winding_of_sq_dominated
-/

namespace QOU.QBeta.WindingGFTransform
open Complex

/-- **Entirety of square-dominated winding families.** If
`|c e| ≤ A·ρ^{(natAbs e)²}` with `0 < ρ < 1`, then `Σ_e c e · wᵉ`
converges absolutely for EVERY `w ≠ 0`: the winding generating function
is entire on `ℂ*`. This is the machine-checked consequence of the
quadratic-lead decay; no analytic continuation is ever needed. -/
theorem summable_winding_of_sq_dominated {c : ℤ → ℝ} {A ρ : ℝ}
    (hA : 0 ≤ A) (hρ0 : 0 < ρ) (hρ1 : ρ < 1)
    (hc : ∀ e : ℤ, |c e| ≤ A * ρ ^ e.natAbs ^ 2)
    {w : ℂ} (hw : w ≠ 0) :
    Summable (fun e : ℤ => (c e : ℂ) * w ^ e) := by
  have hw0 : (0 : ℝ) < ‖w‖ := norm_pos_iff.mpr hw
  set R : ℝ := max ‖w‖ ‖w‖⁻¹ with hRdef
  have hR1 : 1 ≤ R := by
    rcases le_total 1 ‖w‖ with h | h
    · exact le_max_of_le_left h
    · exact le_max_of_le_right (one_le_inv_iff₀.mpr ⟨hw0, h⟩)
  refine Summable.of_norm ?_
  have hbound : ∀ e : ℤ, ‖(c e : ℂ) * w ^ e‖ ≤ A * ρ ^ e.natAbs ^ 2 * R ^ e.natAbs := by
    intro e
    rw [norm_mul, norm_zpow, Complex.norm_real]
    have hwR : ‖w‖ ^ e ≤ R ^ e.natAbs := by
      rcases Int.natAbs_eq e with he | he
      · rw [he, zpow_natCast]
        exact pow_le_pow_left₀ hw0.le (le_max_left _ _) _
      · rw [he, zpow_neg, zpow_natCast, ← inv_pow]
        simp only [Int.natAbs_neg, Int.natAbs_natCast]
        exact pow_le_pow_left₀ (inv_nonneg.mpr hw0.le) (le_max_right _ _) _
    have h1 : |c e| * ‖w‖ ^ e ≤ (A * ρ ^ e.natAbs ^ 2) * R ^ e.natAbs := by
      refine mul_le_mul (hc e) hwR (zpow_nonneg hw0.le e) ?_
      have := abs_nonneg (c e)
      nlinarith [hc e]
    simpa [mul_assoc] using h1
  refine Summable.of_nonneg_of_le (fun e => norm_nonneg _) hbound ?_
  have hnat := summable_sq_dominated_nat hA hρ0 hρ1 hR1
  refine Summable.of_nat_of_neg ?_ ?_
  · exact hnat.congr fun n => by simp
  · exact hnat.congr fun n => by simp
end QOU.QBeta.WindingGFTransform
