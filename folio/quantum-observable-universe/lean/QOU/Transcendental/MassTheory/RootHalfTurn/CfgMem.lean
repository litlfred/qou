import QOU.Transcendental.MassTheory.RootHalfTurn.ContinuousCfg

/-!
# `cfg_mem`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy`,
where the overview is.

Archimedean step: T1 cfg_mem
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy

lemma cfg_mem {p : ℂ × ℂ × ℂ} (hp : p ∈ Near) : cfg p ∈ confSet 3 := by
  obtain ⟨m, v, u⟩ := p
  have hu : ‖exp u‖ < 2 := by
    rw [norm_exp]
    calc Real.exp u.re < Real.exp (Real.log 2) := Real.exp_lt_exp.mpr hp
      _ = 2 := Real.exp_log two_pos
  have h1 : exp (v + u) ≠ 0 := exp_ne_zero _
  have h2 : ∀ s : ℂ, ‖s‖ = 1 / 2 → exp v ≠ s * exp (v + u) := by
    intro s hs h
    rw [exp_add] at h
    have h3 : s * exp u = 1 := by
      have := mul_right_cancel₀ (exp_ne_zero v)
        (show (s * exp u) * exp v = 1 * exp v by rw [one_mul]; conv_rhs => rw [h]
                                                 ring)
      exact this
    have h4 := congrArg norm h3
    rw [norm_mul, hs, norm_one] at h4
    linarith
  have a1 : exp v ≠ exp (v + u) / 2 := fun h => h2 (1 / 2) (by norm_num) (by rw [h]; ring)
  have a2 : exp v ≠ -(exp (v + u) / 2) := fun h => h2 (-(1 / 2)) (by norm_num) (by rw [h]; ring)
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp [cfg] at hij ⊢
  · exact h1 (by linear_combination -hij)
  · exact a2 (by linear_combination -hij)
  · exact h1 (by linear_combination hij)
  · exact a1 (by linear_combination -hij)
  · exact a2 (by linear_combination hij)
  · exact a1 (by linear_combination hij)

end QOU.Mass.RootHalfTurn
