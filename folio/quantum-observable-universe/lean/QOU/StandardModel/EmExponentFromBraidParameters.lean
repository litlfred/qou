import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The EM exponent `a` is forced by the braid parameters (generic ring, no division)

`EmExponentTraceForm` shows `a = 1/tr_rep(Q²)` once a trace form is named, and leaves the form as
the one open premise (N-table F8). This file removes the form as a separate choice.

**The form is not chosen; it is the inverse of the R-matrix's Cartan element.** Each block is
braided by its Hecke-normalised Jimbo R-matrix, whose diagonal factor is `q_b^{Σ E_ii ⊗ E_ii}` on
block `b`. Write every block parameter as a power of one base, `q_b = q^{c_b}`. Then the whole
diagonal factor is `q^C` with the Cartan element `C = Σ_i c_i E_ii ⊗ E_ii`. Splitting `C`
orthogonally along the charge `Q` requires the bilinear form whose canonical element is `C`, i.e.
`B(x, y) = Σ x_i y_i d_i` with `c_i d_i = 1`. The `Q ⊗ Q` component of `C` is then exactly
`1/B(Q, Q)` (`charge_component_of_canonical`): there is no second form to pick.

**Consequence on `5 = V ⊕ W*`.** With `c = 1` on `V` and `c = s` on `W*` (s = ratio of the colour
braid exponent to the weak one, open item N30), `a·(3s + 1) = 3s` (`a_of_ratio`). So:
* equal braid parameters (`s = 1`) give `a = 3/4`, the owner's 2026-12-13 reading;
* `a` determines `s` and back (`ratio_of_a`): the readings F8 and N30 are one choice, not two;
* `a = 1` (the "V alone" reading) is not reached at any finite `s` (`a_ne_one`).

What stays open: the value of `s` (N30). No measured value enters.

-- Ref: [jimbo1986]
-/

namespace QOU.StandardModel.EmExponentFromBraidParameters

open Finset

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The form whose canonical element is `Σ c_i E_ii ⊗ E_ii`, written with `d_i = c_i⁻¹`. -/
def formD (d x y : Fin n → R) : R := ∑ i, x i * y i * d i

/-- **The charge component of the canonical element.** Contracting `C = Σ c_i E_ii ⊗ E_ii` with
`B(Q,·) ⊗ B(Q,·)` gives `B(Q, Q)`, when `c_i d_i = 1`. So the `Q ⊗ Q` coefficient of `C` in any
`B`-orthogonal splitting along `Q` is `B(Q,Q)/B(Q,Q)² = 1/B(Q,Q)`. -/
theorem charge_component_of_canonical (c d Q : Fin n → R) (hcd : ∀ i, c i * d i = 1) :
    ∑ i, c i * (Q i * d i) * (Q i * d i) = formD d Q Q := by
  unfold formD
  refine Finset.sum_congr rfl fun i _ => ?_
  linear_combination (Q i * Q i * d i) * hcd i

/-- `3Q` on `5 = V ⊕ W*`: `(ν, e | c₁, c₂, c₃) = (0, -3 | 1, 1, 1)`. -/
def q5 : Fin 5 → R := ![0, -3, 1, 1, 1]

/-- Inverse exponents: `1` on `V`, `t = s⁻¹` on `W*`. -/
def d5 (t : R) : Fin 5 → R := ![1, 1, t, t, t]

/-- `B(3Q, 3Q) = 9 + 3t`. -/
theorem form_q5 (t : R) : formD (d5 t) q5 q5 = 9 + 3 * t := by
  simp [formD, Fin.sum_univ_five, q5, d5]; ring

/-- **`a` as a function of the braid ratio.** With `a · B(Q,Q) = 1` (i.e. `a · B(3Q,3Q) = 9`) and
`s t = 1`: `a (3s + 1) = 3s`. -/
theorem a_of_ratio [NoZeroDivisors R] (a s t : R) (h3 : (3 : R) ≠ 0) (hst : s * t = 1)
    (ha : a * formD (d5 t) q5 q5 = 9) :
    a * (3 * s + 1) = 3 * s := by
  rw [form_q5] at ha
  have h : (3 : R) * (a * (3 * s + 1) - 3 * s) = 0 := by
    linear_combination s * ha - 3 * a * hst
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h h3
  · exact sub_eq_zero.mp h

/-- **Equal braid parameters give `a = 3/4`:** `s = 1` forces `4a = 3`. -/
theorem a_equal_parameters [NoZeroDivisors R] (a : R) (h3 : (3 : R) ≠ 0)
    (ha : a * formD (d5 1) q5 q5 = 9) : 4 * a = 3 := by
  have h := a_of_ratio a 1 1 h3 (by ring) ha
  linear_combination h

/-- **`a` fixes the ratio:** `3 s (1 − a) = a`. So a reading of `a` is a reading of `s` (N30). -/
theorem ratio_of_a (a s : R) (h : a * (3 * s + 1) = 3 * s) : 3 * s * (1 - a) = a := by
  linear_combination -h

/-- **`a = 1` is not reached at any `s`** (the "V alone" reading needs the colour block decoupled). -/
theorem a_ne_one [Nontrivial R] (s : R) (h : 1 * (3 * s + 1) = 3 * s) : False := by
  have : (1 : R) = 0 := by linear_combination h
  exact one_ne_zero this

/-- **`a = 3/4` exactly at equal parameters.** Given `a (3s + 1) = 3s`, `4a = 3` holds iff `s = 1`.
With `QuarkCrossingMixedChannels.mixed_eq_iff_eq` (the quark crossing is degenerate iff the colour and
weak parameters agree), the F8 value `a = 3/4` and the degenerate quark crossing are one condition
(named choices F8 and N30, `introduction/intro-named-choices.md`). -/
theorem four_a_eq_three_iff [NoZeroDivisors R] (a s : R) (h3 : (3 : R) ≠ 0)
    (h : a * (3 * s + 1) = 3 * s) : 4 * a = 3 ↔ s = 1 := by
  constructor
  · intro hA
    have h' : (3 : R) * (1 - s) = 0 := by linear_combination -(3 * s + 1) * hA + 4 * h
    rcases mul_eq_zero.mp h' with h0 | h0
    · exact absurd h0 h3
    · linear_combination -h0
  · intro hs
    subst hs
    linear_combination h

end QOU.StandardModel.EmExponentFromBraidParameters
