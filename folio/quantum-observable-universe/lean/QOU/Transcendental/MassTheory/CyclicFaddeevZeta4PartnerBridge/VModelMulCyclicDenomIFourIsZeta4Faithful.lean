import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge.VModelMulCyclicFaddeevPhiIsZeta4Faithful
import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
import QCalculus.FaddeevPhiFibreBranch
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import Mathlib.Tactic.IntervalCases

/-!
# `CyclicFaddeevZeta4PartnerBridge`, step 5 of 7: `vModel_mul_cyclicDenom_I_four_isZeta4Faithful`

Split from `QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vModel_mul_cyclicDenom_I_four_isZeta4Faithful
-/

set_option autoImplicit false


namespace QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge

open Complex
open CyclicQuantumDilog (cyclicDenom cyclicDilog cyclicDilog_shift)
open QOU.QBeta.FaddeevPhiFibreBranch (CyclicFaddeevPhi cyclicFaddeevPhi_cyclic
  cyclicFaddeevPhi_cyclic_carrier_eq)
open QOU.QBeta.CyclicFaddeevZeta4RingBridge (CyclicFaddeevPhiRing IsZeta4FaithfulMap
  cyclicFaddeevPhiFour_orbit_and_falsifier zeta4Faithful_mul_cyclicFaddeevPhiFour)
open QOU.Mass.ComplexVolumeZeta4Partner (vModel zeta4Rot IsZeta4Faithful
  vModel_isZeta4Faithful exp_zeta4_eigen SingleFrakVAssembly)


/-- Concrete `IsZeta4Faithful` witness for `vModel z * cyclicDenom Complex.I (exp z) 4`. -/
theorem vModel_mul_cyclicDenom_I_four_isZeta4Faithful :
    IsZeta4Faithful (fun z => vModel z * cyclicDenom Complex.I (Complex.exp z) 4) :=
  @vModel_mul_cyclicFaddeevPhi_isZeta4Faithful
    (fun w => cyclicDenom Complex.I w 4) cyclicFaddeevPhi_I_four


end QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
