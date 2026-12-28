/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# One positivity bit marks the CKM coupling line (bean `qou-juqp`)

Label the five strands by `ℤ/5` so that the face rotation `c` is `x ↦ x + 1`. With the weak
strands labelled up and down, exactly one power `g = c ^ t` (`t = d - u ≠ 0`) takes the up strand
to the down strand. On the `C₅` eigenline of charge `e` of `H^{1,0}(Bring)`, `g` acts by
`ζ ^ (t e)`, where `ζ` is a primitive fifth root of unity. So a choice of exponent `j ≠ 0` marks
the line `t e = j`, and the four exponents give the four lines.

The exponent is chosen by two bits.

* **Positivity** (the real-part bit). For `ζ ^ 5 = 1`, `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, the traces
  `a = ζ + ζ⁴` and `b = ζ² + ζ³` satisfy `a + b = -1` and `a b = -1` (`trace_sum`, `trace_prod`),
  and `ζ ↦ ζ²` swaps them (`trace_galois_swap`). In any strictly ordered ring exactly one of two
  such elements is positive (`exactly_one_trace_positive`). So "the trace of the exponent is
  positive" picks one of the classes `{±1}`, `{±2}`, and it is not Galois invariant.
* **Orientation** (the sign of the imaginary part) picks `j` within the class.

Results (`decide` over `ℤ/5`, or ring identities):

* `marks_one_line`: labelled strands, the positive class `p` and an orientation sign `o` mark
  exactly one line, `t e = o p`.
* `swap_and_reverse_fix_line`, `swap_moves_line`: swapping the labels (`t ↦ -t`) and reversing
  the orientation (`o ↦ -o`) together fix the line; each alone moves it to `-e`.
* `no_positivity_leaves_two`, `no_orientation_leaves_two`, `no_labels_leaves_two`: drop any one
  of the three data and two lines remain.
* `galois_moves_line`: the Galois map `j ↦ 2 j` moves the marked line, and its powers reach all
  four lines (`galois_orbit_full`): nothing Galois invariant marks a line.

Pure algebra; no measured value enters. Prior art for the positivity bit: among the Galois
conjugates of a modular category with fifth-root data, only the embedding with positive
quantum dimensions is unitary (Fibonacci versus Yang–Lee; Freedman, Gukelberger, Hastings,
Trebst, Troyer, Wang, arXiv:1106.3267).

-- Ref: [leitner2026] appendix-standard-model, prop:ckm-coupling-line-positivity-bit
-/

namespace QOU.StandardModel.CkmCouplingLinePositivity

/-! ## §1. The two fifth-root traces -/

section Traces

variable {R : Type*} [CommRing R]

/-- **Trace sum (standard).** If `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, then
`(ζ + ζ⁴) + (ζ² + ζ³) = -1`. -/
theorem trace_sum (ζ : R) (hsum : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    (ζ + ζ ^ 4) + (ζ ^ 2 + ζ ^ 3) = -1 := by
  linear_combination hsum

/-- **Trace product (standard).** If `ζ ^ 5 = 1` and `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, then
`(ζ + ζ⁴)(ζ² + ζ³) = -1`. -/
theorem trace_prod (ζ : R) (h5 : ζ ^ 5 = 1) (hsum : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    (ζ + ζ ^ 4) * (ζ ^ 2 + ζ ^ 3) = -1 := by
  linear_combination (ζ + ζ ^ 2) * h5 + hsum

/-- **The Galois map `ζ ↦ ζ²` swaps the traces (standard).** -/
theorem trace_galois_swap (ζ : R) (h5 : ζ ^ 5 = 1) :
    ζ ^ 2 + (ζ ^ 2) ^ 4 = ζ ^ 2 + ζ ^ 3 ∧
      (ζ ^ 2) ^ 2 + (ζ ^ 2) ^ 3 = ζ ^ 4 + ζ := by
  constructor
  · linear_combination ζ ^ 3 * h5
  · linear_combination ζ * h5

end Traces

/-- **Exactly one trace is positive (standard).** In a strictly ordered commutative ring, two
elements with product `-1` have opposite strict signs. -/
theorem exactly_one_trace_positive {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a b : R) (hab : a * b = -1) :
    (0 < a ∧ b < 0) ∨ (0 < b ∧ a < 0) := by
  rcases lt_trichotomy a 0 with ha | ha | ha
  · rcases lt_trichotomy b 0 with hb | hb | hb
    · have : 0 < a * b := mul_pos_of_neg_of_neg ha hb
      linarith
    · subst hb; simp at hab
    · exact Or.inr ⟨hb, ha⟩
  · subst ha; simp at hab
  · rcases lt_trichotomy b 0 with hb | hb | hb
    · exact Or.inl ⟨ha, hb⟩
    · subst hb; simp at hab
    · have : 0 < a * b := mul_pos ha hb
      linarith

/-- With the traces of `§1`: whichever trace is positive, the other is not, so positivity is
moved by the Galois swap of `trace_galois_swap`. -/
theorem positivity_not_galois_invariant {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (ζ : R) (h5 : ζ ^ 5 = 1)
    (hsum : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    ¬ (0 < ζ + ζ ^ 4 ↔ 0 < ζ ^ 2 + ζ ^ 3) := by
  intro h
  rcases exactly_one_trace_positive _ _ (trace_prod ζ h5 hsum) with ⟨ha, hb⟩ | ⟨hb, ha⟩
  · exact absurd (h.mp ha) (not_lt.mpr hb.le)
  · exact absurd (h.mpr hb) (not_lt.mpr ha.le)

/-! ## §2. Marking a line over `ℤ/5`

`t` is the offset from the up strand to the down strand, `p ∈ {1, 2}` the representative of the
positive trace class, `o = ±1` the orientation sign. The marked line is the charge `e` with
`t e = o p`. -/

/-- **Three data mark one line (standard, `decide`).** -/
theorem marks_one_line :
    ∀ t p o : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) → (o = 1 ∨ o = -1) →
      ∃ e : ZMod 5, t * e = o * p ∧ ∀ e' : ZMod 5, t * e' = o * p → e' = e := by
  decide

/-- **Swap and reversal together fix the line (standard).** -/
theorem swap_and_reverse_fix_line {R : Type*} [CommRing R] (t e o p : R)
    (h : t * e = o * p) : -t * e = -o * p := by
  linear_combination -h

/-- **The swap alone moves the line to `-e` (standard, `decide`).** -/
theorem swap_moves_line :
    ∀ t e j : ZMod 5, j ≠ 0 → t * e = j → (-t) * (-e) = j ∧ -e ≠ e := by
  decide

/-- **Without positivity, two lines remain (standard, `decide`).** With labels and orientation
but no positivity, the exponents `o·1` and `o·2` are both allowed and mark different lines. -/
theorem no_positivity_leaves_two :
    ∀ t o : ZMod 5, t ≠ 0 → (o = 1 ∨ o = -1) →
      ∃ e₁ e₂ : ZMod 5, e₁ ≠ e₂ ∧ t * e₁ = o * 1 ∧ t * e₂ = o * 2 := by
  decide

/-- **Without orientation, two lines remain (standard, `decide`).** -/
theorem no_orientation_leaves_two :
    ∀ t p : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) →
      ∃ e₁ e₂ : ZMod 5, e₁ ≠ e₂ ∧ t * e₁ = p ∧ t * e₂ = -p := by
  decide

/-- **Without labelled strands, two lines remain (standard, `decide`).** Only the unordered pair
`{t, -t}` is known. -/
theorem no_labels_leaves_two :
    ∀ t p o : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) → (o = 1 ∨ o = -1) →
      ∃ e₁ e₂ : ZMod 5, e₁ ≠ e₂ ∧ t * e₁ = o * p ∧ (-t) * e₂ = o * p := by
  decide

/-- **The Galois map moves the line (standard, `decide`).** Replacing the exponent `j` by `2 j`
(`ζ ↦ ζ²`) marks a different line. -/
theorem galois_moves_line :
    ∀ t e j : ZMod 5, t ≠ 0 → j ≠ 0 → t * e = j → ∀ e' : ZMod 5, t * e' = 2 * j → e' ≠ e := by
  decide

/-- **The Galois orbit reaches every line (standard, `decide`).** The exponents `j, 2j, 4j, 3j`
mark all four non-zero charges. -/
theorem galois_orbit_full :
    ∀ t j : ZMod 5, t ≠ 0 → j ≠ 0 → ∀ e : ZMod 5, e ≠ 0 →
      t * e = j ∨ t * e = 2 * j ∨ t * e = 4 * j ∨ t * e = 3 * j := by
  decide

end QOU.StandardModel.CkmCouplingLinePositivity
