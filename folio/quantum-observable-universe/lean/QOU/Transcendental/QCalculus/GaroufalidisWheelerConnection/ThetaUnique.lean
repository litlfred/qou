import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.IntegralShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EqZeroOfFourier
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.CircleCoeffSubMul

/-!
# `GaroufalidisWheelerConnection`, step 6 of 109: `theta_unique`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 theta_unique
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

/-- degree-one theta functions are proportional -/
theorem theta_unique {h θ : ℂ → ℂ} {c ω : ℂ} (hc : c ≠ 0)
    (hh : Differentiable ℂ h) (hθ : Differentiable ℂ θ)
    (h1 : ∀ u, h (u + 1) = h u) (θ1 : ∀ u, θ (u + 1) = θ u)
    (h2 : ∀ u, h (u + ω) = c * e (-u) * h u) (θ2 : ∀ u, θ (u + ω) = c * e (-u) * θ u)
    {v : ℂ} (hv : θ v ≠ 0) : ∃ C, ∀ u, h u = C * θ u := by
  have de : ∀ n : ℤ, Differentiable ℂ fun u => e (-n * u) := fun n => by unfold e; fun_prop
  have he0 : ∀ x, e x ≠ 0 := fun x => Complex.exp_ne_zero _
  have hrec : ∀ g : ℂ → ℂ, Differentiable ℂ g → (∀ u, g (u + 1) = g u) →
      (∀ u, g (u + ω) = c * e (-u) * g u) → ∀ n, circleCoeff g n = c * e (-n * ω) * circleCoeff g (n + 1) := by
    intro g dg g1 g2 n
    have := integral_shift (g := fun u => e (-n * u) * g u) ((de n).mul dg)
      (fun u => by
        simp only [g1, mul_add, e_add]
        rw [show (-(n:ℂ) * 1) = ((-n : ℤ) : ℂ) by push_cast; ring, e_int, mul_one]) ω
    simp only [circleCoeff]
    rw [← this, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    simp only [g2, mul_add, e_add]
    rw [show -((n + 1 : ℤ) : ℂ) * x = -n * x + -x by push_cast; ring, e_add]
    ring
  have van : ∀ g : ℂ → ℂ, Differentiable ℂ g → (∀ u, g (u + 1) = g u) →
      (∀ u, g (u + ω) = c * e (-u) * g u) → circleCoeff g 0 = 0 → ∀ u, g u = 0 := by
    intro g dg g1 g2 g0
    refine eq_zero_of_fourier dg g1 fun n => ?_
    change circleCoeff g n = 0
    induction n using Int.induction_on with
    | zero => exact g0
    | succ n ih =>
      have := hrec g dg g1 g2 n
      rw [ih] at this
      exact (mul_eq_zero.1 this.symm).resolve_left (mul_ne_zero hc (he0 _))
    | pred n ih =>
      rw [hrec g dg g1 g2, sub_add_cancel, ih, mul_zero]
  have hθ0 : circleCoeff θ 0 ≠ 0 := fun h0 => hv (van θ hθ θ1 θ2 h0 v)
  refine ⟨circleCoeff h 0 / circleCoeff θ 0, fun u => ?_⟩
  refine sub_eq_zero.1 (van (fun u => h u - circleCoeff h 0 / circleCoeff θ 0 * θ u) (hh.sub (hθ.const_mul _))
    (fun u => by simp only [h1, θ1]) (fun u => by simp only [h2, θ2]; ring) ?_ u)
  rw [circleCoeff_sub_mul hh.continuous hθ.continuous, div_mul_cancel₀ _ hθ0, sub_self]

end QOU.QCalculus.GaroufalidisWheelerConnection
