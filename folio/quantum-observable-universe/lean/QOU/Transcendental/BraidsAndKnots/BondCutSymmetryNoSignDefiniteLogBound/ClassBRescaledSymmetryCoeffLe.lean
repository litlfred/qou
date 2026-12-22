import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound.ClassBSymmetryCoeffLeOfConvex
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

/-!
# `BondCutSymmetryNoSignDefiniteLogBound`, step 5 of 7: `classB_rescaled_symmetryCoeff_le`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classB_rescaled_symmetryCoeff_le
-/


namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real


/-- **The same cap after the class-B rescaling.** Rescale all three pinned bonds
by any `c > 0` — in particular by one large enough to make every energy negative
(`exists_bondRescale_all_energies_neg`) — and the bound is *the same number*.
Class B's cap equals the positive class's cap, identically, not approximately. -/
theorem classB_rescaled_symmetryCoeff_le {q w μ c : ℝ} (hq : 1 ≤ q)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) (hμ : 0 < μ) (hc : 0 < c) :
    symmetryCoeff (-Real.log (c * (q ^ 2 / (q + 1 / q))))
        (-Real.log (c * interface (q ^ 2 / (q + 1 / q)) ((q ^ 2)⁻¹ / (q + 1 / q)) w))
        (-Real.log (c * ((q ^ 2)⁻¹ / (q + 1 / q)))) μ
      ≤ 2 * Real.log q * μ / 4 := by
  have hq0 : 0 < q := by linarith
  have hsum : 0 < q + 1 / q := by positivity
  have hbpp : 0 < q ^ 2 / (q + 1 / q) := by positivity
  have hbnn : 0 < (q ^ 2)⁻¹ / (q + 1 / q) := by positivity
  have hbpn : 0 < interface (q ^ 2 / (q + 1 / q)) ((q ^ 2)⁻¹ / (q + 1 / q)) w :=
    interface_pos hbnn (by
      have h := pinned_bnn_le_bpp hq (isUnit_iff_ne_zero.mpr hq0.ne')
      simp only [Ring.inverse_eq_inv'] at h
      rw [one_div, div_eq_mul_inv, div_eq_mul_inv]; exact h) hw0 hw1
  refine symmetryCoeff_le_of_energySlope_le hμ ?_
  rw [energySlope_bondRescale hbpp hbpn hbnn hc]
  exact energySlope_convex_le_two_log hq hw0 hw1


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
