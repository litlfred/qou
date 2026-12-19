import QOU.Transcendental.MassTheory.HadronicMassData.PairSkeinDenomHypothesisFalse
import QOU.Transcendental.MassTheory.HadronicMassData
import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `HadronicMassData`, step 4 of 5: `mass_sum_rule`

Split from `QOU.Transcendental.MassTheory.HadronicMassData` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HadronicMassData.lean`, which holds step 1.

Archimedean step: T3 mass_sum_rule
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight
namespace QOU.HadronicMass

/-! ## Section 6: Cross-Row Consistency Checks -/

/-- **Mass sum rule**: `m_D + ΔE = m_p + m_n`.
    The deuteron mass plus the binding energy equals the sum of
    constituent nucleon masses. -/
theorem mass_sum_rule :
    deuteron_topological + binding_energy_QOU =
      proton_topological + neutron_topological := by
  unfold deuteron_topological
  ring

end QOU.HadronicMass
