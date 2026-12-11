import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.HypVolumePlacedShapeTet

/-!
# `HyperbolicManifoldVolume`, step 8 of 11: `quotientVolume_eq_sum_lob`

Split from `QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra (the
action of `SL(2, ℂ)`, the parabolic group) is in `QOU.Core.QuaternionPoincareExtension`;
the file's overview is in `HyperbolicManifoldVolume.lean`.

Archimedean step: T3 quotientVolume_eq_sum_lob
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

variable (Γ : Subgroup SL2C)

/-- **Volume of `H³/Γ` from an ideal-tetrahedron fundamental domain (Milnor form).** If
finitely many placed ideal tetrahedra, with acute angles summing to `π`, overlap only in
null sets and their union is a fundamental domain for `Γ`, then
`Vol(H³/Γ) = Σᵢ (Λ(αᵢ) + Λ(βᵢ) + Λ(γᵢ))` (each summand read in `ℝ≥0∞`). -/
theorem quotientVolume_eq_sum_lob [Countable Γ] {ι : Type*} [Fintype ι]
    (g : ι → SL2C) (t α β γ : ι → ℝ)
    (hα0 : ∀ i, 0 < α i) (hβ0 : ∀ i, 0 < β i) (hγ0 : ∀ i, 0 < γ i)
    (hα : ∀ i, α i < Real.pi / 2) (hβ : ∀ i, β i < Real.pi / 2) (hγ : ∀ i, γ i < Real.pi / 2)
    (hsum : ∀ i, α i + β i + γ i = Real.pi)
    (hdisj : Pairwise fun i j => AEDisjoint hypVolume
      (placedIdealTet (g i) (t i) (α i) (β i) (γ i)) (placedIdealTet (g j) (t j) (α j) (β j) (γ j)))
    (hD : IsFundamentalDomain Γ (⋃ i, placedIdealTet (g i) (t i) (α i) (β i) (γ i)) hypVolume) :
    quotientVolume Γ = ∑ i, ENNReal.ofReal (Lob (α i) + Lob (β i) + Lob (γ i)) := by
  rw [quotientVolume_eq_sum Γ _ (fun i => (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet)
    hdisj hD]
  exact Finset.sum_congr rfl fun i _ =>
    hypVolume_placedIdealTet (g i) (t i) (hα0 i) (hβ0 i) (hγ0 i) (hα i) (hβ i) (hγ i) (hsum i)

end QOU.Archimedean.HyperbolicManifoldVolume
