import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# `QOU.Nuclear.SpinReadingSWaveIsospin` — spin reading of the bond-letter exchange on an s-wave pair (gap G5)

The bond letter `V(2)³` gives the interface exchange two edge weights, one per isospin channel
(`computations/probes/edge_isospin_channels`).  The **flavour reading** puts weight `a` on `T = 0`
and `b` on `T = 1`.  The **spin reading** puts the same two numbers on the spin channels.  The
p-shell test (`docs/audits/2026-12-04-pshell-exchange-sign.md`, bean `qou-1n5o`) found that, in a
0p shell with full antisymmetry, the spin reading gives `T = |T_z|` for every isobar `A = 5..16`.

This file proves the algebra under that statement and isolates the one premise that is not proved.

## What is proved

1. `ptau_eq_neg_psigma`: in any ring, if the spin exchange `Pσ` is an involution and the pair is
   s-wave in the sense `Pσ Pτ = −1` (space exchange `+1`, total exchange `−1`), then `Pτ = −Pσ`.
2. `isospinSinglet_eq_spinTriplet`, `isospinTriplet_eq_spinSinglet`: so `2Π_{T=0} = 1 − Pτ` equals
   `2Π_{S=1} = 1 + Pσ`, and `2Π_{T=1} = 2Π_{S=0}`.
3. `spinReading_eq_flavourReading`: the spin reading with weights `(a on S = 1, b on S = 0)` is the
   same operator as the flavour reading with weights `(a on T = 0, b on T = 1)`.  The two readings
   differ only by which number goes on which channel.
4. `isospinZero_lower_iff`, `isospin_splitting`: with energies `−E₀·w`, `E₀ > 0`, the `T = 0`
   channel is lower iff its weight is larger, and the splitting is `E₀ (a − b)`.
5. `SpinReadingPShellPair` (conjecture class, no instance): its one content field is the premise
   that, in the p-shell under the spin reading, the larger edge weight sits on `S = 1`.
   `groundIsospin_eq_abs_Tz` derives from it that the `T_z = 0` pair has ground isospin `0 = |T_z|`.

## What is NOT proved

* The premise of item 5.  It is a numerical result of a probe (shell diagonalisation in mpmath), not
  a theorem, and it is a reading of the letter, not a derivation that the reading is the right one.
* That the flavour reading is wrong.  Under the flavour reading the same weights give the wrong sign
  (`T = 1` lower); see `docs/audits/2026-12-03-spin-reading-14c.md`.
* Any value in MeV.  No measured value appears; `E₀` and the weights are parameters.

Refs: [leitner2026] chapter "nuclear interactions", gap G5.
-/

namespace QOU.Nuclear.SpinReadingSWaveIsospin

/-! ## 1. The s-wave exchange identity (any ring) -/

section Ring

variable {A : Type*} [Ring A]

/-- On an s-wave pair (`Pσ Pτ = −1`) with `Pσ² = 1`, the isospin exchange is minus the spin
exchange. -/
theorem ptau_eq_neg_psigma {Ps Pt : A} (hs : Ps * Ps = 1) (hst : Ps * Pt = -1) : Pt = -Ps := by
  calc Pt = (Ps * Ps) * Pt := by rw [hs, one_mul]
    _ = Ps * (Ps * Pt) := by rw [mul_assoc]
    _ = -Ps := by rw [hst, mul_neg, mul_one]

/-- `2Π_{T=0} = 2Π_{S=1}` on an s-wave pair. -/
theorem isospinSinglet_eq_spinTriplet {Ps Pt : A} (hs : Ps * Ps = 1) (hst : Ps * Pt = -1) :
    1 - Pt = 1 + Ps := by
  rw [ptau_eq_neg_psigma hs hst, sub_neg_eq_add]

/-- `2Π_{T=1} = 2Π_{S=0}` on an s-wave pair. -/
theorem isospinTriplet_eq_spinSinglet {Ps Pt : A} (hs : Ps * Ps = 1) (hst : Ps * Pt = -1) :
    1 + Pt = 1 - Ps := by
  rw [ptau_eq_neg_psigma hs hst, ← sub_eq_add_neg]

/-- The spin reading `(a on S = 1, b on S = 0)` equals the flavour reading `(a on T = 0,
b on T = 1)` on an s-wave pair (both sides are twice the operator). -/
theorem spinReading_eq_flavourReading {Ps Pt : A} (a b : A) (hs : Ps * Ps = 1)
    (hst : Ps * Pt = -1) : a * (1 + Ps) + b * (1 - Ps) = a * (1 - Pt) + b * (1 + Pt) := by
  rw [isospinSinglet_eq_spinTriplet hs hst, isospinTriplet_eq_spinSinglet hs hst]

/-- The `T = 1` minus `T = 0` splitting is `E₀ (a − b)` (any commutative ring). -/
theorem isospin_splitting {R : Type*} [CommRing R] (E0 a b : R) :
    -E0 * b - -E0 * a = E0 * (a - b) := by ring

end Ring

/-! ## 2. Which channel is lower (ordered field) -/

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- With channel energies `−E₀·w`, `E₀ > 0`, the `T = 0` channel (weight `a`) lies below the
`T = 1` channel (weight `b`) iff `b < a`. -/
theorem isospinZero_lower_iff (E0 a b : R) (hE : 0 < E0) : -E0 * a < -E0 * b ↔ b < a := by
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

/-- **Conjecture class (no instance in the corpus).**  The underived premise of G5 under the spin
reading in a 0p shell: the edge weight on `S = 1` (`wS1`) exceeds the one on `S = 0` (`wS0`).
`E0 > 0` is the energy unit of the bond letter. -/
class SpinReadingPShellPair (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  E0 : R
  wS1 : R
  wS0 : R
  E0_pos : 0 < E0
  /-- The premise: the larger weight sits on `S = 1` (p-shell probe, bean `qou-1n5o`). -/
  triplet_heavier : wS0 < wS1

/-- **Conditional on `SpinReadingPShellPair`:** on the s-wave `T_z = 0` pair, the `T = 0` channel
(which carries `wS1` by `spinReading_eq_flavourReading`) lies strictly below `T = 1`, so the
ground isospin is `0 = |T_z|`, with splitting `E₀ (wS1 − wS0) > 0`. -/
theorem groundIsospin_eq_abs_Tz [P : SpinReadingPShellPair R] :
    -P.E0 * P.wS1 < -P.E0 * P.wS0 ∧ 0 < -P.E0 * P.wS0 - -P.E0 * P.wS1 := by
  refine ⟨(isospinZero_lower_iff P.E0 P.wS1 P.wS0 P.E0_pos).2 P.triplet_heavier, ?_⟩
  rw [isospin_splitting]
  exact mul_pos P.E0_pos (sub_pos.2 P.triplet_heavier)

end Order

end QOU.Nuclear.SpinReadingSWaveIsospin
