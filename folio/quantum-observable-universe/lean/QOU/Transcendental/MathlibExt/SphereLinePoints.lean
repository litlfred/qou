import MathlibExt.StereographicCaps

/-!
# The points of the sphere of a line are open

If every point of the unit sphere of `E` is `x₀` or `-x₀` (as for a line), both points are open:
`{x₀}` is where `⟪x₀, x⟫ > 0` and `{-x₀}` where `⟪x₀, x⟫ < 0` (`line_points_open`). Continuity of
the inner product is the one topological input.
-/

set_option autoImplicit false

namespace MathlibExt.SingularSphere

open Set Metric

/-- **The two points of a zero-dimensional sphere are open.** -/
theorem line_points_open {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x₀ : sphere (0 : E) 1) (hs : ∀ x : sphere (0 : E) 1, x = x₀ ∨ x = -x₀)
    (h11 : inner ℝ (x₀ : E) (x₀ : E) = 1) :
    IsOpen ({x₀} : Set (sphere (0 : E) 1)) ∧ IsOpen ({-x₀} : Set (sphere (0 : E) 1)) := by
  have hc : Continuous fun x : sphere (0 : E) 1 => inner ℝ (x₀ : E) (x : E) :=
    continuous_const.inner continuous_subtype_val
  refine ⟨?_, ?_⟩
  · convert isOpen_lt (continuous_const : Continuous fun _ : sphere (0 : E) 1 => (0 : ℝ)) hc using 1
    ext x
    rcases hs x with rfl | rfl
    · simp [h11]
    · simp [inner_neg_right, h11, SphereCharts.neg_ne x₀]
  · convert isOpen_lt hc (continuous_const : Continuous fun _ : sphere (0 : E) 1 => (0 : ℝ)) using 1
    ext x
    rcases hs x with rfl | rfl
    · simp [h11, (SphereCharts.neg_ne x).symm]
    · simp [inner_neg_right, h11]

end MathlibExt.SingularSphere
