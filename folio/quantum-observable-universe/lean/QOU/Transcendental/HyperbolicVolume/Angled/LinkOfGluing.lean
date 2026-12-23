import QOU.Transcendental.HyperbolicVolume.Angled.FlatLink
import QOU.Transcendental.HyperbolicVolume.Angled.TriangleCloses

/-!
# The vertex links of an angle structure as a flat surface

If the triangles of the vertex links of an angle structure can be scaled to fit together, they form
a flat triangulated surface with total angle `2π` at every vertex.

Archimedean step: T3 linkOfGluing
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

/-- **The vertex links of an angle structure whose triangles fit together.** -/
noncomputable def linkOfGluing (h : G.WellFormed) (hp : IsAngled G Real.pi p) (m : Side n → ℝ)
    (h1 : ∀ d, m (rot d) = m d) (h2 : ∀ d : Side n, d.2.1 ≠ d.2.2 →
      m (cross G d) + logSin p (sideKey (cross G d)) = m d + logSin p (sideKey d)) :
    FlatLink (ProperSide n) where
  toSides := linkSides h
  E d := Units.mk0 (Complex.exp (p (sideKey d.1) * Complex.I)) (Complex.exp_ne_zero _)
  p d := p (sideKey d.1)
  r d := Real.exp (m d.1 + logSin p (sideKey d.1))
  ν d := directionUnit p (sideKey d.1)
  ν_rot d := Units.ext (by
    have e : (linkSides h).rot = fun d => ⟨rot d.1, rot_ne d.2⟩ := rfl
    simp only [e, Units.val_mul, Units.val_neg, directionUnit, Units.val_mk0,
      sideKey_rot_rot d.2, sideKey_rot d.2]
    rw [direction_add_two hp, Complex.exp_neg, neg_mul, inv_mul_cancel_right₀
      (Complex.exp_ne_zero _)])
  vertex e := Units.ext (by
    rw [Units.coe_prod, Units.val_one]
    simp only [Units.val_mk0]
    rw [← Complex.exp_sum, ← Finset.sum_mul, ← Complex.ofReal_sum]
    refine (congrArg (fun x : ℝ => Complex.exp (x * Complex.I)) (hp.sum_around h e)).trans ?_
    push_cast
    exact Complex.exp_two_pi_mul_I)
  E_eq d := rfl
  p_pos d := hp.pos _ _
  p_sum d := by
    simp only [linkSides, sideKey_rot_rot d.2, sideKey_rot d.2]
    have := hp.tet (sideKey d.1).1
    rw [Fin.sum_univ_three] at this
    generalize sideKey d.1 = x at *
    obtain ⟨i, c⟩ := x
    simp only at this
    fin_cases c <;> simp <;> linarith
  r_pos d := Real.exp_pos _
  r_cross d := congrArg Real.exp (h2 d.1 d.2)
  ν_norm d := by
    generalize sideKey d.1 = x
    obtain ⟨i, c⟩ := x
    fin_cases c <;> simp [directionUnit, direction, -Complex.ofReal_neg, -Complex.ofReal_add,
      Complex.norm_exp_ofReal_mul_I]
  closed d := by
    have e : ∀ x, Real.exp (m d.1 + logSin p x) = Real.exp (m d.1) * Real.sin (p x) := fun x => by
      rw [Real.exp_add, logSin, Real.exp_log (sin_angle_pos hp x)]
    simp only [linkSides, directionUnit, Units.val_mk0, h1, e, sideKey_rot_rot d.2, sideKey_rot d.2]
    have := sum_sin_direction hp (sideKey d.1).1
    rw [Fin.sum_univ_three] at this
    generalize sideKey d.1 = x at *
    obtain ⟨i, c⟩ := x
    simp only [Complex.ofReal_mul]
    fin_cases c <;> simp [-Complex.ofReal_sin, -Complex.ofReal_exp] <;>
      linear_combination ((Real.exp (m d.1) : ℝ) : ℂ) * this
  angle e := hp.sum_around h e

end QOU.HyperbolicVolume.Angled
