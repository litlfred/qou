/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.PivotalDuality
import BraidKnotOctonion.SphericalCategory

/-!
# QOU.MathlibExt.SphericalDualDimension — `qDim(Xᘁ) = qDim(X)` in a spherical category

The pivotal dimensions of [`SphericalCategory.lean`](SphericalCategory.lean) are the traces of the
identity for the quantum traces of [`MathlibExt.PivotalDuality`](../MathlibExt/PivotalDuality.lean).
The left/right swap proved there, `qTrRight (fᘁ) = qTrLeft f`, therefore gives

* `qDimPivotalRight_rightDual` — **in any pivotal category, the right dimension of the dual is the
  left dimension**, `dim_R(Xᘁ) = dim_L(X)`, and symmetrically `dim_L(Xᘁ) = dim_R(X)`;
* `qDimPivotalRight_rightDual_of_spherical` — **in a spherical category, `qDim(Xᘁ) = qDim(X)`**.

No hypothesis beyond the class: the swap rests on `MathlibExt.pivotor_rightDual`
(`a_{Xᘁ} = (a_X⁻¹)ᘁ`), which is *derived* from the monoidality field `pivotor_tensor`.

This closes, for the pivotal dimensions, the gap bean `rtqd` recorded as needing a pivotal structure
Mathlib lacks.  The twistless braided closure `qDimObj` already had `qDim_conj_object`
(`KeystoneRibbonCategory.lean`) by a separate argument; the ribbon instance below ties the two
families together only through `sphericalOfRibbon`.

## References

* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, §I.1
  (pivotal and spherical categories; `dim(V*) = dim(V)` in the spherical case).
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015, §4.7
  (pivotal structures, left and right traces, `dim_L(V*) = dim_R(V)`).
* [barrett-westbury1999] J. W. Barrett, B. W. Westbury, *Spherical categories*, Adv. Math. 143
  (1999).
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [RightRigidCategory C]

section Pivotal

variable [PivotalCategory C]

open MathlibExt.PivotalCategory

theorem qTrRight_id (X : C) : qTrRight (𝟙 X) = qDimPivotalRight X := by
  rw [qTrRight, Category.id_comp]; rfl

theorem qTrLeft_id (X : C) : qTrLeft (𝟙 X) = qDimPivotalLeft X := by
  rw [qTrLeft, Category.comp_id]; rfl

/-- **The right dimension of the dual is the left dimension** (EGNO §4.7). -/
theorem qDimPivotalRight_rightDual (X : C) :
    qDimPivotalRight (HasRightDual.rightDual X) = qDimPivotalLeft X := by
  rw [← qTrRight_id, ← rightAdjointMate_id, qTrRight_rightAdjointMate, qTrLeft_id]

/-- **The left dimension of the dual is the right dimension.** -/
theorem qDimPivotalLeft_rightDual (X : C) :
    qDimPivotalLeft (HasRightDual.rightDual X) = qDimPivotalRight X := by
  rw [← qTrLeft_id, ← rightAdjointMate_id, qTrLeft_rightAdjointMate, qTrRight_id]

end Pivotal

/-- **In a spherical category the quantum dimension is invariant under duality**,
`qDim(Xᘁ) = qDim(X)` (Turaev §I.1; Barrett–Westbury). -/
theorem qDimPivotalRight_rightDual_of_spherical [SphericalCategory C] (X : C) :
    qDimPivotalRight (HasRightDual.rightDual X) = qDimPivotalRight X := by
  rw [qDimPivotalRight_rightDual, SphericalCategory.qDimPivotalLeft_eq_qDimPivotalRight]

/-- The same for the left dimension. -/
theorem qDimPivotalLeft_rightDual_of_spherical [SphericalCategory C] (X : C) :
    qDimPivotalLeft (HasRightDual.rightDual X) = qDimPivotalLeft X := by
  rw [qDimPivotalLeft_rightDual, SphericalCategory.qDimPivotalLeft_eq_qDimPivotalRight]

/-- **Non-vacuity: every ribbon right-rigid category.**  Through `sphericalOfRibbon`. -/
theorem qDimPivotalRight_rightDual_of_ribbon [BraidedCategory C] [RibbonCategory C] (X : C) :
    qDimPivotalRight (HasRightDual.rightDual X) = qDimPivotalRight X :=
  qDimPivotalRight_rightDual_of_spherical X

end QOU.MathlibExt
