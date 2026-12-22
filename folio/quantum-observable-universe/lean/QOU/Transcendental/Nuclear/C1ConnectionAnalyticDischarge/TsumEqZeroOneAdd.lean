import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.AnalyticOnNhdInfSideSeries

/-!
# `C1ConnectionAnalyticDischarge`, step 10 of 33: `tsum_eq_zero_one_add`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tsum_eq_zero_one_add
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Two-term head split `∑' k, f k = f 0 + f 1 + ∑' k, f (k + 2)` for a summable sequence. -/
lemma tsum_eq_zero_one_add {f : ℕ → ℂ} (hf : Summable f) :
    (∑' k : ℕ, f k) = f 0 + f 1 + ∑' k : ℕ, f (k + 2) := by
  have hf1 : Summable (fun k : ℕ => f (k + 1)) :=
    (summable_nat_add_iff 1).mpr hf
  rw [hf.tsum_eq_zero_add, hf1.tsum_eq_zero_add, add_assoc]

end QOU.QBeta.C1Analytic
