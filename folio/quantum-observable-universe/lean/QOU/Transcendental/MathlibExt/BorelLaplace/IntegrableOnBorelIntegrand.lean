import QOU.Transcendental.MathlibExt.BorelLaplace.LaplaceBorelTerm
import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `BorelLaplace`, step 3 of 7: `integrableOn_borelIntegrand`

Split from `QOU.Transcendental.MathlibExt.BorelLaplace` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 integrableOn_borelIntegrand
-/

namespace Borel
open scoped Nat
open MeasureTheory Set

/-- The factorial series `Σ n! zⁿ` recovers its `n`-th term `n! zⁿ` under the
    Laplace engine — the concrete example: its unit Borel coefficients times
    `(z t)ⁿ` Laplace-integrate to `n! zⁿ`. -/
example (z : ℝ) (n : ℕ) :
    ∫ t in Ioi (0 : ℝ), Real.exp (-t) * (borelCoeff (fun k => (k ! : ℝ)) n * (z * t) ^ n)
      = (n ! : ℝ) * z ^ n :=
  laplace_borel_term (fun k => (k ! : ℝ)) z n

/-!
### The ∑ ↔ ∫ interchange — Borel-summation REGULARITY on the disc of convergence

The full resummation `∫₀^∞ e^{−t} φ(z t) dt = Σ aₙ zⁿ` (φ = Borel transform)
holds by exchanging `Σ` and `∫₀^∞`. Contrary to a naive "Gevrey-1 dominating
bound" reading, that interchange does **NOT** hold for a divergent Gevrey-1
series: there `∑ₙ ∫₀^∞ |e^{−t}(aₙ/n!)(z t)ⁿ| dt = ∑ₙ |aₙ||z|ⁿ = ∞`, which is
precisely *why* Borel summation of a divergent series is nontrivial (the
Borel-plane singularity on the ray is the alien-calculus/Stokes obstruction —
Watson / Nevanlinna–Sokal territory, still the open el8w gap).

The interchange DOES hold on the **disc of convergence**: when `∑ₙ |aₙ||z|ⁿ < ∞`
the dominating series is finite, `MeasureTheory.integral_tsum` applies, and each
term Laplace-integrates back by `laplace_borel_term`. The result is the
**regularity** (consistency) property: *where the series already converges,
Borel summation reproduces its ordinary sum.* This is the singularity-free base
layer of resurgence — proved sorry-free below.
-/

open scoped ENNReal

/-- Integrability of the `n`-th Borel integrand `e^{−t}·(borelCoeff a n)(z t)ⁿ`
    on `Ioi 0`: it is the constant `borelCoeff a n · zⁿ` times Euler's
    convergent `e^{−t} tⁿ`. -/
theorem integrableOn_borelIntegrand (a : ℕ → ℝ) (z : ℝ) (n : ℕ) :
    IntegrableOn (fun t => Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)) (Ioi 0) := by
  have hg : IntegrableOn (fun t => Real.exp (-t) * t ^ n) (Ioi 0) := by
    have h := Real.GammaIntegral_convergent (s := (n : ℝ) + 1) (by positivity)
    refine h.congr_fun (fun x _ => ?_) measurableSet_Ioi
    simp only [add_sub_cancel_right, Real.rpow_natCast]
  refine IntegrableOn.congr_fun (hg.const_mul (borelCoeff a n * z ^ n))
    (fun t _ => ?_) measurableSet_Ioi
  rw [mul_pow]; ring
end Borel
