import QOU.Core.PeriodTwins
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# QOU.Transcendental.Bridges.Periods.ZetaTwinEval — anchor A1 evaluates the `ζ(2m)` twin

The divided-power twin `PeriodTwins.zetaTwinDP ϖ m` lives in any `ℚ`-algebra, with `ϖ` a
formal Tate period. The anchor **A1** is the evaluation `ϖ ↦ π`: under it the twin becomes
`2·(2m)!·riemannZeta (2m)`, so `riemannZeta (2m)` is a formal value of `ζ(2m)` at `π`
(`zetaTwin_eval`). The analytic input is Euler's evaluation,
`riemannZeta_two_mul_nat` (Fourier series of Bernoulli polynomials). With `m = 1` this
also evaluates the Rogers constant twin `6 L(1) = ϖ²` to `6 ζ(2) = π²`.

Archimedean step: T2 zetaTwin_eval

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.ZetaTwinEval

open QOU.Core.PeriodTwins Complex

/-- **Anchor A1 on `ζ(2m)`.** For `m ≥ 1`, `riemannZeta (2m)` is a formal value of `ζ(2m)` at
`π`: `2·(2m)!·riemannZeta (2m) = zetaTwinDP π m`. -/
theorem zetaTwin_eval (m : ℕ) (hm : m ≠ 0) :
    IsZetaTwin (Real.pi : ℂ) m (riemannZeta (2 * m)) := by
  rw [IsZetaTwin, riemannZeta_two_mul_nat hm, zetaTwinDP]
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  have hp : 2 * (k + 1) = (2 * k + 1) + 1 := by ring
  have hf : ((2 * k + 1 + 1).factorial : ℂ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega, hp]
  simp only [map_mul, map_pow, map_neg, map_one, map_ofNat, eq_ratCast]
  rw [pow_succ (2 : ℂ) (2 * k + 1)]
  field_simp

end QOU.Transcendental.Bridges.Periods.ZetaTwinEval
