import QOU.Transcendental.MathlibExt.QGamma.DifferentiableOnQGamma

/-!
# MathlibExt.QGamma — the `q`-Gamma function and the `q`-Wielandt theorem

`Γ_q(s) = (1 − q)^{1−s} (q;q)_∞/(q^s;q)_∞` for real `0 < q < 1` and `0 < re s`.

* `q_wielandt`: a function holomorphic on `0 < re s`, with `f 1 = 1` and
  `f (s+1) = (1 − q^s)/(1 − q) · f s`, bounded on `1 ≤ re s < 2`, equals `Γ_q` (place 2 of the
  `q`-Gamma plan, issue #11976).
* `qGamma_one`, `qGamma_add_one`, `differentiableOn_qGamma`, `exists_bound_qGamma`: `Γ_q` itself
  satisfies all four hypotheses, so the theorem characterises it.

The proof is Wielandt's. `1/Γ_q` is entire and bounded for `1 ≤ re s`, so `f/Γ_q` is 1-periodic and
bounded; it extends to a bounded entire function (`eq_const_of_periodic`), hence is constant.

Archimedean step: T1 exists_bound_qGamma

-- Ref: [askey1978] R. Askey, *The q-gamma and q-beta functions*, Applicable Analysis 8(2)
--   (1978), 125–141, for the `q`-Gamma function and its real (log-convex) characterisation;
--   R. Remmert, *Wielandt's theorem about the Γ-function*, Amer. Math. Monthly 103 (1996),
--   214–220, for the classical argument.
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

/-- `Γ_q` satisfies the boundedness hypothesis of `q_wielandt`. -/
theorem exists_bound_qGamma (h0 : 0 < q) (h1 : q < 1) :
    ∃ M : ℝ, ∀ s : ℂ, 1 ≤ s.re → s.re < 2 → ‖qGamma q s‖ ≤ M := by
  have hq := norm_q_lt h0 h1
  refine ⟨(1 - q) ^ (-1 : ℝ) * (‖pochInf (q : ℂ) q‖ * ∑' n, ‖recTerm (q : ℂ) q n‖),
    fun s hs hs2 => ?_⟩
  have hle : ‖(q : ℂ) ^ s‖ ≤ ‖(q : ℂ)‖ := by
    rw [norm_cpow_q h0, norm_real, Real.norm_of_nonneg h0.le]
    simpa using Real.rpow_le_rpow_of_exponent_ge h0 h1.le hs
  have h4 : (1 - q) ^ (1 - s).re ≤ (1 - q) ^ (-1 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_ge (by linarith) (by linarith) (by simp; linarith)
  rw [qGamma, norm_mul, norm_cpow_eq_rpow_re_of_pos (by linarith), div_eq_mul_inv, norm_mul]
  exact mul_le_mul h4 (mul_le_mul_of_nonneg_left (norm_inv_pochInf_le hq hq hle) (norm_nonneg _))
    (by positivity) (Real.rpow_nonneg (by linarith) _)

end MathlibExt.QGamma
