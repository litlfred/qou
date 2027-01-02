/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc
import MathlibExt.Rado.ThreePoints

/-!
# A good cover of a compact Riemann surface by chart discs: `exists_three_points`

One step of `QOU.Transcendental.MathlibExt.Rado.RSCover`.

Archimedean step: T3 `exists_three_points`
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A surface modelled on `ℂ` has three distinct points. -/
theorem exists_three_points [Nonempty X] : ∃ a : Fin 3 → X, Function.Injective a := by
  obtain ⟨x⟩ := ‹Nonempty X›
  set φ := chartAt ℂ x
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.1 φ.open_target _ (mem_chart_target ℂ x)
  let z : Fin 3 → ℂ := fun k => φ x + ((k : ℕ) * (ε / 3) : ℝ)
  have hz : ∀ k, z k ∈ φ.target := by
    intro k
    apply hball
    have hk : (k : ℕ) ≤ 2 := Nat.lt_succ_iff.1 k.isLt
    have hk' : ((k : ℕ) : ℝ) ≤ 2 := by exact_mod_cast hk
    have h0 : 0 ≤ ((k : ℕ) : ℝ) * (ε / 3) := by positivity
    rw [mem_ball, dist_eq_norm]
    change ‖φ x + (((k : ℕ) * (ε / 3) : ℝ) : ℂ) - φ x‖ < ε
    rw [add_sub_cancel_left, Complex.norm_real, Real.norm_of_nonneg h0]
    nlinarith
  refine ⟨fun k => φ.symm (z k), fun k l hkl => ?_⟩
  have := φ.symm.injOn (hz k) (hz l) hkl
  simp only [z, add_right_inj, Complex.ofReal_inj] at this
  have h3 : ε / 3 ≠ 0 := by positivity
  have := mul_right_cancel₀ h3 this
  exact Fin.ext (by exact_mod_cast this)

end MathlibExt.Rado
