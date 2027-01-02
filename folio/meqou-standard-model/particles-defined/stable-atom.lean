import QOU.Confinement.WordStability

/-!
# QOU.BraidKnot.StableAtom — a stable atom word

An atom word is stable at `q` when `0 ≤ tr (T_v T_K)` for every permutation braid `T_v`. A letter
carries weights for `σᵢ` and `σᵢ⁻¹`, so trace-averaged connectors are included.

LaTeX label: `def:stable-atom`
-/

namespace QOU.BraidKnot

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.OcneanuTraceAnyRing

variable {K : Type*} [CommRing K] {n : ℕ}

/-- **Stable atom.** The element of the word `w` is stable at `q` (with `q * qi = 1`) for the
Markov parameter `z`. -/
def StableAtom [LE K] (q qi z : K) (w : List (Letter K n)) : Prop := StableWord q qi z w

/-- The definition, written out. -/
theorem stableAtom_iff [LE K] (q qi z : K) (w : List (Letter K n)) :
    StableAtom q qi z w ↔ ∀ v, 0 ≤ tr q qi z n (stdElt n v * wordElt q qi w) := Iff.rfl

end QOU.BraidKnot
