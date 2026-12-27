import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.AbsGaussLeDet
import MathlibExt.CurvePieces.Times

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `NearPair.diff`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 NearPair.diff
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct
variable {c K : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}

/-- The difference of the curves at equal times. -/
theorem NearPair.diff (h : NearPair c K (shortTime c K) S T u u' u'' v v' v'') (hc : 0 < c)
    (hc1 : c ≤ 1) (hK : 1 ≤ K) {τ : ℝ} (hτS : τ ∈ S) (hτ : τ ∈ T) :
    ‖u' τ - v' τ - (u' 0 - v' 0)‖ ≤ 2 * K * |τ| * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) ∧
      ‖u τ - v τ - (u 0 - v 0) - τ • (u' 0 - v' 0)‖ ≤
        2 * K * τ ^ 2 * (‖u 0 - v 0‖ + ‖u' 0 - v' 0‖) :=
  pair_growth (h.convS.inter h.convT) ⟨h.zeroS, h.zeroT⟩ hK (slope_spec hc hc1 hK).2.2.2.2.2
    (fun r hr => h.smallS r hr.1) (y := fun r => u r - v r) (y' := fun r => u' r - v' r)
    (y'' := fun r => u'' r - v'' r)
    (fun r hr => ((h.du r hr.1).mono inter_subset_left).sub ((h.dv r hr.2).mono inter_subset_right))
    (fun r hr => ((h.du' r hr.1).mono inter_subset_left).sub
      ((h.dv' r hr.2).mono inter_subset_right))
    (fun r hr => h.second r hr.1 hr.2) (r := τ) ⟨hτS, hτ⟩

end MathlibExt.KhesinClosed
