import QOU.Transcendental.HyperbolicVolume.BraidClosure.ClosureLinkNotHyperbolic

/-!
# Closures of braid words that are not hyperbolic: `closureLink_not_hyperbolic_of_length_le_one`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.BraidClosure`.

Archimedean step: T3 `closureLink_not_hyperbolic_of_length_le_one`
-/

set_option autoImplicit false

open Set Metric
open QOU.FluidDynamics QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt _root_.MathlibExt.SphereChart

namespace QOU.HyperbolicVolume

/-- **Braid words with at most one crossing** have closures that are not hyperbolic. -/
theorem closureLink_not_hyperbolic_of_length_le_one {k : ℕ} (w : BraidWord (k + 1)) (h : w.length ≤ 1) :
    ¬ IsHyperbolicOfFiniteVolume ((linkInSphere (closureLink w))ᶜ : Set HyperbolicVolume.S3) :=
  closureLink_not_hyperbolic w fun i => List.count_le_length.trans (by rwa [List.length_map])

end QOU.HyperbolicVolume
