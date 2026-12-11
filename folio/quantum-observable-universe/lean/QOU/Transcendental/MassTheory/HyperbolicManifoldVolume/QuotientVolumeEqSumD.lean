import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEqSumLob

/-!
# `HyperbolicManifoldVolume`, step 9 of 11: `quotientVolume_eq_sum_D`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 quotientVolume_eq_sum_D
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

variable (Γ : Subgroup SL2C)

/-- **Volume of `H³/Γ` from an ideal-tetrahedron fundamental domain (Bloch–Wigner form).**
`Vol(H³/Γ) = Σᵢ D(zᵢ)` when the fundamental domain is a union of placed ideal tetrahedra
of acute shapes `zᵢ`, overlapping only in null sets. -/
theorem quotientVolume_eq_sum_D [Countable Γ] {ι : Type*} [Fintype ι]
    (g : ι → SL2C) (t : ι → ℝ) (z : ι → ℂ) (hz : ∀ i, 0 < (z i).im)
    (hα : ∀ i, tetAngle₁ (z i) < Real.pi / 2) (hβ : ∀ i, tetAngle₂ (z i) < Real.pi / 2)
    (hγ : ∀ i, tetAngle₃ (z i) < Real.pi / 2)
    (hdisj : Pairwise fun i j => AEDisjoint hypVolume
      (placedShapeTet (g i) (t i) (z i)) (placedShapeTet (g j) (t j) (z j)))
    (hD : IsFundamentalDomain Γ (⋃ i, placedShapeTet (g i) (t i) (z i)) hypVolume) :
    quotientVolume Γ = ∑ i, ENNReal.ofReal (BlochWigner_lob (z i)) := by
  rw [quotientVolume_eq_sum Γ _ (fun i => (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet)
    hdisj hD]
  exact Finset.sum_congr rfl fun i _ =>
    hypVolume_placedShapeTet (g i) (t i) (hz i) (hα i) (hβ i) (hγ i)

end QOU.Archimedean.HyperbolicManifoldVolume
