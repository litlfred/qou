import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs

/-!
# The linking numbers of a loop as additive functions: `concat`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `concat`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The linking numbers are additive.** -/
theorem LoopDegs.concat {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {r : ℤ} (hr : IsLink X Y r) {c c' e : ℝ → S3} {p q p' q' : ℤ} (hc : BaseLoop X Y b c)
    (hc' : BaseLoop X Y b c') (he : BaseLoop X Y b e) (hp : LoopDegs X Y r c p q) (hp' : LoopDegs X Y r c' p' q') (hcon : IsConcat c c' e) :
    LoopDegs X Y r e (p + p') (q + q') := by
  obtain ⟨D, hD⟩ := exists_isDegree
  obtain ⟨a, W, hW⟩ := hc.exists_lift h
  obtain ⟨a', W', hW'⟩ := hc'.exists_lift h
  obtain rfl := hp.ends hD h hc hW
  obtain rfl := hp'.ends hD h hc' hW'
  obtain ⟨V, hV, -⟩ := hW.trans hD h hc.mem hW' hcon.1 hcon.2
  obtain ⟨p'', q'', hd, -⟩ := exists_hasDegs_charQ h hr he.per he.off
  have e3 := LoopDegs.ends hD h he hd hV
  have e4 := congrFun e3 0
  have e5 := congrFun e3 1
  simp at e4 e5
  have e6 : q + q' = q'' := by linarith
  rw [e5, e6]; exact hd

end QOU.TripleLinking
