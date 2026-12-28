import QOU.Transcendental.MathlibExt.Polylog.SingleValued.CoeffEqZeroOfIsLittleO
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.SingleValuedRadialTaylor

/-!
# `SingleValued`, `coeff_radialPoly_odd_of_expansion`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 coeff_radialPoly_odd_of_expansion
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- If the reflected function has a Taylor expansion of order `n` across the circle, the odd coefficients of its one-sided expansion vanish. -/
theorem coeff_radialPoly_odd_of_expansion {n : ℕ} {c : ℕ → ℝ} {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1)
    (h : ∃ p : Polynomial ℝ, (fun t : ℝ => reflectedPolylog n c (Complex.exp t * u) - p.eval t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n)
    {k : ℕ} (hk : Odd k) (hkn : k ≤ n) : (radialPoly n c u).coeff k = 0 := by
  obtain ⟨p, hp⟩ := h
  have hT := correctedPolylog_radial_taylor n c hu h1
  have hl := hp.mono (nhdsWithin_mono 0 fun t (ht : t < 0) => ht.ne)
  have hneg : Tendsto (fun t : ℝ => -t) (𝓝[<] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (continuous_neg (G := ℝ)).tendsto 0
      rw [neg_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t (ht : t < 0)
      exact neg_ne_zero.2 ht.ne
  have hr := (hp.comp_tendsto hneg).trans_isBigO (IsBigO.of_bound 1 (Eventually.of_forall fun t => by simp) : _ =O[𝓝[<] 0] fun t : ℝ => t ^ n)
  have e1 : (fun t : ℝ => (radialPoly n c u - p).eval t) =o[𝓝[<] 0] fun t : ℝ => t ^ n := by
    refine (hl.sub hT).congr' ?_ EventuallyEq.rfl
    filter_upwards [self_mem_nhdsWithin] with t ht
    rw [reflectedPolylog_left hu ht, Polynomial.eval_sub]; ring
  have e2 : (fun t : ℝ => (radialPoly n c u - p.comp (-Polynomial.X)).eval t) =o[𝓝[<] 0] fun t : ℝ => t ^ n := by
    refine (hr.sub hT).congr' ?_ EventuallyEq.rfl
    filter_upwards [self_mem_nhdsWithin] with t ht
    simp only [Function.comp]
    rw [reflectedPolylog_exp_neg n c hu, reflectedPolylog_left hu ht, Polynomial.eval_sub, Polynomial.eval_comp, Polynomial.eval_neg,
      Polynomial.eval_X]; ring
  have f1 := coeff_eq_zero_of_isLittleO e1 k hkn
  have f2 := coeff_eq_zero_of_isLittleO e2 k hkn
  rw [Polynomial.coeff_sub] at f1 f2
  have f3 : (p.comp (-Polynomial.X)).coeff k = -p.coeff k := by
    rw [show (-Polynomial.X : Polynomial ℝ) = Polynomial.C (-1) * Polynomial.X by simp, Polynomial.comp_C_mul_X_coeff, hk.neg_one_pow]
    ring
  rw [f3] at f2
  linarith

end Polylog
