import QOU.Transcendental.MassTheory.RootHalfTurn.ConvexNear

/-!
# `continuous_cfg`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 continuous_cfg
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- The three points. -/
noncomputable def cfg (p : ℂ × ℂ × ℂ) : Fin 3 → ℂ :=
  ![p.1 - exp (p.2.1 + p.2.2) / 2, p.1 + exp (p.2.1 + p.2.2) / 2, p.1 + exp p.2.1]

lemma continuous_cfg : Continuous cfg := by
  refine continuous_pi fun i => ?_
  fin_cases i <;> simp [cfg] <;> fun_prop

end QOU.Mass.RootHalfTurn
