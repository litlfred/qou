import QOU.Transcendental.BringsSurface.TriangleSurface.Courant
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsCompact
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Touch.JoinedInOfTouch
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.ExistsIsTriangle
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaTriangleLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Rotation.RotationEq
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ComponentEq
import MathlibExt.CoxeterChamber.TwoInvolutions
import QOU.Transcendental.BringsSurface.TriangleSurface.FromCourant.IsTriangleGroupExistsSystem

/-!
# Fortier Bourque–Petri, Lemma 9.2, from Courant's theorem

Archimedean step: T3 `IsTriangleGroup.angle_sum`
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TriangleSurface

open UpperHalfPlane MathlibExt.UpperHalfPlaneWall MathlibExt.CoxeterChamber
open scoped MatrixGroups

/-- The angle sum of the triangle of a triangle group is less than `π`. -/
theorem IsTriangleGroup.angle_sum {p q r : ℕ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hr : 2 ≤ r)
    {Γ : Subgroup SL(2, ℝ)} (hΓ : IsTriangleGroup p q r Γ) :
    0 < Real.pi - Real.pi / r - Real.pi / q - Real.pi / p := by
  obtain ⟨P, n, hT, h, -⟩ := hΓ.exists_system hp hq hr
  obtain ⟨o, ε, hε, hball⟩ := hT.exists_ball
  have ho := hball (Metric.mem_ball_self hε)
  -- the area of the triangle
  have ang : ∀ {m : ℕ}, 2 ≤ m → 0 < Real.pi / m ∧ Real.pi / m ≤ Real.pi / 2 := by
    intro m hm
    refine ⟨(angle_bounds hm).1, ?_⟩
    have : (2 : ℝ) ≤ m := by exact_mod_cast hm
    have := Real.pi_pos
    gcongr
  have hTarea := hypArea_triangle_le (ang hr).1 (ang hr).2 (ang hq).1 (ang hq).2 (ang hp).1
    (ang hp).2 (h.self 0) (h.self 1) (h.self 2) (h.angle 0 1 (by decide))
    (h.angle 0 2 (by decide)) (h.angle 1 2 (by decide)) (hT.pos 0)
    (hT.zero 1 0 (by decide)) (hT.zero 2 0 (by decide))
  have hopen : IsOpen {z | ∀ i, 0 < wall (n i) z} := by
    rw [Set.setOf_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_wall _)
  have hTpos := hypArea_pos hopen ⟨o, ho⟩ (S := {z | 0 ≤ wall (n 0) z ∧ 0 ≤ wall (n 1) z ∧
    0 ≤ wall (n 2) z}) fun z hz => ⟨(hz 0).le, (hz 1).le, (hz 2).le⟩
  exact ENNReal.ofReal_pos.1 (hTpos.trans_le hTarea)

end QOU.BringsSurface.TriangleSurface
