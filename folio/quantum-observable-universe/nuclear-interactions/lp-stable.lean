import QOU.Confinement.WordStability

/-!
# QOU.ParticleInteractions.LPStable — LP-stable elements of `H_n(q)`

An element of the Hecke algebra is LP-stable when its Markov-trace pairing with every
permutation braid is nonnegative. The matrix form is `QOU.BraidKnot.stableElt_iff_coord`.

LaTeX label: `def:lp-stable`
-/

namespace QOU.ParticleInteractions

open QOU.SchurWeyl QOU.BraidKnot

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-- `x ∈ H_{n+1}(q)` is **LP-stable** for the Markov parameter `z` iff `0 ≤ tr (T_v x)` for every
permutation braid `T_v`. -/
def LPStable [LE K] (z : K) (x : Hecke K q qi n) : Prop := StableElt z x

/-- The zero element is LP-stable. -/
theorem lpStable_zero [Preorder K] (z : K) : LPStable z (0 : Hecke K q qi n) := by
  intro v
  simp

end QOU.ParticleInteractions
