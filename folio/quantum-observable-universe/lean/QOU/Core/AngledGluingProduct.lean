import QOU.Core.AngledGluing
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The product of the shape parameters around an edge

`edgeProd G z φ` is the product of the values `z` at the edge labels met on one turn around the edge of the flag `φ`, in any
commutative monoid.
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

/-- The product of the shape parameters once around the edge of a flag. -/
noncomputable def edgeProd {n : ℕ} {M : Type*} [CommMonoid M] (G : Gluing n) (z : Fin n × Fin 3 → M) (φ : Flag n) : M :=
  ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ), z (edgeKey (G.next^[j] φ))

end QOU.Core.AngledGluing
