import QOU.Transcendental.Core.HeckeTowerHeat.Convergence

/-!
# The heat series converges absolutely in every Banach space

Bean `qou-zljf`. The blocks may grow like `D^(n²)`. This says in which topology the sum over the Hecke tower
converges for `t > 0`: in the norm, absolutely.

Archimedean step: T2 heat_series_summable
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Real

/-- **The heat series converges absolutely in every Banach space,** for blocks of norm at most `D^(n²)`. -/
theorem heat_series_summable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {D q r t : ℝ} (hD : 1 ≤ D) (hq : 1 < q) (hr : 0 ≤ r) (ht : 0 < t) (v : YoungDiagram → E)
    (hv : ∀ μ, ‖v μ‖ ≤ D ^ μ.card ^ 2) :
    Summable fun μ => exp (-(rate (br q r) μ * t)) • v μ := by
  refine Summable.of_norm_bounded (heat_sum_summable hD hq hr ht (fun μ => ‖v μ‖)
    (fun _ => norm_nonneg _) hv) fun μ => ?_
  rw [norm_smul, norm_of_nonneg (exp_pos _).le, mul_comm]

#print axioms heat_series_summable
end QOU.Core.HeckeTowerRates
