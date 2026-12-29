import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertSwap
import QOU.Transcendental.MathlibExt.PowerStateIntegral.HasDerivAtTprod
import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.Defs

/-!
# The derivative of `(q; q)_∞` in `τ`

One step of `PowerStateIntegral.lean`.

The logarithmic derivative is the sum of `−n qⁿ/(1 − qⁿ)`.

Archimedean step: T3 euler_deriv
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open MathlibExt.QPochhammerTheta (qPochInf)

/-- `d/dτ (q; q)_∞ = −2πi L₂(q) (q; q)_∞` for `q = e^{2πiτ}`. -/
theorem euler_deriv {τ : ℂ} (hτ : 0 < τ.im) :
    HasDerivAt (fun τ => qPochInf (e τ) (e τ)) (-(2 * Real.pi * I * lamTwoInf (e τ) * qPochInf (e τ) (e τ))) τ := by
  have ne' : ∀ x : ℂ, ‖e x‖ = Real.exp (-(2 * Real.pi * x.im)) := fun x => by
    unfold e; rw [norm_exp]; congr 1; simp
  have pi := Real.pi_pos
  obtain ⟨r, hr⟩ : ∃ r, r = Real.exp (-(2 * Real.pi * (τ.im / 2))) := ⟨_, rfl⟩
  have r0 : 0 < r := hr ▸ Real.exp_pos _
  have r1 : r < 1 := by rw [hr, Real.exp_lt_one_iff]; have := mul_pos pi hτ; linarith
  obtain ⟨s, hs⟩ : ∃ s : Set ℂ, s = {x | τ.im / 2 < x.im} := ⟨_, rfl⟩
  have so : IsOpen s := hs ▸ isOpen_lt continuous_const continuous_im
  have ts : τ ∈ s := by rw [hs]; exact half_lt_self hτ
  have lt : ∀ x ∈ s, ‖e x‖ < r := fun x hx => by
    rw [hs] at hx
    rw [ne', hr]
    refine Real.exp_lt_exp.2 (neg_lt_neg ?_)
    exact mul_lt_mul_of_pos_left hx (by positivity)
  have q1 := (lt τ ts).trans r1
  have nz : ∀ j : ℕ, 1 - e τ ^ (j + 1) ≠ 0 := fun j h => by
    have h1 : ‖e τ ^ (j + 1)‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) q1 j.succ_ne_zero
    rw [← sub_eq_zero.1 h, norm_one] at h1
    exact lt_irrefl _ h1
  have de : ∀ x, HasDerivAt e (2 * Real.pi * I * e x) x := fun x => by
    have := ((hasDerivAt_id x).const_mul (2 * Real.pi * I)).cexp
    exact (show HasDerivAt e _ x from this).congr_deriv (by unfold e; simp only [id]; ring)
  have dg : ∀ j : ℕ, deriv (fun x => -(e x ^ (j + 1))) τ = -((j + 1 : ℂ) * (2 * Real.pi * I) * e τ ^ (j + 1)) := fun j => by
    rw [((de τ).fun_pow (j + 1)).fun_neg.deriv]; push_cast; rw [pow_succ]; ring
  have ed : Differentiable ℂ e := fun x => (de x).differentiableAt
  have t : ∀ j : ℕ, deriv (fun x => -(e x ^ (j + 1))) τ / (1 + -(e τ ^ (j + 1))) =
      -(2 * Real.pi * I) * ((j + 1 : ℂ) * (e τ ^ (j + 1) / (1 - e τ ^ (j + 1)))) := fun j => by
    rw [dg, ← sub_eq_add_neg]; ring
  have S := (lambert_swap q1).mul_left (-(2 * Real.pi * I))
  have h := hasDerivAt_tprod (g := fun (j : ℕ) x => -(e x ^ (j + 1))) (u := fun j => r ^ j) so
    (summable_geometric_of_lt_one r0.le r1) (fun j => (ed.fun_pow _).fun_neg.differentiableOn)
    (fun j x hx => by
      rw [norm_neg, norm_pow]
      exact (pow_le_pow_left₀ (norm_nonneg _) (lt x hx).le _).trans (pow_le_pow_of_le_one r0.le r1.le j.le_succ)) ts
    (fun j => by rw [← sub_eq_add_neg]; exact nz j) (by simp only [t]; exact S.summable)
  have fe : ∀ x, qPochInf (e x) (e x) = ∏' j : ℕ, (1 + -(e x ^ (j + 1))) := fun x => tprod_congr fun j => by ring
  refine (h.congr_of_eventuallyEq (Eventually.of_forall fe)).congr_deriv ?_
  simp only [t]
  rw [S.tsum_eq, fe]; ring

end Complex.Faddeev
