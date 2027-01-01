import Mathlib.Tactic

/-!
# QOU.Nuclear.T1InterfacePairing — the conditional like-pair (T = 1) pairing term

Formal statement of the model choice `def:t1-interface-pairing` (a conjecture until 2027-01-01) (owner, 2026-12-05, card "Make the T=1 interface
pairing a Conditional β⁻ row?" answered "A: Yes, as a Conditional row"; standing rule 2026-12-03:
a Conditional row needs a compiled Lean conjecture class first). Beans `qou-r6r0`, `qou-o16c`.

What the conditional row assumes: each completed like pair (two protons or two neutrons coupled to
`J = 0`) adds one fixed pair bonus `P`, so the missing binding is `P·(⌊N/2⌋ + ⌊Z/2⌋)` plus a
function of `A` alone (absorbed by the bond network). The class `PairBonus` states this and has no
instance.

The value of `P` (the T = 1 interface scalar `μ₊` of `H₂(q)`, read through the ruled energy unit
U-1 as `P = −U₁·ln μ₊`) is a Reading stated in the paper block. It is not part of this file, which
is generic over a field and uses no measured value.

Proved here, unconditionally, on the like-pair count `pairCount N Z = ⌊N/2⌋ + ⌊Z/2⌋`:

* `pairCount_step_oddOdd`: a β⁻ step `(N, Z) → (N − 1, Z + 1)` from an odd-odd parent completes one
  more pair;
* `pairCount_step_evenEven`: from an even-even parent it breaks one;
* `pairCount_step_oddA_n`, `pairCount_step_oddA_z`: from an odd-A parent the count is unchanged.

Under the class: `qbeta_shift_*`: the conditional `Q_β⁻` shift is `+P`, `−P` and `0` in those three
cases, because the `A`-only part cancels in an isobaric difference (`correction_isobar`).
-/

namespace QOU.Nuclear.T1InterfacePairing

variable {R : Type*} [CommRing R]

/-- Number of completed like pairs: `⌊N/2⌋ + ⌊Z/2⌋`. -/
def pairCount (N Z : ℕ) : ℕ := N / 2 + Z / 2

/-- β⁻ from an odd-odd parent `(2a+1, 2b+1)` to `(2a, 2b+2)`: one more completed pair. -/
theorem pairCount_step_oddOdd (a b : ℕ) :
    pairCount (2 * a) (2 * b + 2) = pairCount (2 * a + 1) (2 * b + 1) + 1 := by
  unfold pairCount; omega

/-- β⁻ from an even-even parent `(2a+2, 2b)` to `(2a+1, 2b+1)`: one pair broken. -/
theorem pairCount_step_evenEven (a b : ℕ) :
    pairCount (2 * a + 1) (2 * b + 1) + 1 = pairCount (2 * a + 2) (2 * b) := by
  unfold pairCount; omega

/-- β⁻ from an odd-N, even-Z parent `(2a+1, 2b)` to `(2a, 2b+1)`: count unchanged. -/
theorem pairCount_step_oddA_n (a b : ℕ) :
    pairCount (2 * a) (2 * b + 1) = pairCount (2 * a + 1) (2 * b) := by
  unfold pairCount; omega

/-- β⁻ from an even-N, odd-Z parent `(2a+2, 2b+1)` to `(2a+1, 2b+2)`: count unchanged. -/
theorem pairCount_step_oddA_z (a b : ℕ) :
    pairCount (2 * a + 1) (2 * b + 2) = pairCount (2 * a + 2) (2 * b + 1) := by
  unfold pairCount; omega

/-- **The model's pairing choice (no instance).** Each completed like pair (T = 1, J = 0) adds one pair bonus `P`
common to all nuclei: the binding `correction N Z` missing from the bond network is
`P·pairCount N Z` plus a function `ref A` of the mass number alone. The paper reads
`P = −U₁·ln μ₊(q₀)` with `μ₊` the isospin-triplet interface scalar (`rem:t1-interface-pairing-reading`);
that reading is not part of the class. `P` and `correction` are parameters, so an instance is a
claim about that bonus and that correction, not a choice of them (2026-12-07, issue #12798). -/
class PairBonus (R : Type*) [CommRing R] (P : R) (correction : ℕ → ℕ → R) where
  /-- the `A`-only part, absorbed by the bond network -/
  ref : ℕ → R
  /-- one bonus per completed like pair, plus an `A`-only part -/
  correction_eq : ∀ N Z : ℕ, correction N Z = P * (pairCount N Z : R) + ref (N + Z)

variable {P : R} {correction : ℕ → ℕ → R}

/-- The `A`-only part cancels in a β⁻ (isobaric) difference. -/
theorem correction_isobar [h : PairBonus R P correction] (N Z : ℕ) :
    correction N (Z + 1) - correction (N + 1) Z =
      P * ((pairCount N (Z + 1) : R) - (pairCount (N + 1) Z : R)) := by
  rw [h.correction_eq, h.correction_eq]
  have hA : N + (Z + 1) = N + 1 + Z := by omega
  rw [hA]; ring

/-- Odd-odd parent: the conditional `Q_β⁻` rises by `P`. -/
theorem qbeta_shift_oddOdd [h : PairBonus R P correction] (a b : ℕ) :
    correction (2 * a) (2 * b + 1 + 1) - correction (2 * a + 1) (2 * b + 1) = P := by
  have := correction_isobar (P := P) (correction := correction) (2 * a) (2 * b + 1)
  rw [this, show 2 * b + 1 + 1 = 2 * b + 2 by omega, pairCount_step_oddOdd]
  push_cast; ring

/-- Even-even parent: the conditional `Q_β⁻` falls by `P`. -/
theorem qbeta_shift_evenEven [h : PairBonus R P correction] (a b : ℕ) :
    correction (2 * a + 1) (2 * b + 1) - correction (2 * a + 1 + 1) (2 * b) = -P := by
  have := correction_isobar (P := P) (correction := correction) (2 * a + 1) (2 * b)
  rw [this, show 2 * a + 1 + 1 = 2 * a + 2 by omega, ← pairCount_step_evenEven]
  push_cast; ring

/-- Odd-A parent (odd N): no shift. -/
theorem qbeta_shift_oddA_n [h : PairBonus R P correction] (a b : ℕ) :
    correction (2 * a) (2 * b + 1) - correction (2 * a + 1) (2 * b) = 0 := by
  have := correction_isobar (P := P) (correction := correction) (2 * a) (2 * b)
  rw [this, pairCount_step_oddA_n]; ring

/-- Odd-A parent (odd Z): no shift. -/
theorem qbeta_shift_oddA_z [h : PairBonus R P correction] (a b : ℕ) :
    correction (2 * a + 1) (2 * b + 1 + 1) - correction (2 * a + 1 + 1) (2 * b + 1) = 0 := by
  have := correction_isobar (P := P) (correction := correction) (2 * a + 1) (2 * b + 1)
  rw [this, show 2 * b + 1 + 1 = 2 * b + 2 by omega, show 2 * a + 1 + 1 = 2 * a + 2 by omega,
    pairCount_step_oddA_z]; ring

/-- **Pair-bonus β⁻ shifts** (`prop:t1-pairing-qbeta-shifts`). Under the pairing term, a β⁻ step
changes the missing binding by `+P` from an odd-odd parent, by `−P` from an even-even parent, and by
`0` from either odd-`A` parent; the `A`-only part cancels. -/
theorem qbeta_shift_package [h : PairBonus R P correction] (a b : ℕ) :
    correction (2 * a) (2 * b + 1 + 1) - correction (2 * a + 1) (2 * b + 1) = P ∧
    correction (2 * a + 1) (2 * b + 1) - correction (2 * a + 1 + 1) (2 * b) = -P ∧
    correction (2 * a) (2 * b + 1) - correction (2 * a + 1) (2 * b) = 0 ∧
    correction (2 * a + 1) (2 * b + 1 + 1) - correction (2 * a + 1 + 1) (2 * b + 1) = 0 :=
  ⟨qbeta_shift_oddOdd (P := P) (correction := correction) a b,
    qbeta_shift_evenEven (P := P) (correction := correction) a b,
    qbeta_shift_oddA_n (P := P) (correction := correction) a b,
    qbeta_shift_oddA_z (P := P) (correction := correction) a b⟩

end QOU.Nuclear.T1InterfacePairing
