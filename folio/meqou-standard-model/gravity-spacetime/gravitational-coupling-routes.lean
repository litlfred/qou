import Mathlib.Tactic

/-!
# Weight count for the horizontal curvature density under a pseudo-conformal change

Lean sibling of `rem:gravitational-coupling-routes` (route C).

Under a pseudo-conformal change `θ ↦ u² θ` of the contact form on a
`(2n+1)`-dimensional strictly pseudoconvex CR manifold, the Levi metric on `H`
scales by `u²`, so the squared norm of a horizontal `2`-form scales by
`(u²)⁻²`, and the volume form `θ ∧ (dθ)ⁿ` scales by `(u²)^(n+1)`.  Those two
scaling rules are the hypotheses of the remark; this file proves only the
arithmetic that follows from them: the product of the two weights is `1` for
every nonzero `u` exactly when `n = 1`.  So in contact dimension `3` the
horizontal curvature density `‖F|_H‖² θ ∧ dθ` is pseudo-conformally invariant,
and in contact dimension `5` it is not.

Ref: [lee1986]
-/

namespace QOU.GravitySpacetime

/-- The weight `(u²)⁻² · (u²)^(n+1)` of `‖F|_H‖² θ ∧ (dθ)ⁿ` under `θ ↦ u² θ`. -/
noncomputable def horizontalCurvatureWeight (n : ℕ) (u : ℝ) : ℝ :=
  ((u ^ 2) ^ 2)⁻¹ * (u ^ 2) ^ (n + 1)

/-- The weight is identically `1` on nonzero `u` if and only if `n = 1`. -/
-- Ref: [lee1986]
theorem horizontalCurvatureWeight_eq_one_iff (n : ℕ) :
    (∀ u : ℝ, u ≠ 0 → horizontalCurvatureWeight n u = 1) ↔ n = 1 := by
  constructor
  · intro h
    have h2 := h 2 (by norm_num)
    simp only [horizontalCurvatureWeight] at h2
    have h4 : (4 : ℝ) ^ (n + 1) = 16 := by
      have : ((2 : ℝ) ^ 2) ^ 2 ≠ 0 := by norm_num
      field_simp at h2
      norm_num at h2 ⊢
      linarith
    rcases n with _ | _ | n
    · norm_num at h4
    · rfl
    · exfalso
      have : (4 : ℝ) ^ (n + 2 + 1) ≥ 4 ^ 3 :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      norm_num at this; linarith
  · rintro rfl u hu
    simp only [horizontalCurvatureWeight]
    have : (u ^ 2) ^ 2 ≠ 0 := by positivity
    field_simp
    ring

end QOU.GravitySpacetime
