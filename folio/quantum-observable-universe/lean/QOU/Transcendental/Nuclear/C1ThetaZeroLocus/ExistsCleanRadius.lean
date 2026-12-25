import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCZerosIffAnnulus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 8 of 14: `exists_clean_radius`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_clean_radius
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **Every open interval of radii contains one on which `θ_P` does not vanish.**

Only finitely many radii carry a zero — the zeros in an annulus are finite — and
an interval of reals is infinite.

This is what makes the "no zero on `‖z‖ = ρ`" hypothesis of `qTheta_winding_step`
and everything downstream a choice rather than a restriction: given any point one
wants to reason about, a clean contour can always be placed on either side of
it. -/
theorem exists_clean_radius (P : ℝ) (hP : 1 < P) (c d : ℝ) (hc : 0 < c) (hcd : c < d) :
    ∃ ρ : ℝ, c < ρ ∧ ρ < d ∧ ∀ z : ℂ, ‖z‖ = ρ → qThetaC P z ≠ 0 := by
  obtain ⟨S, _, hS⟩ := qThetaC_zeros_iff_annulus P hP c d hc hcd
  have hMfin : ((fun z : ℂ => ‖z‖) '' (S : Set ℂ)).Finite := S.finite_toSet.image _
  obtain ⟨ρ, hρ, hρM⟩ := ((Set.Ioo_infinite hcd).diff hMfin).nonempty
  refine ⟨ρ, hρ.1, hρ.2, fun z hz hzero => hρM ⟨z, ?_, hz⟩⟩
  exact (hS z (by rw [hz]; exact hρ.1) (by rw [hz]; exact hρ.2)).1 hzero

end QOU.QBeta.C1Poles
