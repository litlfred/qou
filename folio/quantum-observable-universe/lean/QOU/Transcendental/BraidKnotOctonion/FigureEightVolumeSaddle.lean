/-
  Figure-eight volume conjecture — saddle-point analysis, brick 1 (the sin²
  / Lobachevsky entry point).

  The `sorry` in `FigureEightVolumeLiterature` is the concrete saddle-point
  asymptotic `(2π/N)·log⟨4₁⟩_N → Vol(4₁)` of the explicit Kashaev sum. This
  file begins the honest formalization of that analysis (NOT the general Borel
  uniqueness engine, which is a different ingredient — see the status note in
  `FigureEightVolumeLiterature`). The first step of every published proof
  (Andersen–Hansen; Ohtsuki) is to rewrite the Kashaev product in the
  `2 − 2cos = 4sin²` form, turning each `log`-term into a Riemann sum for the
  Lobachevsky integral `∫ log(2 sin πx) dx` whose extremum is `Vol(4₁)`.

  Proved here, sorry-free:
    * `two_sub_two_cos_two_mul` — the factor identity `2 − 2cos(2x) = 4 sin²x`;
    * `kashaevProd_eq_sin` — hence `⟨4₁⟩`'s k-th product is `4ᵏ (∏ⱼ sin(πj/N))²`.

  HONEST SCOPE. This is the algebraic entry point only. The load-bearing
  remainder is genuinely research-grade and NOT closed here: (i) the Riemann
  sum `(1/N)∑ⱼ log(2 sin(πj/N)) → −Λ(·)/π` (Lobachevsky; Mathlib has
  `∫ log sin` in `LogTrigonometric`, not the Lobachevsky function); (ii) the
  saddle/extremum over `k` at `θ = 5π/3` (`k* = ⌊5N/6⌋`) giving `Vol(4₁) = 2Cl₂(π/3)`; (iii) the
  two-sided finite-sum sandwich `log(max_k P_k) ≤ log ⟨4₁⟩_N ≤ log N + log(max_k P_k)`
  (`log_sup_le_log_kashaev` and `log_kashaev_le_log_add`). Each is a separate brick; the full theorem is the
  Andersen–Hansen/Ohtsuki analysis. Scoped in bean bca6 / el8w-saddle.

  Archimedean (ℝ).

  -- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555
  -- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-/

import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Topology.Order.LocalExtr
import Mathlib.Topology.Order.Compact

namespace QOU.Knot.FigureEightVolume

/-! The later statements are one per module under `FigureEightVolumeSaddle/`, in a chain whose end is
`QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths`. Names and namespaces are unchanged. -/

open Real Finset

/-- The factor identity `2 − 2cos(2x) = 4 sin²x` (from `cos 2x = 1 − 2sin²x`). -/
theorem two_sub_two_cos_two_mul (x : ℝ) :
    2 - 2 * Real.cos (2 * x) = 4 * Real.sin x ^ 2 := by
  have h1 := Real.cos_two_mul x
  have h2 := Real.sin_sq_add_cos_sq x
  nlinarith [h1, h2]

end QOU.Knot.FigureEightVolume
