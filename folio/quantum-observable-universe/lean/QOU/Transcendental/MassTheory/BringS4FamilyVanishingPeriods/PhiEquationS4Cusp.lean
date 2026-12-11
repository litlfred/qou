import QOU.Transcendental.MassTheory.BringDegenerationVanishingPeriods
import QOU.MassTheory.BringS4LegendreFamily

/-!
# `phi_equation_s4_cusp`

One link of `QOU.Transcendental.MassTheory.BringS4FamilyVanishingPeriods`:
Vanishing periods at the cusps of the `S₄` family through Bring's curve.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 phi_equation_s4_cusp
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BringS4FamilyVanishingPeriods

open PhiVanishingCyclePeriod HeatKernelLeadingCoeffGaussian
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.MassTheory.BringMaximalDegeneration QOU.MassTheory.BringS4LegendreFamily
open BringDegenerationVanishingPeriods

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- The three boundary points of the `S₄` family, as cusp counts. -/
def IsS4Cusp (d : CuspCounts) : Prop :=
  d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] ∨
    d = cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3] ∨
    d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1]

/-- **The Φ equation at every cusp of the `S₄` family** (an equation, not `GermPeriodShare`),
conditional on the cited Harris–Mumford bridge. -/
theorem phi_equation_s4_cusp (Γ : StableGraph V H) (d : CuspCounts) (hd : IsS4Cusp d)
    (B : AdmissibleBridge Γ d) (t : ℝ) (ht : 0 < t) :
    (channelCount : ℝ) * (1 / ‖graphPeriodSum Γ‖) = leadingCoeff t := by
  obtain ⟨hT, hg, hb⟩ := s4_cusp_totallyDegenerate Γ d hd B
  exact (phi_equation_iff_arithGenus Γ hT (by rw [hb]; norm_num) t ht).mpr hg

end BringS4FamilyVanishingPeriods
end QOU.Archimedean
