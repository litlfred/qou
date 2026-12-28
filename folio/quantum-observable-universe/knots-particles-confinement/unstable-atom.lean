import QOU.Confinement.WordStability

/-!
# QOU.BraidKnot.UnstableAtom — an atom word that is not stable

The negation of stability, and the permutation braid that witnesses it.

LaTeX label: `def:unstable-atom`
-/

namespace QOU.BraidKnot

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.OcneanuTraceAnyRing

variable {K : Type*} [CommRing K] [LinearOrder K] {n : ℕ}

/-- **Unstable atom.** The word `w` is not stable. -/
def UnstableAtom (q qi z : K) (w : List (Letter K n)) : Prop := ¬ StableWord q qi z w

/-- A word is unstable exactly when some permutation braid pairs negatively with it. -/
theorem unstableAtom_iff (q qi z : K) (w : List (Letter K n)) :
    UnstableAtom q qi z w ↔ ∃ v, tr q qi z n (stdElt n v * wordElt q qi w) < 0 := by
  simp [UnstableAtom, StableWord, StableElt]

end QOU.BraidKnot
