import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree
/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.RileyGluingPresentation
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedPresentationInjective
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightConditions

/-!
# Riley's holonomy of `4₁` is faithful

The edge cycles of the ideal triangulation of `4₁` follow from the one relation of the knot group
(`figWord_hol`), and every element of the group is the holonomy of a closed walk of face
crossings (`figReach_all`). By the presentation part of Poincaré's theorem
(`placed_presentation_injective`) such a walk has holonomy `1` in the group as soon as it has holonomy `1`
in `SL(2, ℂ)`.

Archimedean step: T3 rileyHolonomy₄₁_injective_free

-- Ref: [riley1975]; [ratcliffe] §11.2
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.RileyGluingPresentation QOU.Core.RileyIdealTriangulations
open QOU.Core.RileyKnotGroups QOU.Core.RileyParabolicRepresentation QOU.Core.IdealGluingCycles
open QOU.Archimedean.KnotComplementVolume
open QOU.Core.QuaternionPoincare
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep

/-- **Riley's representation of the `4₁` group in `SL(2, ℂ)` is injective, and every element except `1` moves every
point of `ℍ³`.** -/
theorem rileyHolonomy₄₁_injective_free : Function.Injective (rileyHolonomy₄₁Of omega_sq_add) ∧
    ∀ g, g ≠ 1 → ∀ y ∈ upperHalf, 0 < dist (poincareExt (rileyHolonomy₄₁Of omega_sq_add g) y) y := by
  have hr := PresentedGroup.one_of_mem (rels := {figureEightRelator}) (Set.mem_singleton _)
  simp only [figureEightRelator, map_mul, map_inv] at hr
  have hcyc := cycleCond_of_reps (ang := fun _ => (0 : ℤ)) (θ := 0)
    (p := fun f : Fin 2 × Fin 4 => figWord (H := PresentedGroup {figureEightRelator}) (.of 0) (.of 1) f.1 f.2)
    figGluing_wellFormed figReps figPeriod 6 figGluing_cover (fun r => by
      have hle : figPeriod r ≤ 6 := by fin_cases r <;> decide
      exact ⟨by fin_cases r <;> decide, figGluing_period r,
        fun m h0 hN => figGluing_minimal r ⟨m, hN.trans_le hle⟩ h0 hN,
        by simp [cycleSum], figWord_hol hr r⟩)
  obtain ⟨hinj, hr⟩ := placed_presentation_injective D41 D41_conditions _ _ (fun i k => figWord_map omega_sq_add i k)
    (figWord_partner _ _) (fun f hf => by
      obtain ⟨N, h1, h2, h3, -, h5⟩ := hcyc f hf
      exact ⟨N, h1, h2, h3, h5⟩) (figReach_all (closure_pair _))
  exact ⟨hinj, fun g hg y hy => dist_pos.2 fun h => hg (hinj
    ((placed_free D41 D41_conditions (hr ▸ ⟨g, rfl⟩) hy h).trans (map_one _).symm))⟩

end QOU.Archimedean.KnotComplementPoincare
