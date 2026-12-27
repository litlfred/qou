import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Flat.FlatOfQseries

/-!
# McSpirit–Rolen, Theorem 1.5: functions that are exponentially small at a cusp

A step of `Theorem15`.

Archimedean step: T2 isBorelLaplaceSum_polynomial
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- **A polynomial is its own Borel–Laplace sum** in every direction. -/
theorem isBorelLaplaceSum_polynomial (P : Polynomial ℂ) {θ : ℝ} {w : ℂ}
    (h : 0 < Real.cos (θ - w.arg)) (hw : w ≠ 0) :
    IsBorelLaplaceSum (P : PowerSeries ℂ) θ w (P.eval w) := by
  obtain ⟨h1, h2⟩ := re_dir θ hw h
  set B : ℂ → ℂ := fun u => ∑ n ∈ P.support, P.coeff n / n.factorial * u ^ n with hB
  have hs : ∀ u, HasSum (fun n => PowerSeries.coeff n (borel 1 (P : PowerSeries ℂ)) * u ^ n)
      (B u) := fun u => by
    have e : ∀ n, PowerSeries.coeff n (borel 1 (P : PowerSeries ℂ)) = P.coeff n / n.factorial :=
      fun n => by rw [borel, PowerSeries.coeff_mk, Polynomial.coeff_coe, Gamma_nat_eq_factorial]
    simp only [e]
    exact hasSum_sum_of_ne_finset_zero fun n hn => by
      rw [Polynomial.notMem_support_iff.1 hn, zero_div, zero_mul]
  have hd : Differentiable ℂ B := by fun_prop
  have m := fun n => lap_monomial h1 (P.coeff n / n.factorial) n
  have e2 : laplaceIntegrand B θ w = fun t => ∑ n ∈ P.support,
      lapIntg (fun u => P.coeff n / n.factorial * u ^ n) θ w t := by
    funext t
    simp only [laplaceIntegrand, lapIntg, hB, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [neg_div, show (t : ℂ) * exp (θ * I) / w = exp (θ * I) / w * t by ring]
  refine ⟨h2, B, ⟨hd.analyticAt 0, .of_forall hs⟩, fun t _ => hd.analyticAt _, ?_, ?_⟩
  · rw [e2]; exact integrable_finset_sum _ fun n _ => (m n).1
  · rw [e2, integral_finset_sum _ fun n _ => (m n).1, Finset.mul_sum, Polynomial.eval_eq_sum,
      Polynomial.sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    have := (m n).2
    rw [lap] at this
    rw [this, div_mul_cancel₀ _ (by exact_mod_cast n.factorial_ne_zero)]

end QOU.MassTheory.McSpiritRolenModularResurgence
