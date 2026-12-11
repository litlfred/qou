import QOU.BringsSurface.BringReflectionParityStatement
import QOU.BringsSurface.BringReflectionParityBlock

/-!
# `prop:bring-reflection-parity` — bundled statement (2026-12-11)

LaTeX label: `prop:bring-reflection-parity`

Owner card tap 2026-12-11, verbatim option "All 9 (Recommended)": the order `240` of the
isometry group rests on the computed symmetry group of the Bring map, not on the conformal
automorphism group alone. `reflection_parity_full` collects

* `reflection_parity_statement` (items 1–4 of the block);
* `reflection_parity_block` (the same items, with the symmetry group of the map);
* `symmetry_group_card` in full: every orientation-preserving map automorphism is `x ↦ g x`, every
  orientation-reversing one is `x ↦ g x T`, both families are faithfully indexed by `g ∈ S₅` and
  disjoint, so the map has exactly `120 + 120 = 240` symmetries;
* `c_central`: `c : x ↦ x T` commutes with every `x ↦ g x`, so the group is `S₅ × ⟨c⟩`.

Cited, not formalised: that the isometry group of the hyperbolic surface equals the symmetry group
of its `(2,4,5)` map [edge1978]; the conformal automorphism group `S₅` [riera-rodriguez-1992] is
corroboration only. No `sorry`, no axiom beyond the standard three.
-/

set_option autoImplicit false

namespace QOU.Brings.ReflectionParityBlock

open Equiv QOU.BringRegularMap QOU.Brings.S5Char QOU.Brings.HarmonicTypes
  QOU.Brings.ReflectionParity

/-- **Resolving declaration of `prop:bring-reflection-parity`.** -/
theorem reflection_parity_full :
    type_of% QOU.Brings.ReflectionParity.reflection_parity_statement ∧
    type_of% reflection_parity_block ∧
    type_of% symmetry_group_card ∧
    (∀ g x : Perm (Fin 5), g * (x * T) = (g * x) * T) :=
  ⟨QOU.Brings.ReflectionParity.reflection_parity_statement, reflection_parity_block,
    symmetry_group_card, c_central⟩

end QOU.Brings.ReflectionParityBlock
