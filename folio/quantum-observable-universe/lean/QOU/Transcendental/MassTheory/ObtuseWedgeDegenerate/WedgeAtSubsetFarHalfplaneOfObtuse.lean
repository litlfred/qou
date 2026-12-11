import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.WedgeAtInnerNegOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 3 of 18: `wedgeAt_subset_far_halfplane_of_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 wedgeAt_subset_far_halfplane_of_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The obtuse wedge is disjoint from the closed near half-plane** — the
containment form of the lemma above.  In particular it contains no point of the
ray from the circumcentre in the direction `θ` its name refers to. -/
theorem wedgeAt_subset_far_halfplane_of_obtuse {R θ ψ : ℝ}
    (h1 : π / 2 < ψ) (h2 : ψ < π) :
    wedgeAt R θ ψ ⊆ {w : ℝ × ℝ | w.1 * Real.cos θ + w.2 * Real.sin θ < 0} :=
  fun _ hw => wedgeAt_inner_neg_of_obtuse h1 h2 hw

end QOU.Archimedean.HyperbolicVolume
