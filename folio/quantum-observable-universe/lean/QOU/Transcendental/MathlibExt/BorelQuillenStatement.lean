import MathlibExt.BorelAssembly
import MathlibExt.ComplexHoms
import QOU.Transcendental.MathlibExt.RationalPlus

/-!
# The statement of Borel's rank theorem for Quillen's K-groups

* `KTheory.QuillenK R i`: the rational vector space `K_i(R) ⊗ ℚ` for `i ≥ 2`, with Quillen's K-groups
  `K_i(R) = π_i(BGL(R)⁺)`.
* `KTheory.QuillenRankTheorem R`: the statement of Borel's formula for these spaces, in degrees `≥ 2`.
-/

open TensorProduct

namespace KTheory

/-- `K_i(R) ⊗ ℚ` for `i ≥ 2`. The values at `i = 0` and `i = 1` have no meaning: they are `K_2(R) ⊗ ℚ`. -/
abbrev QuillenK (R : Type) [Ring R] (i : ℕ) : Type := ℚ ⊗[ℤ] Additive (KGroupSucc R (i - 2 + 1))

/-- The proposition that Borel's rank formula holds for Quillen's K-groups of `R`. -/
def QuillenRankTheorem (R : Type) [CommRing R] : Prop :=
  BorelRanks (QuillenK R) (ComplexHoms.realCount R) (ComplexHoms.pairCount R)

end KTheory
