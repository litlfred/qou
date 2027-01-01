import QOU.Transcendental.BringsSurface.TriangleSurface.Courant
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsCompact
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Touch.JoinedInOfTouch
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.ExistsIsTriangle
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaTriangleLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Rotation.RotationEq
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ComponentEq
import MathlibExt.CoxeterChamber.TwoInvolutions
import QOU.Transcendental.BringsSurface.TriangleSurface.FromCourant.NoOneDimensionalRepOfCourant

/-!
# Fortier Bourque–Petri, Lemma 9.2, from Courant's theorem

Archimedean step: T3 `oneDimensionalRep_of_courant`
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TriangleSurface

open UpperHalfPlane MathlibExt.UpperHalfPlaneWall MathlibExt.CoxeterChamber
open scoped MatrixGroups

/-- **One-dimensional representations in the first eigenspace of a triangle surface.** Assume
Courant's nodal domain theorem for the first eigenvalue. If a one-dimensional real representation
of the group of orientation-preserving isometries occurs in the first eigenspace of a
`(p, q, r)`-triangle surface, then its area is at most `4πr(1 - 1/p - 1/q - 1/r)`. If the area is
at least `6πr(1 - 1/p - 1/q - 1/r)`, then no such representation occurs. -/
theorem oneDimensionalRep_of_courant (hC : CourantTwoDomains) :
    (∀ p q r : ℕ, 2 ≤ p → p ≤ q → q ≤ r → ∀ Λ, IsTriangleSurface p q r Λ →
      ∀ D, IsFundamentalSet Λ D → ∀ l, IsFirstEigenvalue Λ l → ∀ f, IsEigenfunction Λ l f →
      (∀ g ∈ Subgroup.normalizer (Λ : Set SL(2, ℝ)), ∃ c : ℝ, ∀ z, f (g • z) = c * f z) →
      area D ≤ ENNReal.ofReal (4 * Real.pi * r * (1 - 1 / p - 1 / q - 1 / r))) ∧
    NoOneDimensionalRep :=
  ⟨fun _ _ _ hp hpq hqr _ hΛ _ hD _ hl _ hf hchar =>
    area_le_of_courant hC hp hpq hqr hΛ hD hl hf hchar, noOneDimensionalRep_of_courant hC⟩

end QOU.BringsSurface.TriangleSurface
