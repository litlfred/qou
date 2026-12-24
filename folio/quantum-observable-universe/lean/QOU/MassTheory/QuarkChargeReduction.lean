import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Quark charges: what is left to derive once isospin is derived

Owner ruling 2026-11-22: the quark charges `q_u, q_d` must be derived.

The corpus derives the isospin difference (`I₃(u) − I₃(d) = 1`, the writhe / `T³` map on the
nucleon doublet). If the charge is affine in `I₃` on quark strands, `Q = I₃ + c` (the
Gell-Mann–Nishijima form with one common hypercharge term `c = Y/2`), then `q_u − q_d = 1`, and
any ONE further linear condition fixes both charges. Each of the three natural conditions gives
the same answer `(2/3, −1/3)`. None of the three conditions is derived here; this file only
shows that exactly one is needed. Everything holds over any
commutative ring with a chosen half `h` (`2h = 1`): the conditions then read `6c = 1`, `3 q_u = 2`,
`3 q_d = −1`, and no division by `3` is made.
-/

namespace QOU.MassTheory.QuarkChargeReduction

variable {R : Type*} [CommRing R]

/-- Affine-in-isospin charge: `q_u = h + c`, `q_d = −h + c`, where `h` is one half. -/
def qu (h c : R) : R := h + c
def qd (h c : R) : R := -h + c

theorem qu_sub_qd {h : R} (h2 : 2 * h = 1) (c : R) : qu h c - qd h c = 1 := by
  unfold qu qd; linear_combination h2

/-- Neutron (`udd`) neutral fixes `6c = 1`. -/
theorem c_of_neutron_neutral {h : R} (h2 : 2 * h = 1) (c : R) (hn : qu h c + 2 * qd h c = 0) :
    6 * c = 1 := by
  unfold qu qd at hn; linear_combination 2 * hn + h2

/-- Proton (`uud`) charge `+1` fixes `6c = 1`. -/
theorem c_of_proton_one {h : R} (h2 : 2 * h = 1) (c : R) (hp : 2 * qu h c + qd h c = 1) :
    6 * c = 1 := by
  unfold qu qd at hp; linear_combination 2 * hp - h2

/-- Hydrogen neutral with electron charge `−1` fixes `6c = 1`. -/
theorem c_of_hydrogen {h : R} (h2 : 2 * h = 1) (c : R)
    (hH : (2 * qu h c + qd h c) + (-1) = 0) : 6 * c = 1 :=
  c_of_proton_one h2 c (by linear_combination hH)

/-- With `6c = 1`: `3 q_u = 2`, `3 q_d = −1`. -/
theorem charges_of_c {h : R} (h2 : 2 * h = 1) (c : R) (hc : 6 * c = 1) :
    3 * qu h c = 2 ∧ 3 * qd h c = -1 := by
  unfold qu qd
  constructor
  · linear_combination (2 - 3 * c) * h2 + h * hc
  · linear_combination (-1 - 3 * c) * h2 + h * hc

/-- Without a hypercharge term (`c = 0`, charge = isospin alone) the neutron has charge
minus one half, so isospin alone cannot give a neutral neutron. -/
theorem neutron_charge_c_zero (h : R) : qu h 0 + 2 * qd h 0 = -h := by unfold qu qd; ring

end QOU.MassTheory.QuarkChargeReduction
