/-
# Cross-check: the T(2,8) rung and the positivity bit (#20250 vs #21216)

#20250 (under `LinkingChargeBridge`, electron charge `u ≠ 0`): the coupling line is the rung
`k = 4`, of charge `4u = -u`.
#21216: with weak offset `t = d - u_strand ≠ 0`, positivity and orientation `o = ±1` mark the line
`e` with `t e = o`, i.e. `e = o t⁻¹`.

`rung_eq_positivity_iff`: the two marked lines agree for some orientation iff `u t = ±1`, i.e. iff
the electron's charge times the weak offset lies in the positive-trace class. So the two rules
are compatible, neither implies the other, and together they fix `u` up to the orientation.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

namespace QOU.StandardModel.RungPositivityCompat

theorem rung_eq_positivity_iff :
    ∀ u t : ZMod 5, u ≠ 0 → t ≠ 0 →
      ((∃ o : ZMod 5, (o = 1 ∨ o = -1) ∧ t * (-u) = o) ↔ (u * t = 1 ∨ u * t = -1)) := by
  decide

/-- For each admissible `t`, exactly two of the four electron charges are compatible. -/
theorem two_compatible (t : ZMod 5) (ht : t ≠ 0) :
    ((Finset.univ.filter (fun u : ZMod 5 => u ≠ 0 ∧ (u * t = 1 ∨ u * t = -1))).card = 2) := by
  revert ht; revert t; decide

end QOU.StandardModel.RungPositivityCompat
