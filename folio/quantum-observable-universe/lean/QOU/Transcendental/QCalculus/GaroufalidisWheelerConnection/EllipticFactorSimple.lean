import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DifferentiableE
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorZero

/-!
# `GaroufalidisWheelerConnection`, step 93 of 111: `ellipticFactor_simple`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 ellipticFactor_simple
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

/-- the zeros of `u ↦ ellipticFactor(c e(2u))` are simple -/
theorem ellipticFactor_simple (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {c : ℂ} (hc : c ≠ 0) {a : ℂ}
    (h : ellipticFactor (r ^ 4) (c * e (2 * a)) = 0) : deriv (fun u => ellipticFactor (r ^ 4) (c * e (2 * u))) a ≠ 0 := by
  have hq := norm_pow_four_lt hr
  have hne : ∀ u, c * e (2 * u) ≠ 0 := fun u => mul_ne_zero hc (e_ne_zero _)
  obtain ⟨n, hn⟩ := ellipticFactor_zero hr0 hr (hne a) h
  have hP := MathlibExt.QGamma.differentiable_pochInf hq
  let Y : ℂ → ℂ := fun u => c * e (2 * u) * r ^ (4 * n)
  have dY : HasDerivAt Y (2 * (2 * Real.pi * Complex.I)) a := by
    have h1 : HasDerivAt (fun u : ℂ => 2 * Real.pi * Complex.I * (2 * u)) (2 * Real.pi * Complex.I * (2 * 1)) a :=
      ((hasDerivAt_id a).const_mul 2).const_mul _
    have h2 := (h1.cexp.const_mul c).mul_const (r ^ (4 * n))
    refine h2.congr_deriv ?_
    change c * (e (2 * a) * _) * _ = _
    linear_combination (2 * (2 * Real.pi * Complex.I)) * hn
  let G : ℂ → ℂ := fun u => (-(c * e (2 * u))) ^ n * r ^ (2 * n ^ 2 - 2 * n) *
    (pochInf (r ^ 4) (Y u * r ^ 4) * pochInf (r ^ 4) (r ^ 4 * (Y u)⁻¹))
  have dY' : Differentiable ℂ Y := by
    have : Differentiable ℂ fun u : ℂ => e (2 * u) := differentiable_e.comp (by fun_prop)
    exact (this.const_mul c).mul_const _
  have hYne : ∀ u, Y u ≠ 0 := fun u => mul_ne_zero (hne u) (zpow_ne_zero _ hr0)
  have bilateralTerm : DifferentiableAt ℂ G a := by
    have h1 : Differentiable ℂ fun u : ℂ => -(c * e (2 * u)) :=
      ((differentiable_e.comp (by fun_prop : Differentiable ℂ fun u : ℂ => 2 * u)).const_mul c).neg
    refine ((((h1 a).zpow (Or.inl (neg_ne_zero.2 (hne a)))).mul_const _).mul ?_)
    have h2 : Differentiable ℂ fun w => (Y w)⁻¹ := fun w => (dY' w).inv (hYne w)
    exact ((hP.comp (dY'.mul_const _)) a).mul ((hP.comp (h2.const_mul _)) a)
  have hfun : (fun u => ellipticFactor (r ^ 4) (c * e (2 * u))) = fun u => (1 - Y u) * G u := by
    funext u
    rw [ellipticFactor_shift hr0 hr n (hne u)]
    unfold ellipticFactor
    rw [show c * e (2 * u) * r ^ (4 * n) = Y u from rfl, pochInf_shift hq (Y u)]
    simp only [G]; ring
  have hd : deriv (fun u => (1 - Y u) * G u) a =
      -(2 * (2 * Real.pi * Complex.I)) * G a + (1 - Y a) * deriv G a :=
    ((dY.const_sub 1).mul bilateralTerm.hasDerivAt).deriv
  rw [hfun, hd]
  have hYa : Y a = 1 := hn
  rw [hYa, sub_self, zero_mul, add_zero]
  refine mul_ne_zero (neg_ne_zero.2 (mul_ne_zero two_ne_zero Complex.two_pi_I_ne_zero)) ?_
  simp only [G, hYa, one_mul, inv_one, mul_one]
  exact mul_ne_zero (mul_ne_zero (zpow_ne_zero _ (neg_ne_zero.2 (hne a))) (zpow_ne_zero _ hr0))
    (mul_ne_zero (pochInf_ne_zero hq hq) (pochInf_ne_zero hq hq))

end QOU.QCalculus.GaroufalidisWheelerConnection
