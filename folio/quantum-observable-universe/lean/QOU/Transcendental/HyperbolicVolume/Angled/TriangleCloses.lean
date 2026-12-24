import QOU.Transcendental.HyperbolicVolume.Angled.Direction

/-!
# A triangle closes up

The sides of a triangle, with the sines of the angles as lengths, add up to `0`.

Archimedean step: T3 sum_sin_direction
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

theorem sum_sin_direction (hp : IsAngled G Real.pi p) (i : Fin n) :
    ∑ c, (Real.sin (p (i, c)) : ℂ) * direction p (i, c) = 0 := by
  have h := hp.tet i
  rw [Fin.sum_univ_three] at h ⊢
  have e : Real.sin (p (i, 2)) = Real.sin (p (i, 0) + p (i, 1)) := by
    rw [← Real.sin_pi_sub]
    congr 1
    linarith
  have hs := Real.sin_sq_add_cos_sq (p (i, 1))
  rw [e]
  simp only [direction, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons]
  apply Complex.ext
  · simp [-Complex.ofReal_neg, -Complex.ofReal_add, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im, -Complex.ofReal_sin, -neg_add_rev]
    rw [Real.sin_add, Real.cos_add]
    linear_combination (-Real.sin (p (i, 0))) * hs
  · simp [-Complex.ofReal_neg, -Complex.ofReal_add, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im, -Complex.ofReal_sin, -neg_add_rev]
    ring

end QOU.HyperbolicVolume.Angled
