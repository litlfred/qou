import QOU.Transcendental.FluidDynamics.FiniteRankFlow.Bkm
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.InnerQNSLe

/-!
# The `q`-Beale–Kato–Majda criterion at finite rank
-/

open Set MeasureTheory Filter
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E E' : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable (β : E' →L[ℝ] E →L[ℝ] E) (D : E →L[ℝ] E') (L : E →L[ℝ] E) {ν : ℝ}

variable [FiniteDimensional ℝ E]

/-- **The `q`-Beale–Kato–Majda criterion at finite rank.** -/
theorem bkm_criterion (hν : 0 ≤ ν) (hL : ∀ x, 0 ≤ ⟪L x, x⟫) {v : ℝ → E} {T : ℝ} (hT : 0 < T)
    (hv : Solves (qNS β D L ν) v (Ico 0 T)) :
    (∃ T' > T, ∃ w : ℝ → E, Solves (qNS β D L ν) w (Icc 0 T') ∧ EqOn v w (Ico 0 T)) ↔
      IntegrableOn (fun t => ‖D (v t)‖) (Ico 0 T) := by
  refine bkm ((contDiff_qNS β D L).of_le (by norm_cast)) D (C := ‖β‖) (fun x => ?_) hT hv
  calc ⟪qNS β D L ν x, x⟫ ≤ ⟪β (D x) x, x⟫ := inner_qNS_le β D L hν hL x
    _ ≤ ‖β (D x) x‖ * ‖x‖ := real_inner_le_norm _ _
    _ ≤ (‖β‖ * ‖D x‖ * ‖x‖) * ‖x‖ := by gcongr; exact β.le_opNorm₂ _ _
    _ = _ := by ring

end QOU.FluidDynamics.FiniteRankFlow
