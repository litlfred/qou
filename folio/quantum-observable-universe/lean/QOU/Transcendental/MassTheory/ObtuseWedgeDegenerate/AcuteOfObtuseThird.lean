import QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate.SinTwoMulNegOfObtuse

/-!
# `ObtuseWedgeDegenerate`, step 6 of 18: `acute_of_obtuse_third`

Split from `QOU.Transcendental.MassTheory.ObtuseWedgeDegenerate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseWedgeDegenerate.lean`.

Archimedean step: T3 acute_of_obtuse_third
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **In an obtuse admissible triple the other two angles are acute.**
`γ > π/2` and `α + β + γ = π` with `β > 0` force `α < π/2`, and symmetrically.
(The corpus already records the `at_most_one_obtuse` half in
`IdealTetObtuseReduction`; this is the quantitative form the sign argument
needs.) -/
theorem acute_of_obtuse_third {α β γ : ℝ} (hα0 : 0 < α) (hβ0 : 0 < β)
    (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    α < π / 2 ∧ β < π / 2 := by
  constructor <;> linarith

end QOU.Archimedean.HyperbolicVolume
