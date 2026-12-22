import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge.VModelMulCyclicDenomIFourIsZeta4Faithful
import QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
import QCalculus.FaddeevPhiFibreBranch
import QCalculus.CyclicFaddeevZeta4RingBridge
import QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner
import Mathlib.Tactic.IntervalCases

/-!
# `CyclicFaddeevZeta4PartnerBridge`, step 6 of 7: `vModel_mul_cyclicDilog_I_four_isZeta4Faithful`

Split from `QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vModel_mul_cyclicDilog_I_four_isZeta4Faithful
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


/-- Concrete `IsZeta4Faithful` witness for `vModel z * cyclicDilog Complex.I (exp z) 4`
(coupling the reciprocal cyclic dilogarithm `(e^z; i)₄⁻¹` to `vModel`). -/
theorem vModel_mul_cyclicDilog_I_four_isZeta4Faithful :
    IsZeta4Faithful (fun z => vModel z * cyclicDilog Complex.I (Complex.exp z) 4) := by
  have hper : ∀ z : ℂ,
      cyclicDilog Complex.I (Complex.exp (zeta4Rot z)) 4 =
        cyclicDilog Complex.I (Complex.exp z) 4 := fun z => by
    rw [exp_zeta4_eigen z]
    exact cyclicDilog_shift (by decide) isPrimitiveRoot_I_four (Complex.exp z)
  have hper2 : ∀ z : ℂ,
      cyclicDilog Complex.I (Complex.exp (zeta4Rot (zeta4Rot z))) 4 =
        cyclicDilog Complex.I (Complex.exp z) 4 := fun z => by rw [hper, hper]
  have hper3 : ∀ z : ℂ,
      cyclicDilog Complex.I (Complex.exp (zeta4Rot (zeta4Rot (zeta4Rot z)))) 4 =
        cyclicDilog Complex.I (Complex.exp z) 4 := fun z => by rw [hper, hper2]
  obtain ⟨horb, hsign⟩ := vModel_isZeta4Faithful
  refine ⟨fun z => ?_, fun z => ?_⟩
  · dsimp only
    rw [hper z, hper2 z, hper3 z]
    linear_combination cyclicDilog Complex.I (Complex.exp z) 4 * horb z
  · dsimp only
    rw [hper z, hper2 z, hper3 z]
    linear_combination cyclicDilog Complex.I (Complex.exp z) 4 * hsign z


end QOU.Transcendental.MassTheory.CyclicFaddeevZeta4PartnerBridge
