import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers: `exists_isLink`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation`.

Archimedean step: T2 `exists_isLink`

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The linking number exists.** -/
theorem exists_isLink {γ η : ℝ → S3} (h : S3.ClosedCurve 1 γ) (h' : S3.ClosedCurve 1 η) (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ η t) :
    ∃ n : ℤ, IsLink γ η n := by
  obtain ⟨⟨p, h1, h2⟩, he⟩ := DeTurckGluck.link_eq_link h h' hd
  obtain ⟨n, hn⟩ := gauss_linking.1 _ _ (h.stereo h1) (h'.stereo h2) fun s hs t ht e => hd s hs t ht (stereo_inj (h1 s hs) (h2 t ht) e)
  exact ⟨n, fun q q1 q2 => (he q p q1 q2 h1 h2).trans hn⟩

end QOU.TripleLinking
