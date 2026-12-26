import QOU.SpecialFunctions.QThetaTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.Defs
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The theta series converges

The ratio of consecutive terms tends to `0` in both directions.

Archimedean step: T3 summable_thetaTerm
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A]

/-- The theta series converges absolutely. -/
theorem summable_thetaTerm {q : Aˣ} (hq : ‖(q : A)‖ < 1) (x : Aˣ) :
    Summable fun n => ‖thetaTerm q x n‖ := by
  have hp : Tendsto (fun n : ℕ => ((q : A)) ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq
  have main : ∀ (f : ℕ → A) (c : A), (∀ n, f (n + 1) = f n * ((q : A) ^ n * c)) →
      Summable fun n => ‖f n‖ := fun f c hf => by
    have ht : Tendsto (fun n : ℕ => ‖(q : A) ^ n * c‖) atTop (𝓝 0) := by
      simpa using (hp.mul_const c).norm
    refine summable_of_ratio_norm_eventually_le (r := 1 / 2) (by norm_num) ?_
    filter_upwards [ht.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / 2 by norm_num))] with k hk
    rw [norm_norm, norm_norm, hf, mul_comm (1 / 2 : ℝ)]
    exact (norm_mul_le _ _).trans (by gcongr)
  exact Summable.of_nat_of_neg (main (fun n => thetaTerm q x n) x fun n => by
      simpa using thetaTerm_succ q x n)
    (main (fun n => thetaTerm q x (-n)) (q * x⁻¹ : Aˣ) fun n => thetaTerm_neg_succ q x n)

end QOU.SpecialFunctions.QBorelLaplace
