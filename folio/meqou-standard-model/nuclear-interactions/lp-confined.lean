import QOU.Confinement.WordStability

/-!
# QOU.ParticleInteractions.LPConfined — LP-confined elements

An LP-stable element is **LP-confined** when no proper sub-braid of its braid word is itself
LP-stable: stability requires the complete braid, not any of its sub-words.

LaTeX label: `def:lp-confined`
-/

namespace QOU.ParticleInteractions

open QOU.SchurWeyl QOU.BraidKnot

variable {K : Type*} [CommRing K] [LE K] {q qi : K} {n : ℕ}

/-- `x` is **LP-confined** relative to the elements `subBraids` of its proper sub-braids iff `x`
is LP-stable (`QOU.BraidKnot.StableElt`) and none of them is. -/
def LPConfined (z : K) (x : Hecke K q qi n) (subBraids : List (Hecke K q qi n)) : Prop :=
  StableElt z x ∧ ∀ s ∈ subBraids, ¬ StableElt z s

/-- An LP-confined element is in particular LP-stable. -/
theorem LPConfined.lpStable {z : K} {x : Hecke K q qi n} {subBraids : List (Hecke K q qi n)}
    (h : LPConfined z x subBraids) : StableElt z x :=
  h.1

end QOU.ParticleInteractions
