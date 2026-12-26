import Mathlib.Analysis.InnerProductSpace.Convex

/-!
# A line through two points of a sphere meets a separating hyperplane inside the ball

Archimedean step: T3 `MathlibExt.SplitSphere.norm_cut_lt`

Let `p` and `p'` be unit vectors on the two sides of the hyperplane `e = 0`. The point in which the line through them
meets the hyperplane (`cut`) has norm less than `1`, because it is a proper convex combination of `p` and `p'` and the
ball is strictly convex.
-/

set_option autoImplicit false

namespace MathlibExt.SplitSphere

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A point of the line through `p` and `p'` in the hyperplane `e = 0`. -/
noncomputable def cut (e p p' : V) : V := p - (inner ℝ p e / inner ℝ (p - p') e) • (p - p')

/-- The line meets the hyperplane inside the ball. -/
theorem norm_cut_lt {e p p' : V} (hp : ‖p‖ = 1) (hp' : ‖p'‖ = 1) (h : 0 < inner ℝ p e)
    (h' : inner ℝ p' e < 0) : ‖cut e p p'‖ < 1 := by
  set c := inner ℝ p e / inner ℝ (p - p') e with hc
  have h1 : inner ℝ (p - p') e = inner ℝ p e - inner ℝ p' e := inner_sub_left _ _ _
  have h2 : 0 < c := by rw [hc, h1]; exact div_pos h (by linarith)
  have h3 : c < 1 := by rw [hc, h1, div_lt_one (by linarith)]; linarith
  have h4 : cut e p p' = (1 - c) • p + c • p' := by
    rw [cut, ← hc, sub_smul, one_smul, smul_sub]; abel
  have hne : p ≠ p' := fun h5 => by rw [h5] at h; linarith
  rw [h4]
  exact norm_combo_lt_of_ne hp.le hp'.le hne (by linarith) h2 (by ring)

end MathlibExt.SplitSphere
