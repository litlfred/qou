import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The binding functional is the logarithm

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/binding-functional-is-the-log.md

The three claims of `prop:binding-functional-is-the-log`:

1. the logarithmic functional `B = -α ln t` is extensive on `x, y > 0`
   (`log_form_extensive`; the only archimedean step, since `ln` is analytic);
2. the linear functional `B = α(1 - t)` fails extensivity by exactly
   `-α (1 - x)(1 - y)` (`linear_defect`, an identity over any commutative ring),
   and with `α ≠ 0` over an integral domain that defect vanishes iff `x = 1`
   or `y = 1` (`linear_defect_eq_zero_iff`);
3. the ceiling `α (t_free - t_atom) < α t_free` whenever `α > 0` and
   `t_atom > 0` (`linear_ceiling`, any strictly ordered commutative ring).

`binding_functional_is_the_log` bundles the three as proved facts; no
hypothesis restates a conclusion.
-/

namespace QOU.Nuclear.BindingFunctionalIsTheLog

/-- **The linear form's extensivity defect**, an identity over any commutative ring. -/
theorem linear_defect {R : Type*} [CommRing R] (α x y : R) :
    α * (1 - x * y) - (α * (1 - x) + α * (1 - y)) = -(α * ((1 - x) * (1 - y))) := by
  ring

/-- **The defect vanishes only on an inert bond**: over an integral domain with
`α ≠ 0`, the defect is zero iff `x = 1` or `y = 1`. -/
theorem linear_defect_eq_zero_iff {R : Type*} [CommRing R] [IsDomain R]
    (α x y : R) (hα : α ≠ 0) :
    α * (1 - x * y) - (α * (1 - x) + α * (1 - y)) = 0 ↔ x = 1 ∨ y = 1 := by
  rw [linear_defect, neg_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  constructor
  · rintro (h | h | h)
    · exact absurd h hα
    · exact Or.inl h.symm
    · exact Or.inr h.symm
  · rintro (h | h)
    · exact Or.inr (Or.inl h.symm)
    · exact Or.inr (Or.inr h.symm)

/-- **The linear form's ceiling**: positivity of the atom trace bounds the
linear binding by `α t_free`. -/
theorem linear_ceiling {R : Type*} [CommRing R] [PartialOrder R] [IsStrictOrderedRing R]
    (α t_free t_atom : R) (hα : 0 < α) (ht : 0 < t_atom) :
    α * (t_free - t_atom) < α * t_free := by
  have h : 0 < α * t_atom := mul_pos hα ht
  have e : α * (t_free - t_atom) = α * t_free - α * t_atom := by ring
  rw [e]
  exact sub_lt_self _ h

/-- **The logarithmic form is extensive** on positive trace ratios
(archimedean: `Real.log` is the comparison map). -/
theorem log_form_extensive (α x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    -α * Real.log (x * y) = -α * Real.log x + -α * Real.log y := by
  rw [Real.log_mul hx.ne' hy.ne']
  ring

/-- **`prop:binding-functional-is-the-log`**: the log form is extensive; the linear
form has defect `-α(1-x)(1-y)`, zero iff `x = 1 ∨ y = 1` (for `α > 0`); and the
linear form is capped by `α t_free`. -/
theorem binding_functional_is_the_log (α x y t_free t_atom : ℝ)
    (hα : 0 < α) (hx : 0 < x) (hy : 0 < y) (ht : 0 < t_atom) :
    (-α * Real.log (x * y) = -α * Real.log x + -α * Real.log y) ∧
    (α * (1 - x * y) - (α * (1 - x) + α * (1 - y)) = -(α * ((1 - x) * (1 - y)))) ∧
    (α * (1 - x * y) - (α * (1 - x) + α * (1 - y)) = 0 ↔ x = 1 ∨ y = 1) ∧
    α * (t_free - t_atom) < α * t_free :=
  ⟨log_form_extensive α x y hx hy, linear_defect α x y,
    linear_defect_eq_zero_iff α x y hα.ne', linear_ceiling α t_free t_atom hα ht⟩

end QOU.Nuclear.BindingFunctionalIsTheLog
