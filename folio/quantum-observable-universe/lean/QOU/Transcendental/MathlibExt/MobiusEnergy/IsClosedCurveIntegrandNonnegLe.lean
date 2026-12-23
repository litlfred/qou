import MathlibExt.Order.PeriodicArc
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormCoeEqMin
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveArc
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveChordLe

/-!
# The Möbius energy of a closed curve: `integrand_nonneg_le`

Archimedean step: T3 `integrand_nonneg_le`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem integrand_nonneg_le {M m V t s : ℝ} (hM : 0 < M) (hm : 0 < m) (hts : t < s)
    (hMb : arcLength γ s - arcLength γ t - M * (s - t) ^ 3 ≤ ‖γ s - γ t‖)
    (hmb : ∀ x, m ≤ ‖deriv γ x‖) (hV : ∀ x, ‖deriv γ x‖ ≤ V)
    (h1 : V * (s - t) ≤ arcLength γ p / 2) (h2 : M * (s - t) ^ 2 ≤ m / 2) :
    |integrand p γ t s| ≤ 8 * M / m ^ 3 * V ^ 2 := by
  have hd := sub_pos.2 hts
  have hV0 : 0 < V := hm.trans_le ((hmb 0).trans (hV 0))
  set φ := arcLength γ s - arcLength γ t with hφ
  have hφ1 : m * (s - t) ≤ φ := by
    refine Convex.mul_sub_le_image_sub_of_le_deriv convex_univ (fun x _ => (h.arc.hasDeriv x).continuousAt.continuousWithinAt)
      (fun x _ => (h.arc.hasDeriv x).differentiableAt.differentiableWithinAt)
      (fun x _ => by rw [(h.arc.hasDeriv x).deriv]; exact hmb x) t (mem_univ _) s (mem_univ _) hts.le
  have hφ2 : φ ≤ V * (s - t) := by
    refine Convex.image_sub_le_mul_sub_of_deriv_le convex_univ (fun x _ => (h.arc.hasDeriv x).continuousAt.continuousWithinAt)
      (fun x _ => (h.arc.hasDeriv x).differentiableAt.differentiableWithinAt)
      (fun x _ => by rw [(h.arc.hasDeriv x).deriv]; exact hV x) t (mem_univ _) s (mem_univ _) hts.le
  have hφ0 : 0 < φ := (mul_pos hm hd).trans_le hφ1
  have hl := ((strictMono_of_hasDerivAt_pos h.arc.hasDeriv h.arc.speed).pos_of_map_add h.arc.per h.arc.pos)
  rw [integrand, norm_coe_eq_min hφ0.le (by linarith), min_eq_left (by linarith)]
  have hc := h.chord_le hts.le
  rw [← hφ] at hc
  set c := ‖γ s - γ t‖
  have hc2 : φ / 2 ≤ c := by nlinarith [mul_le_mul_of_nonneg_right h2 hd.le]
  have hc0 : 0 < c := by linarith
  have h3 : 0 ≤ 1 / c ^ 2 - 1 / φ ^ 2 := sub_nonneg.2 (one_div_le_one_div_of_le (by positivity) (by gcongr))
  have h4 : 1 / c ^ 2 - 1 / φ ^ 2 ≤ 8 * M / m ^ 3 := by
    have e : 1 / c ^ 2 - 1 / φ ^ 2 = (φ - c) * (φ + c) / (c ^ 2 * φ ^ 2) := by field_simp; ring
    rw [e, div_le_div_iff₀ (by positivity) (by positivity)]
    have a1 : (φ - c) * (φ + c) ≤ M * (s - t) ^ 3 * (2 * φ) := by
      refine mul_le_mul (by linarith) (by linarith) (by linarith) (by positivity)
    have a2 : (m * (s - t)) ^ 3 ≤ φ ^ 3 := pow_le_pow_left₀ (by positivity) hφ1 3
    have a3 : (φ / 2) ^ 2 ≤ c ^ 2 := pow_le_pow_left₀ (by positivity) hc2 2
    calc (φ - c) * (φ + c) * m ^ 3 ≤ M * (s - t) ^ 3 * (2 * φ) * m ^ 3 := by gcongr
      _ = 2 * M * φ * (m * (s - t)) ^ 3 := by ring
      _ ≤ 2 * M * φ * φ ^ 3 := by gcongr
      _ = 8 * M * ((φ / 2) ^ 2 * φ ^ 2) := by ring
      _ ≤ _ := by gcongr
  rw [abs_of_nonneg (by positivity)]
  have h5 : ‖deriv γ s‖ * ‖deriv γ t‖ ≤ V ^ 2 := by
    rw [sq]; exact mul_le_mul (hV s) (hV t) (norm_nonneg _) hV0.le
  exact mul_le_mul h4 h5 (by positivity) (by positivity)

end IsClosedCurve
end MobiusEnergy
