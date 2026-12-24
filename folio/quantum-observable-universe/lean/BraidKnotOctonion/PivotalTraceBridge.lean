/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.PivotalTrace
import BraidKnotOctonion.SphericalDualDimension

/-!
# QOU.MathlibExt.PivotalTraceBridge — the trace calculus for the pivotal dimensions

[`MathlibExt.PivotalTrace`](../MathlibExt/PivotalTrace.lean) proves the trace calculus for
`qTrRight` / `qTrLeft`; the pivotal dimensions `qDimPivotalRight X`, `qDimPivotalLeft X` of
[`SphericalCategory.lean`](SphericalCategory.lean) are the traces of the identity (`qTrRight_id`,
`qTrLeft_id` in [`SphericalDualDimension.lean`](SphericalDualDimension.lean)).  This file reads the
dimension statements through that bridge:

* `qDimPivotalRight_unit` — `dim_R(𝟙) = 1`;
* `qDimPivotalRight_eq_of_iso`, `qDimPivotalLeft_eq_of_iso` — dimensions are invariant under
  isomorphism;
* `qDimPivotalRight_tensor_of_braided` — `dim_R(X ⊗ Y) = dim_R X · dim_R Y` in a braided pivotal
  category.  Without a braiding the product formula can fail (see the module docstring of
  `MathlibExt.PivotalTrace`); `qDimPivotalRight_tensor` is the hypothesis-free form.

## References

* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015, §4.7.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open CategoryTheory MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C] [RightRigidCategory C] [PivotalCategory C]

/-- **The right dimension of the unit is `1`.** -/
theorem qDimPivotalRight_unit : qDimPivotalRight (𝟙_ C) = 𝟙 (𝟙_ C) := by
  rw [← qTrRight_id, qTrRight_id_unit]

/-- **Isomorphic objects have the same right dimension.** -/
theorem qDimPivotalRight_eq_of_iso {X Y : C} (e : X ≅ Y) :
    qDimPivotalRight X = qDimPivotalRight Y := by
  rw [← qTrRight_id, ← qTrRight_id, qTrRight_id_eq_of_iso e]

/-- **Isomorphic objects have the same left dimension.** -/
theorem qDimPivotalLeft_eq_of_iso {X Y : C} (e : X ≅ Y) :
    qDimPivotalLeft X = qDimPivotalLeft Y := by
  rw [← qTrLeft_id, ← qTrLeft_id, qTrLeft_id_eq_of_iso e]

/-- **The right dimension of a tensor product, in general**: `dim_R Y` enters the loop of `X`,
acting on `X` from the right. -/
theorem qDimPivotalRight_tensor (X Y : C) :
    qDimPivotalRight (X ⊗ Y)
      = qTrRight ((ρ_ X).inv ≫ (X ◁ qDimPivotalRight Y) ≫ (ρ_ X).hom) := by
  rw [← qTrRight_id, ← qTrRight_id, ← id_tensorHom_id, qTrRight_tensorHom, Category.comp_id]

/-- **The right dimension is multiplicative in a braided pivotal category**:
`dim_R(X ⊗ Y) = dim_R X · dim_R Y`. -/
theorem qDimPivotalRight_tensor_of_braided [BraidedCategory C] (X Y : C) :
    qDimPivotalRight (X ⊗ Y) = qDimPivotalRight X ≫ qDimPivotalRight Y := by
  rw [← qTrRight_id, ← qTrRight_id, ← qTrRight_id, ← id_tensorHom_id,
    qTrRight_tensorHom_of_braided]

end QOU.MathlibExt
