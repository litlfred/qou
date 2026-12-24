import QOU.Transcendental.QCalculus.QExponentialAsymptotics.ProductEqExp
import QOU.Transcendental.QCalculus.QExponentialAsymptotics.QDilogBound

/-!
# The `q`-exponential as `q → 1⁻`

Fock–Goncharov, *Cluster ensembles, quantization and the dilogarithm*, eq. (54): as `q → 1⁻`,

  `Ψ_q(x) ∼ exp (L₂(x)/log q²)`,   `L₂(x) = ∫₀ˣ log (1 + t) dt/t = -Li₂(-x)`,

for `Ψ_q(x) = Π_{a≥1} (1 + q^{2a-1} x)⁻¹` and `|x| < 1`. The statement here is that the quotient of
the two sides tends to `1`, for every complex `x` with `‖x‖ < 1`. The steps are

1. `abs_inv_sub_inv_sinh_le`: `|1/t - 1/sinh t| ≤ t/2`;
2. `norm_tsum_sub_cLiTwo_le`: `‖L₂(y; q) - Li₂(y)/log q²‖ ≤ (-log q)/(4(1 - ‖y‖))`;
3. `summable_pow_div`: absolute convergence of the double series behind step 4;
4. `tprod_eq_exp_tsum`: `Ψ_q(x)⁻¹ = exp (L₂(-x; q))`;
5. `tendsto_psi_mul_exp`: the asymptotics.

The source prints `log Ψ_q(x) = L₂(x; q)` and `L₂(x; q) ∼ L₂(x)/log q²`. With its own definition
`L₂(x; q) = Σ xⁿ/(n (qⁿ - q⁻ⁿ))` the correct relations are `log Ψ_q(x) = -L₂(-x; q)` (step 4) and
`L₂(y; q) ∼ Li₂(y)/log q²` (step 2). The two sign errors cancel, and the asymptotics of `Ψ_q` is as
printed. The formal identities (51)–(53) are in `QCalculus.QExponential`.

-- Ref: [fock-goncharov2009] eqs. (51)–(54), §3

Archimedean step: T3 tendsto_psi_mul_exp
-/

namespace QOU.QCalculus.QExponentialAsymptotics

open Filter Topology
open QOU.MathlibExt (cLiTwo)

/-- **Fock–Goncharov (54).** For complex `x` with `‖x‖ < 1`, as `q → 1⁻` through real numbers,
`Ψ_q(x)/exp (L₂(x)/log q²) → 1`, where `L₂(x) = -Li₂(-x)`.
Cited result: arxiv-math-0311245v7#equation:51 -/
theorem tendsto_psi_mul_exp {x : ℂ} (hx : ‖x‖ < 1) :
    Tendsto (fun q : ℝ => (∏' a : ℕ, (1 + (q : ℂ) ^ (2 * a + 1) * x))⁻¹ /
      Complex.exp (-cLiTwo (-x) / (Real.log (q ^ 2) : ℂ))) (𝓝[<] 1) (𝓝 1) := by
  have hy : ‖-x‖ < 1 := by rwa [norm_neg]
  have hev : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 := by
    filter_upwards [Ioo_mem_nhdsLT (zero_lt_one' ℝ)] with q hq using hq
  have hbound : Tendsto (fun q : ℝ => -Real.log q / (4 * (1 - ‖-x‖))) (𝓝[<] 1) (𝓝 0) := by
    have h1 : Tendsto (fun q : ℝ => -Real.log q / (4 * (1 - ‖-x‖))) (𝓝 1)
        (𝓝 (-Real.log 1 / (4 * (1 - ‖-x‖)))) :=
      ((Real.continuousAt_log one_ne_zero).tendsto.neg).div_const _
    rw [Real.log_one, neg_zero, zero_div] at h1
    exact h1.mono_left nhdsWithin_le_nhds
  have hdiff : Tendsto (fun q : ℝ =>
      ∑' n : ℕ, (-x) ^ n / (n * ((q : ℂ) ^ n - ((q : ℂ)⁻¹) ^ n)) -
        cLiTwo (-x) / (Real.log (q ^ 2) : ℂ))
      (𝓝[<] 1) (𝓝 0) :=
    squeeze_zero_norm' (hev.mono fun q hq => norm_tsum_sub_cLiTwo_le hq.1 hq.2 hy) hbound
  have hneg := hdiff.neg
  rw [neg_zero] at hneg
  have hexp := (Complex.continuous_exp.tendsto 0).comp hneg
  rw [Complex.exp_zero] at hexp
  refine hexp.congr' (hev.mono fun q hq => ?_)
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast hq.1.ne'
  have hqn : ‖(q : ℂ)‖ < 1 := by
    rw [Complex.norm_real, Real.norm_of_nonneg hq.1.le]; exact hq.2
  beta_reduce
  rw [Function.comp_apply, tprod_eq_exp_tsum hq0 hqn hx.le, ← Complex.exp_neg, ← Complex.exp_sub]
  congr 1
  ring

end QOU.QCalculus.QExponentialAsymptotics
