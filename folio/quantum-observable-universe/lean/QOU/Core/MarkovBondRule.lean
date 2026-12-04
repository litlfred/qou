/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.MarkovNormalisation
import QOU.Core.QStep

/-!
# The bond rule and the mirror cancellation (convention D)

The canonical color-weighted atom word carries, between its `A` nucleons,
exactly `A - 1` **bond** letters of the form `σ_g + d · I`:

* `Z - 1` proton-proton bonds, `d = 0`;
* `N - 1` neutron-neutron bonds, `d = -h` with `h = q - q⁻¹`;
* exactly **one** proton-neutron interface, `d = dIface`.

Measured over 16 nuclei (`A = 2 … 10`, worst relative deviation `4.45e-31`,
the compute path's own floor) and symbolically at six nuclei (`n = 6, 9, 12`),
the free-to-atom Markov-trace ratio is the product

  `tr_M^free / tr_M^atom  =  ∏_bonds 1 / (z + d_b)`,  `z = q³/(q²+1)`.

This file proves the **algebra that product form implies** — all of it
over a generic commutative ring — and states the one trace-level input as
an explicit hypothesis rather than asserting it.

## What is proved here, unconditionally

* `markovZ_sub_h` — `z - h = z̄`, where `z̄ = z(1/q)`. The neutron-neutron bond
  letter lands **exactly** on the bar image of the Markov parameter. This is
  the non-obvious one: it is what makes `q ↦ q⁻¹` act as proton↔neutron
  conjugation on these words.
* `mirrorP_eq` — `P = 12 q⁵ (q²+1) (z + dIface)`: the degree-10 polynomial that
  governs the mirror law is exactly the interface's Markov weight with
  denominators cleared. In particular the leading `12` is `P` evaluated at
  `q = 1`, not a free constant.
* `mirrorP_bar_sub` — `q¹² P(1/q) - P(q) = (q-1)⁵ (q+1)³ (q²+1)²`, so the mirror
  offset vanishes to order **exactly 5** at the classical point.
* `bondFactor_mirror_cancel` — the cancellation itself: for **any** exponents
  `a b : ℕ`, the bond factors `z^a` and `z̄^b` cancel out of the mirror-crossed
  ratio, leaving `(z̄ + d̄) / (z + d)`. This is why the mirror offset is
  independent of the nucleus.

## What is NOT proved here

The trace-level rule

  `tr(x · (σ_g + d·I)) = (z + d) · tr(x)`   for `g` unused by `x`

is **measured, not proved** (bean `qou-g8i1`). It is carried as the single field
of `BondRule` below — a content-bearing hypothesis class in the §3b-cond sense,
never discharged here. Everything above is independent of it: `markovZ_sub_h`,
`mirrorP_eq` and `mirrorP_bar_sub` are identities of rational functions, and
`bondFactor_mirror_cancel` is stated about arbitrary elements, so it holds
whatever the traces turn out to be.

Nothing in this file computes or asserts a physical value.

## Base ring and the weakest assumptions

Generic `[CommRing R]` per the §7c convention (owner rulings 2026-12-03: *"Comm ring,
q2+1 a unit"*, *"weakest assumption"*). Every inverse is `Ring.inverse`, which is total:
it is the inverse on units and `0` elsewhere, and it equals `x⁻¹` in any field
(`markovZ_eq_div`, `hq_eq`, `flavorSplit_eq_div`, `dIface_eq_div`). So the definitions
make sense in every commutative ring, and each identity carries only the unit
hypotheses it actually uses:

| result | hypotheses |
|---|---|
| `markovZ_mul_qsq_add_one`, `eq_markovZ_iff` | `IsUnit (q²+1)` |
| `markovZ_inv`, `markovZ_sub_h` | `IsUnit q`, `IsUnit (q²+1)` |
| `mirrorP_bar_sub` | `IsUnit q` |
| `mirrorP_eq_twelve` (the 12-scaled form) | `IsUnit q`, `IsUnit (q²+1)` — nothing about `2` or `3` |
| `mirrorP_eq` | the above and `IsUnit (6 : R)` |
| `bondFactor_mirror_cancel` | any commutative group (so the units of any ring) |

`mirrorP_eq` used to carry `CharZero`. That was stronger than needed: the interface
letter divides only by `2`, `3`, `4` and `12`, so what it needs is that `2` and `3` are
invertible, i.e. `IsUnit (6 : R)`. The 12-scaled interface coefficient `dIfaceTwelve`
is integral in `q, q⁻¹`, and `mirrorP_eq_twelve` holds with no condition on `2` or `3`
at all (for example over `ℤ[q, q⁻¹, (q²+1)⁻¹]`).

## Convention

Convention **D** throughout (`z = q³/(q²+1)`), per the owner ruling of
2026-08-15. `QOU.Braiding.HnMarkovTrace.MarkovTraceTower` still carries the
convention-**C** parameter `1/(√q + 1/√q)` and must **not** be used as the base
for these statements (bean `qou-um5h`).

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] docs/audits/2026-08-19-bar-involution-is-isospin-conjugation.md
-/

namespace QOU.MathlibExt.MarkovBondRule

section CommRing

variable {R : Type*} [CommRing R]

/-- If `a * b = 1` then `Ring.inverse a = b`. -/
theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have hu : IsUnit a := isUnit_of_mul_eq_one a b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a hu, one_mul]

/-- The convention-D Markov parameter `z = q³ (q²+1)⁻¹`, over any commutative ring.

`Ring.inverse` is total, so this is defined for every `q`; it is the Markov parameter
exactly when `q² + 1` is a unit (`eq_markovZ_iff`), and in a field it is
`q³ / (q² + 1)` (`markovZ_eq_div`). -/
noncomputable def markovZ (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- **The defining relation** `z · (q² + 1) = q³`, when `q² + 1` is a unit. -/
theorem markovZ_mul_qsq_add_one {q : R} (h : IsUnit (q ^ 2 + 1)) :
    markovZ q * (q ^ 2 + 1) = q ^ 3 := by
  rw [markovZ, mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]

/-- **`markovZ q` is the unique solution of `z · (q² + 1) = q³`** when `q² + 1` is a
unit. So the relation form and the definition carry the same content. -/
theorem eq_markovZ_iff {q z : R} (h : IsUnit (q ^ 2 + 1)) :
    z = markovZ q ↔ z * (q ^ 2 + 1) = q ^ 3 := by
  constructor
  · rintro rfl
    exact markovZ_mul_qsq_add_one h
  · intro hz
    rw [markovZ, ← hz, mul_assoc, Ring.mul_inverse_cancel _ h, mul_one]

/-- `h = q - q⁻¹`, the coefficient carried by a neutron-neutron bond letter
    (`σ_g - h·I`, whose eigenvalues are those of `σ_g⁻¹`). -/
noncomputable def hq (q : R) : R := QOU.Core.QStep.stepTwo q (Ring.inverse q)

/-- The leading flavour split `f = (q-1)²(1 - q⁻⁴)/3` — `Δm/M_N`, the
    proton-neutron mass split (`conj:flavor-split-aether-mass`). -/
noncomputable def flavorSplit (q : R) : R :=
  (q - 1) ^ 2 * (1 - Ring.inverse q ^ 4) * Ring.inverse 3

/-- The coefficient of the single proton-neutron interface letter,
    `d = -h(1/2 - f/4)`. -/
noncomputable def dIface (q : R) : R :=
  -(hq q) * (Ring.inverse 2 - flavorSplit q * Ring.inverse 4)

/-- The interface coefficient scaled by `12`, `12·d = -h (6 - (q-1)²(1 - q⁻⁴))`.
It is integral in `q, q⁻¹`: no inverse of `2` or `3` appears. -/
noncomputable def dIfaceTwelve (q : R) : R :=
  -(hq q) * (6 - (q - 1) ^ 2 * (1 - Ring.inverse q ^ 4))

/-- The degree-10 polynomial governing the mirror law. -/
def mirrorP (q : R) : R :=
  q ^ 10 - 2 * q ^ 9 + 7 * q ^ 8 - 2 * q ^ 6 + 4 * q ^ 5 + 4 * q ^ 4
    + q ^ 2 - 2 * q + 1

/-- The bar image of the Markov parameter in closed form:
`z(q⁻¹) = (q (q² + 1))⁻¹`. -/
theorem markovZ_inv {q : R} (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    markovZ (Ring.inverse q) = Ring.inverse (q * (q ^ 2 + 1)) := by
  set qi := Ring.inverse q
  set w := Ring.inverse (q ^ 2 + 1)
  have h1 : q * qi = 1 := Ring.mul_inverse_cancel q hq0
  have hw : (q ^ 2 + 1) * w = 1 := Ring.mul_inverse_cancel _ h2
  have hbar : Ring.inverse (qi ^ 2 + 1) = q ^ 2 * w :=
    inverse_eq_of_mul_eq_one (by linear_combination w * (q * qi + 1) * h1 + hw)
  have hprod : Ring.inverse (q * (q ^ 2 + 1)) = qi * w :=
    inverse_eq_of_mul_eq_one (by linear_combination w * (q ^ 2 + 1) * h1 + hw)
  rw [markovZ, hbar, hprod]
  linear_combination qi * w * (q * qi + 1) * h1

/-- **The neutron-neutron bond lands on the bar image of `z`.**

`z - h = z(q⁻¹)` exactly. Under the bar involution `q ↦ q⁻¹` the Markov
parameter `z` and the neutron-neutron bond factor `z - h` are exchanged, which
is precisely the statement that bar acts as proton↔neutron conjugation on the
bond letters. Nothing about this is forced by the shapes involved; it is an
identity special to convention D. -/
theorem markovZ_sub_h {q : R} (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    markovZ q - hq q = markovZ (Ring.inverse q) := by
  set qi := Ring.inverse q
  set w := Ring.inverse (q ^ 2 + 1)
  have h1 : q * qi = 1 := Ring.mul_inverse_cancel q hq0
  have hw : (q ^ 2 + 1) * w = 1 := Ring.mul_inverse_cancel _ h2
  have hbar : Ring.inverse (qi ^ 2 + 1) = q ^ 2 * w :=
    inverse_eq_of_mul_eq_one (by linear_combination w * (q * qi + 1) * h1 + hw)
  rw [markovZ, markovZ, hbar, hq, QOU.Core.QStep.stepTwo]
  linear_combination (q - qi) * hw + (q * w - qi * w * (qi * q + 1)) * h1

/-- **`P` is the interface's Markov weight, scaled by `12`, denominators cleared.**

`P = q⁵ (q²+1) (12 z + 12 d)`, with `12 d = dIfaceTwelve q` integral in `q, q⁻¹`. This
form needs only that `q` and `q² + 1` are units; nothing about `2` or `3`. -/
theorem mirrorP_eq_twelve {q : R} (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    mirrorP q = q ^ 5 * (q ^ 2 + 1) * (12 * markovZ q + dIfaceTwelve q) := by
  set qi := Ring.inverse q
  set w := Ring.inverse (q ^ 2 + 1)
  have h1 : q * qi = 1 := Ring.mul_inverse_cancel q hq0
  have hw : (q ^ 2 + 1) * w = 1 := Ring.mul_inverse_cancel _ h2
  rw [mirrorP, markovZ, dIfaceTwelve, hq, QOU.Core.QStep.stepTwo]
  linear_combination
    (q ^ 2 + 1) * (q ^ 7 * qi ^ 3 - q ^ 6 * qi ^ 4 - 2 * q ^ 6 * qi ^ 3 + q ^ 6 * qi ^ 2
      + q ^ 6 + 2 * q ^ 5 * qi ^ 4 - 2 * q ^ 5 * qi ^ 2 + q ^ 5 * qi - 2 * q ^ 5
      - q ^ 4 * qi ^ 4 + 2 * q ^ 4 * qi ^ 3 - 2 * q ^ 4 * qi - 4 * q ^ 4
      - q ^ 3 * qi ^ 3 + 2 * q ^ 3 * qi ^ 2 - 2 * q ^ 3 - q ^ 2 * qi ^ 2
      + 2 * q ^ 2 * qi - q * qi + 2 * q - 1) * h1
    - 12 * q ^ 8 * hw

/-- With `2` and `3` invertible, `12 · dIface = dIfaceTwelve`. -/
theorem twelve_mul_dIface {q : R} (h6 : IsUnit (6 : R)) :
    12 * dIface q = dIfaceTwelve q := by
  have h23 : (6 : R) = 2 * 3 := by norm_num
  rw [h23] at h6
  have hu2 : IsUnit (2 : R) := isUnit_of_mul_isUnit_left h6
  have hu3 : IsUnit (3 : R) := isUnit_of_mul_isUnit_right h6
  have i2 : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ hu2
  have i3 : (3 : R) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel _ hu3
  have h4 : Ring.inverse (4 : R) = Ring.inverse 2 * Ring.inverse 2 :=
    inverse_eq_of_mul_eq_one (by linear_combination (2 * Ring.inverse (2 : R) + 1) * i2)
  rw [dIface, dIfaceTwelve, flavorSplit, h4]
  linear_combination
    (-(hq q)) * (6 - (q - 1) ^ 2 * (1 - Ring.inverse q ^ 4) * (1 + 2 * Ring.inverse (2 : R))
      * (3 * Ring.inverse (3 : R))) * i2
    + (-(hq q)) * (-((q - 1) ^ 2 * (1 - Ring.inverse q ^ 4))) * i3

/-- **`P` is the interface's Markov weight, denominators cleared.**

`P = 12 q⁵ (q²+1) (z + dIface)`. So `P` is not an independent object: the
degree-10 polynomial, its leading coefficient and the `12` are all read off the
single interface letter. Needs `q`, `q² + 1` and `6` to be units; the earlier
`CharZero` hypothesis was stronger than this. -/
theorem mirrorP_eq {q : R} (h6 : IsUnit (6 : R)) (hq0 : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) :
    mirrorP q = 12 * q ^ 5 * (q ^ 2 + 1) * (markovZ q + dIface q) := by
  rw [mirrorP_eq_twelve hq0 h2, ← twelve_mul_dIface h6]
  ring

/-- **The mirror offset vanishes to order exactly 5.**

`q¹² P(q⁻¹) - P(q) = (q-1)⁵ (q+1)³ (q²+1)²`. The right side is a product of
powers of `q-1`, `q+1` and `q²+1`, with `(q-1)` appearing to the fifth power —
so the offset is `O(h⁵)` at the classical point, and that order is derived
rather than observed. Needs only that `q` is a unit. -/
theorem mirrorP_bar_sub {q : R} (hq0 : IsUnit q) :
    q ^ 12 * mirrorP (Ring.inverse q) - mirrorP q
      = (q - 1) ^ 5 * (q + 1) ^ 3 * (q ^ 2 + 1) ^ 2 := by
  set qi := Ring.inverse q
  have h1 : q * qi = 1 := Ring.mul_inverse_cancel q hq0
  rw [mirrorP, mirrorP]
  linear_combination
    q ^ 2 * (q ^ 9 * qi ^ 9 - 2 * q ^ 9 * qi ^ 8 + 7 * q ^ 9 * qi ^ 7 - 2 * q ^ 9 * qi ^ 5
      + 4 * q ^ 9 * qi ^ 4 + 4 * q ^ 9 * qi ^ 3 + q ^ 9 * qi - 2 * q ^ 9 + q ^ 8 * qi ^ 8
      - 2 * q ^ 8 * qi ^ 7 + 7 * q ^ 8 * qi ^ 6 - 2 * q ^ 8 * qi ^ 4 + 4 * q ^ 8 * qi ^ 3
      + 4 * q ^ 8 * qi ^ 2 + q ^ 8 + q ^ 7 * qi ^ 7 - 2 * q ^ 7 * qi ^ 6 + 7 * q ^ 7 * qi ^ 5
      - 2 * q ^ 7 * qi ^ 3 + 4 * q ^ 7 * qi ^ 2 + 4 * q ^ 7 * qi + q ^ 6 * qi ^ 6
      - 2 * q ^ 6 * qi ^ 5 + 7 * q ^ 6 * qi ^ 4 - 2 * q ^ 6 * qi ^ 2 + 4 * q ^ 6 * qi
      + 4 * q ^ 6 + q ^ 5 * qi ^ 5 - 2 * q ^ 5 * qi ^ 4 + 7 * q ^ 5 * qi ^ 3
      - 2 * q ^ 5 * qi + 4 * q ^ 5 + q ^ 4 * qi ^ 4 - 2 * q ^ 4 * qi ^ 3
      + 7 * q ^ 4 * qi ^ 2 - 2 * q ^ 4 + q ^ 3 * qi ^ 3 - 2 * q ^ 3 * qi ^ 2
      + 7 * q ^ 3 * qi + q ^ 2 * qi ^ 2 - 2 * q ^ 2 * qi + 7 * q ^ 2 + q * qi
      - 2 * q + 1) * h1

end CommRing

/-! ## Field forms

In a field `Ring.inverse x = x⁻¹`, so each definition reduces to the familiar formula. -/

section Field

variable {K : Type*} [Field K]

theorem markovZ_eq_div (q : K) : markovZ q = q ^ 3 / (q ^ 2 + 1) := by
  rw [markovZ, Ring.inverse_eq_inv, div_eq_mul_inv]

theorem hq_eq (q : K) : hq q = q - q⁻¹ := by
  rw [hq, Ring.inverse_eq_inv, QOU.Core.QStep.stepTwo]

theorem flavorSplit_eq_div (q : K) :
    flavorSplit q = (q - 1) ^ 2 * (1 - q⁻¹ ^ 4) / 3 := by
  rw [flavorSplit, Ring.inverse_eq_inv, Ring.inverse_eq_inv, div_eq_mul_inv]

theorem dIface_eq_div (q : K) :
    dIface q = -(q - q⁻¹) * (1 / 2 - (q - 1) ^ 2 * (1 - q⁻¹ ^ 4) / 3 / 4) := by
  rw [dIface, hq_eq, flavorSplit_eq_div, Ring.inverse_eq_inv, Ring.inverse_eq_inv,
    one_div, div_eq_mul_inv _ (4 : K)]

end Field

/-! ## The mirror cancellation -/

/-- **The bond factors cancel out of the mirror-crossed ratio.**

Given the product form, a nucleus `(Z,N)` contributes `z^(Z-1)` from its
proton-proton bonds and `z̄^(N-1)` from its neutron-neutron bonds, and its
mirror `(N,Z)` evaluated at `1/q` contributes the *same two factors* with the
roles exchanged. They cancel identically, for **any** exponents — which is why
the mirror offset does not depend on the nucleus.

Stated in an arbitrary commutative group, so it applies to the units of any
commutative ring: `zz` and `zb` stand for the two bond factors and `w`, `wb`
for the interface factor and its bar image. -/
theorem bondFactor_mirror_cancel {G : Type*} [CommGroup G] (zz zb w wb : G) (a b : ℕ) :
    (zz ^ a * zb ^ b * w)⁻¹ / (zb ^ b * zz ^ a * wb)⁻¹ = wb / w := by
  rw [inv_div_inv, mul_comm (zb ^ b) (zz ^ a), mul_div_mul_left_eq_div]

/-- The same cancellation for nonzero elements of a field (or any commutative group
with zero), in the form with `1 / _`. -/
theorem bondFactor_mirror_cancel₀ {G : Type*} [CommGroupWithZero G] (zz zb w wb : G)
    (a b : ℕ) (hz : zz ≠ 0) (hzb : zb ≠ 0) :
    (1 / (zz ^ a * zb ^ b * w)) / (1 / (zb ^ b * zz ^ a * wb)) = wb / w := by
  have hX : zz ^ a * zb ^ b ≠ 0 := mul_ne_zero (pow_ne_zero _ hz) (pow_ne_zero _ hzb)
  rw [div_eq_mul_inv, one_div, one_div, inv_inv, mul_comm, ← div_eq_mul_inv,
    mul_comm (zb ^ b) (zz ^ a), mul_div_mul_left _ _ hX]

/-- **The one trace-level input, carried as a hypothesis and never discharged.**

`tr` is the Jones–Markov trace, `mul` the algebra multiplication, and `sigmaPlus
g d` the bond letter `σ_g + d·I`. The field says that appending a bond letter at
a generator the element does not use multiplies the trace by `z + d`.

This is **measured, not proved** — 16 nuclei numerically to `4.45e-31`, six
symbolically. The mechanism is multiplicativity of the trace across an unused
generator (the two sides then lie in commuting subalgebras) followed by the
Markov property; formalising that chain is bean `qou-g8i1`.

It is a genuine hypothesis in the §3b-cond sense: the field is a
parameter-quantified equation in the shape of the claim, not a marker, and no
instance is provided. -/
class BondRule (R : Type*) [CommRing R] (A : Type*) (q : R) where
  /-- The Jones–Markov trace. -/
  tr : A → R
  /-- Algebra multiplication. -/
  mul : A → A → A
  /-- The bond letter `σ_g + d·I` at generator `g`. -/
  sigmaPlus : ℕ → R → A
  /-- `g` is not used by `x`. -/
  Unused : ℕ → A → Prop
  /-- **The bond rule.** -/
  tr_mul_sigmaPlus :
    ∀ (x : A) (g : ℕ) (d : R), Unused g x →
      tr (mul x (sigmaPlus g d)) = (markovZ q + d) * tr x

/-- A proton-proton bond (`d = 0`) contributes exactly `z`, and a
neutron-neutron bond (`d = -h`) contributes exactly `z̄` — the two are bar
images of one another, by `markovZ_sub_h`. Conditional on `BondRule`. -/
theorem bond_pp_nn {R : Type*} [CommRing R] {A : Type*} {q : R} [BondRule R A q]
    (x : A) (g g' : ℕ) (hx : BondRule.Unused (R := R) (q := q) g x)
    (hx' : BondRule.Unused (R := R) (q := q) g' x)
    (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    BondRule.tr (q := q) (BondRule.mul (R := R) (q := q) x
        (BondRule.sigmaPlus (R := R) (q := q) g 0))
      = markovZ q * BondRule.tr (q := q) x
    ∧ BondRule.tr (q := q) (BondRule.mul (R := R) (q := q) x
        (BondRule.sigmaPlus (R := R) (q := q) g' (-(hq q))))
      = markovZ (Ring.inverse q) * BondRule.tr (q := q) x := by
  constructor
  · have := BondRule.tr_mul_sigmaPlus (R := R) (q := q) x g 0 hx
    simpa using this
  · have := BondRule.tr_mul_sigmaPlus (R := R) (q := q) x g' (-(hq q)) hx'
    rw [this, ← markovZ_sub_h hq0 h2]
    ring

end QOU.MathlibExt.MarkovBondRule
