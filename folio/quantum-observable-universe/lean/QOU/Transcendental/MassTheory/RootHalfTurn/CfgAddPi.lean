import QOU.Transcendental.MassTheory.RootHalfTurn.CfgMem

/-!
# `cfg_add_pi`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 cfg_add_pi
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- **Adding `πi` exchanges the first two points.** -/
lemma cfg_add_pi (m v u : ℂ) :
    cfg (m, v, u + Real.pi * I) = cfg (m, v, u) ∘ Equiv.swap (0 : Fin 3) 1 := by
  have h : exp (v + (u + Real.pi * I)) = -exp (v + u) := by
    rw [← add_assoc, exp_add, exp_pi_mul_I, mul_neg_one]
  funext i
  fin_cases i
  · simp [cfg, h]; ring
  · simp [cfg, h]; ring
  · show cfg _ 2 = cfg _ (Equiv.swap (0 : Fin 3) 1 2)
    rw [Equiv.swap_apply_of_ne_of_ne (by decide) (by decide)]; rfl

end QOU.Mass.RootHalfTurn
