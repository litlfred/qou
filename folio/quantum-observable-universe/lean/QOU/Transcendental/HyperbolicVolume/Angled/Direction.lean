import QOU.Transcendental.HyperbolicVolume.Angled.SinAngle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Directions of the sides of a triangle

The directions of the sides of a Euclidean triangle with given angles.

Archimedean step: T3 direction_add_two
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

/-- The direction of a side, when the side with label `0` has direction `1`. -/
noncomputable def direction (p : Fin n × Fin 3 → ℝ) (x : Fin n × Fin 3) : ℂ :=
  ![1, Complex.exp (((-(p (x.1, 0) + p (x.1, 1)) : ℝ) : ℂ) * Complex.I),
    -Complex.exp (((-p (x.1, 1) : ℝ) : ℂ) * Complex.I)] x.2

/-- The direction of a side as a unit. -/
noncomputable def directionUnit (p : Fin n × Fin 3 → ℝ) (x : Fin n × Fin 3) : ℂˣ :=
  Units.mk0 (direction p x) (by
    obtain ⟨i, c⟩ := x
    fin_cases c <;> simp [direction, Complex.exp_ne_zero])

/-- The direction of the next side of the triangle. -/
theorem direction_add_two (hp : IsAngled G Real.pi p) (x : Fin n × Fin 3) :
    direction p (x.1, x.2 + 2) =
      -(direction p x * Complex.exp (-(p (x.1, x.2 + 1) * Complex.I))) := by
  obtain ⟨i, c⟩ := x
  have h := hp.tet i
  rw [Fin.sum_univ_three] at h
  fin_cases c
  · simp [direction]
  · change direction p (i, 0) = -(direction p (i, 1) * Complex.exp (-(p (i, 2) * Complex.I)))
    simp only [direction, Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [← Complex.exp_add, ← neg_mul, ← add_mul, ← Complex.ofReal_neg, ← Complex.ofReal_add,
      show -(p (i, 0) + p (i, 1)) + -p (i, 2) = -Real.pi by linarith, Complex.ofReal_neg, neg_mul,
      Complex.exp_neg, Complex.exp_pi_mul_I]
    norm_num
  · change direction p (i, 1) = -(direction p (i, 2) * Complex.exp (-(p (i, 0) * Complex.I)))
    simp only [direction, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, neg_mul, neg_neg]
    rw [← Complex.exp_add]
    push_cast
    ring_nf

end QOU.HyperbolicVolume.Angled
