import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralTwoThirds
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralLeVol
import QOU.Transcendental.QCalculus.FigureEightResurgence.RatioDecay
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelLe
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import QOU.Transcendental.QCalculus.FigureEightResurgence.SinhLeMulCosh
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The saddle point equation

One step of the chain in `FigureEightResurgence.lean`.

The integral over the exponent is largest at `x = 2/3`. So its derivative vanishes there.

Archimedean step: T3 saddle_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The saddle point equation**: `∫₀^∞ (1 − s cosh(2s/3)/sinh s)/s² ds = 0`. -/
theorem saddle_zero : IntegrableOn (fun s : ℝ => (1 - s * Real.cosh (2 / 3 * s) / Real.sinh s) / s ^ 2) (Ioi 0) ∧
    ∫ s in Ioi (0 : ℝ), (1 - s * Real.cosh (2 / 3 * s) / Real.sinh s) / s ^ 2 = 0 := by
  have c1 : ∀ z : ℝ, 0 ≤ z → Real.cosh z - 1 ≤ z ^ 2 * Real.cosh z / 2 := by
    intro z hz
    have e1 : Real.cosh z = 2 * Real.sinh (z / 2) ^ 2 + 1 := by
      rw [show z = 2 * (z / 2) by ring, Real.cosh_two_mul, Real.cosh_sq]; ring_nf
    have e2 : Real.cosh z = 2 * Real.cosh (z / 2) ^ 2 - 1 := by rw [Real.cosh_sq]; linarith
    have h := sinh_le_mul_cosh (r := z / 2) (by positivity)
    have h0 : 0 ≤ Real.sinh (z / 2) := Real.sinh_nonneg_iff.2 (by positivity)
    have h2 : Real.sinh (z / 2) ^ 2 ≤ (z / 2 * Real.cosh (z / 2)) ^ 2 := by gcongr
    have h3 : Real.cosh (z / 2) ^ 2 ≤ Real.cosh z := by nlinarith [Real.one_le_cosh z]
    have h4 : z ^ 2 * Real.cosh (z / 2) ^ 2 ≤ z ^ 2 * Real.cosh z := by gcongr
    nlinarith
  let F : ℝ → ℝ → ℝ := fun x s => (x - Real.sinh (x * s) / Real.sinh s) / s ^ 2
  let F' : ℝ → ℝ → ℝ := fun x s => (1 - s * Real.cosh (x * s) / Real.sinh s) / s ^ 2
  let g : ℝ → ℝ := fun s => 2 * (1 + s ^ 2)⁻¹ + 12 * Real.exp (-(1 / 12) * s)
  have bd : ∀ s : ℝ, 0 < s → ∀ x ∈ Metric.ball (2 / 3 : ℝ) (1 / 6), ‖F' x s‖ ≤ g s := by
    intro s hs x hx
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx
    have S := Real.sinh_pos_iff.2 hs
    obtain ⟨k0, k1⟩ := kernel_le hs
    have x0 : 0 ≤ x := by linarith [hx.1]
    have r := ratio_decay hs x0
    have φ0 : 0 < s / Real.sinh s := by positivity
    have c := c1 (x * s) (by positivity)
    have e : F' x s = (1 - s / Real.sinh s) / s ^ 2 - s / Real.sinh s * (Real.cosh (x * s) - 1) / s ^ 2 := by
      simp only [F']; ring
    have t0 : 0 ≤ s / Real.sinh s * (Real.cosh (x * s) - 1) / s ^ 2 := by
      have := Real.one_le_cosh (x * s)
      have : 0 ≤ Real.cosh (x * s) - 1 := by linarith
      positivity
    have t1 : s / Real.sinh s * (Real.cosh (x * s) - 1) / s ^ 2 ≤ 12 * Real.exp (-(1 / 12) * s) := by
      calc _ ≤ s / Real.sinh s * ((x * s) ^ 2 * Real.cosh (x * s) / 2) / s ^ 2 := by gcongr
        _ = x ^ 2 / 2 * (s / Real.sinh s * Real.cosh (x * s)) := by field_simp
        _ ≤ 1 / 2 * ((1 + 2 * s) * Real.exp (-((1 - x) * s))) := by
            gcongr
            exact pow_le_one₀ x0 (by linarith [hx.2])
        _ ≤ 1 / 2 * (24 * Real.exp (1 / 12 * s) * Real.exp (-(1 / 6 * s))) := by
            gcongr
            · linarith [Real.add_one_le_exp (1 / 12 * s)]
            · linarith [hx.2]
        _ = 12 * (Real.exp (1 / 12 * s) * Real.exp (-(1 / 6 * s))) := by ring
        _ = _ := by rw [← Real.exp_add]; ring_nf
    rw [e, Real.norm_eq_abs, abs_le]
    simp only [g]
    have := Real.exp_pos (-(1 / 12) * s)
    have : 0 ≤ 2 * (1 + s ^ 2)⁻¹ := by positivity
    constructor <;> linarith
  have ig : IntegrableOn g (Ioi 0) := ((integrable_inv_one_add_sq.const_mul 2).integrableOn).add
    ((integrableOn_exp_mul_Ioi (by norm_num) 0).const_mul 12)
  have me : ∀ x : ℝ, AEStronglyMeasurable (F x) (volume.restrict (Ioi 0)) := fun x =>
    (by simp only [F]; fun_prop : Measurable (F x)).aestronglyMeasurable
  have me' : AEStronglyMeasurable (F' (2 / 3)) (volume.restrict (Ioi 0)) :=
    (by simp only [F']; fun_prop : Measurable (F' (2 / 3))).aestronglyMeasurable
  obtain ⟨i0, v0⟩ := integral_two_thirds
  obtain ⟨i1, d1⟩ := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict (Ioi (0 : ℝ))) (F := F) (F' := F')
    (x₀ := (2 / 3 : ℝ)) (bound := g) (Metric.ball_mem_nhds _ (by norm_num : (0 : ℝ) < 1 / 6)) (Eventually.of_forall me) i0 me'
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs => bd s hs)) ig
    ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs x _ => by
      have h : HasDerivAt (fun x : ℝ => Real.sinh (x * s)) (Real.cosh (x * s) * (1 * s)) x :=
        (Real.hasDerivAt_sinh _).comp x ((hasDerivAt_id x).mul_const s)
      refine (((hasDerivAt_id x).sub (h.div_const (Real.sinh s))).div_const (s ^ 2)).congr_deriv ?_
      simp only [F']; ring))
  refine ⟨i1, ?_⟩
  have mx : IsLocalMax (fun x => ∫ s in Ioi (0 : ℝ), F x s) (2 / 3) := by
    filter_upwards [Metric.ball_mem_nhds (2 / 3 : ℝ) (by norm_num : (0 : ℝ) < 1 / 6)] with x hx
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx
    change _ ≤ ∫ s in Ioi (0 : ℝ), (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2
    rw [v0]
    exact (integral_le_vol (by linarith [hx.1]) (by linarith [hx.2])).2.2
  exact mx.hasDerivAt_eq_zero d1

end QOU.QCalculus.FigureEightResurgence
