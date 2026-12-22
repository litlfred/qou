import BraidKnotOctonion.HeckeWedderburnGeneral
import MathlibExt.BlockCentreScalar

/-!
# Every block of the generic Hecke algebra has a scalar centre

The ring Wedderburn isomorphism `heckeWedderburnOf` (an algebra isomorphism of `H_{n+1}` onto the
product of the matrix algebras on standard Young tableaux, over a commutative ring, given
`q qi = 1`, generic units and block separation `hsep`) feeds
`Algebra.BlockCentre.blockCentreScalar_of_wedderburn`. So the named hypothesis
`BlockCentreScalar` of the tower-graph star formula
(`QOU.QuantumObservableUniverses.VertexOperatorTowerStar.star_formula`,
`prop:vertex-operator-tower-graph`) holds for every block idempotent of the Hecke tower.
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells SeminormalRep

variable {R : Type*} [CommRing R]

/-- **The block idempotents of `H_{n+1}` have scalar centres.** For every partition `λ` of `n + 1`,
the central idempotent `e_λ = ψ⁻¹(single λ 1)` of the Wedderburn isomorphism `ψ` satisfies
`BlockCentreScalar`: every central element cut down by `e_λ` is a scalar multiple of `e_λ`. -/
theorem hecke_blockCentreScalar (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m))
    (lam : Partition (n + 1)) :
    Algebra.BlockCentre.BlockCentreScalar (k := R) (Hecke R q qi n)
      ((heckeWedderburnOf q qi hqi hq2 n hsep).symm (Pi.single lam 1)) :=
  Algebra.BlockCentre.blockCentreScalar_of_wedderburn
    (fun l : Partition (n + 1) => StandardYoungTableau (QOU.Mathlib.partitionShape l)) _ lam

end QOU.SchurWeyl
