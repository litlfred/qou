import QOU.Transcendental.HyperbolicVolume.Milnor.LintegralTriangle

set_option autoImplicit false

/-!
# Milnor's formula: `vol_idealTetrahedron`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Milnor`.

Archimedean step: T3 `vol_idealTetrahedron`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- **The ideal tetrahedron** with vertices `∞` and `o + R e^{iψ_k}` (`k = 1, 2, 3`) in the
upper half-space: the region over the triangle of the three finite vertices, above the
hemisphere through them. Its faces are the three vertical half-planes over the edges and that
hemisphere, which are the totally geodesic planes through the vertices. -/
def idealTetrahedron (o : ℂ) (R ψ1 ψ2 ψ3 : ℝ) : Set QOU.FluidDynamics.H3 :=
  above o R (triangle (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
    (o + R * exp ((ψ3 : ℂ) * I)))

/-- **Milnor's volume formula.** An ideal tetrahedron with vertex `∞` over an inscribed triangle
whose arcs are `2a₁, 2a₂, 2a₃` (so its angles are `a₁, a₂, a₃`) has hyperbolic volume
`Л(a₁) + Л(a₂) + Л(a₃)`, where `Л(a) = Cl₂(2a)/2` is Lobachevsky's function. -/
theorem vol_idealTetrahedron {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ} (hR : 0 < R) (h12 : ψ1 < ψ2)
    (h23 : ψ2 < ψ3) (h31 : ψ3 < ψ1 + 2 * π) :
    QOU.FluidDynamics.H3.vol (idealTetrahedron o R ψ1 ψ2 ψ3)
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (ψ2 - ψ1) / 2
          + ClausenFunctionMathlibFiller.Cl_2 (ψ3 - ψ2) / 2
          + ClausenFunctionMathlibFiller.Cl_2 (ψ1 + 2 * π - ψ3) / 2) := by
  have hm : MeasurableSet (triangle (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
      (o + R * exp ((ψ3 : ℂ) * I))) := by
    have e : ∀ v1 v2 v3 : ℂ, triangle v1 v2 v3 = {w | 0 ≤ cross (v2 - v1) (w - v1)}
        ∩ ({w | 0 ≤ cross (v3 - v2) (w - v2)} ∩ {w | 0 ≤ cross (v1 - v3) (w - v3)}) :=
      fun _ _ _ => rfl
    rw [e]
    refine (measurableSet_le measurable_const ?_).inter ((measurableSet_le measurable_const ?_).inter
      (measurableSet_le measurable_const ?_)) <;> (simp only [cross_eq]; fun_prop)
  have hA : 0 < cross ((o + R * exp ((ψ2 : ℂ) * I)) - (o + R * exp ((ψ1 : ℂ) * I)))
      ((o + R * exp ((ψ3 : ℂ) * I)) - (o + R * exp ((ψ1 : ℂ) * I))) := by
    have := inscribed_area_pos (o := o) hR h12 h23 h31
    have e : ∀ v1 v2 v3 : ℂ, cross (v2 - v1) (v3 - v1)
        = cross (v1 - o) (v2 - o) + cross (v2 - o) (v3 - o) + cross (v3 - o) (v1 - o) := by
      intro v1 v2 v3; simp only [cross_eq, sub_re, sub_im]; ring
    rw [e]; exact this
  have hn : ∀ x : ℝ, ‖(o + R * exp ((x : ℂ) * I)) - o‖ ≤ R := fun x => by
    rw [add_sub_cancel_left, norm_R_exp hR]
  rw [idealTetrahedron, vol_above' hm (triangle_subset_closedBall hA (hn _) (hn _) (hn _)),
    lintegral_triangle hR h12 h23 h31]

end QOU.HyperbolicVolume
