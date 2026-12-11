import QOU.Transcendental.MassTheory.FormCMellinOrder.TwoLoopScaling

/-!
# Form C: which dimension count fixes the Mellin order `k` of the two-loop kernel

Bean `qou-l4t2`. Audit `docs/audits/2026-12-04-formc-mellin-order.md`. Follows
`FormCTwoLoopStructure` (§4: `Δ_{B₃}` is the Mellin-order-2 proper-time transform of the
one-oscillator KMS free-energy shift) and asks why the order is `k = 2` (hypothesis
`H-mellin`). This file does not prove Form C, adds no instance and no axiom, and wires
nothing. No measured value enters.

## The rule (§1, §2)

* `mellin_moment`, `mellin_term`: weight `s^{k−1} ds / Γ(k)` on the `n`-th Bose term of
  `log Z_KMS` gives `(1 − e^{−nx}) / n^{k+1}`. So the Mellin order is read off the power of
  the Bose index `n`, and `mellinOrder_unique`: the power `n^{−3}` fixes `k = 2`.
* **Dimension count in the plane (`d = 2`).** `plane_radial`: `∫_{ℝ²} g(|p|) = 2π ∫₀^∞ r g(r) dr`
  (the density of states of the plane is linear in `|p|`). Hence
  `plane_quadratic`: `∫_{ℝ²} e^{−n|p|²} = π/n` (energy quadratic in momentum, the heat-kernel
  Laplacian of Clause A: `n^{−d/2}`, Mellin shift `1`), and
  `plane_linear`: `∫_{ℝ²} e^{−n|p|} = 2π/n²` (energy linear in momentum: `n^{−d}`, shift `2`).
  The shift is `d / (order of the energy in the momentum)`.

## The three candidates

* **Corpus default (one thermal plane, Clause-A Laplacian).** `bosePlane_quadratic_term`,
  `plane_quadratic_sum`: the shift of `log Z_KMS` integrated over one per-loop plane with
  quadratic energy is `π · Σ (1 − u^n)/n²`: Mellin order `k = 1` (`Li₂`), not `2`.
* **(b) linear energy in the plane.** `bosePlane_linear_term`, `deltaB3_eq_plane_linear`:
  with energy `|p|` (first order) the same integral is `2π · Δ_{B₃}`: `k = d = 2`.
* **(a) thermal heat kernel on `S¹ × ℝ^{D−1}`.** `thermalWinding`: the winding-`n` term
  `∫₀^∞ (4πs)^{−D/2} e^{−a/(4s)} ds/s = Γ(D/2)/(πa)^{D/2}`, and `thermalWinding_power`: with
  `a = (nβ)²` it is `∝ n^{−D}`. Polylog order `D`, i.e. `k = D − 1`. `D = 3` gives `k = 2`;
  `D = 2` (the Reeb circle already inside the plane) gives `k = 1`.
* **(c) all loop planes under one thermal weight.** `oneLoop_scaling`, `twoLoop_scaling`:
  with the Bose index scaling the whole Schwinger form, `L` loops in `d = 2` give
  `n^{−dL/2} = n^{−L}`; at `L = 2`, `k = 2`, and at `L = 1`, `k = 1`.

Which extra assumption each candidate needs is in the audit.

The earlier steps of this file are a chain of modules under `FormCMellinOrder/`, one archimedean
step each (issue #12834).

Archimedean step: T2 plane_quadratic_sum
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- The order-2 analogue of `Δ_{B₃}`: `Δ_{B₂}(q) = Σ_{n≥1} (1 − q^{−2n}) / n² = ζ(2) − Li₂(q⁻²)`. -/
noncomputable def deltaB2 (q : ℝ) : ℝ :=
  ∑' n : ℕ, (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 2

/-- **Corpus default, summed.** For `q > 0`, `x = 2 log q`, the Bose terms of the KMS shift,
each integrated over one per-loop plane with the quadratic (heat-kernel) energy, sum to
`π · Δ_{B₂}(q)` (order `k = 1`). -/
theorem plane_quadratic_sum {q : ℝ} (hq : 0 < q) :
    ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) * ∫ p : ℝ × ℝ,
        (exp (-(((n + 1 : ℕ) : ℝ) * planeNorm p ^ 2)) -
          exp (-(((n + 1 : ℕ) : ℝ) * (planeNorm p ^ 2 + 2 * Real.log q)))) =
      π * deltaB2 q := by
  unfold deltaB2
  rw [← tsum_mul_left]
  congr 1
  funext n
  rw [bosePlane_quadratic_term (by positivity), exp_two_log hq]
  ring

end FormCMellinOrder
end QOU.Archimedean
