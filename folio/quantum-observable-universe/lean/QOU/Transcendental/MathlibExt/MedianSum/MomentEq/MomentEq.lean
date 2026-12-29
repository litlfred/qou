import QOU.Transcendental.MathlibExt.MedianSum.BorelRay
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.NumberTheory.LSeries.Basic
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Moments and the Dirichlet series of the second expansion: `moment_eq`

A step of `MomentEq`.

Archimedean step: T2 moment_eq
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology Asymptotics

namespace MathlibExt.MedianSum

/-- `M_n = n! Σ b_m / (iλm)^{n+1}`, when the series converges absolutely. -/
theorem moment_eq {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} (hD : DualExp G p lam b) {n : ℕ}
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (n + 1)) :
    moment G p n = n.factorial * ∑' m : ℕ, b m / (I * lam * m) ^ (n + 1) := by
  have hl := hD.lam_pos
  set e : ℂ := exp (-((Real.pi / 2 : ℝ) * I)) with he
  have hen : ‖e‖ = 1 := by
    rw [he, show -(((Real.pi / 2 : ℝ) : ℂ) * I) = ((-(Real.pi / 2) : ℝ) : ℂ) * I by push_cast; ring]
    exact norm_exp_ofReal_mul_I _
  have h1 := hasSum_dual hD hb (β := Real.pi / 2) (by linarith [Real.pi_pos])
    (by linarith [Real.pi_pos]) (h := fun s : ℝ => e * (e * s) ^ n) (C := 1)
    (by fun_prop : Continuous fun s : ℝ => e * (e * s) ^ n).aestronglyMeasurable
    (fun s hs' => by
      rw [norm_mul, norm_pow, norm_mul, hen, one_mul, one_mul, one_mul, Complex.norm_real,
        Real.norm_of_nonneg hs'.le])
  rw [moment, ray_eq_s, ← tsum_mul_left]
  refine Eq.trans ?_ (h1.tsum_eq.symm.trans (tsum_congr fun m => ?_))
  · refine setIntegral_congr_fun measurableSet_Ioi fun s _ => ?_
    simp [he]
  · rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp [hD.zero]
    have hm : (0 : ℝ) < m := by exact_mod_cast h0
    have hre : 0 < (I * lam * m * e).re := by
      rw [he, re_rate, Real.sin_pi_div_two]; positivity
    have h2 := integral_pow_mul_exp hre n
    have h3 : ∀ s : ℝ, exp (-(I * lam * m * e * s)) * (e * (e * s) ^ n) =
        e ^ (n + 1) * (exp (-(I * lam * m * e * s)) * (s : ℂ) ^ n) := fun s => by ring
    simp_rw [← he, h3]
    rw [integral_const_mul, h2, mul_pow (I * lam * m : ℂ)]
    have : e ≠ 0 := exp_ne_zero _
    field_simp

end MathlibExt.MedianSum
