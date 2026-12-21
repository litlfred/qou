/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TransferChannelAndQuantumPressureCalculus

/-!
# SM-36 rows 30-31: arity-2 Kron-Schur coupling `K[2]`

Ring-first (`[CommRing R]`, no fractions, no `Real`, no `sorry`).

* `kronSchur2 a b c d = a * d - b * c`: the cleared Schur complement of the block
  `((a, b), (c, d))` with respect to the pivot `d` (the Schur complement `a - b d⁻¹ c`
  multiplied through by `d`, so no division occurs).
* For the seesaw block `((0, y), (y, M))` it is `-y ^ 2`.
* For the light-heavy block `((mNu, mD), (mD, MR))` it vanishes exactly when the row-30
  relation `MR * mNu = mD ^ 2` holds.
* `kronSchur2` is the `(0,0)` entry of `kronElim` of
  `QOU.StandardModel.TransferChannelCalculus`.
* The Sweedler step `sweedlerStep MZ s k = MZ * s ^ k` is division-free; the row-31
  geometric-mean relation is stated for it and tied to
  `sweedler_geometric_mean_unique`.

Not tied: no statement here identifies the symbols `mNu`, `mD`, `MR` with any physical
quantity, and no measured value appears.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SmRowsKronSchur

open QOU.StandardModel.TransferChannelCalculus

variable {R : Type*} [CommRing R]

/-- Cleared Schur complement of the block `((a, b), (c, d))` against the pivot `d`. -/
def kronSchur2 (a b c d : R) : R := a * d - b * c

/-- The seesaw block `((0, y), (y, M))` has cleared Schur complement `-y ^ 2`. -/
theorem kronSchur2_seesaw_block (y M : R) : kronSchur2 0 y y M = -(y ^ 2) := by
  unfold kronSchur2; ring

/-- Row 30: for the light-heavy block `((mNu, mD), (mD, MR))` the cleared Schur complement
vanishes iff `MR * mNu = mD ^ 2`. -/
theorem kronSchur2_light_heavy_zero_iff (mNu mD MR : R) :
    kronSchur2 mNu mD mD MR = 0 ↔ MR * mNu = mD ^ 2 := by
  unfold kronSchur2
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-- Row 30 recovered: if `mNu * MR = mD ^ 2` the light-heavy cleared Schur complement is `0`,
and for any `mNu`, `kronSchur2 mNu mD mD MR = MR * mNu - mD ^ 2`. -/
theorem row30_recovered (mNu mD MR : R) (h : mNu * MR = mD ^ 2) :
    kronSchur2 mNu mD mD MR = 0 ∧ kronSchur2 mNu mD mD MR = MR * mNu - mD ^ 2 := by
  unfold kronSchur2
  exact ⟨by linear_combination h, by ring⟩

/-- The seesaw block pivoted at `MR` gives, once the light entry satisfies the row-30
relation, the cleared effective light entry `MR * mNu = -(kronSchur2 0 mD mD MR)`. -/
theorem seesaw_effective_light_entry (mNu mD MR : R) (h : MR * mNu = mD ^ 2) :
    MR * mNu = -(kronSchur2 0 mD mD MR) := by
  rw [kronSchur2_seesaw_block, h]; ring

/-- Tie to `kronElim`: `kronSchur2` is the `(0,0)` entry of the cleared Kron elimination
with pivot `d`, outgoing coupling `b` and incoming coupling `c`. -/
theorem kronSchur2_eq_kronElim_a (a b c d : R) :
    kronSchur2 a b c d = (kronElim d ⟨a, 0, 0, 0⟩ b 0 c 0).a := by
  simp only [kronElim, kronSchur2]; ring

/-- Tie to the Kirchhoff form: with a symmetric coupling `y`, eliminating a node with pivot `p`
from a port with no self-term gives `-(y ^ 2)` at the `(0,0)` entry. -/
theorem kronElim_seesaw_entry (p y : R) :
    (kronElim p ⟨0, 0, 0, 0⟩ y y y y).a = -(y ^ 2) := by
  simp only [kronElim]; ring

/-- Division-free Sweedler step. -/
def sweedlerStep (MZ s : R) (k : ℕ) : R := MZ * s ^ k

/-- Row 31, cleared: `(sweedlerStep MZ s 7) ^ 2 = MZ * sweedlerStep MZ s 14`. -/
theorem sweedlerStep_geometric_mean (MZ s : R) :
    sweedlerStep MZ s 7 ^ 2 = MZ * sweedlerStep MZ s 14 := by
  unfold sweedlerStep; ring

/-- Tie to `sweedler_geometric_mean_unique`: over a strictly ordered ring, `sweedlerStep MZ s 7`
is the unique positive `x` with `x ^ 2 = MZ * sweedlerStep MZ s 14`. -/
theorem sweedlerStep_unique
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (MZ s x : S) (hMZ : 0 < MZ) (hs : 0 < s) :
    sweedlerStep MZ s 7 ^ 2 = MZ * sweedlerStep MZ s 14 ∧
      (0 < x → x ^ 2 = MZ * sweedlerStep MZ s 14 → x = sweedlerStep MZ s 7) := by
  have := QOU.StandardModel.TransferChannelCalculus.sweedler_geometric_mean_unique
    MZ s (sweedlerStep MZ s 14) x hMZ hs rfl
  exact this

/-- The seesaw relation at the Sweedler right-handed scale: if `mNu * (MZ * s ^ 14) = mD ^ 2`
then the light-heavy cleared Schur complement with `MR = sweedlerStep MZ s 14` vanishes. -/
theorem row30_at_sweedler_scale (MZ s mNu mD : R)
    (h : mNu * sweedlerStep MZ s 14 = mD ^ 2) :
    kronSchur2 mNu mD mD (sweedlerStep MZ s 14) = 0 :=
  (row30_recovered mNu mD _ h).1

end QOU.StandardModel.SmRowsKronSchur
