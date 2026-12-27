import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.NearPairDiff
import MathlibExt.CurvePieces.Times

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `NearPair.low_same`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 NearPair.low_same
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct
variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- The lower bound for the distance at times with the same sign. -/
theorem NearPair.low_same (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {σ τ : ℝ} (hσ : σ ∈ S) (hτS : τ ∈ S) (hτ : τ ∈ T)
    (hst : τ ^ 2 ≤ σ * τ) :
    ‖u 0 - v 0‖ + (|σ - τ| + |τ| * ‖u' 0 - v' 0‖) ≤ 10 * slope c K * ‖u σ - v τ‖ := by
  obtain ⟨m1, m2, m3, m4, m5, m6⟩ := slope_spec hc hc1 hK
  obtain ⟨Q, hQ⟩ := h.straight
  have hK0 : 0 ≤ K := by linarith
  have tδ := h.smallT τ hτ
  have t1 : |τ| ≤ 1 := tδ.trans (m5.trans (by norm_num))
  have X := same_side hQ hc hc1 hK (zero_le_one.trans m1) m2 h.pos.le t1 hst
  refine closest_lower m1 X rfl (h.closest σ hσ τ hτ) (by positivity) ?_ m3
  have g2 := (h.diff hc hc1 hK hτS hτ).2
  have f2 := (taylor_le h.convS h.du h.du' h.bu' hσ hτS).2 τ right_mem_uIcc
  have g3 := (taylor_le h.convS h.du h.du' h.bu' hτS h.zeroS).1
  rw [sub_zero] at g3
  have hsτ : |σ - τ| ≤ |σ| := by
    simpa using abs_sub_right_of_mem_uIcc (mem_uIcc_of_sq hst)
  have e : u σ - v τ - (u 0 - v 0 + (σ • u' 0 - τ • v' 0)) =
      (u τ - v τ - (u 0 - v 0) - τ • (u' 0 - v' 0)) + (u σ - u τ - (σ - τ) • u' τ) +
        (σ - τ) • (u' τ - u' 0) := by module
  have g4 : ‖(σ - τ) • (u' τ - u' 0)‖ ≤ |σ - τ| * (K * |τ|) := by
    rw [norm_smul, Real.norm_eq_abs]; gcongr
  have er := err_same (norm_nonneg (u 0 - v 0)) (norm_nonneg (u' 0 - v' 0)) hK0
    (abs_nonneg τ) (abs_nonneg (σ - τ)) tδ t1 (hsτ.trans (h.smallS σ hσ))
  rw [sq_abs, sq_abs] at er
  rw [e]
  exact (norm_add₃_le.trans (add_le_add (add_le_add g2 f2) g4)).trans er

end MathlibExt.KhesinClosed
