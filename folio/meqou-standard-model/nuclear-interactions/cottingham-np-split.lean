/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:cottingham-np-split`

Re-exports the bundled Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` theorem statement for
[`prop:cottingham-np-split`](cottingham-np-split.md) from
[`QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity`](../../quantum-observable-universe/lean/QOU/EightfoldWay/DiquarkQuadrupoleIsobaricIdentity.lean)
with zero matrix imports, zero radicals, zero field classes, and zero transcendental imports.

-- Ref: [leitner2026] prop:cottingham-np-split — content block
-/

namespace QOU.EightfoldWay.CottinghamNpSplitBlock

open QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity

/-- Bundled Stage-`T2` witness for `prop:cottingham-np-split`. -/
theorem prop_cottingham_np_split
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u1 u2 u3 tau t r s GE GM Q LambdaD : R)
    (hpell : s ^ 2 - r ^ 2 = 1)
    (hr : 0 < r) (hrs : r < s) (hQ : 0 < Q) (hL : 0 < LambdaD) :
    (qIsoCleared u1 u2 u3 + qIsoCleared u1 u3 u2 +
      qIsoCleared u2 u1 u3 + qIsoCleared u2 u3 u1 +
      qIsoCleared u3 u1 u2 + qIsoCleared u3 u2 u1 = 0) ∧
    (let contrast_spin1 := 2 * (qIsoCleared (-1 : R) (-1) 2 - qIsoCleared 2 2 (-1)) +
                           1 * (qIsoCleared (-1 : R) 2 (-1) - qIsoCleared 2 (-1) 2)
     let contrast_spin0 := 3 * (qIsoCleared (-1 : R) 2 (-1) - qIsoCleared 2 (-1) 2)
     contrast_spin1 = -18 ∧ contrast_spin0 = 18 ∧ contrast_spin1 - contrast_spin0 = -36 ∧
     contrast_spin1 + contrast_spin0 = 0) ∧
    ((tau + 1) * (1 + t ^ 2) - (tau + (tau + 1) * t ^ 2) = 1 ∧
     (s + r) * (s - r) = 1 ∧
     1 - 2 * r * (s - r) = (s - r) ^ 2 ∧
     2 * (s + r) ^ 2 * (s ^ 3 - r ^ 3) - 3 * r * (s + r) ^ 2 = 2 * s + r ∧
     s ^ 2 * (2 * (3 * r ^ 2 * s + 3 * r ^ 3 + s + 2 * r) * GE ^ 2 -
       2 * r ^ 2 * (2 * s + r) * GM ^ 2) -
       (s ^ 2 * ((2 * s + r) * GE ^ 2 + r * (2 * s ^ 2 + (s + r) ^ 2) * GM ^ 2) -
         3 * r * (s + r) ^ 2 * (s ^ 4 * GM ^ 2 - (GE + r ^ 2 * GM) ^ 2)) =
       3 * r ^ 3 * (s + r) ^ 2 * (GE - GM) ^ 2) ∧
    (4 * r ^ 3 * (2 * s + r) < 3 * s ^ 2 * (s + r) ^ 2 ∧
     2 * r ^ 2 * (2 * s ^ 2 + (s + r) ^ 2) < 3 * s ^ 2 * (s + r) ^ 2 ∧
     4 * r ^ 3 * (2 * s + r) * Q ^ 8 <
       3 * s ^ 2 * (s + r) ^ 2 * (LambdaD ^ 2 + Q ^ 2) ^ 4) :=
  diquark_quadrupole_and_cottingham_type_b_package u1 u2 u3 tau t r s GE GM Q LambdaD hpell hr hrs hQ hL

end QOU.EightfoldWay.CottinghamNpSplitBlock
