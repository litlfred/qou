import QOU.Transcendental.HyperbolicVolume.Unknot.IsUnknotNotHyperbolic

/-!
# Unlinks are not hyperbolic: `not_hyperbolic_of_split`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Unknot`.

Archimedean step: T3 `not_hyperbolic_of_split`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics _root_.MathlibExt

namespace QOU.HyperbolicVolume

/-- **The complement of a split link has no complete hyperbolic structure**, of finite or infinite volume. -/
theorem not_hyperbolic_of_split {L : Set S3} (hL : SplitSphere.Split L) (q : H3 → (Lᶜ : Set S3)) :
    ¬ IsHyperbolicCover q := fun hq =>
  hL.no_contractible_cover (n := 0) (by
    rw [(WithLp.linearEquiv 2 ℝ (ℂ × ℂ)).finrank_eq, Module.finrank_prod, Complex.finrank_real_complex]) hq.cov hq.surj

end QOU.HyperbolicVolume
