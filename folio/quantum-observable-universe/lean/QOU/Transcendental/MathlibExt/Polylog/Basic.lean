import QOU.Core.PolylogTermAlgebra
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The polylogarithm `Li_s(z) = ∑_{n ≥ 1} zⁿ / nˢ` — analytic core

Mathlib has no polylogarithm. This file defines, for a natural weight `s`,

    polylog s z = ∑' n : ℕ, z ^ (n + 1) / (n + 1) ^ s

and proves the analytic basics on the unit disc, using Mathlib only:

* **Convergence.** The series converges for `‖z‖ < 1` (every `s`) and for
  `‖z‖ ≤ 1` when `s ≥ 2`, with the closed-form bounds
  `‖Li_s z‖ ≤ ‖z‖ / (1 - ‖z‖)` and `‖Li_s z‖ ≤ ζ(s)`.
* **Special values.** `Li_s 0 = 0`, `Li_0 z = z / (1 - z)`,
  `Li_1 z = -log (1 - z)`, `Li_s 1 = ζ(s)` for `s ≥ 2`.
* **Analyticity.** `Li_s` is given by a power series of radius `≥ 1`
  around `0`, and `z · Li_s'(z) = Li_{s-1}(z)` on the open disc.
* **Continuity** on the closed unit disc for `s ≥ 2` (Weierstrass M-test).
* **Real restriction** `realPolylog`, its derivative, monotonicity on
  `[0,1]` and value `ζ(s)` at `1`.
* **Duplication and distribution** relations are exact coefficient identities,
  `QOU.Core.PolylogCoefficientIdentities` (their tsum forms are retired to fsh-guts,
  `retired-modules/polylog-duplication-distribution`).

Outside its region of convergence the `tsum` takes Mathlib's junk value `0`;
every statement below carries the relevant disc hypothesis.

Namespace `Polylog`, as Mathlib would name it (MathlibExt namespace ruling,
2026-11-29). The located cuts of `polylog` and `realPolylog` (coev routing) are in
`QOU.Transcendental.Core.PolylogLocatedCut`.

-- Ref: [lewin1981] Lewin, *Polylogarithms and Associated Functions* (1981)

Archimedean step: T2 polylog_eq_tsum_term

The other archimedean statements of this file are one per module in the `Basic/` chain; import `QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta` for all of them.
-/

namespace Polylog
open Complex

/-! ### Definitions -/


/-- The polylogarithm of natural weight `s`: `Li_s(z) = ∑_{n ≥ 1} zⁿ / nˢ`,
indexed from `n = 0` with numerator `z^(n+1)`. -/
noncomputable def polylog (s : ℕ) (z : ℂ) : ℂ :=
  ∑' n : ℕ, z ^ (n + 1) / ((n + 1 : ℕ) : ℂ) ^ s

/-- The real polylogarithm `∑_{n ≥ 1} xⁿ / nˢ` for real `x`. -/
noncomputable def realPolylog (s : ℕ) (x : ℝ) : ℝ :=
  ∑' n : ℕ, x ^ (n + 1) / ((n + 1 : ℕ) : ℝ) ^ s

/-- `Li_s z` is the sum of its terms `term s z n`. -/
theorem polylog_eq_tsum_term (s : ℕ) (z : ℂ) : polylog s z = ∑' n, term s z n := rfl

/-! ### Elementary term estimates -/


/-- The norm of a complex term is the real term at `‖z‖`:
`‖z^(n+1)/(n+1)^s‖ = ‖z‖^(n+1)/(n+1)^s`. -/
theorem norm_term (s : ℕ) (z : ℂ) (n : ℕ) : ‖term s z n‖ = realTerm s ‖z‖ n := by
  rw [term, realTerm, norm_div, norm_pow, norm_pow, Complex.norm_natCast]

/-! ### Power series and analyticity -/


/-- Every coefficient of `Li_s` has norm at most `1`. -/
theorem norm_coeff_le_one (s n : ℕ) : ‖coeff s n‖ ≤ 1 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [coeff]
  · have h1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    simp only [coeff, hn.ne', if_false, norm_div, norm_one, norm_pow, Complex.norm_natCast]
    exact div_le_one_of_le₀ (one_le_pow₀ h1) (by positivity)

/-- The power series `∑ cₙ zⁿ` of `Li_s` has radius of convergence at least `1`. -/
theorem radius_coeff_ge_one (s : ℕ) :
    1 ≤ (FormalMultilinearSeries.ofScalars ℂ (coeff s)).radius := by
  have h : ∀ n : ℕ,
      ‖FormalMultilinearSeries.ofScalars ℂ (coeff s) n‖ * ((1 : NNReal) : ℝ) ^ n ≤ 1 := by
    intro n
    rw [FormalMultilinearSeries.ofScalars_norm]
    simpa using norm_coeff_le_one s n
  simpa using FormalMultilinearSeries.le_radius_of_bound _ 1 h

end Polylog
