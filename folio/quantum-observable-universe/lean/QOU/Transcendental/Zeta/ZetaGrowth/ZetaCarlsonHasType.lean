import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBoundOfOneLt
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBound
import QOU.Transcendental.Zeta.ZetaGrowth.NormCosLeExpAbsIm
import QOU.Transcendental.Zeta.ZetaGrowth.NormZetaOneAddLe
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonEq

/-!
# `zetaCarlson_hasType`

One link of `QOU.Transcendental.Zeta.ZetaGrowth`:
Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 zetaCarlson_hasType
-/

open Complex Filter Topology MeasureTheory Set

namespace QOU.Transcendental.Zeta.ZetaGrowth

open QOU.Transcendental.Zeta.CarlsonReduction

/-- **The exponential-type bound for `ζ(−s)/Γ(1+s)`** on `Re s ≥ 0`, with type `π/2 + 1 < π`.
Away from the unit disc it follows from the functional equation, `‖cos z‖ ≤ e^{|Im z|}` and the
Abel-summation bound on `ζ(1+s)`; on the compact part `‖s‖ ≤ 1` from continuity. -/
theorem zetaCarlson_hasType : HasTypeOnRight zetaCarlson (Real.pi / 2 + 1) := by
  set K : Set ℂ := Metric.closedBall 0 1 ∩ {z | 0 ≤ z.re}
  have hK : IsCompact K :=
    (isCompact_closedBall 0 1).inter_right (isClosed_le continuous_const continuous_re)
  obtain ⟨B, hB⟩ := hK.exists_bound_of_continuousOn
    (continuousOn_zetaCarlson.mono Set.inter_subset_right)
  refine ⟨max B 4, fun s hs => ?_⟩
  have hE : 1 ≤ Real.exp ((Real.pi / 2 + 1) * ‖s‖) :=
    Real.one_le_exp (by positivity)
  rcases le_or_gt ‖s‖ 1 with h | h
  · have := hB s ⟨by simpa using h, hs⟩
    calc ‖zetaCarlson s‖ ≤ max B 4 := this.trans (le_max_left _ _)
      _ = max B 4 * 1 := (mul_one _).symm
      _ ≤ max B 4 * Real.exp ((Real.pi / 2 + 1) * ‖s‖) :=
        mul_le_mul_of_nonneg_left hE (by positivity)
  · have hs0 : s ≠ 0 := by rintro rfl; norm_num at h
    rw [zetaCarlson_eq hs hs0]
    have hpi : (2 * (Real.pi : ℂ)) = ((2 * Real.pi : ℝ) : ℂ) := by push_cast; ring
    have h2p : ‖(2 * (Real.pi : ℂ)) ^ (-(1 + s))‖ ≤ 1 := by
      rw [hpi, norm_cpow_eq_rpow_re_of_pos (by positivity)]
      apply Real.rpow_le_one_of_one_le_of_nonpos
      · linarith [Real.pi_gt_three]
      · simp; linarith
    have hc : ‖cos ((Real.pi : ℂ) * (1 + s) / 2)‖ ≤ Real.exp (Real.pi / 2 * ‖s‖) := by
      refine (norm_cos_le_exp_abs_im _).trans (Real.exp_le_exp.mpr ?_)
      have him : ((Real.pi : ℂ) * (1 + s) / 2 : ℂ).im = Real.pi / 2 * s.im := by simp; ring
      rw [him, abs_mul, abs_of_pos (by positivity)]
      exact mul_le_mul_of_nonneg_left (abs_im_le_norm s) (by positivity)
    have hz := norm_zeta_one_add_le hs h.le
    have hx : 1 + ‖s‖ ≤ Real.exp ‖s‖ := by linarith [Real.add_one_le_exp ‖s‖]
    have hsplit : Real.exp ((Real.pi / 2 + 1) * ‖s‖) =
        Real.exp (Real.pi / 2 * ‖s‖) * Real.exp ‖s‖ := by
      rw [← Real.exp_add]; ring_nf
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_two, hsplit]
    calc 2 * ‖(2 * (Real.pi : ℂ)) ^ (-(1 + s))‖ * ‖cos ((Real.pi : ℂ) * (1 + s) / 2)‖ *
          ‖riemannZeta (1 + s)‖
        ≤ 2 * 1 * Real.exp (Real.pi / 2 * ‖s‖) * (2 * Real.exp ‖s‖) := by
          gcongr
          linarith
      _ = 4 * (Real.exp (Real.pi / 2 * ‖s‖) * Real.exp ‖s‖) := by ring
      _ ≤ max B 4 * (Real.exp (Real.pi / 2 * ‖s‖) * Real.exp ‖s‖) :=
          mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)

end QOU.Transcendental.Zeta.ZetaGrowth
