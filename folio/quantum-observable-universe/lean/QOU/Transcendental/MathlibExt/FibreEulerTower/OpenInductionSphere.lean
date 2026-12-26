import QOU.Transcendental.MathlibExt.FibreEulerTower.OpenInductionGtri
import QOU.Transcendental.MathlibExt.SphereEuler

/-!
# A sphere has open induction

**Why.** It is homeomorphic to the boundary of a simplex
(`MathlibExt.SimplexBoundarySphere.nonempty_homeomorph_sphere`), which is triangulated.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric CentralExtension.Cech CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

/-- The unit sphere of `ℝᵈ⁺¹` has open induction. -/
theorem openInduction_sphere (d : ℕ) :
    OpenInduction (sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1) := by
  obtain ⟨e⟩ := MathlibExt.SimplexBoundarySphere.nonempty_homeomorph_sphere d
  let T : GTri (Real4 (K := ℝ) (MathlibExt.SphereFaceCount.properFaces d)) :=
    { T := ⟨Fin (d + 2), MathlibExt.SphereFaceCount.properFaces d, Homeomorph.refl _⟩
      P := fun w => Pi.single w 1
      hP := fun q => by
        funext i
        change q.1 i = _
        simp [Pi.single_apply] }
  exact (openInduction_gtri T).of_homeomorph e

end MathlibExt.FibreEulerTower

end
