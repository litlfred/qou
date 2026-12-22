import QOU.Transcendental.MathlibExt.BorelLaplace
import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `BorelLaplace`, step 7 of 7: `borelSum_eq_tsum`

Split from `QOU.Transcendental.MathlibExt.BorelLaplace` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borelSum_eq_tsum
-/

namespace Borel
open scoped Nat
open MeasureTheory Set
open scoped ENNReal

/-- **Borel-summation regularity / consistency.** When the series converges
    absolutely at `z` (`∑ₙ |aₙ||z|ⁿ < ∞`), the Borel sum equals the ordinary
    sum: `∫₀^∞ e^{−t} φ(z t) dt = ∑' n, aₙ zⁿ`. Proved by `integral_tsum` — the
    absolute-convergence hypothesis is exactly the finiteness of the dominating
    `∑ₙ ∫ ‖·‖` — with each term recovered by `laplace_borel_term`. Sorry-free;
    the divergent (Gevrey-1) case, where this fails, is the open Watson gap. -/
theorem borelSum_eq_tsum (a : ℕ → ℝ) (z : ℝ)
    (hconv : Summable (fun n => |a n| * |z| ^ n)) :
    borelSum a z = ∑' n, a n * z ^ n := by
  have hmeas : ∀ n, AEStronglyMeasurable
      (fun t => Real.exp (-t) * (borelCoeff a n * (z * t) ^ n))
      (volume.restrict (Ioi (0 : ℝ))) :=
    fun n => (integrableOn_borelIntegrand a z n).aestronglyMeasurable
  have hfin : (∑' n, ∫⁻ t in Ioi (0 : ℝ),
      ‖Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)‖ₑ) ≠ ∞ := by
    rw [tsum_congr (lintegral_enorm_borelIntegrand a z),
      ← ENNReal.ofReal_tsum_of_nonneg (fun n => by positivity) hconv]
    exact ENNReal.ofReal_ne_top
  unfold borelSum
  have hpush : (fun t => Real.exp (-t) * ∑' n, borelCoeff a n * (z * t) ^ n)
      = (fun t => ∑' n, Real.exp (-t) * (borelCoeff a n * (z * t) ^ n)) := by
    funext t; exact tsum_mul_left.symm
  rw [hpush, integral_tsum hmeas hfin]
  exact tsum_congr (laplace_borel_term a z)

end Borel
