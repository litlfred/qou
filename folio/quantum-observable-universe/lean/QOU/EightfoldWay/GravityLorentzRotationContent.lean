import Mathlib.Tactic.NormNum

/-!
# Rotation content of the rank-three residual's symmetric square (scope (a), nothing wired)

Dimension bookkeeping under the diagonal `SU(2)` read as spatial rotations.  The spin-`j` simple has
dimension `2 j + 1`.  The decompositions themselves are checked by characters in
`computations/eightfold/gravity_lorentz_rotation_probe.py`; here only the dimension sums are proved.
This shows rotation-content compatibility, not a Lorentz metric role.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.GravityLorentzRotationContent

/-- Symmetric square of spin one: spin two plus spin zero. -/
theorem sym2_spin_one_dim : 3 * (3 + 1) / 2 = 5 + 1 := by norm_num

/-- Symmetric square of the bidoublet `V0 + V1` has dimension ten. -/
theorem sym2_bidoublet_dim : 4 * (4 + 1) / 2 = 2 * 1 + 3 + 5 := by norm_num

/-- Lorentz traceless symmetric tensor `(1,1)` restricts to spins zero, one, two. -/
theorem lorentz_traceless_dim : 3 * 3 = 1 + 3 + 5 := by norm_num

/-- The Weyl pair `(2,0)` plus `(0,2)` restricts to two copies of spin two. -/
theorem weyl_pair_dim : 2 * 5 = 5 + 5 := by norm_num

end QOU.EightfoldWay.GravityLorentzRotationContent
