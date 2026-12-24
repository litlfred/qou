import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.LogCotGe

/-!
# `WhiteheadTailDecay`, step 9 of 17: `centre_profile_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T1 centre_profile_eq
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- The centre-line profile `h(u) = g(u, π − u/2)` in closed form. -/
theorem centre_profile_eq (u : ℝ) :
    whiteheadFunctional2 u (π - u / 2)
      = clausen u + 2 * clausen (π - u / 2) - 2 * clausen (π + u / 2) := by
  unfold whiteheadFunctional2
  rw [show u + (π - u / 2) = π + u / 2 by ring]

end QOU.Knot.WhiteheadInner
