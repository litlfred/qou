import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Tactic.Linarith

/-!
# QOU.BraidKnot.ClassicalRiemannHypothesis — conjectural class & conditional consumers (§3b, `cj504`)

**§3b class axiomatisation** for content block
[`conj:classical-riemann-hypothesis`](../../../quantum-observable-universe/stochastic-mechanics/classical-riemann-hypothesis.md): *The Riemann hypothesis*.

This is a **conjecture**: the class `ClassicalRiemannHypothesis` carries the
conjecture's actual content — every non-trivial zero of `riemannZeta` lies on
the critical line `Re s = 1/2`. **No global instance is provided** (`AGENTS.md` §3b-tax);
downstream theorems take `[ClassicalRiemannHypothesis]` as an explicit `[…]`
hypothesis to derive rigorous-conditional consequences (§3b-cond):

1. `two_mul_re_eq_one`: `2 * s.re = 1` for every non-trivial zero `s`;
2. `re_pos_of_nontrivial_zero` & `re_lt_one_of_nontrivial_zero`: strict critical-strip
   containment `0 < s.re < 1`;
3. `one_sub_re_eq_re_of_nontrivial_zero`: functional-equation reflection fixed-locus
   identity `(1 - s).re = s.re`;
4. `nontrivial_zero_ne_int`: under `[ClassicalRiemannHypothesis]`, no integer `(m : ℤ)`
   can be a non-trivial zero of `riemannZeta` (since `2 * (m : ℝ) ≠ 1`).

Ref: [leitner2026] quantum-observable-universe/stochastic-mechanics/classical-riemann-hypothesis.md
-/

set_option autoImplicit false

namespace QOU.BraidKnot

/-- Predicate asserting that `s : ℂ` is not one of the negative even integer trivial zeros
`-2(n + 1)` (`n : ℕ`). -/
def IsNonTrivialZetaArg (s : ℂ) : Prop :=
  ∀ n : ℕ, s ≠ -2 * ((n : ℂ) + 1)

/-- **Conjecture (Riemann, 1859).** Every non-trivial zero `s` of the Riemann
zeta function lies on the critical line `Re s = 1/2`. "Non-trivial" excludes the
trivial zeros at the negative even integers `s = -2(n+1)`, `n : ℕ`.

    Conjectural class — see
    [`conj:classical-riemann-hypothesis`](../../../quantum-observable-universe/stochastic-mechanics/classical-riemann-hypothesis.md). -/
class ClassicalRiemannHypothesis : Prop where
  /-- All non-trivial zeros of `ζ` satisfy `Re s = 1/2`. -/
  rh : ∀ s : ℂ, riemannZeta s = 0 → (∀ n : ℕ, s ≠ -2 * ((n : ℂ) + 1)) → s.re = 1 / 2

-- **No instance is provided — that is the honest open state** (AGENTS.md §3b-tax).

namespace ClassicalRiemannHypothesis

/-- Cleared critical-line equation `2 * Re(s) = 1` for any non-trivial zero of `riemannZeta`,
conditional on `[ClassicalRiemannHypothesis]`. -/
theorem two_mul_re_eq_one [h : ClassicalRiemannHypothesis] {s : ℂ}
    (hz : riemannZeta s = 0) (hnt : ∀ n : ℕ, s ≠ -2 * ((n : ℂ) + 1)) :
    2 * s.re = 1 := by
  have hre := h.rh s hz hnt
  linarith

/-- Positivity `0 < Re(s)` for any non-trivial zero of `riemannZeta`, conditional on
`[ClassicalRiemannHypothesis]`. -/
theorem re_pos_of_nontrivial_zero [h : ClassicalRiemannHypothesis] {s : ℂ}
    (hz : riemannZeta s = 0) (hnt : ∀ n : ℕ, s ≠ -2 * ((n : ℂ) + 1)) :
    0 < s.re := by
  have hre := h.rh s hz hnt
  linarith

/-- Upper critical-strip bound `Re(s) < 1` for any non-trivial zero of `riemannZeta`,
conditional on `[ClassicalRiemannHypothesis]`. -/
theorem re_lt_one_of_nontrivial_zero [h : ClassicalRiemannHypothesis] {s : ℂ}
    (hz : riemannZeta s = 0) (hnt : ∀ n : ℕ, s ≠ -2 * ((n : ℂ) + 1)) :
    s.re < 1 := by
  have hre := h.rh s hz hnt
  linarith

/-- Reflection symmetry `Re(1 - s) = Re(s)` on non-trivial zeros of `riemannZeta`,
conditional on `[ClassicalRiemannHypothesis]`. -/
theorem one_sub_re_eq_re_of_nontrivial_zero [h : ClassicalRiemannHypothesis] {s : ℂ}
    (hz : riemannZeta s = 0) (hnt : ∀ n : ℕ, s ≠ -2 * ((n : ℂ) + 1)) :
    (1 - s).re = s.re := by
  have hre := h.rh s hz hnt
  simp only [Complex.sub_re, Complex.one_re]
  linarith

/-- Under `[ClassicalRiemannHypothesis]`, no integer `(m : ℤ)` can be a non-trivial zero of
`riemannZeta` (since `Re(m) = m` cannot satisfy `2 m = 1` in `ℤ`). -/
theorem nontrivial_zero_ne_intCast [ClassicalRiemannHypothesis] (m : ℤ)
    (hnt : ∀ n : ℕ, (m : ℂ) ≠ -2 * ((n : ℂ) + 1)) :
    riemannZeta (m : ℂ) ≠ 0 := by
  intro hz
  have h2 := two_mul_re_eq_one hz hnt
  rw [Complex.intCast_re] at h2
  have hint : (2 * m : ℤ) = 1 := by exact_mod_cast h2
  omega

end ClassicalRiemannHypothesis

end QOU.BraidKnot
