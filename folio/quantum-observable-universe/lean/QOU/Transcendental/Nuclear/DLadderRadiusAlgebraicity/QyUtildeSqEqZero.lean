import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.UtildeSq
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 9 of 11: `Qy_utilde_sq_eq_zero`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Qy_utilde_sq_eq_zero
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- **The headline algebraicity statement.** If `t > 1` is a root of `P_t`, then
`ũ(t)²` is a root of the degree-12 polynomial `Q`. Applied to `t = t*` this is the
audit's "`ρ²` is algebraic of degree 12". -/
theorem Qy_utilde_sq_eq_zero {t : ℝ} (ht : 1 < t) (h : Pt t = 0) : Qy (utilde t ^ 2) = 0 := by
  rw [utilde_sq ht.le, div_eq_mul_inv, ← Ring.inverse_eq_inv']
  exact Qy_div_eq_zero_of_Pt t (isUnit_iff_ne_zero.mpr (by positivity)) h

end QOU.QBeta.DLadderRadiusAlgebraicity
