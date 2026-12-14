import QOU.Transcendental.MassTheory.ObtuseTiling.WedgeAtSubSubsetAlphaBetaOfNe

/-!
# `ObtuseTiling`, step 9 of 20: `measurableSet_obtuseWedges`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T1 measurableSet_obtuseWedges
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-! ### The obtuse decomposition -/

/-- **Milnor's obtuse figure**: the two surviving wedges, minus the one the
obtuse angle turns subtractive.

The acute `milnorWedges` is a union of three; here the `γ`-wedge is replaced by
`W_sub = wedgeAt R (t+γ+π) (π−γ)`, which sits on the far side of the `γ`-chord
and enters with a minus sign.  This is a set difference, not a signed sum: the
subtracted wedge is contained in the union up to the chord line, so the
arithmetic of Milnor's signed subdivision is realised set-theoretically. -/
def obtuseWedges (R t α β γ : ℝ) : Set (ℝ × ℝ) :=
  (wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β)
    \ wedgeAt R (t + γ + π) (π - γ)

theorem measurableSet_obtuseWedges (R t α β γ : ℝ) :
    MeasurableSet (obtuseWedges R t α β γ) :=
  ((measurableSet_wedgeAt _ _ _).union (measurableSet_wedgeAt _ _ _)).diff
    (measurableSet_wedgeAt _ _ _)

end QOU.Archimedean.HyperbolicVolume
