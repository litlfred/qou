import QOU.Transcendental.Observations.CoulombFormDomain.InnerExpL2

/-!
# CoulombFormDomain: `eq_zero_of_inner`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 eq_zero_of_inner
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- **Density in `L²`**: an element orthogonal to all `r^k e^{−qr} Q`, `Q` a polynomial, is `0`. -/
theorem eq_zero_of_inner {q : ℝ} (hq : 0 < q) (k : ℕ) {y : L2}
    (h : ∀ Q : ℝ[X], ⟪expL2 hq (X ^ k * Q), y⟫ = 0) : y = 0 := by
  have hy := Lp.memLp y
  have hint : ∀ Q : ℝ[X], Integrable (fun r => (expPoly q Q r : ℂ) * y r)
      (volume.restrict (Ioi 0)) := fun Q => by
    first | exact MemLp.integrable_mul (expPoly_memLp hq Q) hy | simpa [mul_comm, Function.comp_def] using MemLp.integrable_mul (expPoly_memLp hq Q) hy | (convert MemLp.integrable_mul (expPoly_memLp hq Q) hy using 2 <;> simp [mul_comm, Function.comp_def])
  have hI : ∀ Q : ℝ[X], ∫ r in Ioi 0, (expPoly q (X ^ k * Q) r : ℂ) * y r = 0 := by
    intro Q
    rw [← h Q, L2.inner_def]
    refine integral_congr_ae ?_
    filter_upwards [(expPoly_memLp hq (X ^ k * Q)).coeFn_toLp] with r h1
    rw [expL2, h1]; simp [mul_comm]
  -- a real part of `y` with all weighted moments zero vanishes
  have key : ∀ L : ℂ →L[ℝ] ℝ, (∀ (a : ℝ) (z : ℂ), L (a * z) = a * L z) →
      (fun r => expPoly q (X ^ k) r * L (y r)) =ᵐ[volume.restrict (Ioi 0)] 0 := by
    intro L hL
    have hLm : AEStronglyMeasurable (fun r => L (y r)) (volume.restrict (Ioi 0)) :=
      L.continuous.comp_aestronglyMeasurable (Lp.aestronglyMeasurable y)
    refine MomentDeterminacy.ae_eq_zero_of_moments (δ := q / 2) (half_pos hq)
      ((expPoly_continuous q _).aestronglyMeasurable.mul hLm) ?_ fun n => ?_
    · have h2 : MemLp (fun r => L (y r)) 2 (volume.restrict (Ioi 0)) := L.comp_memLp' hy
      have h1 : MemLp (expPoly (q / 2) (X ^ k)) 2 (volume.restrict (Ioi 0)) := by
        simpa using (expPoly_memLp (half_pos hq) (X ^ k)).re
      refine (h1.integrable_mul h2).congr ?_
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
      have hr' : (0 : ℝ) < r := hr
      simp only [Pi.mul_apply, expPoly, abs_of_pos hr']
      rw [show -(q / 2 * r) = q / 2 * r + -(q * r) by ring, Real.exp_add]; ring
    · have h3 := congrArg L (hI (X ^ n))
      rw [← L.integral_comp_comm (hint _), map_zero] at h3
      refine Eq.trans ?_ h3
      refine integral_congr_ae (Eventually.of_forall fun r => ?_)
      simp only [hL, expPoly, eval_mul, eval_pow, eval_X]; ring
  have hre := key Complex.reCLM fun a z => by simp
  have him := key Complex.imCLM fun a z => by simp
  rw [Lp.eq_zero_iff_ae_eq_zero]
  filter_upwards [hre, him, ae_restrict_mem measurableSet_Ioi] with r h1 h2 hr
  have hr' : (0 : ℝ) < r := hr
  have hpos : expPoly q (X ^ k) r ≠ 0 := by simp [expPoly, hr'.ne']
  apply Complex.ext
  · exact (mul_eq_zero.1 h1).resolve_left hpos
  · exact (mul_eq_zero.1 h2).resolve_left hpos

end QOU.Transcendental.Observations.CoulombFormDomain
