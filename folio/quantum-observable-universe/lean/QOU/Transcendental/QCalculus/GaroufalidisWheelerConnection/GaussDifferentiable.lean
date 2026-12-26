import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableGauss

/-!
# `GaroufalidisWheelerConnection`, step 14 of 111: `gauss_differentiable`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 gauss_differentiable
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

/-- entire functions from Gaussian coefficients -/
theorem gauss_differentiable {ρ C A : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (hC : 0 ≤ C) (hA : 1 ≤ A)
    {a : ℕ → ℂ} (ha : ∀ k, ‖a k‖ ≤ C * (ρ ^ (k ^ 2) * A ^ k)) :
    Differentiable ℂ fun y => ∑' k, a k * y ^ k := by
  intro y
  set R := ‖y‖ + 1
  have hR : 0 < R := by positivity
  have hs : Summable fun k => C * (ρ ^ (k ^ 2) * (A * R) ^ k) :=
    (summable_gauss h0 h1 (by positivity)).mul_left C
  refine (Complex.differentiableOn_tsum_of_summable_norm hs (F := fun k y => a k * y ^ k)
    (fun k => by fun_prop) Metric.isOpen_ball (U := Metric.ball 0 R) fun k w hw => ?_).differentiableAt
    (Metric.isOpen_ball.mem_nhds (by simp [R]))
  have hw' : ‖w‖ ≤ R := by simpa using (mem_ball_zero_iff.1 hw).le
  rw [norm_mul, norm_pow]
  calc ‖a k‖ * ‖w‖ ^ k ≤ C * (ρ ^ (k ^ 2) * A ^ k) * R ^ k := by gcongr; exact ha k
    _ = _ := by rw [mul_pow]; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
