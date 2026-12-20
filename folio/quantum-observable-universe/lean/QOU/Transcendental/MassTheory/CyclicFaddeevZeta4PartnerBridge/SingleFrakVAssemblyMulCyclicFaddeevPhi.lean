import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge.VModelMulCyclicDilogIFourIsZeta4Faithful
import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
import QCalculus.FaddeevPhiFibreBranch
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import Mathlib.Tactic.IntervalCases

/-!
# `CyclicFaddeevZeta4PartnerBridge`, step 7 of 7: `singleFrakVAssembly_mul_cyclicFaddeevPhi`

Split from `QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 singleFrakVAssembly_mul_cyclicFaddeevPhi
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


/-- **Twisting `SingleFrakVAssembly` by Any `N = 4` `CyclicFaddeevPhi` Carrier:** -/
theorem singleFrakVAssembly_mul_cyclicFaddeevPhi
    {K : Type*} {frakV : K → ℂ → ℂ} [A : SingleFrakVAssembly K frakV]
    {D : ℂ → ℂ} [CyclicFaddeevPhi Complex.I 4 D] :
    SingleFrakVAssembly K (fun k z => frakV k z * D (Complex.exp z)) where
  faithful k := by
    letI : CyclicFaddeevPhiRing Complex.I 4 D := cyclicFaddeevPhi_I_to_ring
    rw [isZeta4Faithful_iff_map]
    exact zeta4Faithful_mul_cyclicFaddeevPhiFour exp_zeta4_eigen (A.faithful k)


end QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
