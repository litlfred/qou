/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.Defs
import QOU.Transcendental.MathlibExt.SeparatedContour.ResidueEq
import QOU.Transcendental.MathlibExt.LineResidue.ExistsDifferentiableOn
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum
import Mathlib.Analysis.Calculus.Deriv.Polynomial

/-!
# The residue theorem for a disc

Archimedean step: T3 `circleIntegral_eq_sum_residue`
-/

set_option autoImplicit false

open Set Filter Topology Polynomial Metric

namespace Complex.SeparatedContour
open Complex.LineResidue

/-- **The residue theorem for a disc**, with poles of any order. -/
theorem circleIntegral_eq_sum_residue {f : ℂ → ℂ} {U : Set ℂ} {c : ℂ} {R : ℝ} {P : Finset ℂ} (hR : 0 < R) (hU : IsOpen U)
    (hcU : closedBall c R ⊆ U) (hP : ∀ p ∈ P, p ∈ ball c R) (hd : ∀ z ∈ U, z ∉ P → DifferentiableAt ℂ f z)
    (hm : ∀ p ∈ P, ∃ A, HasPolarPart f p A) :
    (∮ z in C(c, R), f z) = 2 * Real.pi * I * ∑ p ∈ P, residue f p := by
  choose! A hA using hm
  have hdA : ∀ p z, z ≠ p → DifferentiableAt ℂ (fun z => (A p).eval (z - p)⁻¹) z := fun p z hz =>
    ((A p).differentiable _).comp z (((differentiableAt_id).sub_const p).inv (sub_ne_zero.2 hz))
  obtain ⟨G, hG, hfG⟩ := exists_differentiableOn hU P (fun z => f z - ∑ p ∈ P, (A p).eval (z - p)⁻¹)
    (fun z hz hzP => (hd z hz hzP).sub (DifferentiableAt.fun_sum fun p hp => hdA p z fun h => hzP (h ▸ hp)))
    (fun q hq => by
      obtain ⟨g, hg, e⟩ := hA q hq
      refine ⟨fun z => g z - ∑ p ∈ P.erase q, (A p).eval (z - p)⁻¹,
        hg.sub (Finset.analyticAt_fun_sum _ fun p hp => ?_), ?_⟩
      · rw [analyticAt_iff_eventually_differentiableAt]
        filter_upwards [isOpen_ne.mem_nhds (Finset.ne_of_mem_erase hp).symm] with z hz using hdA p z hz
      · filter_upwards [e] with z hz
        rw [hz, ← Finset.add_sum_erase P _ hq]; ring)
  have hsph : ∀ z ∈ sphere c R, z ∉ P := fun z hz hzP => (hP z hzP).ne hz
  have hGi : (∮ z in C(c, R), G z) = 0 :=
    circleIntegral_eq_zero_of_differentiable_on_off_countable hR.le countable_empty (hG.continuousOn.mono hcU)
      (fun z hz => hG.differentiableAt (hU.mem_nhds (hcU (ball_subset_closedBall hz.1))))
  have hAi : ∀ p ∈ P, CircleIntegrable (fun z => (A p).eval (z - p)⁻¹) c R := fun p hp =>
    ContinuousOn.circleIntegrable hR.le fun z hz =>
      (hdA p z fun h => hsph z hz (h ▸ hp)).continuousAt.continuousWithinAt
  have hAv : ∀ p ∈ P, (∮ z in C(c, R), (A p).eval (z - p)⁻¹) = 2 * Real.pi * I * residue f p := by
    intro p hp
    rw [residue_eq (hA p hp)]
    have hpow : ∀ k : ℕ, CircleIntegrable (fun z => (A p).coeff k * (z - p)⁻¹ ^ k) c R := fun k =>
      ContinuousOn.circleIntegrable hR.le fun z hz => by
        have hz' : z - p ≠ 0 := sub_ne_zero.2 fun h => hsph z hz (h ▸ hp)
        have : ContinuousAt (fun z => (z - p)⁻¹) z := (by fun_prop : ContinuousAt (fun z => z - p) z).inv₀ hz'
        exact (continuousAt_const.mul (this.pow k)).continuousWithinAt
    simp only [eval_eq_sum_range' (Nat.lt_succ_of_le (Nat.le_succ (A p).natDegree))]
    rw [CircleIntegralFinsetSum.integral_fun_sum fun k _ => hpow k]
    simp only [circleIntegral.integral_const_mul]
    rw [Finset.sum_eq_single 1]
    · simp only [pow_one, circleIntegral.integral_sub_inv_of_mem_ball (hP p hp)]; ring
    · intro k _ hk
      have h1 : ∀ z : ℂ, (z - p)⁻¹ ^ k = (z - p) ^ (-(k : ℤ)) := fun z => by
        rw [zpow_neg, zpow_natCast, inv_pow]
      simp only [h1]
      rw [circleIntegral.integral_sub_zpow_of_ne (by omega), mul_zero]
    · intro h; exact absurd (Finset.mem_range.2 (by omega)) h
  have e1 : (∮ z in C(c, R), f z) = ∮ z in C(c, R), (G z + ∑ p ∈ P, (A p).eval (z - p)⁻¹) :=
    circleIntegral.integral_congr hR.le fun z hz => by rw [← hfG z (hsph z hz)]; ring
  have hsumi : CircleIntegrable (fun z => ∑ p ∈ P, (A p).eval (z - p)⁻¹) c R :=
    ContinuousOn.circleIntegrable hR.le fun z hz => tendsto_finset_sum _ fun p hp =>
      (hdA p z fun h => hsph z hz (h ▸ hp)).continuousAt.continuousWithinAt
  rw [e1, circleIntegral.integral_add ((hG.continuousOn.mono (sphere_subset_closedBall.trans hcU)).circleIntegrable hR.le)
    (hsumi), hGi, CircleIntegralFinsetSum.integral_fun_sum hAi, Finset.sum_congr rfl hAv, Finset.mul_sum,
    zero_add]

end Complex.SeparatedContour
