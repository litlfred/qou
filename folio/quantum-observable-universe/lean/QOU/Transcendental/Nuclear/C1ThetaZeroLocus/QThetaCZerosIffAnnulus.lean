import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCFactorisationAnnulus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 7 of 14: `qThetaC_zeros_iff_annulus`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_zeros_iff_annulus
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **The zeros of `θ_P` in an open annulus are a finite set** — and the
factorisation names it: `a ∈ S` and `θ_P a = 0` are the same statement there,
because the multiplicities are positive and the cofactor never vanishes. -/
theorem qThetaC_zeros_iff_annulus (P : ℝ) (hP : 1 < P) (c d : ℝ) (hc : 0 < c) (hcd : c < d) :
    ∃ S : Finset ℂ, (∀ a ∈ S, c < ‖a‖ ∧ ‖a‖ < d) ∧
      ∀ z : ℂ, c < ‖z‖ → ‖z‖ < d → (qThetaC P z = 0 ↔ z ∈ S) := by
  obtain ⟨S, m, g, _, hgV, hmpos, hSb, hEq⟩ :=
    qThetaC_factorisation_annulus P hP c d hc hcd
  refine ⟨S, hSb, fun z hz1 hz2 => ⟨fun hzero => ?_, fun hzS => ?_⟩⟩
  · have hval : qThetaC P z = (∏ b ∈ S, (z - b) ^ (m b)) * g z := hEq ⟨hz1, hz2⟩
    rw [hzero] at hval
    have hprod : (∏ b ∈ S, (z - b) ^ (m b)) = 0 :=
      (mul_eq_zero.1 hval.symm).resolve_right (hgV z hz1 hz2)
    obtain ⟨b, hbS, hb⟩ := Finset.prod_eq_zero_iff.1 hprod
    rwa [sub_eq_zero.1 ((pow_eq_zero_iff (hmpos b hbS).ne').1 hb)]
  · have hval : qThetaC P z = (∏ b ∈ S, (z - b) ^ (m b)) * g z := hEq ⟨hz1, hz2⟩
    have hprod : (∏ b ∈ S, (z - b) ^ (m b)) = 0 :=
      Finset.prod_eq_zero hzS (by rw [sub_self, zero_pow (hmpos z hzS).ne'])
    rw [hval, hprod, zero_mul]

end QOU.QBeta.C1Poles
