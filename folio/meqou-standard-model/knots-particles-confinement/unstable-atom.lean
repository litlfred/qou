import QOU.Core.Basic
import QOU.Confinement.AtomWord


/-!
# QOU.BraidKnot.UnstableAtom — instability as ILP infeasibility

K is unstable at q iff no x ∈ ℤ_{≥0}^N satisfies G(q) x ≥ 0.

LaTeX: `\label{def:unstable-atom}`
-/

namespace QOU.BraidKnot

universe u

/-- **Unstable atom predicate** at substrate parameter `q : R`. -/
structure UnstableAtom (R : Type u) [CommRing R] where
  /-- The atom-word. -/
  knot : AtomWord
  /-- Substrate parameter. -/
  q : R
  /-- The unstable atom is not feasible (ILP-infeasible). -/
  not_feasible : Bool := true

end QOU.BraidKnot
