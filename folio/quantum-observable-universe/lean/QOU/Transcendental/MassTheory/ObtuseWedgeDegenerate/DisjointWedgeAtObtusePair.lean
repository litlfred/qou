import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.PerpCoeffSignsOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 8 of 18: `disjoint_wedgeAt_obtuse_pair`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 disjoint_wedgeAt_obtuse_pair
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **In the obtuse configuration the two surviving wedges are disjoint.**
No new argument — the acute `disjoint_wedgeAt_adjacent` applies verbatim,
because `γ` obtuse forces `α` and `β` acute. -/
theorem disjoint_wedgeAt_obtuse_pair {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    Disjoint (wedgeAt R (t + 2 * γ + α) α)
      (wedgeAt R (t + 2 * γ + 2 * α + β) β) := by
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  exact disjoint_wedgeAt_adjacent hα0 hα hβ0 hβ (by ring)

end QOU.Archimedean.HyperbolicVolume
