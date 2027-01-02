import QOU.Transcendental.MassTheory.RootHalfTurn.RootCover
import QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# `IsRoots.root`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.RootLift`,
where the overview is.

Archimedean step: T3 IsRoots.root
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set
open _root_.KZHolonomy (confSet)

/-- The parameters with three different roots. -/
abbrev Base : Type := {z : ℂ // Δ z ≠ 0}

/-- `x` lists the roots of `P(·, z)`. -/
def IsRoots (x : confSet 3) (z : ℂ) : Prop :=
  ∀ X, P X z = (X - x.1 0) * (X - x.1 1) * (X - x.1 2)

/-- Each listed value is a root. -/
lemma IsRoots.root {x : confSet 3} {z : ℂ} (h : IsRoots x z) (i : Fin 3) : P (x.1 i) z = 0 := by
  rw [h]; fin_cases i <;> simp

end QOU.Mass.RootHalfTurn
