import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# `summable_eulerMajorant`

One link of `QOU.Transcendental.Zeta.ContinuationBoundary`:
Where analysis enters the continuation of `ζ`.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 summable_eulerMajorant
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- The Hasse–Sondow series as a function of `s`. -/
noncomputable def hasse (s : ℂ) : ℂ := ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s

end QOU.Transcendental.Zeta.ContinuationBoundary

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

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
