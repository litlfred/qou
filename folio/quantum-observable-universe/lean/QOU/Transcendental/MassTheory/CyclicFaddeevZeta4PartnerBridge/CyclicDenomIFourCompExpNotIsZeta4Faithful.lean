import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge.CyclicFaddeevPhiCompExpIsZeta4FaithfulIff
import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
import QCalculus.FaddeevPhiFibreBranch
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import Mathlib.Tactic.IntervalCases

/-!
# `CyclicFaddeevZeta4PartnerBridge`, step 3 of 7: `cyclicDenom_I_four_comp_exp_not_isZeta4Faithful`

Split from `QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cyclicDenom_I_four_comp_exp_not_isZeta4Faithful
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


/-- **Concrete Non-Faithfulness of Bare `cyclicDenom Complex.I (exp z) 4` (`1 - exp(4z)`):** -/
theorem cyclicDenom_I_four_comp_exp_not_isZeta4Faithful :
    ¬ IsZeta4Faithful (fun z => cyclicDenom Complex.I (Complex.exp z) 4) := by
  letI : CyclicFaddeevPhi Complex.I 4 (fun w => cyclicDenom Complex.I w 4) := cyclicFaddeevPhi_I_four
  rw [cyclicFaddeevPhi_comp_exp_isZeta4Faithful_iff (D := fun w => cyclicDenom Complex.I w 4)]
  intro hall
  have h1 := hall (1 : ℂ)
  rw [cyclicDenom_I_four_eq, ← Complex.exp_nat_mul] at h1
  have hexp : Complex.exp ((4 : ℕ) * (1 : ℂ)) = ((Real.exp 4 : ℝ) : ℂ) := by
    push_cast
    rw [mul_one]
  rw [hexp] at h1
  have hre := congr_arg Complex.re h1
  simp only [Complex.sub_re, Complex.one_re, Complex.ofReal_re, Complex.zero_re] at hre
  have hgt : (1 : ℝ) < Real.exp 4 := Real.one_lt_exp_iff.mpr (by norm_num)
  linarith


end QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
