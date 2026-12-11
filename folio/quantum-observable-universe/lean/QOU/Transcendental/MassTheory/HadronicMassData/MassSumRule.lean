import QOU.MassTheory.HadronicMass
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Transcendental.MassTheory.HadronicMassData.Row3DeuteronFormula
import QOU.Transcendental.MassTheory.HadronicMassData.Row4BindingFromSkein
import QOU.Transcendental.MassTheory.HadronicMassData.PairSkeinDenomHypothesisFalse

/-!
# `mass_sum_rule`

One link of `QOU.Transcendental.MassTheory.HadronicMassData`:
QOU.HadronicMass — measured-value record and real-power checks (behind the cut).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 mass_sum_rule
-/

open QOU.MassDerivation QOU.KnotRegistry
open QOU.KnotTheory hiding vol_figure_eight

namespace QOU.HadronicMass

/-! ## Section 1: NIST CODATA 2022 Experimental Constants

All values from the 2022 CODATA adjustment of the fundamental physical constants.
Ref: https://physics.nist.gov/cuu/Constants/
Ref: https://physics.nist.gov/cuu/pdf/wall_2022.pdf -/

/-- **Mass sum rule**: `m_D + ΔE = m_p + m_n`.
    The deuteron mass plus the binding energy equals the sum of
    constituent nucleon masses. -/
theorem mass_sum_rule :
    deuteron_topological + binding_energy_QOU =
      proton_topological + neutron_topological := by
  unfold deuteron_topological
  ring

/-! ## Section 7: Connection to Substrate Parameter

These theorems connect the hadronic mass table back to the fundamental
topological mass formula `m = Vol(K) / ℏ_q²` and the derived
substrate parameter `q = 1.1097`. -/

end QOU.HadronicMass
