import Mathlib.Tactic
import QOU.MassTheory.GammaGammaWordSelection

/-!
# The Coulomb cell as one pair-production vertex: the count is forced, the value is a fork

Follow-up to `QOU.Nuclear.CoulombCellFibreSteps` (issue #11005). That file's class
`CellFibreSteps` takes the cell to be `c = q²`: two meridian turns, each with holonomy `q`. The
count "two" is a hypothesis there. This file tests whether the γγ ruling (owner 2026-09-08,
`qou-ales`: every canonical word is γγ-produced) forces it.

**The count is forced.** If the cell is a nonempty γγ-produced word, it has length at least 2
(`two_le_length`), and a single pair-production vertex has length exactly 2 (`vertex_length`). So
"one vertex" gives the count 2 with no further choice.

**The value is not forced.** A vertex is `σᵢ σᵢ₊₁⁻¹`: one positive and one negative crossing.
* With signed holonomy (`q` per `σ`, `q⁻¹` per `σ⁻¹`, the trivial character of `H_n`), every γγ
  word has holonomy `1` (`signedHolonomy_eq_one`). That is `c = 1`.
* With unsigned holonomy (`q` per crossing, the rapidity magnitude), a vertex has holonomy `q²`
  (`absHolonomy_vertex`). That is `c = q²`, the reading `CellFibreSteps` uses.
* `signed_lt_abs`: for `q > 1` the two differ.

So the γγ ruling reduces the open part of `CellFibreSteps` from "why two steps" to "why the
crossing sign does not enter the length". The corpus's own one-dimensional characters are
signed: `altChar_vertex` takes the value 1 on a vertex, for the same reason. On that precedent the
signed reading is the default, and it gives `c = 1`. The mirror data favour `q²`, but accuracy
is not a derivation. No measured value enters any statement here.
-/

namespace QOU.Nuclear.CoulombCellGammaGammaVertex

open QOU.Mass.GammaGammaWordSelection

/-- A pair-production vertex has two letters. -/
theorem vertex_length (i : ℕ) : (vertex i).length = 2 := rfl

/-- **A nonempty γγ-produced word has at least two letters.** -/
theorem two_le_length {w : Word} (h : GammaGammaWord w) (hne : w ≠ []) : 2 ≤ w.length := by
  cases h with
  | nil => exact absurd rfl hne
  | cons i _ => simp [vertex]

section CommRing

variable {R : Type*} [CommRing R]

/-- Signed holonomy: `q` per positive crossing, `q⁻¹` per negative crossing. Over a commutative
ring the inverse is `Ring.inverse q`, which is `q⁻¹` when `q` is a unit. -/
noncomputable def signedHolonomy (q : R) (w : Word) : R :=
  (w.map fun c => if c.pos then q else Ring.inverse q).prod

/-- Unsigned holonomy: `q` per crossing. -/
def absHolonomy (q : R) (w : Word) : R := q ^ w.length

theorem signedHolonomy_append (q : R) (u v : Word) :
    signedHolonomy q (u ++ v) = signedHolonomy q u * signedHolonomy q v := by
  simp [signedHolonomy, List.map_append, List.prod_append]

theorem signedHolonomy_vertex {q : R} (hq : IsUnit q) (i : ℕ) : signedHolonomy q (vertex i) = 1 := by
  simp [signedHolonomy, vertex, Ring.mul_inverse_cancel q hq]

/-- **Signed holonomy of every γγ-produced word is `1`.** -/
theorem signedHolonomy_eq_one {q : R} (hq : IsUnit q) {w : Word} (h : GammaGammaWord w) :
    signedHolonomy q w = 1 := by
  induction h with
  | nil => simp [signedHolonomy]
  | cons i _ ih => rw [signedHolonomy_append, signedHolonomy_vertex hq, ih, one_mul]

/-- Unsigned holonomy of one vertex is `q²`. -/
theorem absHolonomy_vertex (q : R) (i : ℕ) : absHolonomy q (vertex i) = q ^ 2 := rfl

/-- Unsigned holonomy is multiplicative. -/
theorem absHolonomy_append (q : R) (u v : Word) :
    absHolonomy q (u ++ v) = absHolonomy q u * absHolonomy q v := by
  simp [absHolonomy, pow_add]

end CommRing

/-- For `q > 1` the two readings differ on a vertex: `1 < q²`. -/
theorem signed_lt_abs {q : ℝ} (hq : 1 < q) (i : ℕ) :
    signedHolonomy q (vertex i) < absHolonomy q (vertex i) := by
  rw [signedHolonomy_vertex (ne_of_gt (by positivity : (0 : ℝ) < q)).isUnit i, absHolonomy_vertex]
  nlinarith

/-- Among nonempty γγ-produced words, unsigned holonomy is at least `q²` for `q ≥ 1`, with the
single vertex the minimum. -/
theorem sq_le_absHolonomy {q : ℝ} (hq : 1 ≤ q) {w : Word} (h : GammaGammaWord w) (hne : w ≠ []) :
    q ^ 2 ≤ absHolonomy q w :=
  pow_le_pow_right₀ hq (two_le_length h hne)

end QOU.Nuclear.CoulombCellGammaGammaVertex
