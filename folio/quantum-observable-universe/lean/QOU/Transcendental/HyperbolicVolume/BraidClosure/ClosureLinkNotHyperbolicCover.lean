import QOU.Transcendental.HyperbolicVolume.BraidClosure.SplitClosureLink

/-!
# Closures of braid words that are not hyperbolic: `closureLink_not_hyperbolicCover`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.BraidClosure`.

Archimedean step: T3 `closureLink_not_hyperbolicCover`
-/

set_option autoImplicit false

open Set Metric
open QOU.FluidDynamics QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
open _root_.MathlibExt _root_.MathlibExt.SphereChart

namespace QOU.HyperbolicVolume

/-- **A braid word that misses a generator has a closure without a complete hyperbolic structure**, of any volume. -/
theorem closureLink_not_hyperbolicCover {n : ℕ} (w : BraidWord n) {j : Fin (n - 1)} (h : ∀ c ∈ w, c.gen ≠ j)
    (q : H3 → ((linkInSphere (closureLink w))ᶜ : Set HyperbolicVolume.S3)) : ¬ IsHyperbolicCover q :=
  not_hyperbolic_of_split (split_closureLink w h) q

end QOU.HyperbolicVolume
