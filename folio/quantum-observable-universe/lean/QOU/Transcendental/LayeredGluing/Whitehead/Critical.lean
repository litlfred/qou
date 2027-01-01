import QOU.Core.LayeredGluing.WhiteheadWord
import QOU.Transcendental.HyperbolicVolume.Angled.Critical

/-!
# LayeredGluing: the regular octahedron solves the equations of the Whitehead link

* `whitehead_critical`: a right angle at the axis and half of it at the other edges is an angle structure and a critical point of the volume. By
  `volumeMaximization` it solves Thurston's equations at the edges and at the cusps.

Archimedean step: T3 `whitehead_critical`

-- Ref: [thurston1978] The geometry and topology of three-manifolds, chapter 3.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.AngledGluing QOU.HyperbolicVolume.Angled

/-- **The regular octahedron is an angle structure, and it solves Thurston's equations.** -/
theorem whitehead_critical : IsAngled (folded whitehead) Real.pi (octAngle (Real.pi / 4)) ∧
    IsCritical (folded whitehead) (octAngle (Real.pi / 4)) := by
  have ha : IsAngled (folded whitehead) Real.pi (octAngle (Real.pi / 4)) := by
    have h := isAngled_whitehead (y := Real.pi / 8) (by positivity)
    convert h using 1
    · ring
    · congr 1; ring
  refine ⟨ha, ?_⟩
  refine (isCritical_iff ha).2 fun w hw => ?_
  have h1 := tangent_axis hw
  have h2 : Real.pi / 4 + Real.pi / 4 = Real.pi / 2 := by ring
  rw [Fintype.sum_prod_type]
  have e : ∀ t, ∑ j, w (t, j) * Real.log (Real.sin (octAngle (Real.pi / 4) (t, j))) = -(Real.log (Real.sin (Real.pi / 4)) * w (t, 1)) := fun t => by
    have ht := hw.tet t
    rw [Fin.sum_univ_three] at ht ⊢
    simp only [octAngle, Matrix.cons_val, h2, Real.sin_pi_div_two, Real.log_one]
    linear_combination Real.log (Real.sin (Real.pi / 4)) * ht
  rw [Finset.sum_congr rfl fun t _ => e t, Finset.sum_neg_distrib, ← Finset.mul_sum, h1, mul_zero, neg_zero]

end QOU.Core.LayeredGluing
