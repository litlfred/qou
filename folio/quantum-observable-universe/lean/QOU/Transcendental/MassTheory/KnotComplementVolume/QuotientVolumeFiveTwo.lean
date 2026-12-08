import QOU.Transcendental.MassTheory.KnotComplementVolume.FiveTwoShapeAcute

/-!
# `KnotComplementVolume`, step 8 of 9: `quotientVolume_fiveTwo`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T3 quotientVolume_fiveTwo
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **The named hypothesis for `5₂`**: three placed ideal tetrahedra of shape `y₁`,
overlapping in null sets, form a fundamental domain for Riley's group. No instance. -/
class FiveTwoFundamentalDomain {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) : Prop where
  exists_domain : ∃ (g : Fin 3 → SL2C) (t : Fin 3 → ℝ),
    (Pairwise fun i j => AEDisjoint hypVolume
      (placedShapeTet (g i) (t i) QOU.Knot.FiveTwoVolume.fiveTwoShape)
      (placedShapeTet (g j) (t j) QOU.Knot.FiveTwoVolume.fiveTwoShape)) ∧
    IsFundamentalDomain (rileyGroup₅₂ hu)
      (⋃ i, placedShapeTet (g i) (t i) QOU.Knot.FiveTwoVolume.fiveTwoShape) hypVolume

open QOU.Knot.FiveTwoVolume in
/-- **`Vol(5₂)`, conditional on the named fundamental domain.** The volume of
`H³/rileyGroup₅₂` is `VOL_5_2 = 3 D(y₁)`. -/
theorem quotientVolume_fiveTwo {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0)
    [h : FiveTwoFundamentalDomain hu] :
    quotientVolume (rileyGroup₅₂ hu) = ENNReal.ofReal VOL_5_2 := by
  obtain ⟨g, t, hdisj, hD⟩ := h.exists_domain
  obtain ⟨h1, h2, h3⟩ := fiveTwoShape_acute
  rw [quotientVolume_eq_sum_D (rileyGroup₅₂ hu) g t (fun _ => fiveTwoShape)
    (fun _ => fiveTwoShape_im_pos) (fun _ => h1) (fun _ => h2) (fun _ => h3) hdisj hD]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, VOL_5_2, nsmul_eq_mul,
    ENNReal.ofReal_mul (by norm_num)]
  norm_num

end QOU.Archimedean.KnotComplementVolume
