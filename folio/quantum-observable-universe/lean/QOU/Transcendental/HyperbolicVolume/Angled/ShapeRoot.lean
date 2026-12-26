import QOU.Core.AngledGluingCorner
import QOU.Transcendental.HyperbolicVolume.Angled.LogShape

/-!
# Square roots of the shapes

The numbers `exp (log z / 2)` are square roots of the shape parameters `z`. Their product is `i` in
every tetrahedron, and `-1` around every edge if the edge equations hold.

Archimedean step: T3 exists_shapeRoot
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.IdealGluingCycles

/-- **Square roots of the shapes.** -/
theorem exists_shapeRoot {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}
    (hp : IsAngled G Real.pi p) (hE : EdgeEquations G (shape p)) :
    ∃ q : Fin n × Fin 3 → ℂˣ, (∀ x, (q x * q x : ℂ) = shape p x) ∧
      (∀ i, ((∏ c, q (i, c) : ℂˣ) : ℂ) = Complex.I) ∧
      ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ),
        q (edgeKey (G.next^[j] φ)) = -1 := by
  have s0 : ∀ x, shape p x ≠ 0 := fun x => by
    have h1 := sin_angle_pos hp (x.1, x.2 + 1)
    have h2 := sin_angle_pos hp (x.1, x.2 + 2)
    exact mul_ne_zero (Complex.ofReal_ne_zero.2 (div_pos h1 h2).ne') (Complex.exp_ne_zero _)
  refine ⟨fun x => Units.mk0 (Complex.exp (Complex.log (shape p x) / 2)) (Complex.exp_ne_zero _),
    fun x => ?_, fun i => ?_, fun φ hφ => ?_⟩
  · simp only [Units.val_mk0]
    rw [← Complex.exp_add, add_halves, Complex.exp_log (s0 x)]
  · rw [Units.coe_prod]
    simp only [Units.val_mk0]
    rw [← Complex.exp_sum, ← Finset.sum_div, Finset.sum_congr rfl fun c _ => log_shape hp (i, c),
      Finset.sum_add_distrib, ← Finset.sum_mul]
    have e1 : ∑ c : Fin 3, ((logSin p (i, c + 1) - logSin p (i, c + 2) : ℝ) : ℂ) = 0 := by
      rw [Fin.sum_univ_three]
      change ((logSin p (i, 1) - logSin p (i, 2) : ℝ) : ℂ) +
        ((logSin p (i, 2) - logSin p (i, 0) : ℝ) : ℂ) +
          ((logSin p (i, 0) - logSin p (i, 1) : ℝ) : ℂ) = 0
      push_cast
      ring
    have e2 : ∑ c : Fin 3, (p (i, c) : ℂ) = Real.pi := by exact_mod_cast hp.tet i
    rw [e1, e2, zero_add, mul_div_right_comm, Complex.exp_pi_div_two_mul_I]
  · ext
    rw [Units.coe_prod]
    simp only [Units.val_mk0]
    rw [← Complex.exp_sum, ← Finset.sum_div]
    have := hE φ hφ
    rw [edgeSum, cycleSum_eq_sum_range] at this
    rw [this, mul_assoc, mul_div_cancel_left₀ _ two_ne_zero, Complex.exp_pi_mul_I]
    simp

end QOU.HyperbolicVolume.Angled
