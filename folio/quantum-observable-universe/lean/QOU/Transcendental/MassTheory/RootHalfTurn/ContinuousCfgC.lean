import QOU.Transcendental.MassTheory.RootHalfTurn.AddPiMem

/-!
# `continuous_cfgC`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 continuous_cfgC
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- The configuration in the configuration space. -/
noncomputable def cfgC (p : Near) : confSet 3 := ⟨cfg p, cfg_mem p.2⟩

lemma continuous_cfgC : Continuous cfgC :=
  (continuous_cfg.comp continuous_subtype_val).subtype_mk _

end QOU.Mass.RootHalfTurn
