import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.NearPairLowSame
import MathlibExt.CurvePieces.Times

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `gauss_same`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 NearPair.gauss_same
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct
variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- Times with the same sign. -/
theorem NearPair.gauss_same (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {σ τ : ℝ} (hσ : σ ∈ S) (hτ : τ ∈ T) (hst : τ ^ 2 ≤ σ * τ) :
    |gauss (u σ) (v τ) (u' σ) (v' τ)| ≤ 3 * (384 * K ^ 5) * (10 * slope c K) ^ 3 *
      major ‖u 0 - v 0‖ ‖u' 0 - v' 0‖ τ (σ - τ) := by
  obtain ⟨m1, -, -, -, m5, -⟩ := slope_spec hc hc1 hK
  have hτS : τ ∈ S := h.convS.ordConnected.uIcc_subset h.zeroS hσ (mem_uIcc_of_sq hst)
  have t1 : |τ| ≤ 1 := (h.smallT τ hτ).trans (m5.trans (by norm_num))
  obtain ⟨g1, g2⟩ := h.diff hc hc1 hK hτS hτ
  obtain ⟨f1, f2⟩ := taylor_le h.convS h.du h.du' h.bu' hσ hτS
  have low := h.low_same hc hc1 hK hσ hτS hτ hst
  have n1 : ‖u σ - v τ - (u τ - v τ) - (σ - τ) • u' σ‖ ≤ K * (σ - τ) ^ 2 := by
    rw [show u σ - v τ - (u τ - v τ) = u σ - u τ by abel]; exact f2 σ left_mem_uIcc
  have n2 : ‖u' σ - v' τ - (u' τ - v' τ)‖ ≤ K * |σ - τ| := by
    rw [show u' σ - v' τ - (u' τ - v' τ) = u' σ - u' τ by abel]; exact f1
  have num := det_same hK n1 n2 (h.bv τ hτ)
  have cg := cross_growth (C := 2 * K) (by linarith) t1 g2 g1
  have y1 : ‖u τ - v τ‖ ≤ ‖u 0 - v 0‖ + |τ| * ‖u' 0 - v' 0‖ +
      2 * K * |τ| ^ 2 * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) := by
    have e : u τ - v τ = (u 0 - v 0) + τ • (u' 0 - v' 0) +
      (u τ - v τ - (u 0 - v 0) - τ • (u' 0 - v' 0)) := by abel
    rw [sq_abs]
    refine (congrArg norm e).trans_le (norm_add₃_le.trans (add_le_add (add_le_add le_rfl
      (le_of_eq ?_)) g2))
    rw [norm_smul, Real.norm_eq_abs]
  have y2 : ‖u' τ - v' τ‖ ≤ ‖u' 0 - v' 0‖ + 2 * K * |τ| * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) := by
    have e : u' τ - v' τ = (u' 0 - v' 0) + (u' τ - v' τ - (u' 0 - v' 0)) := by abel
    exact (congrArg norm e).trans_le ((norm_add_le _ _).trans (add_le_add le_rfl g1))
  rw [← sq_abs (σ - τ)] at num
  exact (abs_gauss_le_det _ _ _ _).trans (div_le_major h.pos (norm_nonneg _) rfl rfl t1
    (by positivity) (by positivity) (num.trans (num_same (norm_nonneg _) (norm_nonneg _) hK
      (abs_nonneg τ) (abs_nonneg _) t1 rfl cg y1 y2))
    (by linarith [mul_comm |τ| ‖u' 0 - v' 0‖]))

end MathlibExt.KhesinClosed
