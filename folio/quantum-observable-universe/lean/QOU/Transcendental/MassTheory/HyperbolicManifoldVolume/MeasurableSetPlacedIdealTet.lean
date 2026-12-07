import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEqSum

/-!
# `HyperbolicManifoldVolume`, step 5 of 11: `measurableSet_placedIdealTet`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 measurableSet_placedIdealTet
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **An ideal tetrahedron placed by `g ∈ SL(2, ℂ)`**: the image under the Poincaré
extension of `g` of Milnor's normalized ideal tetrahedron with vertex `∞` and dihedral
angles `(α, β, γ)` — the chimney over the triangle inscribed in the unit circle
(`IdealTetEqChimney.idealTet_eq_chimney` identifies that chimney with the ideal
tetrahedron with those four vertices). Every ideal tetrahedron arises this way, since
`SL(2, ℂ)` is transitive on triples of points at infinity. -/
noncomputable def placedIdealTet (g : SL2C) (t α β γ : ℝ) : Set (Fin 3 → ℝ) :=
  poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) '' chimney (inscribedTriangle 1 t α β γ) 1

theorem measurableSet_placedIdealTet (g : SL2C) (t α β γ : ℝ) :
    MeasurableSet (placedIdealTet g t α β γ) :=
  (isVolumeIsometry_poincareExt g.2).measurableSet_image
    (measurableSet_chimney (measurableSet_inscribedTriangle 1 t α β γ) 1)
    (chimney_subset_upperHalfSpace _ _)

end QOU.Archimedean.HyperbolicManifoldVolume
