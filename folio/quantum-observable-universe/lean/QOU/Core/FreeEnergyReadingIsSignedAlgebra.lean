import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.FreeEnergyReadingIsSigned`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.FreeEnergyReadingIsSigned`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Mass.FreeEnergySigned

/-- **The `(1,1)` factor is negative** for every `q > 0` and every non-positive
offset. This is the whole obstruction, and it needs no substrate value. -/
theorem minusFactor_neg {q d : ℝ} (hq : 0 < q) (hd : d ≤ 0) : -q⁻¹ + d < 0 := by
  have : 0 < q⁻¹ := by positivity
  linarith

/-- Positivity of the `(1,1)` summand would need `d > q⁻¹`, and `q⁻¹ > 0`: the
required offset is on the other side of ZERO from every non-positive letter. -/
theorem positivity_would_need_d_gt_inv_q {q d : ℝ} (hq : 0 < q)
    (hpos : 0 < -q⁻¹ + d) : q⁻¹ < d ∧ 0 < d := by
  have h1 : q⁻¹ < d := by linarith
  exact ⟨h1, lt_trans (by positivity) h1⟩

end QOU.Mass.FreeEnergySigned

