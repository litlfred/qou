import QOU.Transcendental.MassTheory.LobBarrier.TendstoMulCot

/-!
# `LobBarrier`, step 6 of 7: `cot_lt_inv`

Split from `QOU.Transcendental.MassTheory.LobBarrier` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobBarrier.lean`.

Archimedean step: T3 cot_lt_inv
-/

open Filter Topology Real
namespace QOU.Archimedean.LobBarrier
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`cot t < 1/t` on `(0, π/2)`**, from `t < tan t`. -/
theorem cot_lt_inv {t : ℝ} (h0 : 0 < t) (h1 : t < π / 2) :
    Real.cot t < 1 / t := by
  have htan : t < Real.tan t := Real.lt_tan h0 h1
  have hpos : 0 < Real.tan t := h0.trans htan
  have hcot : Real.cot t = 1 / Real.tan t := by
    rw [Real.cot_eq_cos_div_sin, Real.tan_eq_sin_div_cos, one_div_div]
  rw [hcot]
  exact one_div_lt_one_div_of_lt h0 htan

end QOU.Archimedean.LobBarrier
