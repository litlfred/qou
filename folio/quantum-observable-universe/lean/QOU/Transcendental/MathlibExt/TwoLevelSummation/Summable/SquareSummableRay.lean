import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform

/-!
# The square of the `q`-Euler series is summable at two levels: `square_summable_ray`

A step of `Summable`.

Archimedean step: T2 square_summable_ray
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

/-- **Theorem 4.13 of Di Vizio, Ramis, Sauloy and Zhang, continuous version**, with real base
`q = p²`, `p > 1`. The variable is `x = e^w`, so `w` runs over the Riemann surface of `log`.

The series is `Ŷ = (Σ q^(n(n-1)/2) xⁿ)²`, with `q`-Borel transform `φ` (`hasSum_phi`). The first
transform along the ray of argument `α` converges for `|x|² < p` and continues to `f₁`; the second
transform, of `f₁`, converges for every `x`. Its value `f₂` solves equation (4.12.1), and `Ŷ` is
its asymptotic expansion at `0` in every sector. The ray must miss the poles `q^n` of `φ` and the
poles `x² = p` of `f₁`, which is `α ∉ πℤ`.

Cited result: equations-aux-q-differences#theorem:4.13 -/
theorem square_summable_ray {p : ℝ} (hp : 1 < p) {α : ℝ} (hα : ∀ n : ℤ, α ≠ n * Real.pi) :
    ∃ f₁ f₂ : ℂ → ℂ,
      (∀ w, ‖Complex.exp w‖ ^ 2 < p →
        Integrable (fun s : ℝ => gaussK (Real.log p) (s + α * Complex.I - w) *
          phi ((p : ℂ) ^ 2) (Complex.exp (s + α * Complex.I))) ∧
        ∫ s : ℝ, gaussK (Real.log p) (s + α * Complex.I - w) *
          phi ((p : ℂ) ^ 2) (Complex.exp (s + α * Complex.I)) = f₁ w) ∧
      (∀ w, Complex.exp w ^ 2 ≠ p → DifferentiableAt ℂ f₁ w) ∧
      (∀ w, Integrable (fun s : ℝ => gaussK (Real.log p) (s + α * Complex.I - w) *
          f₁ (s + α * Complex.I)) ∧
        ∫ s : ℝ, gaussK (Real.log p) (s + α * Complex.I - w) * f₁ (s + α * Complex.I) = f₂ w) ∧
      Differentiable ℂ f₂ ∧
      (∀ w, ((p : ℂ) ^ 2) ^ 2 * Complex.exp w ^ 3 * f₂ (w + 4 * Real.log p) -
        Complex.exp w * (1 + Complex.exp w) * f₂ (w + 2 * Real.log p) + f₂ w = 1 + Complex.exp w) ∧
      ∀ N : ℕ, ∀ A : ℝ, ∃ B : ℝ, ∀ w : ℂ, |w.im| ≤ A →
        ‖f₂ w - ∑ m ∈ range N, PowerSeries.coeff m (eulerSeries ((p : ℂ) ^ 2) ^ 2) *
            Complex.exp w ^ m‖ ≤
          B * ‖Complex.exp w‖ ^ N := by
  have h0 : 0 < p := by linarith
  have hℓ := Real.log_pos hp
  have H := gaussKernel_avoids hℓ hα
  have hexp : Complex.exp ((Real.log p : ℝ) : ℂ) = p :=
      by rw [← Complex.ofReal_exp, Real.exp_log h0]
  set L := gaussKernel hℓ α with hL
  have eℓ : L.ℓ = ((Real.log p : ℝ) : ℂ) := rfl
  have eD : ∀ w, w ∈ L.D := fun w => Set.mem_univ w
  refine ⟨L.mid, L.total, fun w hw => ?_, fun w hw => ?_, fun w => ⟨?_, rfl⟩,
    fun w => H.differentiable_total (eD w), fun w => ?_, fun N A => ?_⟩
  · have h := H.laplace_phi (by rw [eℓ]; exact_mod_cast hℓ) (eD w)
      (by rw [eℓ, hexp, Complex.norm_real, Real.norm_of_nonneg h0.le]; exact hw)
    rw [eℓ, hexp] at h
    exact h
  · exact H.differentiable_mid (eD w) (by rw [eℓ, hexp]; exact hw)
  · exact integrable_K_mul (eD w) H.bdd_mid
  · have h := H.total_eq (eD w)
    rwa [eℓ, hexp] at h
  · obtain ⟨B, hB, h⟩ := H.total_asymptotic N
    obtain ⟨C, -, hC⟩ := gaussKernel_kernelNorm hℓ α A
    refine ⟨B * C, fun w hw => ?_⟩
    have h1 := h w (eD w)
    rw [eℓ, hexp] at h1
    exact h1.trans (by gcongr; exact hC w hw)

end MathlibExt.TwoLevel
