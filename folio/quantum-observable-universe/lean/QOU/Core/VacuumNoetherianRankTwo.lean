import QOU.Core.CategoricalFoundations
import MathlibExt.VacuumAlgebraRankTwo

/-!
# Axiom 3(b) forces fibre rank at most two

If the transcribed fundamental object `τ(V)` is free of rank `n`, the Noetherian vacuum algebra of
condition 3(b) (`QuantumObservableUniverse.vacuumNoetherian`) forces `n ≤ 2`: the vacuum algebra maps
onto the cup algebra of the coform's coordinates, which is not Noetherian for `n ≥ 3` over any
nontrivial commutative ring (`MathlibExt.VacuumAlgebra.rank_le_two_of_isNoetherianRing`). Nothing is
assumed about the coform beyond the axiom.
-/

set_option autoImplicit false

namespace QOU

open Module

universe u v w

/-- **Condition 3(b) bounds the fibre rank.** A basis of `τ(V)` indexed by `Fin n` has `n ≤ 2`. -/
theorem QuantumObservableUniverse.fibreRank_le_two {R : Type w} [CommRing R] [Nontrivial R]
    (Q : QuantumObservableUniverse.{u, v, w} R) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    n ≤ 2 :=
  MathlibExt.VacuumAlgebra.rank_le_two_of_isNoetherianRing b _ Q.vacuumNoetherian.1

end QOU
