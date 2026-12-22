/-
# Class B in `e = -ln b` letters: the `2 ln q` cap never used positivity

Archimedean specialisation (§7c) of `QOU/Hecke/BondCutSymmetryNoSignDefinite.lean`.
The generic file proves that a uniform energy shift leaves the p–n slope `δ`
exactly fixed and adds a pure volume term, and that beating the convex cap is
equivalent to putting the interface outside the convex hull. This file puts
those in bond-factor letters and composes them with the existing
`BondCutSymmetryLogBound.energySlope_convex_le_two_log`.

## The decisive reading of the existing bound

`energySlope_convex_le` takes `0 < b_nn`, `b_nn ≤ b_pp`, `0 ≤ w ≤ 1` — and
**nothing else**. In particular it never assumes `b ≤ 1`, which is what
`bondSum_nonneg` needs to make the energies non-negative. So invariant (1) of
`BondCutSymmetry` — `δ ≤ 2 ln q` for every convex interface, hence
`a_A^eff ≤ (k/2)·E₀·ln q` on a well-mixed degree-`k` graph — holds verbatim for
class B. `classB_symmetryCoeff_le_of_convex` and
`classB_rescaled_symmetryCoeff_le` state that composition explicitly, because
"the hypothesis is absent from the statement" is an observation and "the bound
still holds for a class-B instance" is a theorem.

**Positivity was never the binding constraint on the magnitude.** It was the
binding constraint on *one* thing only — the layout-free neutron-matter
argument, invariant (2) — and the generic sibling prices that escape as
`e_nn < 0`, i.e. `b_nn > 1`.

## Class B is reachable by a uniform rescaling, and costs exactly zero in `δ`

`exists_bondRescale_all_energies_neg`: for any positive bond factors there is a
common `c > 0` making all three energies strictly negative — a fully repulsive
law — with `δ` **unchanged**, because a common factor is a common additive shift
of the logarithms and `δ` is a second difference. So the uniform sub-class of B
is powerless on the symmetry term by an identity, not by an estimate.

Producer: `computations/qbeta/qbeta_class_b_nonsigndefinite_bond_probe.py`.
Bean `qou-brng`.
-/

import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real

/-! ## Class B in bond-factor letters 

Archimedean step: T3 `energy_neg_iff_one_lt_bond`. The remaining 6 statement(s) of this file are one per module in the `BondCutSymmetryNoSignDefiniteLogBound/` chain; import `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound.InterfaceBelowOfGtTwoLog` for all of them.

-/

/-- **Class B is `b > 1`.** A bond energy `e = -ln b` is negative — repulsive —
exactly when its bond factor exceeds one. This is the definition the enumeration
in bean `qou-brng` gives, made checkable against a derived number. -/
theorem energy_neg_iff_one_lt_bond {b : ℝ} (hb : 0 < b) :
    -Real.log b < 0 ↔ 1 < b := by
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    have : Real.log b ≤ 0 := Real.log_nonpos hb.le hc
    linarith
  · intro h
    have : 0 < Real.log b := Real.log_pos h
    linarith

/-! ## A uniform bond rescaling leaves `δ` fixed -/

/-- The convex interface of a positive pair of like-species bonds is positive —
needed to rescale it. -/
theorem interface_pos {bpp bnn w : ℝ} (hnn : 0 < bnn) (h : bnn ≤ bpp)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) : 0 < interface bpp bnn w :=
  lt_of_lt_of_le hnn (interface_mem h hw0 hw1).1


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
