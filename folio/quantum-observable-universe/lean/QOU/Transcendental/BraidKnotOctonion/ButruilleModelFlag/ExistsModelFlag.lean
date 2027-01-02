import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.Stabiliser

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 4 of 9: `exists_modelFlag`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.exists_modelFlag`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- **The model `SU(3)/U(1)²`**: `SU(3)` acts transitively by automorphisms on the flag manifold,
with stabiliser the diagonal torus. -/
noncomputable def modelFlag : HomogeneousModel (SU 3) torusSU3 :=
  tensorsNK.model torusSU3 stabiliser

/-- The flag manifold is a homogeneous strict nearly Kähler 6-manifold of `SU(3)`, with stabiliser
the diagonal torus. -/
theorem exists_modelFlag :
    ∃ P : HomogeneousModel (SU 3) torusSU3, Nonempty (P.X.M ≃ₜ SU 3 ⧸ torusSU3) :=
  ⟨modelFlag, ⟨Homeomorph.refl (SU 3 ⧸ torusSU3)⟩⟩

end QOU.Eightfold.ButruilleNK.Flag
