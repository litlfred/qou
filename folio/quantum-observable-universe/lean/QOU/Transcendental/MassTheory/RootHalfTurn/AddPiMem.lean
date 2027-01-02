import QOU.Transcendental.MassTheory.RootHalfTurn.CfgAddPi

/-!
# `add_pi_mem`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 add_pi_mem
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

lemma add_pi_mem {m v u : ℂ} (h : (m, v, u) ∈ Near) : (m, v, u + Real.pi * I) ∈ Near := by
  simpa [Near] using h

end QOU.Mass.RootHalfTurn
