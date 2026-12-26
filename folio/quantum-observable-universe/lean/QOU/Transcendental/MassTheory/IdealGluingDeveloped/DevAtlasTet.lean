import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Atlas

/-!
# The tetrahedra are hyperbolic in the charts: `devAtlas_isometry`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `devAtlas_isometry`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.HyperbolicVolume QOU.FluidDynamics

/-- **In the charts of the glued space, each tetrahedron is its ideal tetrahedron in `ℍ³`**, moved by an
isometry. -/
theorem devAtlas_isometry {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    {e : OpenPartialHomeomorph (GluedTets D) H3} (he : e ∈ devAtlas hC) (i : Fin n)
    (p : ClosedTet D i) (hp : Quot.mk _ ⟨i, p⟩ ∈ e.source) :
    ∃ g : H3 → H3, Isometry g ∧
      ∀ᶠ q in 𝓝 p, e (Quot.mk _ ⟨i, q⟩) = g (vecHomeo.symm q.1) := by
  obtain ⟨a, ha, h1⟩ := he _ hp
  obtain ⟨h, hr, rfl⟩ := exists_devSec_eq hC p a ha
  refine ⟨_, isometry_poincareExt h, ?_⟩
  filter_upwards [(continuous_devSec hr).continuousAt.eventually h1] with q hq
  rw [devProj_devSec hC hr q] at hq
  rw [hq]
  refine congrArg vecHomeo.symm (Subtype.ext ?_)
  simp only [Homeomorph.apply_symm_apply]
  rfl

end QOU.Archimedean.IdealPoincareGlobalStep
