/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# The bonds of a row of three nucleons keep `q`-isospin, and the `q`-Casimir in the bonds

The bond of two nucleons is the operator on `pp, pn, np, nn` that is `q` on `pn`, `q⁻¹` on `np` and
exchanges `pn` and `np` with `-1` (cup after cap). It commutes with ordinary isospin only at `q = 1`,
and two neighbouring bonds in a row of three cannot both be carried to `q = 1` by one change of basis
unless `[2]² = 4` (the page `prop:sm-isospin-from-colour`, PR 21544). This file records that the
obstruction is one for *ordinary* isospin only.

* `bondLeft_commutes_raise`, `bondRight_commutes_raise`, and the same for lowering: both bonds of a row
  of three commute with the `q`-coproduct raising `E ⊗ K ⊗ K + 1 ⊗ E ⊗ K + 1 ⊗ 1 ⊗ E` and lowering
  `F ⊗ 1 ⊗ 1 + K⁻¹ ⊗ F ⊗ 1 + K⁻¹ ⊗ K⁻¹ ⊗ F`, for every nonzero `q`.
* `raise3_one`: at `q = 1` the `q`-raising is ordinary raising.
* `casimir_in_bonds`: the `q`-Casimir of the row, `(q - q⁻¹)² F E + q K + q⁻¹ K⁻¹`, equals
  `q⁴ + q⁻⁴ - (q - q⁻¹)² (q + q⁻¹) (e₁ + e₂) + (q - q⁻¹)² (e₁ e₂ + e₂ e₁)`.

So the `q` of the bond is the `q` of `q`-isospin. The general statement, every number of strands and
every position, is `QOU.Nuclear.HeckeCommutesCoproduct` (bean `qou-i9et`); this file states the case
of three in the coordinates of the bond above, so that the two can be compared entry by entry. The
`q`-Casimir as a sum of Jucys–Murphy elements for every `n` is `prop:jucys-murphy-sum-is-casimir`.
The third bullet says how it reads in neighbouring bonds: besides a pair sum it carries the
three-body term `e₁ e₂ + e₂ e₁`.

Nothing here fixes an energy, a coefficient or a value of `q`. Any field, `q ≠ 0`. No measured input.
-/

set_option autoImplicit false

namespace QOU.Nuclear.RowQIsospinCasimir

variable {R : Type*} [Field R]

/-- A state of three nucleons in a row; `true` is a proton. -/
abbrev Three := Bool × Bool × Bool

/-- The bond of two nucleons, cup after cap: `q` on `pn`, `q⁻¹` on `np`, `-1` between them. -/
def bond (q : R) : Bool × Bool → Bool × Bool → R
  | (true, false), (true, false) => q
  | (false, true), (false, true) => q⁻¹
  | (true, false), (false, true) => -1
  | (false, true), (true, false) => -1
  | _, _ => 0

/-- The bond of the first two nucleons. -/
def bondLeft (q : R) (s t : Three) : R :=
  if s.2.2 = t.2.2 then bond q (s.1, s.2.1) (t.1, t.2.1) else 0

/-- The bond of the last two nucleons. -/
def bondRight (q : R) (s t : Three) : R :=
  if s.1 = t.1 then bond q s.2 t.2 else 0

/-- The weight of `K` on one nucleon: `q` on a proton, `q⁻¹` on a neutron. -/
def kv (q : R) (b : Bool) : R := if b then q else q⁻¹

/-- `q`-raising on a row of three, `E ⊗ K ⊗ K + 1 ⊗ E ⊗ K + 1 ⊗ 1 ⊗ E`. Row `s`, column `t`. -/
def raise3 (q : R) (s t : Three) : R :=
  (if s.1 = true ∧ t.1 = false ∧ s.2 = t.2 then kv q t.2.1 * kv q t.2.2 else 0) +
  (if s.1 = t.1 ∧ s.2.1 = true ∧ t.2.1 = false ∧ s.2.2 = t.2.2 then kv q t.2.2 else 0) +
  (if s.1 = t.1 ∧ s.2.1 = t.2.1 ∧ s.2.2 = true ∧ t.2.2 = false then 1 else 0)

/-- `q`-lowering on a row of three, `F ⊗ 1 ⊗ 1 + K⁻¹ ⊗ F ⊗ 1 + K⁻¹ ⊗ K⁻¹ ⊗ F`. -/
def lower3 (q : R) (s t : Three) : R :=
  (if s.1 = false ∧ t.1 = true ∧ s.2 = t.2 then 1 else 0) +
  (if s.1 = t.1 ∧ s.2.1 = false ∧ t.2.1 = true ∧ s.2.2 = t.2.2 then (kv q t.1)⁻¹ else 0) +
  (if s.1 = t.1 ∧ s.2.1 = t.2.1 ∧ s.2.2 = false ∧ t.2.2 = true then
    (kv q t.1)⁻¹ * (kv q t.2.1)⁻¹ else 0)

/-- `K ⊗ K ⊗ K`. -/
def kTot (q : R) (s t : Three) : R := if s = t then kv q s.1 * kv q s.2.1 * kv q s.2.2 else 0

/-- `K⁻¹ ⊗ K⁻¹ ⊗ K⁻¹`. -/
def kTotInv (q : R) (s t : Three) : R :=
  if s = t then (kv q s.1)⁻¹ * (kv q s.2.1)⁻¹ * (kv q s.2.2)⁻¹ else 0

/-- Composition of operators on three nucleons. -/
def comp3 (k l : Three → Three → R) (s t : Three) : R := ∑ r, k s r * l r t

/-- A sum over the eight states, written out. -/
theorem flat (g : Three → R) : ∑ r, g r
    = g (true, true, true) + g (true, true, false) + (g (true, false, true) + g (true, false, false))
      + (g (false, true, true) + g (false, true, false)
        + (g (false, false, true) + g (false, false, false))) := by
  simp only [Fintype.sum_prod_type, Fintype.sum_bool]

/-- **At `q = 1` the `q`-raising is ordinary raising**: one on each move of one neutron to a proton. -/
theorem raise3_one (s t : Three) :
    raise3 (1 : R) s t =
      (if s.1 = true ∧ t.1 = false ∧ s.2 = t.2 then 1 else 0) +
      (if s.1 = t.1 ∧ s.2.1 = true ∧ t.2.1 = false ∧ s.2.2 = t.2.2 then 1 else 0) +
      (if s.1 = t.1 ∧ s.2.1 = t.2.1 ∧ s.2.2 = true ∧ t.2.2 = false then 1 else 0) := by
  simp [raise3, kv]

set_option maxHeartbeats 4000000 in
/-- **The left bond keeps `q`-raising.** -/
theorem bondLeft_commutes_raise {q : R} (hq : q ≠ 0) :
    comp3 (bondLeft q) (raise3 q) = comp3 (raise3 q) (bondLeft q) := by
  funext s t
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _, _ | _⟩ <;>
    simp [comp3, flat, bondLeft, bond, raise3, kv]
  all_goals first | ring1 | (field_simp; done) | (field_simp; ring1)

set_option maxHeartbeats 4000000 in
/-- **The right bond keeps `q`-raising.** -/
theorem bondRight_commutes_raise {q : R} (hq : q ≠ 0) :
    comp3 (bondRight q) (raise3 q) = comp3 (raise3 q) (bondRight q) := by
  funext s t
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _, _ | _⟩ <;>
    simp [comp3, flat, bondRight, bond, raise3, kv]
  all_goals first | ring1 | (field_simp; done) | (field_simp; ring1)

set_option maxHeartbeats 4000000 in
/-- **The left bond keeps `q`-lowering.** -/
theorem bondLeft_commutes_lower {q : R} (hq : q ≠ 0) :
    comp3 (bondLeft q) (lower3 q) = comp3 (lower3 q) (bondLeft q) := by
  funext s t
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _, _ | _⟩ <;>
    simp [comp3, flat, bondLeft, bond, lower3, kv]
  all_goals first | ring1 | (field_simp; done) | (field_simp; ring1)

set_option maxHeartbeats 4000000 in
/-- **The right bond keeps `q`-lowering.** -/
theorem bondRight_commutes_lower {q : R} (hq : q ≠ 0) :
    comp3 (bondRight q) (lower3 q) = comp3 (lower3 q) (bondRight q) := by
  funext s t
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _, _ | _⟩ <;>
    simp [comp3, flat, bondRight, bond, lower3, kv]
  all_goals first | ring1 | (field_simp; done) | (field_simp; ring1)

set_option maxHeartbeats 8000000 in
/-- **The `q`-Casimir of a row of three, in the two bonds.** It is a pair sum plus the three-body term
`e₁ e₂ + e₂ e₁`. -/
theorem casimir_in_bonds {q : R} (hq : q ≠ 0) (s t : Three) :
    (q - q⁻¹) ^ 2 * comp3 (lower3 q) (raise3 q) s t + q * kTot q s t + q⁻¹ * kTotInv q s t
      = (if s = t then q ^ 4 + q⁻¹ ^ 4 else 0)
        - (q - q⁻¹) ^ 2 * (q + q⁻¹) * (bondLeft q s t + bondRight q s t)
        + (q - q⁻¹) ^ 2 * (comp3 (bondLeft q) (bondRight q) s t
            + comp3 (bondRight q) (bondLeft q) s t) := by
  rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> rcases t with ⟨_ | _, _ | _, _ | _⟩ <;>
    simp [comp3, flat, bondLeft, bondRight, bond, raise3, lower3, kTot, kTotInv, kv]
  all_goals first | ring1 | (field_simp; done) | (field_simp; ring1)

end QOU.Nuclear.RowQIsospinCasimir
