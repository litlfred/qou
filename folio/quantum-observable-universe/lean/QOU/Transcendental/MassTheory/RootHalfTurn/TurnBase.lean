import QOU.Transcendental.MassTheory.RootHalfTurn.ContinuousShift

/-!
# `turn_base`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 turn_base
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

/-- The standard half turn in the parameters. -/
noncomputable def turn (p : Near) : Path p (shift p) where
  toFun t := ⟨(p.1.1, p.1.2.1, p.1.2.2 + ((t : ℝ) : ℂ) * (Real.pi * I)), by
    have := p.2
    simpa [Near] using this⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  source' := by ext <;> simp
  target' := by ext <;> simp [shift]

/-- At the base configuration it is the half turn `genPath 0` of the braid representation. -/
lemma turn_base (t : unitInterval) :
    (cfgC (turn base t) : Fin 3 → ℂ) = genPath (0 : Fin 2) (t : ℝ) := by
  have h1 : exp ((Real.log (3 / 2) : ℝ) : ℂ) = 3 / 2 := by
    rw [← ofReal_exp, Real.exp_log (by norm_num)]; push_cast; ring
  have h2 : exp ((Real.log (3 / 2) : ℝ) + ((Real.log (2 / 3) : ℝ) +
      ((t : ℝ) : ℂ) * (Real.pi * I))) = eArc t := by
    rw [exp_add, exp_add, h1, ← ofReal_exp, Real.exp_log (by norm_num), eArc,
      show ((t : ℝ) : ℂ) * (Real.pi * I) = ((Real.pi * t : ℝ) : ℂ) * I by push_cast; ring,
      exp_mul_I, ofReal_cos, ofReal_sin]
    push_cast; ring
  funext i
  show cfg (1 / 2, ((Real.log (3 / 2) : ℝ) : ℂ), ((Real.log (2 / 3) : ℝ) : ℂ) +
      ((t : ℝ) : ℂ) * (Real.pi * I)) i = _
  fin_cases i
  · simp only [cfg, h1, h2, genPath]; simp
  · simp only [cfg, h1, h2, genPath]; simp
  · simp only [cfg, h1, h2, genPath]; simp [Fin.ext_iff]; norm_num

end QOU.Mass.RootHalfTurn
