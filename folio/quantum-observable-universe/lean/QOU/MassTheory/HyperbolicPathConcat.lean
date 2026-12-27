import QOU.Core.SmoothStep
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Upper half-space carrier and path concatenation

The carrier `E = ℝ³`, the upper half-space `upperH = {p | 0 < p 2}`, and the
reparametrised concatenation of two paths through the smooth step `sprof`, with its
branch lemmas. These are piecewise identities with no length, integral or limit; the
hyperbolic path length and distance built on them stay in
`QOU.Transcendental.MassTheory.HyperbolicMetric`.
-/

namespace QOU.Archimedean.HyperbolicMetric

/-- The carrier of the upper half-space model: `ℝ³` with its Euclidean inner
product (needed for tangent-vector norms and the inversion's conformal
derivative). -/
abbrev E := EuclideanSpace ℝ (Fin 3)

/-- **Upper half-space** `H³ = {(x,y,z) : z > 0}`, the same predicate as
`HyperbolicVolume.upperHalfSpace` on the Euclidean carrier. -/
def upperH : Set E := {p | 0 < p 2}

@[simp] theorem mem_upperH {p : E} : p ∈ upperH ↔ 0 < p 2 := Iff.rfl

export QOU.Core.SmoothStep (sprof sprof_zero sprof_one sprof_mem)

/-- The zero-speed reparametrised concatenation of `γ` and `δ`. -/
noncomputable def concat (γ δ : ℝ → E) (t : ℝ) : E :=
  if t ≤ 1/2 then γ (sprof (2*t)) else δ (sprof (2*t - 1))


/-- Left branch as a standalone function. -/
noncomputable def concatL (γ : ℝ → E) : ℝ → E := fun s => γ (sprof (2*s))

/-- Right branch as a standalone function. -/
noncomputable def concatR (δ : ℝ → E) : ℝ → E := fun s => δ (sprof (2*s - 1))


theorem concat_eq_L (γ δ : ℝ → E) {t : ℝ} (ht : t ≤ 1/2) :
    concat γ δ t = concatL γ t := by simp only [concat, concatL, if_pos ht]


theorem concat_eq_R (γ δ : ℝ → E) {t : ℝ} (ht : ¬ t ≤ 1/2) :
    concat γ δ t = concatR δ t := by simp only [concat, concatR, if_neg ht]


/-- On `[1/2, ∞)` the concatenation agrees with the right branch, using the
join-matching `γ 1 = δ 0`. -/
theorem concat_eq_R_ge (γ δ : ℝ → E) (hmatch : γ 1 = δ 0) {t : ℝ} (ht : 1/2 ≤ t) :
    concat γ δ t = concatR δ t := by
  rcases eq_or_lt_of_le ht with h | h
  · subst h
    rw [concat_eq_L γ δ (le_refl _)]
    simp only [concatL, concatR]
    rw [show (2:ℝ)*(1/2) = 1 by norm_num, sprof_one, show (1:ℝ) - 1 = 0 by norm_num,
       sprof_zero, hmatch]
  · exact concat_eq_R γ δ (by linarith)

end QOU.Archimedean.HyperbolicMetric
