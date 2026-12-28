import QOU.Transcendental.BringsSurface.TriangleSurface.Courant
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsCompact
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Touch.JoinedInOfTouch
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.ExistsIsTriangle
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaTriangleLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Rotation.RotationEq
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ComponentEq
import MathlibExt.CoxeterChamber.TwoInvolutions
import QOU.Transcendental.BringsSurface.TriangleSurface.FromCourant.AreaLeOfCourant

/-!
# Fortier Bourque–Petri, Lemma 9.2, from Courant's theorem

Archimedean step: T3 `noOneDimensionalRep_of_courant`
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TriangleSurface

open UpperHalfPlane MathlibExt.UpperHalfPlaneWall MathlibExt.CoxeterChamber
open scoped MatrixGroups

/-- **Fortier Bourque–Petri, Lemma 9.2**, from Courant's nodal domain theorem for the first
eigenvalue. -/
theorem noOneDimensionalRep_of_courant (hC : CourantTwoDomains) : NoOneDimensionalRep := by
  rintro p q r hp hpq hqr Λ hΛ D hD harea l hl ⟨f, hf, hchar⟩
  have hq : 2 ≤ q := hp.trans hpq
  have hr : 2 ≤ r := hq.trans hqr
  have h1 := harea.trans (area_le_of_courant hC hp hpq hqr hΛ hD hl hf hchar)
  obtain ⟨-, -, Γ, hΓ, -⟩ := hΛ
  have hδ := hΓ.angle_sum hp hq hr
  have hr0 : (0 : ℝ) < r := by positivity
  have e1 : ∀ t : ℝ, t * Real.pi * r * (1 - 1 / p - 1 / q - 1 / r) =
      t * (r * (Real.pi - Real.pi / r - Real.pi / q - Real.pi / p)) := by intro t; ring
  have h2 := mul_pos hr0 hδ
  rw [e1, e1, ENNReal.ofReal_le_ofReal_iff (by positivity)] at h1
  linarith

end QOU.BringsSurface.TriangleSurface
