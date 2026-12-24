import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.DeltaB3EqProperTime

/-!
# The structure of Form C's two-loop slot `c₂ = [2]_q · μ₁² · Δ_{B₃}`

Bean `qou-l4t2`. Audit `docs/audits/2026-12-04-formc-c2-structure.md`. This file asks
which parts of the shape of `c₂` follow from corpus definitions and standard proper-time
mathematics, and which do not. It does **not** prove Form C (`FormCPinned`), and it adds
no instance and no axiom. No measured value enters.

## Bookkeeping (§1)

* `formCc2_eq_carrier`: `[2]_q μ₁² Δ_{B₃}` with `μ₁ = 1/(8π)` is the carrier's two-loop
  term `habiroNorm q · (Δ_{B₃} / (π b₁))`.
* `formCc2_eq_H_mul`: `c₂ = H · μ₁ · Δ_{B₃}`: one-loop `H` times a second-loop insertion.

## (i) Two factors of the per-loop measure (§2)

* `twoLoopGaussian`: the two-loop Gaussian (Schwinger proper-time) momentum integral
  `∫∫ exp(−(a x² + 2bxy + c y²)) = π / √(ac − b²)`.
* `twoLoop_plane_factor`: normalised per momentum by `1/(2π)` and taken in the per-loop
  plane (`d = 2`, the two coordinates separate), the two-loop integral is
  `(1/(4π))² · (ac − b²)⁻¹`: **one factor of the one-loop plane coefficient `a₀ = 1/(4π)`
  per independent loop** (`oneLoop_plane_factor`: one loop gives `a₀/a`), times the
  inverse first Symanzik polynomial, a graph value. `theta_symanzik`: for the θ (sunset)
  graph `ac − b² = t₁t₂ + t₁t₃ + t₂t₃`.
* `slot_iff_factorizes`: with graph value `θ = [2]_q Δ_{B₃}` (nonzero for `q > 1`), the
  measure realises `c₂` iff it factorises, `μ₂ = μ₁²` (zero connected cumulant).

## (ii) One factor of the q-walk rate (§3)

* `pathWeight_eq_zpow`: a path of the `q`-walk (weights `q` up, `q⁻¹` down) has weight
  `q^{displacement}`. `closedPath_weight_one`, `closedPaths_sum_card`: every closed path has
  weight `1`, so a sum over closed paths is a `q`-free count. Hence the diagonal of
  `exp(t(qS + q⁻¹S⁻¹ − [2]_q))` is `e^{−[2]_q t}` times a `q`-free series: the only
  `q`-dependence of the walk's return amplitude is its total rate `[2]_q`
  (`oneStep_rate`), and it enters `log` of the diagonal exactly linearly.

## (iii) The kernel is a Mellin-order-2 proper-time transform (§4)

* `properTime_moment`: `∫₀^∞ s e^{−rs} ds = 1/r²`.
* `deltaB3_eq_properTime`: `Δ_{B₃}(q) = Σ_{n≥1} (1/n) ∫₀^∞ s (e^{−ns} − e^{−n(s+x)}) ds`,
  `x = 2 log q`. The summand `(1/n)e^{−ny}` is the `n`-th term of the one-oscillator KMS
  log-partition function `log Z(y) = −log(1 − e^{−y})` (`kmsLogPartition_hasSum`). So
  `Δ_{B₃}` is the proper-time transform with weight `s ds` (Mellin order 2) of the shift of
  the KMS free energy between the classical point and the thermal point.

Which steps remain open is recorded in the audit (hypotheses `H-fact`, `H-rate`, `H-mellin`).

The earlier steps of this file are a chain of modules under `FormCTwoLoopStructure/`, one archimedean
step each (issue #12834).

Archimedean step: T2 kmsLogPartition_hasSum
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- **The KMS log-partition function of one oscillator.** For `y > 0`,
`Σ_{n≥1} e^{−ny}/n = −log(1 − e^{−y})`. Its `n`-th term is the summand of
`deltaB3_eq_properTime`. -/
theorem kmsLogPartition_hasSum {y : ℝ} (hy : 0 < y) :
    HasSum (fun n : ℕ => exp (-y) ^ (n + 1) / ((n + 1 : ℕ) : ℝ))
      (-Real.log (1 - exp (-y))) := by
  have h0 : 0 ≤ exp (-y) := (Real.exp_pos _).le
  have h1 : exp (-y) < 1 := by
    have := Real.exp_lt_exp.2 (show -y < 0 by linarith)
    simpa using this
  have habs : |exp (-y)| < 1 := by rw [abs_of_nonneg h0]; exact h1
  have h := Real.hasSum_pow_div_log_of_abs_lt_one habs
  convert h using 1
  funext n
  push_cast
  ring

end FormCTwoLoopStructure
end QOU.Archimedean
