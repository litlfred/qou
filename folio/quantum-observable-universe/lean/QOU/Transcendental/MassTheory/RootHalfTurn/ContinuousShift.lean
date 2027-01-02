import QOU.Transcendental.MassTheory.RootHalfTurn.ContinuousCfgC

/-!
# `continuous_shift`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 continuous_shift
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- The parameters of the base configuration `(0, 1, 2)`. -/
noncomputable def base : Near :=
  ⟨(1 / 2, (Real.log (3 / 2) : ℝ), (Real.log (2 / 3) : ℝ)), by
    simp only [Near, mem_ofPred_eq, ofReal_re]
    exact Real.log_lt_log (by norm_num) (by norm_num)⟩

/-- The shift of the parameters by `πi`. -/
noncomputable def shift (p : Near) : Near :=
  ⟨(p.1.1, p.1.2.1, p.1.2.2 + Real.pi * I), add_pi_mem p.2⟩

lemma continuous_shift : Continuous shift := by
  refine Continuous.subtype_mk ?_ _
  fun_prop

end QOU.Mass.RootHalfTurn
