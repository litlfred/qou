import Mathlib.Analysis.Complex.HasPrimitives
import QOU.Transcendental.MathlibExt.SaddleExpansion.Coordinate
import QOU.Transcendental.MathlibExt.SaddleExpansion.PrimitiveExpansion

/-!
# The saddle point method in one complex variable, to all orders

Bean qou-vlow. This contains Proposition 3.2 of T. Ohtsuki, *On the asymptotic expansion of the
Kashaev invariant of the 5₂ knot* (Quantum Topology 7, 2016, `library/ki52`): for
`ψ z = a z² + b₃ z³ + ⋯` holomorphic near `0`, `a ≠ 0`, and a path `C` near `0` joining the two
components of `{Re ψ < 0}`,

  `∫_C exp (N ψ z) dz = √π/(√(-a) √N) (1 + λ₁/N + ⋯ + λ_d/N^d + O(1/N^(d+1)))`.

Here `ψ z = z² u z`, `t = √N`, and there is an analytic amplitude `q`, which the paper does not have.

**Why.** In the coordinate `σ` with `ψ = -σ²` the integral is `∫ exp (-t² w²) g w dw`, with
`g w = q (φ w) φ' w` and `φ = σ⁻¹`. The integrand has a primitive, so only the ends of the path
matter (`exists_norm_primitive_sub_le`). The constants `p j` are the Taylor coefficients of `g`.

The odd moments vanish (`moment_odd`), so with `m = 2d + 2` only the powers `t^(-1-2k)`,
`k ≤ d`, remain, and `moment 0 = √π` (`moment_zero`) gives the first term `c √π / t`.

**What is not here.** Formula (16) of the paper for `λ_k` in terms of the `b_j`; the version in
several variables (Proposition 3.5); the hypotheses for the potential of `5₂`.

Archimedean step: T3 exists_saddle_expansion
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- **The saddle point method to all orders.** Let `u` and `q` be analytic at `0`, with
`u 0 * c² = -1`. There are a neighbourhood `Ω` of `0`, a holomorphic coordinate `σ` on it with
`z² u z = -(σ z)²` and `σ' 0 = 1/c`, and constants `p j` with `p 0 = c q 0`, such that for every path
in `Ω` from `{Re σ < 0}` to `{Re σ > 0}` with both ends in `{Re (z² u z) < 0}`, and every `m`,

`∫ exp (t² z² u z) q z dz = ∑_{j<m} (∫ x^j exp (-x²)) p_j / t^(j+1) + O(1/t^(m+1))`, `t ≥ 1`,

with a constant that depends on the ends of the path only. -/
theorem exists_saddle_expansion {u q : ℂ → ℂ} (hu : AnalyticAt ℂ u 0) (hq : AnalyticAt ℂ q 0) {c : ℂ}
    (hc : u 0 * c ^ 2 = -1) :
    ∃ (Ω : Set ℂ) (σ : ℂ → ℂ) (p : ℕ → ℂ), IsOpen Ω ∧ (0 : ℂ) ∈ Ω ∧ σ 0 = 0 ∧ HasDerivAt σ c⁻¹ 0 ∧
      (∀ z ∈ Ω, z ^ 2 * u z = -(σ z) ^ 2) ∧ p 0 = c * q 0 ∧
      ∀ (m : ℕ), ∀ z₀ ∈ Ω, ∀ z₁ ∈ Ω, (σ z₀).re < 0 → 0 < (σ z₁).re → (z₀ ^ 2 * u z₀).re < 0 →
        (z₁ ^ 2 * u z₁).re < 0 → ∃ C, 0 ≤ C ∧ ∀ t : ℝ, 1 ≤ t → ∀ γ γ' : ℝ → ℂ,
          (∀ s ∈ uIcc (0 : ℝ) 1, γ s ∈ Ω ∧ HasDerivAt γ (γ' s) s) → ContinuousOn γ' (uIcc (0 : ℝ) 1) →
          γ 0 = z₀ → γ 1 = z₁ →
          ‖(∫ s in (0 : ℝ)..1, cexp ((t : ℂ) ^ 2 * (γ s ^ 2 * u (γ s))) * q (γ s) * γ' s)
              - ∑ j ∈ Finset.range m, (t ^ (1 + j))⁻¹ • ((moment j : ℂ) * p j)‖
            ≤ C * (t ^ (1 + m))⁻¹ := by
  obtain ⟨R, Ω, σ, φ, hR, hΩ, h0, hW, hσ0, hφ0, hφ', hφ, hσ, hφΩ⟩ :=
    exists_coordinate hu hc hq.eventually_analyticAt
  have hball : IsOpen (Metric.ball (0 : ℂ) R) := Metric.isOpen_ball
  have hφd : ∀ w ∈ Metric.ball (0 : ℂ) R, HasDerivAt φ (deriv φ w) w := fun w hw =>
    ((hφ w hw).differentiableAt (hball.mem_nhds hw)).hasDerivAt
  -- the amplitude in the new coordinate
  set g : ℂ → ℂ := fun w => q (φ w) * deriv φ w with hg
  have hgd : DifferentiableOn ℂ g (Metric.ball 0 R) := by
    refine DifferentiableOn.mul (fun w hw => ?_) (hφ.deriv hball)
    exact ((hW (hφΩ w hw)).differentiableAt.comp w
      (hφd w hw).differentiableAt).differentiableWithinAt
  obtain ⟨P, hP⟩ := hgd.analyticAt (hball.mem_nhds (Metric.mem_ball_self hR))
  have hT : ∀ m : ℕ, (fun w : ℂ => g w - ∑ j ∈ Finset.range m, w ^ j * P.coeff j)
      =O[𝓝 0] fun w => ‖w‖ ^ m := by
    intro m
    simpa [FormalMultilinearSeries.partialSum] using hP.isBigO_sub_partialSum_pow m
  have hσd0 : HasDerivAt σ c⁻¹ 0 := by
    have := (hσ 0 h0).2.2.2.1
    rwa [hσ0, hφ'] at this
  refine ⟨Ω, σ, fun j => P.coeff j, hΩ, h0, hσ0, hσd0, fun z hz => (hσ z hz).2.2.1, ?_,
    fun m z₀ hz₀ z₁ hz₁ h₀ h₁ h₀' h₁' => ?_⟩
  · have h2 : P.coeff 0 = g 0 := hP.coeff_zero _
    change P.coeff 0 = _
    rw [h2, hg]
    simp only [hφ0, hφ', mul_comm]
  · rw [(hσ z₀ hz₀).2.2.1, neg_re, neg_lt_zero] at h₀'
    rw [(hσ z₁ hz₁).2.2.1, neg_re, neg_lt_zero] at h₁'
    obtain ⟨C, hC, hmain⟩ := exists_norm_primitive_sub_le hgd (hσ z₀ hz₀).1 (hσ z₁ hz₁).1 h₀ h₁
      h₀' h₁' m (hT m)
    refine ⟨C, hC, fun t ht γ γ' hγ hγ' hγ0 hγ1 => ?_⟩
    obtain ⟨F, hF⟩ := (show DifferentiableOn ℂ (fun w => cexp (-(t : ℂ) ^ 2 * w ^ 2) * g w)
      (Metric.ball 0 R) from DifferentiableOn.mul (by fun_prop) hgd).isExactOn_ball
    have hH : ∀ z ∈ Ω, HasDerivAt (fun z => F (σ z))
        (cexp ((t : ℂ) ^ 2 * (z ^ 2 * u z)) * q z) z := by
      intro z hz
      obtain ⟨a1, a2, a3, a4, a5⟩ := hσ z hz
      refine ((hF _ a1).comp z a4).congr_deriv ?_
      rw [hg, a3]
      simp only [a2]
      rw [mul_assoc, mul_assoc, mul_inv_cancel₀ a5, mul_one, neg_mul, mul_neg]
    have hint : (∫ s in (0 : ℝ)..1, cexp ((t : ℂ) ^ 2 * (γ s ^ 2 * u (γ s))) * q (γ s) * γ' s)
        = F (σ z₁) - F (σ z₀) := by
      have hc1 : ContinuousOn γ (uIcc (0 : ℝ) 1) := fun s hs =>
        (hγ s hs).2.continuousAt.continuousWithinAt
      have hcσ : ContinuousOn σ Ω := fun z hz => (hσ z hz).2.2.2.1.continuousAt.continuousWithinAt
      have hcf : ContinuousOn (fun s => cexp (-(t : ℂ) ^ 2 * σ (γ s) ^ 2) * q (γ s) * γ' s)
          (uIcc (0 : ℝ) 1) := by
        have b1 := hcσ.comp hc1 fun s hs => (hγ s hs).1
        have b2 : ContinuousOn (fun s => q (γ s)) (uIcc (0 : ℝ) 1) := fun s hs =>
          ((hW (hγ s hs).1).continuousAt.comp (hγ s hs).2.continuousAt).continuousWithinAt
        refine (ContinuousOn.mul ?_ b2).mul hγ'
        exact continuous_exp.comp_continuousOn (continuousOn_const.mul (b1.pow 2))
      have h3 := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (fun s hs => (hH _ (hγ s hs).1).comp_of_eq s (hγ s hs).2 rfl)
        ((hcf.congr fun s hs => by
          rw [(hσ _ (hγ s hs).1).2.2.1, neg_mul, mul_neg]).intervalIntegrable)
      rw [h3]
      simp only [Function.comp, hγ0, hγ1]
    rw [hint]
    exact hmain t ht F hF

end GaussianSaddle
