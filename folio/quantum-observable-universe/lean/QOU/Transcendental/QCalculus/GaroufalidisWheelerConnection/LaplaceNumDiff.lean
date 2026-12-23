import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesDifferentiable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumTermBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DifferentiableE

/-!
# `GaroufalidisWheelerConnection`, step 84 of 111: `laplaceNum_diff`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 laplaceNum_diff
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {r : ℂ}

/-- `laplaceNum` is entire in the logarithms of its arguments. -/
theorem laplaceNum_diff (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {α β : ℂ → ℂ} (hα : Differentiable ℂ α)
    (hβ : Differentiable ℂ β) : Differentiable ℂ fun w => laplaceNum r (e (α w)) (e (β w)) := by
  have e_neg' : ∀ x : ℂ, e (-x) = (e x)⁻¹ := AddChar.map_neg_eq_inv eChar
  intro w0
  have hx := differentiable_e.comp hα; have hxi := differentiable_e.comp hα.neg
  have hl := differentiable_e.comp hβ; have hli := differentiable_e.comp hβ.neg
  let M : ℂ → ℝ := fun w => 1 + ‖e (α w)‖ + ‖e (-α w)‖ + ‖e (β w)‖ + ‖e (-β w)‖
  have hM : Continuous M := by
    have c1 : Continuous fun w => e (α w) := hx.continuous
    have c2 : Continuous fun w => e (-α w) := hxi.continuous
    have c3 : Continuous fun w => e (β w) := hl.continuous
    have c4 : Continuous fun w => e (-β w) := hli.continuous
    fun_prop
  have hM1 : ∀ w, 1 ≤ M w := fun w => by
    have := norm_nonneg (e (α w)); have := norm_nonneg (e (-α w))
    have := norm_nonneg (e (β w)); have := norm_nonneg (e (-β w))
    simp only [M]; linarith
  obtain ⟨C, D, hC, hD, h⟩ := laplaceNumTerm_bound hr0 hr (R := M w0 + 1) (by linarith [hM1 w0])
  have hU : IsOpen {w | M w < M w0 + 1} := isOpen_lt hM continuous_const
  refine (Complex.differentiableOn_tsum_of_summable_norm
    ((summable_gauss_int (norm_pos_iff.2 hr0) hr hD).mul_left C)
    (F := fun n w => laplaceNumTerm r (e (α w)) (e (β w)) n) (fun n => ?_) hU fun n w hw => ?_).differentiableAt
    (hU.mem_nhds (by simp))
  · have z : ∀ (γ : ℂ → ℂ), Differentiable ℂ γ → ∀ k : ℤ, Differentiable ℂ fun w => e (γ w) ^ k := by
      intro γ hγ k w
      exact ((differentiable_e.comp hγ) w).zpow (Or.inl (e_ne_zero _))
    have hN := (kernelSeries_differentiable hr0 hr).comp ((hx.const_mul (r ^ (2 * n))))
    have hsq : Differentiable ℂ fun w => (e (α w) ^ 2)⁻¹ := fun w =>
      ((hx w).pow 2).inv (pow_ne_zero _ (e_ne_zero _))
    have hP := (MathlibExt.QGamma.differentiable_pochInf (norm_pow_four_lt hr)).comp (hsq.const_mul (r ^ (2 - 4 * n)))
    exact ((((z β hβ n).const_mul _).mul (z α hα (2 * n))).mul hN).mul hP |>.differentiableOn
  · have hw' : M w < M w0 + 1 := hw
    have := norm_nonneg (e (α w)); have := norm_nonneg (e (-α w))
    have := norm_nonneg (e (β w)); have := norm_nonneg (e (-β w))
    refine h _ _ (e_ne_zero _) (e_ne_zero _) ?_ ?_ ?_ ?_ n
    all_goals first | rw [← e_neg'] | skip
    all_goals simp only [M] at hw' ⊢; linarith

end QOU.QCalculus.GaroufalidisWheelerConnection
