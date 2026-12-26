import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree
/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.RileyGluingPresentation
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedPresentationInjective
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoConditions

/-!
# Riley's holonomy of `5₂` is faithful

The edge cycles of the ideal triangulation of `5₂` follow from the one relation of the knot group
(`ftWord_hol`), and every element of the group is the holonomy of a closed walk of face
crossings (`ftReach_all`). By the presentation part of Poincaré's theorem
(`placed_presentation_injective`) such a walk has holonomy `1` in the group as soon as it has holonomy `1`
in `SL(2, ℂ)`.

Archimedean step: T3 rileyHolonomy₅₂_injective_free

-- Ref: [riley1975]; [ratcliffe] §11.2
-/

namespace QOU.Archimedean.KnotComplementPoincare

open QOU.Core.RileyGluingPresentation QOU.Core.RileyIdealTriangulations
open QOU.Core.RileyKnotGroups QOU.Core.RileyParabolicRepresentation QOU.Core.IdealGluingCycles
open QOU.Archimedean.KnotComplementVolume
open QOU.Core.QuaternionPoincare
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep

/-- **Riley's representation of the `5₂` group in `SL(2, ℂ)` is injective, and every element except `1` moves every
point of `ℍ³`.** -/
theorem rileyHolonomy₅₂_injective_free : Function.Injective (rileyHolonomy₅₂ hu₀) ∧
    ∀ g, g ≠ 1 → ∀ y ∈ upperHalf, 0 < dist (poincareExt (rileyHolonomy₅₂ hu₀ g) y) y := by
  have hr := PresentedGroup.one_of_mem (rels := {fiveTwoRelator}) (Set.mem_singleton _)
  simp only [fiveTwoRelator, map_mul, map_inv] at hr
  have hcyc := cycleCond_of_reps (ang := fun _ => (0 : ℤ)) (θ := 0)
    (p := fun f : Fin 3 × Fin 4 => ftWord (H := PresentedGroup {fiveTwoRelator}) (.of 0) (.of 1) f.1 f.2)
    ftGluing_wellFormed ftReps ftPeriod 7 ftGluing_cover (fun r => by
      have hle : ftPeriod r ≤ 7 := by fin_cases r <;> decide
      exact ⟨by fin_cases r <;> decide, ftGluing_period r,
        fun m h0 hN => ftGluing_minimal r ⟨m, hN.trans_le hle⟩ h0 hN,
        by simp [cycleSum], ftWord_hol hr r⟩)
  obtain ⟨hinj, hr⟩ := placed_presentation_injective D52 D52_conditions _ _ (fun i k => ftWord_map hu₀ i k)
    (ftWord_partner _ _) (fun f hf => by
      obtain ⟨N, h1, h2, h3, -, h5⟩ := hcyc f hf
      exact ⟨N, h1, h2, h3, h5⟩) (ftReach_all (closure_pair _))
  exact ⟨hinj, fun g hg y hy => dist_pos.2 fun h => hg (hinj
    ((placed_free D52 D52_conditions (hr ▸ ⟨g, rfl⟩) hy h).trans (map_one _).symm))⟩

end QOU.Archimedean.KnotComplementPoincare
