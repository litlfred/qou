import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# The argument of a shape parameter is the angle

Let the three angles of each tetrahedron be positive with the sum `π`. Then every shape parameter has positive imaginary part, and its argument is the angle
(`arg_shape`).

Archimedean step: T3 arg_shape
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

/-- **The argument of a shape parameter is the angle**, and the parameter has positive imaginary part. -/
theorem arg_shape {n : ℕ} {p : Fin n × Fin 3 → ℝ} (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi) (i : Fin n) (c : Fin 3) :
    0 < (shape p (i, c)).im ∧ Complex.arg (shape p (i, c)) = p (i, c) := by
  have hlt : ∀ c, p (i, c) < Real.pi := fun c => by
    have h := ht i
    rw [Fin.sum_univ_three] at h
    have h0 := hp i 0
    have h1 := hp i 1
    have h2 := hp i 2
    fin_cases c
    · show p (i, 0) < _; linarith
    · show p (i, 1) < _; linarith
    · show p (i, 2) < _; linarith
  have hr : 0 < Real.sin (p (i, c + 1)) / Real.sin (p (i, c + 2)) :=
    div_pos (Real.sin_pos_of_pos_of_lt_pi (hp _ _) (hlt _)) (Real.sin_pos_of_pos_of_lt_pi (hp _ _) (hlt _))
  constructor
  · rw [shape, Complex.im_ofReal_mul, Complex.exp_ofReal_mul_I_im]
    exact mul_pos hr (Real.sin_pos_of_pos_of_lt_pi (hp _ _) (hlt _))
  · rw [shape, Complex.arg_real_mul _ hr, Complex.arg_exp_mul_I, toIocMod_eq_self]
    have h0 := hp i c
    have h1 := hlt c
    constructor <;> linarith

end QOU.HyperbolicVolume.Angled
