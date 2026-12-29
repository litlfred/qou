import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator
import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `NearPair.swap`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 NearPair.swap
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct

/-- Two curves in `ℝ³` that are closest at the times `0`. -/
structure NearPair (c K δ : ℝ) (S T : Set ℝ) (u u' u'' v v' v'' : ℝ → E3) : Prop where
  convS : Convex ℝ S
  convT : Convex ℝ T
  zeroS : (0 : ℝ) ∈ S
  zeroT : (0 : ℝ) ∈ T
  smallS : ∀ s ∈ S, |s| ≤ δ
  smallT : ∀ t ∈ T, |t| ≤ δ
  du : ∀ s ∈ S, HasDerivWithinAt u (u' s) S s
  dv : ∀ t ∈ T, HasDerivWithinAt v (v' t) T t
  du' : ∀ s ∈ S, HasDerivWithinAt u' (u'' s) S s
  dv' : ∀ t ∈ T, HasDerivWithinAt v' (v'' t) T t
  bu : ∀ s ∈ S, ‖u' s‖ ≤ K
  bv : ∀ t ∈ T, ‖v' t‖ ≤ K
  bu' : ∀ s ∈ S, ‖u'' s‖ ≤ K
  bv' : ∀ t ∈ T, ‖v'' t‖ ≤ K
  second : ∀ r ∈ S, r ∈ T → ‖u'' r - v'' r‖ ≤ K * (‖u r - v r‖ + ‖u' r - v' r‖)
  pos : 0 < ‖u 0 - v 0‖
  closest : ∀ s ∈ S, ∀ t ∈ T, ‖u 0 - v 0‖ ≤ ‖u s - v t‖
  straight : ∃ Q : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ, Straight Q c K ‖u 0 - v 0‖ (u' 0) (v' 0)

lemma NearPair.swap {c K δ : ℝ} {S T : Set ℝ} {u u' u'' v v' v'' : ℝ → E3}
    (h : NearPair c K δ S T u u' u'' v v' v'') : NearPair c K δ T S v v' v'' u u' u'' where
  convS := h.convT
  convT := h.convS
  zeroS := h.zeroT
  zeroT := h.zeroS
  smallS := h.smallT
  smallT := h.smallS
  du := h.dv
  dv := h.du
  du' := h.dv'
  dv' := h.du'
  bu := h.bv
  bv := h.bu
  bu' := h.bv'
  bv' := h.bu'
  second := fun r hr hr' => by
    rw [norm_sub_rev, norm_sub_rev (v r), norm_sub_rev (v' r)]; exact h.second r hr' hr
  pos := by rw [norm_sub_rev]; exact h.pos
  closest := fun t ht s hs => by
    rw [norm_sub_rev, norm_sub_rev (v t)]; exact h.closest s hs t ht
  straight := by
    obtain ⟨Q, hQ⟩ := h.straight
    exact ⟨Q, by rw [norm_sub_rev]; exact hQ.swap⟩

end MathlibExt.KhesinClosed
