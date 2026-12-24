import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound.EnergySlopeBondRescale
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

/-!
# `BondCutSymmetryNoSignDefiniteLogBound`, step 3 of 7: `exists_bondRescale_all_energies_neg`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_bondRescale_all_energies_neg
-/


namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real


/-- **Class B is reachable from any positive law, at zero cost in `δ`.** For any
positive bond factors there is a common scale `c > 0` making all three energies
strictly negative — every bond repulsive, `bondSum_nonneg` fully escaped — while
the p–n slope, and hence the whole symmetry coefficient, is *identically* the
one before the rescaling.

So the cheapest and most natural way into class B changes nothing the symmetry
term sees. Whatever class B can do, it cannot do it uniformly. -/
theorem exists_bondRescale_all_energies_neg {bpp bpn bnn : ℝ}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn) :
    ∃ c : ℝ, 0 < c
      ∧ -Real.log (c * bpp) < 0 ∧ -Real.log (c * bpn) < 0 ∧ -Real.log (c * bnn) < 0
      ∧ energySlope (-Real.log (c * bpp)) (-Real.log (c * bpn)) (-Real.log (c * bnn))
          = energySlope (-Real.log bpp) (-Real.log bpn) (-Real.log bnn) := by
  have one_lt_scaled_real : ∀ {x y z : ℝ}, 0 < x → 0 < y → 0 < z →
      1 < (1 / x + 1 / y + 1 / z) * x := fun hx hy hz => by
    have h := one_lt_scaled hx hy hz (isUnit_iff_ne_zero.mpr hx.ne')
      (isUnit_iff_ne_zero.mpr hy.ne') (isUnit_iff_ne_zero.mpr hz.ne')
    simpa only [Ring.inverse_eq_inv', one_div] using h
  set c : ℝ := 1 / bpp + 1 / bpn + 1 / bnn with hcdef
  have hc : 0 < c := by rw [hcdef]; positivity
  refine ⟨c, hc, ?_, ?_, ?_, energySlope_bondRescale hpp hpn hnn hc⟩
  · exact (energy_neg_iff_one_lt_bond (mul_pos hc hpp)).2 (by
      rw [hcdef]; exact one_lt_scaled_real hpp hpn hnn)
  · exact (energy_neg_iff_one_lt_bond (mul_pos hc hpn)).2 (by
      have hperm : c = 1 / bpn + 1 / bpp + 1 / bnn := by rw [hcdef]; ring
      rw [hperm]; exact one_lt_scaled_real hpn hpp hnn)
  · exact (energy_neg_iff_one_lt_bond (mul_pos hc hnn)).2 (by
      have hperm : c = 1 / bnn + 1 / bpp + 1 / bpn := by rw [hcdef]; ring
      rw [hperm]; exact one_lt_scaled_real hnn hpp hpn)


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
