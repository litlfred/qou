import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVertices

/-!
# `KnotComplementPoincare`: the hypotheses of Poincaré's theorem for `4₁`

Split from `QOU.Transcendental.MassTheory.KnotComplementPoincare` so that each module
carries one archimedean step (strangler ratchet `transcendental-per-theorem`,
`qou-lean-rules` §7e). The face pairings, edge holonomies, generator words, vertex and cusp
algebra are stated over any commutative ring in `QOU.Core.RileyPoincareWords`; the overview
is in `KnotComplementPoincare.lean`.

Archimedean step: T3 D41_conditions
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

/-- **The `4₁` hypotheses of Poincaré's theorem hold** (all proved). The angle sums `2π`
are the archimedean input; face pairings, edge holonomies, the cusp potential and the
generator words are the ring statements of `QOU.Core.RileyPoincareWords` at `ω ∈ ℂ`. -/
theorem D41_conditions : D41.Conditions := by
  have s0 : cycleSum figGluing D41.angleOf (figReps 0) (figPeriod 0) = 2 * Real.pi := by
    rw [cycleSum_eq, show figPeriod 0 = 6 from rfl, figGluing_keys_0]
    simp [PlacedIdealGluing.angleOf, D41]
    ring
  have s1 : cycleSum figGluing D41.angleOf (figReps 1) (figPeriod 1) = 2 * Real.pi := by
    rw [cycleSum_eq, show figPeriod 1 = 6 from rfl, figGluing_keys_1]
    simp [PlacedIdealGluing.angleOf, D41]
    ring
  have s2 : cycleSum figGluing D41.angleOf (figReps 2) (figPeriod 2) = 2 * Real.pi := by
    rw [cycleSum_eq, show figPeriod 2 = 6 from rfl, figGluing_keys_2]
    simp [PlacedIdealGluing.angleOf, D41]
    ring
  have s3 : cycleSum figGluing D41.angleOf (figReps 3) (figPeriod 3) = 2 * Real.pi := by
    rw [cycleSum_eq, show figPeriod 3 = 6 from rfl, figGluing_keys_3]
    simp [PlacedIdealGluing.angleOf, D41]
    ring
  have hedge : ∀ r : Fin 4, D41.EdgeProp (figReps r) (figPeriod r) := by
    intro r
    have hmin : ∀ m, 0 < m → m < figPeriod r → figGluing.next^[m] (figReps r) ≠ figReps r := by
      intro m h0 hN
      have hle : figPeriod r ≤ 6 := by fin_cases r <;> decide
      exact figGluing_minimal r ⟨m, by omega⟩ h0 hN
    have hhol := figHol omega_sq_add r
    fin_cases r
    · exact ⟨by decide, figGluing_period 0, hmin, s0, hhol⟩
    · exact ⟨by decide, figGluing_period 1, hmin, s1, hhol⟩
    · exact ⟨by decide, figGluing_period 2, hmin, s2, hhol⟩
    · exact ⟨by decide, figGluing_period 3, hmin, s3, hhol⟩
  exact
  { wellFormed := figGluing_wellFormed
    α_pos := fun _ => by simp [D41]; positivity
    β_pos := fun _ => by simp [D41]; positivity
    γ_pos := fun _ => by simp [D41]; positivity
    angle_sum := fun _ => by simp [D41]; ring
    vertex_spec := D41_vertex_spec
    pair_partner := pairW41_partner omega
    pair_vertex := fun i k m hm => ⟨figScal omega i k m, by
      show ((pairW41 omega i k : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) *ᵥ _ = _
      rw [coe_pairW41]; exact figFace omega_sq_add i k m hm⟩
    edge := cycleCond_of_reps figGluing_wellFormed figReps figPeriod 6 figGluing_cover hedge
    cusp := ⟨figPsi omega, fun i m => (figPsi_isUnit omega_sq_add i m).ne_zero,
      fun i k m c hm hc => by
        have h1 := figFace omega_sq_add i k m hm
        change ((pairW41 omega i k : SL2C) : Matrix (Fin 2) (Fin 2) ℂ) *ᵥ _ = _ at hc
        rw [coe_pairW41] at hc
        have : c = figScal omega i k m :=
          QOU.Core.RileyPoincareWords.smul_cancel (figV_form _ _ _) (hc.symm.trans h1)
        subst this
        exact figCusp omega_sq_add i k m hm⟩
    connected := by
      intro i
      fin_cases i
      · exact ⟨1, .base⟩
      · exact ⟨_, .step 0 .base⟩
    consistent := fun i k => pairW41_mem omega (figGens_mem omega).1 (figGens_mem omega).2 i k }

end QOU.Archimedean.KnotComplementPoincare
