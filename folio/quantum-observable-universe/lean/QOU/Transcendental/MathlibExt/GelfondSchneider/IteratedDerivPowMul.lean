import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# The first nonzero derivative at a zero of an entire function

Archimedean step: T1 iteratedDeriv_pow_mul
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

/-- The `r`-th derivative of `(z - a) ^ r h` at `a`. -/
theorem iteratedDeriv_pow_mul (a : ℂ) (r : ℕ) : ∀ {h : ℂ → ℂ}, Differentiable ℂ h →
    iteratedDeriv r (fun z => (z - a) ^ r * h z) a = r.factorial * h a := by
  induction r with
  | zero => intro h _; simp
  | succ r ih =>
    intro h hh
    have h' : Differentiable ℂ (deriv h) := hh.contDiff.differentiable_deriv_two
    have e : deriv (fun z => (z - a) ^ (r + 1) * h z) = fun z => (z - a) ^ r * ((r + 1) * h z + (z - a) * deriv h z) := by
      funext z
      have h1 : HasDerivAt (fun z => (z - a) ^ (r + 1)) (((r + 1 : ℕ) : ℂ) * (z - a) ^ r * 1) z := ((hasDerivAt_id z).sub_const a).pow (r + 1)
      refine (h1.mul (hh z).hasDerivAt).deriv.trans ?_
      push_cast
      ring
    rw [iteratedDeriv_succ', e, ih (by fun_prop)]
    push_cast [Nat.factorial_succ]
    ring

end MathlibExt.GelfondSchneider
