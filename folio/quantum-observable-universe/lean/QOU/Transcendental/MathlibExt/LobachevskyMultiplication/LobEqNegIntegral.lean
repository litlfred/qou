import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.LobEqIntegral

/-!
# `LobachevskyMultiplication`: the series is the integral

The overview is in `LobachevskyMultiplication.lean`.

Archimedean step: T3 Lob_eq_neg_integral
-/

namespace LobachevskyMultiplication

open Finset ClausenFunctionMathlibFiller BlochWignerLobachevsky IdealTetrahedronConcavity

/-- `Λ(θ) = -∫₀^θ log |2 sin u| du` for every real `θ`. -/
theorem Lob_eq_neg_integral (θ : ℝ) : Lob θ = -∫ u in (0 : ℝ)..θ, Real.log |2 * Real.sin u| := by
  let f : ℝ → ℝ := fun u => Real.log |2 * Real.sin u|
  have hf : Function.Periodic f Real.pi := fun u => by simp [f, Real.sin_add_pi, abs_mul]
  have hint : ∀ a b, IntervalIntegrable f MeasureTheory.volume a b := fun a b => by
    refine intervalIntegrable_log_norm_meromorphicOn (f := fun u => 2 * Real.sin u)
      fun u _ => ?_
    exact ((analyticAt_const).mul Real.analyticAt_sin).meromorphicAt
  have hbase : ∀ x, 0 ≤ x → x ≤ Real.pi → Lob x = -∫ u in (0 : ℝ)..x, f u := fun x h0 h1 => by
    rw [QOU.Archimedean.HyperbolicVolume.Lob_eq_integral h0 h1, intervalIntegral.integral_neg]
    simp only [f, Real.log_abs]
  have hpi : ∫ u in (0 : ℝ)..Real.pi, f u = 0 := by
    have h := hbase Real.pi Real.pi_pos.le le_rfl
    have h0 : Lob Real.pi = 0 := by
      have := Lob_add_pi 0
      rw [zero_add] at this
      rw [this]; simp [Lob, Cl_2]
    rw [h0] at h; linarith
  have hper : Function.Periodic (fun x => -∫ u in (0 : ℝ)..x, f u) Real.pi := fun x => by
    have h := Function.Periodic.intervalIntegral_add_eq hf x 0
    rw [zero_add, hpi] at h
    simp only
    rw [← intervalIntegral.integral_add_adjacent_intervals (hint 0 x) (hint x (x + Real.pi)), h,
      add_zero]
  have hper' : Function.Periodic Lob Real.pi := Lob_add_pi
  obtain ⟨y, hy, h⟩ := (hper'.sub hper).exists_mem_Ico₀ Real.pi_pos θ
  have h' : Lob θ - -(∫ u in (0 : ℝ)..θ, f u) = 0 := by
    have h3 : Lob y - -(∫ u in (0 : ℝ)..y, f u) = 0 := by rw [hbase y hy.1 hy.2.le]; ring
    exact h.trans h3
  linarith

end LobachevskyMultiplication
