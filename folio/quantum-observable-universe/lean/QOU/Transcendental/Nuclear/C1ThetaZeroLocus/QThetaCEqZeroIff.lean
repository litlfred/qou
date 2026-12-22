import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCZeroLocusFundamentalAnnulus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 13 of 14: `qThetaC_eq_zero_iff`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_eq_zero_iff
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **The zero locus of `θ_P`, in full: `θ_P(w) = 0 ↔ w ∈ −P^{2ℤ}`.**

The converse of `qTheta_neg_zpow_eq_zero`, with no hypothesis beyond `w ≠ 0` —
and `0` is excluded only because it is an essential singularity, where `θ_P` is
not an analytic object at all. With `p = P²` this is the classical statement
that the zero set of `θ_p` is exactly `−p^ℤ`, each zero simple.

The argument is the fundamental-annulus result plus arithmetic:
`⌊logb (P²) ‖w‖⌋` names the annulus `P^{2k} ≤ ‖w‖ < P^{2k+2}` holding `w`;
`exists_clean_radius` places a clean contour `ρ` in `(‖w‖/P², P^{2k})`, an
interval that is nonempty *because* `‖w‖ < P^{2k+2}`; and `(ρ, P²ρ)` then
contains both `w` and `−P^{2k}`, which
`qThetaC_zero_locus_fundamental_annulus` identifies.

This is what makes the C1 pole divisor exact rather than a containment: every
locus in the table at the top of `C1ConnectionPoles.lean` is a single `p`-orbit
of this set, with nothing else in it. -/
theorem qThetaC_eq_zero_iff (P : ℝ) (hP : 1 < P) (w : ℂ) (hw : w ≠ 0) :
    qThetaC P w = 0 ↔ ∃ k : ℤ, w = -((P ^ (2 * k) : ℝ) : ℂ) := by
  have hP0 : (0:ℝ) < P := lt_trans zero_lt_one hP
  have hP2 : (1:ℝ) < P ^ 2 := by nlinarith
  have hP2' : (0:ℝ) < P ^ 2 := by positivity
  have hzpow : ∀ j : ℤ, ((P:ℝ) ^ 2) ^ j = P ^ (2 * j) := by
    intro j
    rw [← zpow_natCast P 2, ← zpow_mul]
    norm_num
  refine ⟨fun hzero => ?_, ?_⟩
  · have hs : (0:ℝ) < ‖w‖ := norm_pos_iff.mpr hw
    -- the fundamental annulus containing `w`
    set k : ℤ := ⌊Real.logb (P ^ 2) ‖w‖⌋ with hkdef
    have hkle : (P:ℝ) ^ (2 * k) ≤ ‖w‖ := by
      rw [← hzpow k]
      calc ((P:ℝ) ^ 2) ^ k = ((P:ℝ) ^ 2) ^ ((k : ℤ) : ℝ) := (Real.rpow_intCast _ k).symm
        _ ≤ ((P:ℝ) ^ 2) ^ Real.logb (P ^ 2) ‖w‖ :=
            (Real.rpow_le_rpow_left_iff hP2).2 (Int.floor_le _)
        _ = ‖w‖ := Real.rpow_logb hP2' hP2.ne' hs
    have hklt : ‖w‖ < ((P:ℝ) ^ 2) ^ (k + 1) := by
      calc ‖w‖ = ((P:ℝ) ^ 2) ^ Real.logb (P ^ 2) ‖w‖ := (Real.rpow_logb hP2' hP2.ne' hs).symm
        _ < ((P:ℝ) ^ 2) ^ ((k : ℝ) + 1) :=
            (Real.rpow_lt_rpow_left_iff hP2).2 (Int.lt_floor_add_one _)
        _ = ((P:ℝ) ^ 2) ^ (k + 1) := by
            rw [← Real.rpow_intCast ((P:ℝ) ^ 2) (k + 1)]; norm_cast
    -- a clean contour just below the lattice point, which exists precisely
    -- because `w` is in that annulus and not the next one out
    have hlow : ‖w‖ / P ^ 2 < P ^ (2 * k) := by
      rw [div_lt_iff₀ hP2', ← hzpow k, ← zpow_add_one₀ hP2'.ne' k]
      exact hklt
    obtain ⟨ρ, hρ1, hρ2, hclean⟩ :=
      exists_clean_radius P hP (‖w‖ / P ^ 2) (P ^ (2 * k)) (by positivity) hlow
    have hρ1' : ‖w‖ < ρ * P ^ 2 := (div_lt_iff₀ hP2').1 hρ1
    have hρ0 : 0 < ρ := lt_trans (by positivity) hρ1
    have hk2 : (P:ℝ) ^ (2 * k) < P ^ 2 * ρ := by
      calc (P:ℝ) ^ (2 * k) ≤ ‖w‖ := hkle
        _ < ρ * P ^ 2 := hρ1'
        _ = P ^ 2 * ρ := by ring
    have hw2 : ‖w‖ < P ^ 2 * ρ := by rw [mul_comm]; exact hρ1'
    exact ⟨k, ((qThetaC_zero_locus_fundamental_annulus P hP ρ hρ0 hclean k hρ2 hk2).2
      w (lt_of_lt_of_le hρ2 hkle) hw2).1 hzero⟩
  · rintro ⟨k, rfl⟩
    rw [← Complex.ofReal_neg, qThetaC_ofReal, qTheta_neg_zpow_eq_zero P hP0 k,
      Complex.ofReal_zero]

end QOU.QBeta.C1Poles
