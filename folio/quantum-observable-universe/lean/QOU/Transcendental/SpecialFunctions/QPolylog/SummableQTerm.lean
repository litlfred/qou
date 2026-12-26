import QOU.Transcendental.SpecialFunctions.QPolylog.Defs
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The depth-one series converge for `‖q‖ < 1` and `‖z‖ < 1`

`1 - qᵏ` tends to `1`, so its inverse is bounded for large `k`, and the terms are at most a constant
times `‖zᵏ‖`.

Archimedean step: T3 summable_qTerm
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [CompleteSpace A]

/-- `∑ₖ ‖zᵏ / (1 - qᵏ)ⁿ‖` converges for `‖q‖ < 1` and `‖z‖ < 1`. -/
theorem summable_qTerm {q z : A} (hq : ‖q‖ < 1) (hz : ‖z‖ < 1) (n : ℕ) :
    Summable fun k => ‖qTerm q n z k‖ := by
  have hp : Tendsto (fun k => q ^ k) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq
  have hinv : Tendsto (fun k => ‖Ring.inverse (1 - q ^ k) ^ n‖) atTop (𝓝 ‖(1 : A)‖) := by
    have h1 : Tendsto (fun k => 1 - q ^ k) atTop (𝓝 ((1 : Aˣ) : A)) := by
      simpa using (tendsto_const_nhds (x := (1 : A))).sub hp
    simpa using (((NormedRing.inverse_continuousAt (1 : Aˣ)).tendsto.comp h1).pow n).norm
  have hg : Summable fun k => ‖z ^ k‖ * (‖(1 : A)‖ + 1) :=
    (summable_norm_geometric_of_norm_lt_one hz).mul_right _
  refine hg.of_norm_bounded_eventually_nat ?_
  filter_upwards [hinv.eventually (gt_mem_nhds (lt_add_one _)), eventually_gt_atTop 0] with k hk h0
  rw [norm_norm, qTerm, if_neg h0.ne']
  exact (norm_mul_le _ _).trans (by gcongr)

end QOU.SpecialFunctions.QPolylog
