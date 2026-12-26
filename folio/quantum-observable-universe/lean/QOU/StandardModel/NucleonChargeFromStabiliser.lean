import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Ring.Defs
import Mathlib.Data.ZMod.Defs

set_option autoImplicit false

/-!
# Nucleon charges: what `Q(p), Q(n) = 1, 0` rests on

The scorecard row `charge_Q` reads `Q = writhe/2`. With the nucleon writhes `w(p) = 1`,
`w(n) = -1` of the linked-channel audit this gives `±1/2`, which is `T₃`, not the electric
charge (`writhe_half_is_not_charge`). The charges `1, 0` need the hypercharge as well.

All quantities are doubled so that no division occurs: `t = 2T₃`, `y = 2Y` with `Y` the weak
hypercharge (`Q = T₃ + Y`), and `2Q = t + y`. Over any commutative ring:

* `hypercharges_of_stabiliser` : the photon-stabiliser condition on the lower doublet weight
  (`2Q = 0` at `t = -1`, so `y_V = 2Y_V = 1`, `Y_V = 1/2`) and the determinant condition
  `2Y_V + 3Y_W = 0` give `3y_W = -2` (`Y_W = -1/3`), and the quark-doublet hypercharge
  `Y_Q = Y_W + Y_V` has `3y_Q = 1` (`Y_Q = 1/6`);
* `nucleon_doubled_charges` : with `t(p) = 1`, `t(n) = -1` and doubled baryon hypercharge
  `y_B = 3y_Q`, `2Q(p) = 2` and `2Q(n) = 0`;
* `nucleon_charges` : if `2` is not a zero divisor, `Q(p) = 1` and `Q(n) = 0`.

Inputs and their status (see `docs/audits/2026-12-13-fundamental-named-choices.md`):
`t := w` and `Q := T₃ + Y` are identifications (term definitions); the stabiliser
condition needs a doublet vacuum in `V` (named choice N12) of rank two (N46); the
determinant condition needs `det 𝟓 ≅ 𝟏` with `W` of rank three (N34). No `q`, no measured
value.

Ref: [gell-mann1956] Gell-Mann–Nishijima relation; [georgi-glashow1974] hypercharge in
`𝟓 = W ⊕ V`; [leitner2026] `def:coulomb-charge`, N12, N34, N42 (merged), N46.
-/

namespace QOU.StandardModel.NucleonChargeFromStabiliser

variable {R : Type*} [CommRing R]

/-- Read as the charge, half the writhe gives the neutron the doubled charge `w(n) = -1`,
which is not `0` in any nontrivial ring: `Q = writhe/2` is `T₃`, not the electric charge. -/
theorem writhe_half_is_not_charge [Nontrivial R] : (-1 : R) ≠ 0 :=
  neg_ne_zero.mpr one_ne_zero

/-- Stabiliser and determinant conditions fix the doubled hypercharges `y = 2Y` (`t = 2T₃`). -/
theorem hypercharges_of_stabiliser (yV yW : R)
    (hstab : (-1 : R) + yV = 0) (hdet : 2 * yV + 3 * yW = 0) :
    yV = 1 ∧ 3 * yW = -2 ∧ 3 * (yW + yV) = 1 := by
  have hV : yV = 1 := by linear_combination hstab
  refine ⟨hV, ?_, ?_⟩
  · linear_combination hdet - 2 * hstab
  · linear_combination hdet + hstab

/-- Doubled nucleon charges `2Q = t + y_B` with `t(p) = 1`, `t(n) = -1`, `y_B = 3(y_W + y_V)`. -/
theorem nucleon_doubled_charges (yV yW : R)
    (hstab : (-1 : R) + yV = 0) (hdet : 2 * yV + 3 * yW = 0) :
    (1 : R) + 3 * (yW + yV) = 2 ∧ (-1 : R) + 3 * (yW + yV) = 0 := by
  obtain ⟨-, -, hQ⟩ := hypercharges_of_stabiliser yV yW hstab hdet
  constructor
  · linear_combination hQ
  · linear_combination hQ

/-- With `2` not a zero divisor, `Q(p) = 1` and `Q(n) = 0`. -/
theorem nucleon_charges (yV yW Qp Qn : R) (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (hstab : (-1 : R) + yV = 0) (hdet : 2 * yV + 3 * yW = 0)
    (hp : 2 * Qp = 1 + 3 * (yW + yV)) (hn : 2 * Qn = -1 + 3 * (yW + yV)) :
    Qp = 1 ∧ Qn = 0 := by
  obtain ⟨hp2, hn2⟩ := nucleon_doubled_charges yV yW hstab hdet
  refine ⟨?_, h2 _ (by linear_combination hn + hn2)⟩
  have h := h2 (Qp - 1) (by linear_combination hp + hp2)
  linear_combination h

/-- Non-vacuity: the hypotheses hold in `ZMod 5` at `y_V = y_W = 1` (there `3 = -2`), and
`2` is not a zero divisor there. Over `ℚ` the solution is `y_V = 1`, `y_W = -2/3`, that is
`Y_V = 1/2`, `Y_W = -1/3`. -/
theorem hypotheses_satisfiable :
    ((-1 : ZMod 5) + 1 = 0) ∧ (2 * (1 : ZMod 5) + 3 * 1 = 0) ∧
      (∀ x : ZMod 5, 2 * x = 0 → x = 0) := by
  decide

end QOU.StandardModel.NucleonChargeFromStabiliser
