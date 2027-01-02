import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import QOU.Core.CutLimit

/-!
# The Mellin transform of the Gaussian kernel, as a located cut

For `a > 0` and `r > 0` the truncated integrals `∫_{1/(N+1)}^{N+1} t^(a−1) e^(−r t) dt` form a
located cut whose point is `r^(−a) Γ(a)`. This is the termwise step of the Mellin passage from
`θ` to `ξ`: with `a = s/2` and `r = π n²` it gives `Γ(s/2) π^(−s/2) n^(−s)`, whose sum over `n`
is `Γ_ℝ(s) ζ(s)` (Riemann 1859). The integral is read as the limit of its truncations, so the
statement has the corpus form `ConvergesTo _ _`.

Literature: Riemann (1859); Edwards §1.6; Mathlib `Real.integral_rpow_mul_exp_neg_mul_Ioi`.
Archimedean step: T3 `mellin_gaussian_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.MellinGaussianCut

open Filter Topology MeasureTheory Set QOU.Core.CutLimit

/-- **Termwise Mellin transform of the Gaussian kernel as a located cut.** -/
theorem mellin_gaussian_convergesTo {a r : ℝ} (ha : 0 < a) (hr : 0 < r) :
    ConvergesTo
      (fun N : ℕ => ∫ t in Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1),
        t ^ (a - 1) * Real.exp (-(r * t)))
      ((1 / r) ^ a * Real.Gamma a) := by
  have hint : IntegrableOn (fun t : ℝ => t ^ (a - 1) * Real.exp (-(r * t))) (Ioi 0) := by
    have := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := a - 1) (b := r)
      (by linarith) one_pos hr
    refine this.congr_fun (fun t _ => ?_) measurableSet_Ioi
    simp [Real.rpow_one, neg_mul]
  have hmono : Monotone (fun N : ℕ => Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1)) := by
    intro m n hmn x hx
    have hm : (m : ℝ) ≤ n := by exact_mod_cast hmn
    refine ⟨lt_of_le_of_lt ?_ hx.1, le_trans hx.2 (by linarith)⟩
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hU : (⋃ N : ℕ, Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1)) = Ioi 0 := by
    ext x
    simp only [mem_iUnion, mem_Ioc, mem_Ioi]
    constructor
    · rintro ⟨N, h1, _⟩
      exact lt_trans (by positivity) h1
    · intro hx
      obtain ⟨N1, h1⟩ := exists_nat_gt (1 / x)
      obtain ⟨N2, h2⟩ := exists_nat_gt x
      refine ⟨max N1 N2, ?_, ?_⟩
      · have : 1 / x < (max N1 N2 : ℕ) + 1 := by
          have : (N1 : ℝ) ≤ (max N1 N2 : ℕ) := by exact_mod_cast le_max_left _ _
          linarith
        rw [div_lt_iff₀ (by positivity)]
        rw [div_lt_iff₀ hx] at this
        linarith
      · have : (N2 : ℝ) ≤ (max N1 N2 : ℕ) := by exact_mod_cast le_max_right _ _
        linarith
  have hT := tendsto_setIntegral_of_monotone (μ := volume)
    (f := fun t : ℝ => t ^ (a - 1) * Real.exp (-(r * t)))
    (fun N => measurableSet_Ioc) hmono (by rw [hU]; exact hint)
  rw [hU, Real.integral_rpow_mul_exp_neg_mul_Ioi ha hr] at hT
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hT ε hε
  exact ⟨N, fun n hn => by have := hN n hn; rw [Real.dist_eq] at this; exact this⟩

end QOU.Transcendental.Zeta.MellinGaussianCut
