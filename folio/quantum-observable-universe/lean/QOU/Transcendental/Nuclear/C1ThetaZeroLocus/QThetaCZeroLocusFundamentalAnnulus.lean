import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCUniqueZeroFundamentalAnnulus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 12 of 14: `qThetaC_zero_locus_fundamental_annulus`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_zero_locus_fundamental_annulus
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **The converse zero locus on a fundamental annulus.**

If a lattice point `−P^{2k}` lies in the annulus, it *is* the unique zero — so
on that annulus the zero set of `θ_P` is exactly `{−P^{2k}}`, which is the
converse the C1 pole divisor needs.

Choosing the `k` is arithmetic on `Real.log`, not analysis, and is left to the
caller: the annulus has ratio `P²` and the lattice spacing is `P²`, so an *open*
fundamental annulus carries one lattice point or none, depending on where `ρ`
falls. -/
theorem qThetaC_zero_locus_fundamental_annulus (P : ℝ) (hP : 1 < P) (ρ : ℝ) (hρ : 0 < ρ)
    (hne : ∀ z : ℂ, ‖z‖ = ρ → qThetaC P z ≠ 0) (k : ℤ)
    (hk1 : ρ < P ^ (2 * k)) (hk2 : P ^ (2 * k) < P ^ 2 * ρ) :
    analyticOrderAt (qThetaC P) (-((P ^ (2 * k) : ℝ) : ℂ)) = 1 ∧
      ∀ z : ℂ, ρ < ‖z‖ → ‖z‖ < P ^ 2 * ρ →
        (qThetaC P z = 0 ↔ z = -((P ^ (2 * k) : ℝ) : ℂ)) := by
  have hP0 : (0:ℝ) < P := lt_trans zero_lt_one hP
  obtain ⟨a, _, _, haord, hchar⟩ := qThetaC_unique_zero_fundamental_annulus P hP ρ hρ hne
  -- the lattice point is a zero, and it sits in the annulus, so it is *the* zero
  have hlat : ‖(-((P ^ (2 * k) : ℝ) : ℂ))‖ = P ^ (2 * k) := by
    rw [norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (zpow_pos hP0 _)]
  have hlatzero : qThetaC P (-((P ^ (2 * k) : ℝ) : ℂ)) = 0 := by
    rw [← Complex.ofReal_neg, qThetaC_ofReal, qTheta_neg_zpow_eq_zero P hP0 k,
      Complex.ofReal_zero]
  have hlateq : -((P ^ (2 * k) : ℝ) : ℂ) = a :=
    (hchar _ (by rw [hlat]; exact hk1) (by rw [hlat]; exact hk2)).1 hlatzero
  refine ⟨by rw [hlateq]; exact haord, fun z hz1 hz2 => ?_⟩
  rw [hchar z hz1 hz2, hlateq]

end QOU.QBeta.C1Poles
