import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47IteratedDerivPolysumOne

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 4 of 38: `Taylor47.hDf_poly`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hDf_poly
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- ===== APPLICATION to the surrogate =====
noncomputable def Taylor47.Nf (q : ℝ) : ℝ :=
  2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10 + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2
noncomputable def Taylor47.Df (q : ℝ) : ℝ := 4 * q^8 * (q^2 + q + 1)
noncomputable def Taylor47.f0 : ℝ → ℝ := delta_tau_M_surrogate

def Taylor47.cN : ℕ → ℝ := fun m =>
  match m with
  | 0 => -2 | 1 => 2 | 2 => 5 | 3 => -4 | 4 => -8 | 5 => 9
  | 6 => 8 | 7 => -9 | 8 => -11 | 9 => 11 | 10 => 9 | 11 => -8
  | 12 => -9 | 13 => 8 | 14 => 4 | 15 => -5 | 16 => -2 | 17 => 2 | _ => 0
def Taylor47.cD : ℕ → ℝ := fun m => if m = 8 then 4 else if m = 9 then 4 else if m = 10 then 4 else 0
lemma Taylor47.hDf_poly : Taylor47.Df = fun x : ℝ => ∑ m ∈ range 11, Taylor47.cD m * x ^ m := by
  funext x; simp only [Taylor47.Df, Taylor47.cD, Finset.sum_range_succ, Finset.sum_range_zero]; norm_num; ring
end QBetaTaylorOrders47
end QOU.BraidKnot
