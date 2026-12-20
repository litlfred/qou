import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
import QCalculus.FaddeevPhiFibreBranch
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import Mathlib.Tactic.IntervalCases

/-!
# `CyclicFaddeevZeta4PartnerBridge`, step 2 of 7: `cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff`

Split from `QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff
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


/-- **Falsifier on Bare `CyclicFaddeevPhi` Pullbacks (`qou-ztod`):**
For any `D : ℂ → ℂ` satisfying `[CyclicFaddeevPhi Complex.I 4 D]`, the pullback `z ↦ D(exp z)`
is `IsZeta4Faithful` if and only if `D(exp z) = 0` for all `z : ℂ`. -/
theorem cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff
    {D : ℂ → ℂ} [CyclicFaddeevPhi Complex.I 4 D] :
    IsZeta4Faithful (fun z => D (Complex.exp z)) ↔ ∀ z : ℂ, D (Complex.exp z) = 0 := by
  letI : CyclicFaddeevPhiRing Complex.I 4 D := cyclicFaddeevPhi_I_to_ring
  have hreg : IsLeftRegular (4 : ℂ) := mul_right_injective₀ (by norm_num : (4 : ℂ) ≠ 0)
  rw [isZeta4Faithful_iff_map]
  exact (cyclicFaddeevPhiFour_orbit_and_falsifier (D := D) exp_zeta4_eigen).2.2.2 hreg


end QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
