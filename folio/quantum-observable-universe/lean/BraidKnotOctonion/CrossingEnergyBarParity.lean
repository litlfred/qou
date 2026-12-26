import Mathlib.Tactic

/-!
# QOU.BraidKnot.CrossingEnergyBarParity

Which involution the words *bar-even* and *bar-odd* are computed against, for
the two crossing-energy channels.

## Context

`def:bar-involution` is the ring anti-involution on `H_n(q)` given by
`bar σᵢ = σᵢ⁻¹` and `bar q = q⁻¹`.  It has **two independently-applicable
halves**, and different corpus blocks silently apply different ones:

* the **coefficient half** `q ↦ q⁻¹`, holding the diagram fixed;
* the **diagram half** `σᵢ ↦ σᵢ⁻¹` — geometrically the mirror, exchanging
  positive and negative crossings, i.e. `p ↔ m`.

`obs:crossing-energy-decomposition` splits `E_cross = p·q - m·q⁻¹` into
`E_sym = (p - m)·cosh λ` and `E_asym = (p + m)·sinh λ`.  Its weights are
described by their parity under the coefficient half (`cosh` even, `sinh`
odd), while its item 2 describes the *channel totals* by their behaviour
under the mirror.  Those two descriptions disagree, which has read as an
error in one of them.

## What is proved here

Each channel, under each half and under the composite:

| | coefficient half | diagram half (mirror) | full involution |
|---|---|---|---|
| `eSym`  | even (`eSym_coef`)  | odd (`eSym_mirror`)  | odd (`eSym_bar`)  |
| `eAsym` | odd (`eAsym_coef`)  | even (`eAsym_mirror`) | odd (`eAsym_bar`) |

The two consequences that matter:

* `eSym_mirror` together with `eSym_coef` shows the disagreement is **not an
  error**: the same summand is coefficient-even and mirror-odd, because the
  mirror flips the multiplicity `p - m` as well as the weight.
* `bar_neg_of_both` — under the **full** involution, the one
  `def:bar-involution` actually defines, *both* channels are negated.  So the
  parity words do not distinguish the channels there; they distinguish them
  only against a named half.  This is why the notation register must name the
  half rather than say "bar" unqualified.

Multiplicities are taken in the coefficient ring rather than in `ℕ`, which is
both more general and avoids natural-number subtraction in `p - m`.

Base ring: any commutative ring `R`, with `q` a unit of `R`.  Nothing is halved:
the weights are recorded as `2 cosh λ = q + q⁻¹` and `2 sinh λ = q - q⁻¹`, the
channels as `2 E_sym` and `2 E_asym`, and they add up to `2 E_cross`
(`eSym_add_eAsym`).  When `2` is not a zero divisor, each statement about a
doubled quantity is the statement about the quantity itself.  No ordering, no
`Real.sqrt`, no archimedean hypothesis; `λ = log q` and the reading of the
weights as `cosh`/`sinh` belong past the substrate wall and play no role in
any statement below.

Companion compute: `computations/bar_parity_involution_atlas_probe.py`
(witness `bar-parity-involution-atlas.witness.json`), which additionally
places the spin-involution sectors (grading D) on the coefficient half and
checks that the full involution fixes both Hecke idempotents (grading B).
-/

namespace QOU.BraidKnot

variable {R : Type*} [CommRing R]

/-- Twice the bar-even crossing weight: `2 cosh λ = q + q⁻¹ = [2]_q`. -/
def coshW (q : Rˣ) : R := q + ↑q⁻¹

/-- Twice the bar-odd crossing weight: `2 sinh λ = q - q⁻¹ = h`. -/
def sinhW (q : Rˣ) : R := q - ↑q⁻¹

/-- Twice the symmetric channel total: `2 E_sym = (p - m)·2 cosh λ`. -/
def eSym (p m : R) (q : Rˣ) : R := (p - m) * coshW q

/-- Twice the antisymmetric channel total: `2 E_asym = (p + m)·2 sinh λ`. -/
def eAsym (p m : R) (q : Rˣ) : R := (p + m) * sinhW q

/-- The crossing energy `E_cross = p·q - m·q⁻¹`. -/
def eCross (p m : R) (q : Rˣ) : R := p * q - m * ↑q⁻¹

/-- The two channels reconstruct the crossing energy exactly: `2 E_sym + 2 E_asym = 2 E_cross`. -/
theorem eSym_add_eAsym (p m : R) (q : Rˣ) : eSym p m q + eAsym p m q = 2 * eCross p m q := by
  unfold eSym eAsym eCross coshW sinhW
  ring

/-- The bar-even weight is fixed by the coefficient half `q ↦ q⁻¹`. -/
theorem coshW_coef (q : Rˣ) : coshW q⁻¹ = coshW q := by
  unfold coshW
  rw [inv_inv]; ring

/-- The bar-odd weight is negated by the coefficient half `q ↦ q⁻¹`. -/
theorem sinhW_coef (q : Rˣ) : sinhW q⁻¹ = -sinhW q := by
  unfold sinhW
  rw [inv_inv]; ring

/-- **Coefficient half, symmetric channel: even.**  Holding the diagram
fixed, `q ↦ q⁻¹` fixes `E_sym`. -/
theorem eSym_coef (p m : R) (q : Rˣ) : eSym p m q⁻¹ = eSym p m q := by
  unfold eSym; rw [coshW_coef]

/-- **Coefficient half, antisymmetric channel: odd.** -/
theorem eAsym_coef (p m : R) (q : Rˣ) : eAsym p m q⁻¹ = -eAsym p m q := by
  unfold eAsym; rw [sinhW_coef]; ring

/-- **Diagram half (mirror), symmetric channel: odd.**  Exchanging positive
and negative crossings negates `E_sym`.

Together with `eSym_coef` this is the apparent double inversion: the same
summand is coefficient-*even* and mirror-*odd*, because the mirror flips the
multiplicity `p - m` as well as the weight.  Neither block is wrong; they
report parity under different halves. -/
theorem eSym_mirror (p m : R) (q : Rˣ) : eSym m p q = -eSym p m q := by
  unfold eSym; ring

/-- **Diagram half (mirror), antisymmetric channel: even.** -/
theorem eAsym_mirror (p m : R) (q : Rˣ) : eAsym m p q = eAsym p m q := by
  unfold eAsym; ring

/-- **Full involution, symmetric channel: odd.** -/
theorem eSym_bar (p m : R) (q : Rˣ) : eSym m p q⁻¹ = -eSym p m q := by
  rw [eSym_coef, eSym_mirror]

/-- **Full involution, antisymmetric channel: odd.** -/
theorem eAsym_bar (p m : R) (q : Rˣ) : eAsym m p q⁻¹ = -eAsym p m q := by
  rw [eAsym_coef, eAsym_mirror]

/-- **The full bar involution does not separate the two channels: it negates
both.**

Hence "bar-even" and "bar-odd" cannot be read against `def:bar-involution`
itself — against that involution the two channels have the *same* parity.
The words are meaningful only relative to a named half, which is what the
notation-register disambiguation records. -/
theorem bar_neg_of_both (p m : R) (q : Rˣ) :
    eSym m p q⁻¹ = -eSym p m q ∧ eAsym m p q⁻¹ = -eAsym p m q :=
  ⟨eSym_bar p m q, eAsym_bar p m q⟩

/-- Consequently the full involution negates the crossing energy itself. -/
theorem eCross_bar (p m : R) (q : Rˣ) : eCross m p q⁻¹ = -eCross p m q := by
  unfold eCross
  rw [inv_inv]; ring

/-- Adding the crossing energy to its bar-involution image cancels to zero (`qou-jjge`). -/
theorem eCross_bar_add_eq_zero (p m : R) (q : Rˣ) :
    eCross m p q⁻¹ + eCross p m q = 0 := by
  rw [eCross_bar p m q, neg_add_cancel]

end QOU.BraidKnot
