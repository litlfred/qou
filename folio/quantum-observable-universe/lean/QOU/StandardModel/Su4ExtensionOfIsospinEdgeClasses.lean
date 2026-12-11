/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# Conditional class: the isospin edge classes extend to the Wigner SU(4) supermultiplet

Proposal (class only, **no instance**). Companion of
`docs/audits/2026-12-05-nucleon-su4-character-table.md`. Core Lean only, no Mathlib.

Spin `S` and isospin `T` are carried doubled (`s = 2S`, `t = 2T`) so everything stays in `ℕ`. For the most symmetric
spin-isospin shape with `T ≥ S` the SU(4) Casimir is `C = S² + T² + 2S + 4T`; with `hi = max s t`, `lo = min s t`,
`4C = hi² + lo² + 8·hi + 4·lo` (`casimir4`). At `S = 0` this is `t² + 8t`, against `t² + 2t` (= `4T(T+1)`) for isospin alone.

## What the class says (a hypothesis, not a theorem)

`SU4ExtensionOfIsospinEdgeClasses E isoEdge` holds when the model's per-nuclide spin-isospin energy `E s t` depends on
`(s, t)` only through the SU(4) Casimir with one coupling `κ`, **and** its restriction to `s = 0` is the model's
isospin-edge energy `isoEdge`. The second field is what makes the class falsifiable: it forces `isoEdge t = κ (t² + 8t)`,
whose linear coefficient is `8κ`, not the `2κ` an isospin-only `4T(T+1)` would give.

## Scope

No instance is asserted. Nothing is wired; any Conditional row that cites this class needs a derived `κ`. The Casimir is
literature (Wigner 1937; Racah 1943); no measured value enters.
-/

namespace QOU.StandardModel.Su4Extension

/-- `4 C` for the most symmetric shape with doubled spin `s` and doubled isospin `t`. -/
def casimir4 (s t : Nat) : Nat :=
  let hi := max s t
  let lo := min s t
  hi * hi + lo * lo + 8 * hi + 4 * lo

/-- At zero spin the SU(4) Casimir is `t² + 8t`. -/
theorem casimir4_spin_zero (t : Nat) : casimir4 0 t = t * t + 8 * t := by
  simp [casimir4]

/-- Isospin-only `4 T (T+1)` in doubled units. -/
def isoOnly4 (t : Nat) : Nat := t * t + 2 * t

/-- The two Casimirs share the quadratic term and differ by `6 t`. -/
theorem casimir4_spin_zero_sub_isoOnly (t : Nat) : casimir4 0 t = isoOnly4 t + 6 * t := by
  simp [casimir4, isoOnly4]
  omega

/-- **Conditional class.** `E s t` is the model's spin-isospin energy, `isoEdge t` its isospin-edge-class energy. -/
class SU4ExtensionOfIsospinEdgeClasses (E : Nat → Nat → Int) (isoEdge : Nat → Int) : Prop where
  /-- one coupling; the energy depends on `(s, t)` only through the SU(4) Casimir -/
  casimirOnly : ∃ κ : Int, ∀ s t : Nat, E s t = κ * (casimir4 s t : Int)
  /-- restriction to zero spin is the isospin-edge energy -/
  restrictsToIsoEdge : ∀ t : Nat, E 0 t = isoEdge t

/-- Consequence: the isospin-edge energy is `κ (t² + 8t)`, with linear coefficient `8κ`. -/
theorem isoEdge_form {E : Nat → Nat → Int} {isoEdge : Nat → Int}
    [h : SU4ExtensionOfIsospinEdgeClasses E isoEdge] :
    ∃ κ : Int, ∀ t : Nat, isoEdge t = κ * ((t * t + 8 * t : Nat) : Int) := by
  obtain ⟨κ, hκ⟩ := h.casimirOnly
  refine ⟨κ, fun t => ?_⟩
  rw [← h.restrictsToIsoEdge, hκ, casimir4_spin_zero]

end QOU.StandardModel.Su4Extension
