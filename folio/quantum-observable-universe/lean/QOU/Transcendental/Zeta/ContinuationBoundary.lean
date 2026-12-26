import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# Where analysis enters the continuation of `ζ`

Archimedean step: T1 summable_eulerMajorant (the marker formerly named `QOU.Transcendental.Zeta.ContinuationBoundary.ContinuationInputs.sondow`, now in the chain)

`QOU.Transcendental.Zeta.HasseConvergence` continues `(1 − 2^{1−s}) ζ(s)` to every `s ≠ 1`
through the Hasse–Sondow series `Σ_n 2^{−n−1} Δ_n(s)`. This file separates that proof into
its analytic inputs and its algebra.

`ContinuationInputs` packages every analytic fact the argument uses, one field each:

* **(H1) one elementary estimate** (`sondow`): Sondow's bound
  `‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ ∏_{l<k} ‖s + l‖ · x^{−(Re s + k)}` for `x > 0`, `Re s + k ≥ 0`
  (Sondow, Proc. AMS 120 (1994) §3). Filled by the fundamental theorem of calculus
  (`QOU.Transcendental.Zeta.SondowBound`). No Γ-function and no Mellin transform.
* **(H1′) Euler's transform** (`euler`): `Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i` for absolutely
  summable `a`. Filled by rearranging an absolutely convergent double series
  (`QOU.Transcendental.Core.EulerTransform`).
* **(H2) holomorphic limits** (`holo_tsum`): a series of holomorphic functions with a
  summable majorant on an open set is holomorphic there. Filled by Weierstrass' theorem
  (`Complex.differentiableOn_tsum_of_summable_norm`).
* **(H3) the identity principle** (`identity`): two holomorphic functions on a connected open
  set that agree near one point agree everywhere on it. Filled by
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (with Cauchy: holomorphic ⇒ analytic).
* **(H4) the Dirichlet region** (`dirichlet`): for `Re s > 1` the series sums to
  `(1 − 2^{1−s}) ζ(s)`. Filled by Euler's transform of the alternating Dirichlet series
  (`hasSum_hasse_zeta`). This is where the series is identified with `ζ` at all.
* **(H5) Mathlib's own continuation of `ζ`** (`zeta_holo`): `ζ` is holomorphic off `1`. Used
  *only* to compare with Mathlib's `riemannZeta`. Without it, (H1)–(H4) already define the
  continuation: the Hasse sum is entire and agrees with `(1 − 2^{1−s}) ζ(s)` on `Re s > 1`.

Everything else is algebra: differences compose, `Δ_{j+k} = Δ_j ∘ Δ_k`
(`QOU.Core.NewtonDifference.fwdDiff_add`), so the tail of the Hasse series from `k` on is the
Euler transform of `b_i(s) = Δ_k (l ↦ (i+1+l)^{−s})`, which (H1) makes absolutely summable once
`Re s + k > 1`; the triangle inequality gives the majorant (`norm_term_le`). The values at
`s = −m` are finite sums, with no analysis at all (`hasSum_hasse_neg_nat`).

The three conclusions below each name the fields they use:

* `ContinuationInputs.summable`: convergence for every `s` uses (H1) and (H1′).
* `ContinuationInputs.differentiable`: the sum is entire, using (H1), (H1′) and (H2).
* `ContinuationInputs.continuation`: the identity for every `s ≠ 1`, using (H1)–(H5).

`standardInputs` fills every field (H1 and H1′ from `SondowBound` and `EulerTransform`, the rest
from Mathlib), so `continuation_of_mathlib` recovers
`hasseZetaIdentity`.

**Not covered here.** The functional equation `s ↦ 1 − s` is a separate analytic input
(Poisson summation for `θ`); see `MathlibExt.ZetaTwoCusps` for its algebraic polar part.

Sorry-free, no new axioms.

The other archimedean statements of this file are one per module in the `ContinuationBoundary/` chain; import `QOU.Transcendental.Zeta.ContinuationBoundary.HasseImConvergesTo` for all of them.
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- The Hasse–Sondow series as a function of `s`. -/
noncomputable def hasse (s : ℂ) : ℂ := ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s

/-- **The analytic inputs to the continuation of `ζ`**, one field per analytic fact. -/
structure ContinuationInputs where
  /-- (H1) Sondow's bound on the inner differences: for `x > 0` and `Re s + k ≥ 0`,
  `‖Δ_k (l ↦ (x + l)^{−s})‖ ≤ ∏_{l<k} ‖s + l‖ · x^{−(Re s + k)}`. -/
  sondow : ∀ (k : ℕ) {s : ℂ} {x : ℝ}, 0 < x → 0 ≤ s.re + k →
    ‖QOU.Core.NewtonDifference.fwdDiff k (fun l : ℕ => (((x + l : ℝ)) : ℂ) ^ (-s))‖
      ≤ (∏ l ∈ Finset.range k, ‖s + l‖) * x ^ (-(s.re + k))
  /-- (H1′) Euler's transform of an absolutely convergent series:
  `Σ_n 2^{−n−1} Δ_n a = Σ_i (−1)^i a_i`. -/
  euler : ∀ {a : ℕ → ℂ}, Summable (fun i => ‖a i‖) →
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * QOU.Core.NewtonDifference.fwdDiff n a)
      (∑' i, (-1 : ℂ) ^ i * a i)
  /-- (H2) Weierstrass: a series of holomorphic functions with a summable majorant is
  holomorphic. -/
  holo_tsum : ∀ (F : ℕ → ℂ → ℂ) (u : ℕ → ℝ) (U : Set ℂ), IsOpen U → Summable u →
    (∀ n, DifferentiableOn ℂ (F n) U) → (∀ n, ∀ w ∈ U, ‖F n w‖ ≤ u n) →
      DifferentiableOn ℂ (fun w => ∑' n, F n w) U
  /-- (H3) The identity principle for holomorphic functions on a connected open set. -/
  identity : ∀ (f g : ℂ → ℂ) (U : Set ℂ) (z₀ : ℂ), IsOpen U → IsPreconnected U → z₀ ∈ U →
    DifferentiableOn ℂ f U → DifferentiableOn ℂ g U → f =ᶠ[nhds z₀] g → EqOn f g U
  /-- (H4) The Dirichlet region: for `Re s > 1` the series sums to `(1 − 2^{1−s}) ζ(s)`. -/
  dirichlet : ∀ {s : ℂ}, 1 < s.re →
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s) ((1 - 2 ^ (1 - s)) * riemannZeta s)
  /-- (H5) Mathlib's `ζ` is holomorphic off `1` (only for comparison with `riemannZeta`). -/
  zeta_holo : ∀ {s : ℂ}, s ≠ 1 → DifferentiableAt ℂ riemannZeta s

end QOU.Transcendental.Zeta.ContinuationBoundary

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set
namespace ContinuationInputs
variable (I : ContinuationInputs)
include I

/-- **The Euler majorant is summable** (uses (H1′)): for `M ≥ 0` summable,
`j ↦ 2^{−j−1} Σ_{i ≤ j} C(j,i) M_i` is summable. -/
theorem summable_eulerMajorant {M : ℕ → ℝ} (hM0 : ∀ i, 0 ≤ M i) (hM : Summable M) :
    Summable fun j : ℕ => (1 / 2 : ℝ) ^ (j + 1) *
      ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * M i := by
  have hMs : Summable fun i : ℕ => ‖(-1 : ℂ) ^ i * (M i : ℂ)‖ := hM.congr fun i => by
    rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg (hM0 i)]
  have hterm : ∀ j : ℕ, (1 / 2 : ℂ) ^ (j + 1) *
      QOU.Core.NewtonDifference.fwdDiff j (fun i => (-1 : ℂ) ^ i * (M i : ℂ))
      = (((1 / 2 : ℝ) ^ (j + 1) * ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * M i : ℝ) : ℂ) := by
    intro j
    rw [QOU.Core.NewtonDifference.fwdDiff]
    push_cast
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have : (-1 : ℂ) ^ i * (-1 : ℂ) ^ i = 1 := by rw [← mul_pow]; norm_num
    linear_combination ((1 / 2 : ℂ) ^ (j + 1) * (j.choose i : ℂ) * (M i : ℂ)) * this
  have hE := (I.euler hMs).summable
  simp only [hterm] at hE
  exact Complex.summable_ofReal.1 hE

end ContinuationInputs
end QOU.Transcendental.Zeta.ContinuationBoundary

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- **Every field filled.** (H1) by Sondow's bound (the fundamental theorem of calculus), (H1′)
by Euler's transform, (H2) by Weierstrass, (H3) by the identity principle, (H4) by Euler's
transform of the alternating Dirichlet series, (H5) by `differentiableAt_riemannZeta`. -/
noncomputable def standardInputs : ContinuationInputs where
  sondow := fun k _ _ hx hk => QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le k hx hk
  euler := fun ha => QOU.Transcendental.Core.EulerTransform.hasSum_euler ha
  holo_tsum := fun _ _ _ hU hu hF hle => Complex.differentiableOn_tsum_of_summable_norm hu hF hU hle
  identity := fun _ _ _ _ hU hc hz hf hg hev =>
    (hf.analyticOnNhd hU).eqOn_of_preconnected_of_eventuallyEq (hg.analyticOnNhd hU) hc hz hev
  dirichlet := hasSum_hasse_zeta
  zeta_holo := fun hs => differentiableAt_riemannZeta hs

end QOU.Transcendental.Zeta.ContinuationBoundary
