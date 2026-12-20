import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCEqZeroIff
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 14 of 14: `qThetaC_analyticOrderAt_neg_zpow`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_analyticOrderAt_neg_zpow
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **Every zero of `θ_P` is simple.**

Together with `qThetaC_eq_zero_iff` this is the entire divisor of `θ_P` on
`ℂ*`: the orbit `−P^{2ℤ}`, reduced. It is what makes the C1 pole divisor
*determined* rather than merely supported — a containment of zero sets fixes
where the poles can be, but not with what multiplicity. -/
theorem qThetaC_analyticOrderAt_neg_zpow (P : ℝ) (hP : 1 < P) (k : ℤ) :
    analyticOrderAt (qThetaC P) (-((P ^ (2 * k) : ℝ) : ℂ)) = 1 := by
  have hP0 : (0:ℝ) < P := lt_trans zero_lt_one hP
  have hP2 : (1:ℝ) < P ^ 2 := by nlinarith
  have hP2' : (0:ℝ) < P ^ 2 := by positivity
  have hpos : (0:ℝ) < P ^ (2 * k) := zpow_pos hP0 _
  obtain ⟨ρ, hρ1, hρ2, hclean⟩ :=
    exists_clean_radius P hP (P ^ (2 * k) / P ^ 2) (P ^ (2 * k)) (by positivity)
      (div_lt_self hpos hP2)
  have hρ0 : 0 < ρ := lt_trans (by positivity) hρ1
  have hk2 : (P:ℝ) ^ (2 * k) < P ^ 2 * ρ :=
    calc (P:ℝ) ^ (2 * k) < ρ * P ^ 2 := (div_lt_iff₀ hP2').1 hρ1
      _ = P ^ 2 * ρ := mul_comm _ _
  exact (qThetaC_zero_locus_fundamental_annulus P hP ρ hρ0 hclean k hρ2 hk2).1

end QOU.QBeta.C1Poles
