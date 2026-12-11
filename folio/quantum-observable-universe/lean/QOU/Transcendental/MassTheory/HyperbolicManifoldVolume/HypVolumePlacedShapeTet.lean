import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.HypVolumePlacedIdealTet

/-!
# `HyperbolicManifoldVolume`, step 7 of 11: `hypVolume_placedShapeTet`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 hypVolume_placedShapeTet
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- The ideal tetrahedron of shape `z` (dihedral angles `arg z`, `arg 1/(1−z)`,
`arg (1 − 1/z)`), placed by `g`. -/
noncomputable def placedShapeTet (g : SL2C) (t : ℝ) (z : ℂ) : Set (Fin 3 → ℝ) :=
  placedIdealTet g t (tetAngle₁ z) (tetAngle₂ z) (tetAngle₃ z)

/-- **A placed ideal tetrahedron of acute shape `z` has volume `D(z)`** (Bloch–Wigner). -/
theorem hypVolume_placedShapeTet (g : SL2C) (t : ℝ) {z : ℂ} (hz : 0 < z.im)
    (hα : tetAngle₁ z < Real.pi / 2) (hβ : tetAngle₂ z < Real.pi / 2)
    (hγ : tetAngle₃ z < Real.pi / 2) :
    hypVolume (placedShapeTet g t z) = ENNReal.ofReal (BlochWigner_lob z) := by
  rw [placedShapeTet, placedIdealTet, hypVolume_poincareExt_image g.2
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 t _ _ _) 1)
    (chimney_subset_upperHalfSpace _ _)]
  exact QOU.Archimedean.IdealTetVolumeChimneyBridge.blochWigner_lob_eq_hypVolume_chimney
    z t hz hα hβ hγ

end QOU.Archimedean.HyperbolicManifoldVolume
