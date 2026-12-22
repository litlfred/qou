import QOU.Transcendental.MathlibExt.JensenZeroCounting
import QOU.Transcendental.MathlibExt.JensenZeroCounting.ZeroCountLe
import QOU.Transcendental.MathlibExt.HadamardFactorization
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Exponent of convergence ≤ order (Hadamard PI-4)

Bean `qou-c3if`. For an entire `f` with `f 0 ≠ 0` satisfying the growth hypothesis
`IsEntireOfOrderLE f ρ` (`‖f z‖ ≤ A·exp(C‖z‖^ρ)`, `0 ≤ ρ`), and every `σ > ρ`, the zeros
of `f`, counted with multiplicity, satisfy

    ∑_u ord_u(f) · ‖u‖^{−σ} < ∞,

i.e. the exponent of convergence of the zero sequence is at most `ρ`.

The zero sequence is encoded by Mathlib's divisor `MeromorphicOn.divisor f univ`, so the
statement is a `Summable` over `ℂ`; no enumeration of the zeros is chosen.

Proof:

* `count_le_rpow` — from `zero_count_le` (Jensen, `JensenZeroCounting`) and the
  growth bound on the circle `‖z‖ = 2r`: `n(r) ≤ K · r^ρ` for `r ≥ 1`.
* `sum_divisor_le_count` — a finite partial sum of orders over points of `‖u‖ ≤ r` is at
  most `n(r)`.
* `summable_divisor_mul_rpow_neg` — dyadic shells. Each zero with `‖u‖ > 1` is assigned
  `k` with `‖u‖ ≤ 2^k ≤ 2‖u‖`; the shell `k` contributes at most
  `n(2^k)·(2^k/2)^{−σ} ≤ K·2^σ·(2^{ρ−σ})^k`, a geometric series. The zeros with
  `‖u‖ ≤ 1` are finitely many.

SCOPE. This is one of the three inputs to the Hadamard factorization (PI-5), not PI-5.
It is stated against `IsEntireOfOrderLE`, which is finite type at order `ρ` and is
strictly stronger than "order ≤ ρ" (bean `qou-c3if`, ROAST).
`summable_divisor_mul_rpow_neg_of_forall_gt` takes the eps-form hypothesis
"`IsEntireOfOrderLE f ρ'` for every `ρ' > ρ`" instead. That classical "order ≤ ρ" implies
this eps-form hypothesis is standard but is not proved here.

§7c: archimedean (norms, `Real.rpow`, `Real.log`, `Real.exp`).

-- Ref: [leitner2026] standard complex analysis: Ahlfors, *Complex Analysis*, 3rd ed.,
   §5.3.2 (the zero-counting estimate in Hadamard's theorem); Conway, *Functions of One
   Complex Variable I*, XI.§2.

Archimedean step: T2 zeroDivisor_nonneg. The other statements are one per module in the `ExponentOfConvergence/` chain; import `QOU.Transcendental.MathlibExt.ExponentOfConvergence.SummableDivisorFloorGenus` for all of them.
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

/-- The zero divisor of `f` on all of `ℂ`. -/
noncomputable abbrev zeroDivisor (f : ℂ → ℂ) := MeromorphicOn.divisor f univ

/-- The counting function `n(r)`: the number of zeros of `f` in `‖z‖ ≤ r` with
multiplicity. -/
noncomputable def count (f : ℂ → ℂ) (r : ℝ) : ℝ :=
  ∑ᶠ u, (MeromorphicOn.divisor f (closedBall 0 r) u : ℝ)

theorem zeroDivisor_nonneg {f : ℂ → ℂ} (hf : Differentiable ℂ f) (u : ℂ) :
    (0 : ℝ) ≤ zeroDivisor f u := by
  exact_mod_cast MeromorphicOn.AnalyticOnNhd.divisor_nonneg
    (fun z _ => hf.analyticAt z : AnalyticOnNhd ℂ f univ) u

end ExponentOfConvergence
