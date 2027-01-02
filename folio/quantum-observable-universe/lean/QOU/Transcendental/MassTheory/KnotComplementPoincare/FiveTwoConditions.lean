import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoVertices
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoAngleRelation

/-!
# `KnotComplementPoincare`: the hypotheses of Poincaré's theorem for `5₂`

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T3 D52_conditions
-/

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.style.longLine false

namespace QOU.Archimedean.KnotComplementPoincare

open MeasureTheory Set Matrix
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.RileyParabolicRepresentation
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementVolume _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

/-- **The `5₂` hypotheses of Poincaré's theorem hold** (all proved). The angle input is
`α + β + γ = π` and `2α + 3β = 2π` at the shape `y₁`; face pairings, edge holonomies, the
cusp potential and connectivity are the ring statements of `QOU.Core.RileyPoincareWords`
at `u₀ ∈ ℂ`. -/
theorem D52_conditions : D52.Conditions := by
  have s0 : cycleSum ftGluing D52.angleOf (ftReps 0) (ftPeriod 0) = 2 * Real.pi := by
    rw [cycleSum_eq, show ftPeriod 0 = 7 from rfl, ftGluing_keys_0]
    simp [PlacedIdealGluing.angleOf, D52]
    linarith [QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum, fiveTwo_two_alpha_three_beta]
  have s1 : cycleSum ftGluing D52.angleOf (ftReps 1) (ftPeriod 1) = 2 * Real.pi := by
    rw [cycleSum_eq, show ftPeriod 1 = 6 from rfl, ftGluing_keys_1]
    simp [PlacedIdealGluing.angleOf, D52]
    linarith [QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum, fiveTwo_two_alpha_three_beta]
  have s2 : cycleSum ftGluing D52.angleOf (ftReps 2) (ftPeriod 2) = 2 * Real.pi := by
    rw [cycleSum_eq, show ftPeriod 2 = 7 from rfl, ftGluing_keys_2]
    simp [PlacedIdealGluing.angleOf, D52]
    linarith [QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum, fiveTwo_two_alpha_three_beta]
  have s3 : cycleSum ftGluing D52.angleOf (ftReps 3) (ftPeriod 3) = 2 * Real.pi := by
    rw [cycleSum_eq, show ftPeriod 3 = 6 from rfl, ftGluing_keys_3]
    simp [PlacedIdealGluing.angleOf, D52]
    linarith [QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum, fiveTwo_two_alpha_three_beta]
  have s4 : cycleSum ftGluing D52.angleOf (ftReps 4) (ftPeriod 4) = 2 * Real.pi := by
    rw [cycleSum_eq, show ftPeriod 4 = 5 from rfl, ftGluing_keys_4]
    simp [PlacedIdealGluing.angleOf, D52]
    linarith [QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum, fiveTwo_two_alpha_three_beta]
  have s5 : cycleSum ftGluing D52.angleOf (ftReps 5) (ftPeriod 5) = 2 * Real.pi := by
    rw [cycleSum_eq, show ftPeriod 5 = 5 from rfl, ftGluing_keys_5]
    simp [PlacedIdealGluing.angleOf, D52]
    linarith [QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum, fiveTwo_two_alpha_three_beta]
  have hedge : ∀ r : Fin 6, D52.EdgeProp (ftReps r) (ftPeriod r) := by
    intro r
    have hmin : ∀ m, 0 < m → m < ftPeriod r → ftGluing.next^[m] (ftReps r) ≠ ftReps r := by
      intro m h0 hN
      have hle : ftPeriod r ≤ 7 := by fin_cases r <;> decide
      exact ftGluing_minimal r ⟨m, by omega⟩ h0 hN
    have hhol := ftHol hu₀ r
    fin_cases r
    · exact ⟨by decide, ftGluing_period 0, hmin, s0, hhol⟩
    · exact ⟨by decide, ftGluing_period 1, hmin, s1, hhol⟩
    · exact ⟨by decide, ftGluing_period 2, hmin, s2, hhol⟩
    · exact ⟨by decide, ftGluing_period 3, hmin, s3, hhol⟩
    · exact ⟨by decide, ftGluing_period 4, hmin, s4, hhol⟩
    · exact ⟨by decide, ftGluing_period 5, hmin, s5, hhol⟩
  exact
  { wellFormed := ftGluing_wellFormed
    α_pos := fun _ => (arg_mem_Ioo_of_im_pos _ QOU.Knot.FiveTwoVolume.fiveTwoShape_im_pos).1
    β_pos := fun _ => (arg_mem_Ioo_of_im_pos _
      (tet_im_pos _ QOU.Knot.FiveTwoVolume.fiveTwoShape_im_pos).1).1
    γ_pos := fun _ => (arg_mem_Ioo_of_im_pos _
      (tet_im_pos _ QOU.Knot.FiveTwoVolume.fiveTwoShape_im_pos).2).1
    angle_sum := fun _ => QOU.Knot.FiveTwoVolume.fiveTwoShape_angles_sum
    vertex_spec := D52_vertex_spec
    pair_partner := pairW52_partner u₀
    pair_vertex := fun i k m hm => ⟨ftScal u₀ i k m, by
      show ((pairW52 u₀ i k : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) *ᵥ _ = _
      rw [coe_pairW52]; exact ftFace hu₀ i k m hm⟩
    edge := cycleCond_of_reps ftGluing_wellFormed ftReps ftPeriod 7 ftGluing_cover hedge
    cusp := ⟨ftPsi u₀, fun i m => (ftPsi_isUnit hu₀ i m).ne_zero, fun i k m c hm hc => by
      have h1 := ftFace hu₀ i k m hm
      change ((pairW52 u₀ i k : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) *ᵥ _ = _ at hc
      rw [coe_pairW52] at hc
      have : c = ftScal u₀ i k m :=
        QOU.Core.RileyPoincareWords.smul_cancel (ftV_form _ _ _) (hc.symm.trans h1)
      subst this
      exact ftCusp hu₀ i k m hm⟩
    connected := fun i => ⟨1, ftReach_from_zero u₀ i⟩
    consistent := fun i k => by
      have hr := ftReach_to_zero u₀ _ _ (Reach.step k (ftReach_from_zero u₀ i))
      have := Subgroup.inv_mem _ (Subgroup.subset_closure hr)
      simp at this
      exact this }

end QOU.Archimedean.KnotComplementPoincare
