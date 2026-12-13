import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# SM-36: second-doublet term types as closed-diagram weights (Reading)

Issue #14066. With a second Higgs doublet `H₂` the 36-row table misses 8 term types
(PR #14078). No selection rule from the Hecke structure forbids the odd ones (PR #14204: crossing
compressions and the Markov trace of slot products are all nonzero). This file adds them as a
**Reading**, with no instance: the coefficient of a term with `a` slots `H` (block `(3)`) and
`b` slots `H₂` (block `(2,1)`) is read as the Markov trace, convention D, of the chain of slot
projectors joined by `a + b - 1` crossings. By the Markov property that trace factors as
`z^(a+b-1) · w₃^a · w₂₁^b` with `z = q³/(q²+1)`, `w₃ = (q⁴+1)/(q²+1)²`, `w₂₁ = 2q²/(q²+1)²`.
Everything is fraction-free: numerator and denominator are separate ring elements.
The only derived content is the identity `w₃ + w₂₁ = 1`. Derivative and fermion decorations of a
term (kinetic mixing, Yukawas) are not fixed here. No measured value is used.
-/

namespace QOU.StandardModel.Sm36SecondDoublet

variable {R : Type*} [CommRing R]

/-- Numerator of the `H` slot weight. -/
def w3Num (q : R) : R := q ^ 4 + 1
/-- Numerator of the `H₂` slot weight. -/
def w21Num (q : R) : R := 2 * q ^ 2
/-- Common denominator of the slot weights. -/
def slotDen (q : R) : R := (q ^ 2 + 1) ^ 2

/-- The two slot weights sum to one: `(q⁴+1) + 2q² = (q²+1)²`. -/
theorem slot_weights_sum (q : R) : w3Num q + w21Num q = slotDen q := by
  unfold w3Num w21Num slotDen; ring

/-- Numerator of the chain weight with `a` slots `H`, `b` slots `H₂`: `q^(3(k-1))·w₃^a·w₂₁^b`. -/
def termNum (q : R) (a b : ℕ) : R :=
  q ^ (3 * (a + b - 1)) * w3Num q ^ a * w21Num q ^ b

/-- Denominator: `(q²+1)^(k-1) · ((q²+1)²)^k`. -/
def termDen (q : R) (a b : ℕ) : R :=
  (q ^ 2 + 1) ^ (a + b - 1) * slotDen q ^ (a + b)

/-- Premise (Reading, no instance): the coefficient of a term type is its closed-diagram weight. -/
class SecondDoubletReading (R : Type*) [CommRing R] where
  q : R
  coeff : ℕ → ℕ → R
  coeff_eq : ∀ a b, coeff a b * termDen q a b = termNum q a b

/-- The 8 unmapped term types as `(number of H slots, number of H₂ slots)`. -/
inductive TermType
  | h2Quartic        -- H₂ H₂ H₂† H₂†
  | massMixing       -- H† H₂
  | kineticMixing    -- H† H₂ D²
  | oddQuarticOneH2  -- H H H† H₂†
  | oddQuarticThreeH2 -- H H₂ H₂† H₂†
  | yukawaH2         -- H₂ ψψ (H₂ slot only)
  deriving DecidableEq

/-- Slot content `(a, b)` of each type. Mass and kinetic mixing share content; they differ by
a derivative factor that is not fixed here. -/
def TermType.slots : TermType → ℕ × ℕ
  | .h2Quartic => (0, 4)
  | .massMixing => (1, 1)
  | .kineticMixing => (1, 1)
  | .oddQuarticOneH2 => (3, 1)
  | .oddQuarticThreeH2 => (1, 3)
  | .yukawaH2 => (0, 1)

/-- Mass mixing and kinetic mixing get the same weight: the derivative is not fixed. -/
theorem mixing_weights_agree : TermType.massMixing.slots = TermType.kineticMixing.slots := rfl

/-- The weight is positive-degree in `q`: an H₂ Yukawa slot weight is `w₂₁` exactly (one slot,
no crossing). -/
theorem yukawa_weight (q : R) : termNum q 0 1 = w21Num q := by
  simp [termNum]

section Orthogonality

variable {A : Type*} [Ring A]

/-- Schur-type selection: if `e` and `f` are orthogonal idempotents (the blocks `(3)` and
`(1³)` of `H₃(q)`), `e₂₁ = 1 - e - f` is the remaining block, and `x` commutes with `e`
(central), then `e · x · e₂₁ = 0`. Two-slot terms (mass mixing, and kinetic mixing with any
covariant-derivative factor `x`) contract both slots on the same strands, so their coefficient
`tr(e · x · e₂₁)` vanishes. The idempotent hypotheses are premises of the Reading that the slots
are the blocks `(3)` and `(2,1)`; they are checked exactly at `q = 2` in
`computations/probes/h2_selection`. -/
theorem mixing_vanishes (e f x : A) (he : e * e = e) (hef : e * f = 0) (hx : e * x = x * e) :
    e * x * (1 - e - f) = 0 := by
  have h1 : e * x * e = e * x := by rw [hx, mul_assoc, he, ← hx]
  have h2 : e * x * f = 0 := by rw [hx, mul_assoc, hef, mul_zero]
  calc e * x * (1 - e - f) = e * x - e * x * e - e * x * f := by noncomm_ring
    _ = 0 := by rw [h1, h2]; simp

end Orthogonality

end QOU.StandardModel.Sm36SecondDoublet
