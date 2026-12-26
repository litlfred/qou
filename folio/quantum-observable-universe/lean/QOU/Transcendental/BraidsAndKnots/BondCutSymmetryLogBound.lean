/-
# The convex interface bounds the bond-cut slope by `2 ln q`

Archimedean specialisation (§7c) of `QOU/Hecke/BondCutSymmetry.lean`, in the
`e = -ln b` letters. The generic file proves that the whole layout dependence
of a pair-additive bond count is `δ · n_pn` with `δ = e_pn - (e_pp+e_nn)/2`,
and that on a well-mixed degree-`k` graph the symmetry coefficient is
`E₀·δ·k/4`. This file bounds `δ` for the corpus's actual interface.

The corpus's p–n bond is a convex combination `b_pn = w·b_pp + (1-w)·b_nn`
(`SymmetrySignAmGm`, `weight_of_convention`). For any `w ∈ [0,1]` the interface
lies between the two like-species bonds, so `δ ≤ (e_nn - e_pp)/2`
(`energySlope_convex_le`), and with the pinned `b_pp = q²/[2]_q`,
`b_nn = q⁻²/[2]_q` that is **exactly `2 ln q`** (`half_splitting_pinned`,
`energySlope_convex_le_two_log`). At `q₀` the bound is `0.2087`; the corpus's
`δ` is `-0.0218`. Through `BondCutSymmetry.bondSum_wellMixed_symmetry` the
symmetry coefficient of *any* convex interface on a degree-`k` well-mixed graph
is at most `(k/2)·E₀·ln q` — `0.44` MeV at `k = 2`, `2.65` MeV at `k = 12`,
against the SEMF `a_A ≈ 23.7` MeV. Flipping the sign is cheap; supplying the
magnitude is not available to any interface weight.

Producer: `computations/qbeta/qbeta_bond_cut_symmetry_shape_probe.py`.
Bean `qou-qve5`.
-/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.BondCutSymmetry

namespace QOU.Hecke.BondCutSymmetryLogBound

/-! Archimedean step: T3 `energySlope_eq_log_form`. The remaining 3 statement(s) of this file are one per module in the `BondCutSymmetryLogBound/` chain; import `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog` for all of them. -/

open QOU.Hecke.BondCutSymmetry

section Real

open Real

/-- The corpus's p–n bond: a convex combination of the like-species bonds
(`SymmetrySignAmGm.weight_of_convention` derives `w = 1/2 + δ_f/4`). -/
noncomputable def interface (bpp bnn w : ℝ) : ℝ :=
  w * bpp + (1 - w) * bnn

/-- `energySlope` in `e = -ln b` letters is `SymmetrySignAmGm.delta` — the same
number, so the AM-vs-GM sign result transfers verbatim. -/
theorem energySlope_eq_log_form (bpp bpn bnn : ℝ) :
    energySlope (-Real.log bpp) (-Real.log bpn) (-Real.log bnn)
      = (Real.log bpp + Real.log bnn) / 2 - Real.log bpn := by
  simp only [energySlope_eq_div]
  ring

/-- For a convex weight the interface lies between the two like-species bonds. -/
theorem interface_mem {bpp bnn w : ℝ} (h : bnn ≤ bpp) (hw0 : 0 ≤ w) (hw1 : w ≤ 1) :
    bnn ≤ interface bpp bnn w ∧ interface bpp bnn w ≤ bpp := by
  unfold interface
  constructor <;> nlinarith


end Real
end QOU.Hecke.BondCutSymmetryLogBound
