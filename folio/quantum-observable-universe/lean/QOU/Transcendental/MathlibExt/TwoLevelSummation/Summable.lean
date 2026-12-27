import QOU.Transcendental.MathlibExt.TwoLevelSummation.Summable.DifferentiableAtOfExp

/-!
# The square of the `q`-Euler series is summable at two levels

Theorem 4.13 of Di Vizio, Ramis, Sauloy and Zhang, along a ray and along a spiral.

Archimedean step: T2 square_summable_spiral
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

/-- **Theorem 4.13 of Di Vizio, Ramis, Sauloy and Zhang, discrete version**, with complex base
`q = p²`, `|p| > 1`, along the spiral `c p^ℤ`.

The first transform of `φ` converges for `|x|² < |p|` and continues to `f₁`; the second one, of
`f₁`, converges for all `x ≠ 0` off the spiral `-c p^ℤ`. Its value `f₂` solves equation (4.12.1),
and `Ŷ` is its asymptotic expansion at `0`, uniformly at relative distance `ρ` from that spiral.
The conditions on `c` say that the spiral misses the poles of `φ` and those of `f₁`.

Cited result: equations-aux-q-differences#theorem:4.13 -/
theorem square_summable_spiral {p c : ℂ} (hp : 1 < ‖p‖) (hc : c ≠ 0) (h1 : ∀ n : ℤ, c ≠ p ^ n)
    (h2 : ∀ n : ℤ, c ^ 2 ≠ p ^ (2 * n + 1)) :
    ∃ f₁ f₂ : ℂ → ℂ,
      (∀ x, x ≠ 0 → (∀ n : ℤ, x ≠ -(c * p ^ n)) → ‖x‖ ^ 2 < ‖p‖ →
        HasSum (fun k : ℤ => phi (p ^ 2) (c * p ^ k) / theta p⁻¹ (c * p ^ k / x)) (f₁ x)) ∧
      (∀ x, x ≠ 0 → (∀ n : ℤ, x ≠ -(c * p ^ n)) → x ^ 2 ≠ p → DifferentiableAt ℂ f₁ x) ∧
      (∀ x, x ≠ 0 → (∀ n : ℤ, x ≠ -(c * p ^ n)) →
        HasSum (fun k : ℤ => f₁ (c * p ^ k) / theta p⁻¹ (c * p ^ k / x)) (f₂ x) ∧
        DifferentiableAt ℂ f₂ x ∧
        (p ^ 2) ^ 2 * x ^ 3 * f₂ ((p ^ 2) ^ 2 * x) - x * (1 + x) * f₂ (p ^ 2 * x) + f₂ x = 1 + x) ∧
      ∀ N : ℕ, ∀ ρ > 0, ∃ B : ℝ, ∀ x, x ≠ 0 → (∀ n : ℤ, ρ ≤ ‖1 + c * p ^ n / x‖) →
        ‖f₂ x - ∑ m ∈ range N, PowerSeries.coeff m (eulerSeries (p ^ 2) ^ 2) * x ^ m‖ ≤ B *
            ‖x‖ ^ N := by
  have hp0 : p ≠ 0 := norm_pos_iff.1 (by linarith)
  have hℓ : 0 < (Complex.log p).re := by rw [Complex.log_re]; exact Real.log_pos hp
  have ep : Complex.exp (Complex.log p) = p := Complex.exp_log hp0
  have ec : Complex.exp (Complex.log c) = c := Complex.exp_log hc
  have H := thetaKernel_avoids hℓ (Complex.log c) (by rwa [ep, ec]) (by rwa [ep, ec])
  set L := thetaKernel hℓ (Complex.log c) with hL
  have eℓ : L.ℓ = Complex.log p := rfl
  have eω : ∀ k : ℤ, Complex.exp (L.ω k) = c * p ^ k := fun k => by
    change Complex.exp (Complex.log c + k * Complex.log p) = _
    rw [Complex.exp_add, Complex.exp_int_mul, ep, ec]
  have eK : ∀ (k : ℤ) w, L.K (L.ω k - w) = (theta p⁻¹ (c * p ^ k / Complex.exp w))⁻¹ :=
      fun k w => by
    change (theta (Complex.exp (Complex.log p))⁻¹ (Complex.exp (L.ω k - w)))⁻¹ = _
    rw [Complex.exp_sub, eω, ep]
  have eD : ∀ x, x ≠ 0 → (∀ n : ℤ, x ≠ -(c * p ^ n)) → Complex.log x ∈ L.D := fun x hx h => by
    change theta (Complex.exp (Complex.log p))⁻¹ (Complex.exp (Complex.log c - Complex.log x)) ≠ 0
    rw [Complex.exp_sub, ep, ec, Complex.exp_log hx]
    refine theta_ne_zero (inv_ne_zero hp0) (by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hp)
        (div_ne_zero hc hx)
      fun n hn => h n ?_
    rw [div_eq_iff hx, inv_zpow] at hn
    rw [hn]; field_simp [zpow_ne_zero n hp0]
  have hl : ∀ (h : ℂ → ℂ) w w', Complex.exp w = Complex.exp w' → L.laplace h w = L.laplace h w' :=
      fun h w w' e => by
    simp only [laplace, eK, e]
  have elog : ∀ w, Complex.exp (Complex.log (Complex.exp w)) = Complex.exp w := fun w =>
    Complex.exp_log (Complex.exp_ne_zero w)
  have hm : ∀ w, L.mid (Complex.log (Complex.exp w)) = L.mid w := fun w => by
    rw [mid, mid, G, elog, hl cay _ _ (elog w)]
  have ht : ∀ w, L.total (Complex.log (Complex.exp w)) = L.total w := fun w => hl _ _ _ (elog w)
  have hsum : ∀ (h : ℂ → ℂ) w, Integrable (fun k => L.K (L.ω k - w) * h (L.ω k)) Measure.count →
      HasSum (fun k : ℤ => h (L.ω k) / theta p⁻¹ (c * p ^ k / Complex.exp w)) (L.laplace h w) :=
          fun h w hi => by
    rw [laplace, integral_countable' hi]
    simp only [Measure.real, Measure.count_singleton, ENNReal.toReal_one, one_smul]
    refine ((integrable_count_iff.1 hi).of_norm.hasSum).congr_fun fun k => ?_
    rw [eK, div_eq_inv_mul]
  refine ⟨fun x => L.mid (Complex.log x), fun x => L.total (Complex.log x), fun x hx h h3 => ?_,
    fun x hx h h3 => ?_, fun x hx h => ⟨?_, ?_, ?_⟩, fun N ρ hρ => ?_⟩
  · have h4 := H.laplace_phi (by rwa [eℓ]) (eD x hx h) (by rwa [eℓ, ep, Complex.exp_log hx])
    rw [eℓ, ep] at h4
    have h5 := hsum (fun u => phi (p ^ 2) (Complex.exp u)) _ h4.1
    rw [show L.laplace (fun u => phi (p ^ 2) (Complex.exp u)) (Complex.log x) = _ from h4.2] at h5
    simpa only [eω, Complex.exp_log hx] using h5
  · have h4 := differentiableAt_of_exp (F := fun x => L.mid (Complex.log x)) hm
      (H.differentiable_mid (eD x hx h) (by rwa [eℓ, ep, Complex.exp_log hx]))
    rwa [Complex.exp_log hx] at h4
  · have h5 := hsum L.mid _ (integrable_K_mul (eD x hx h) H.bdd_mid)
    refine (Complex.exp_log hx ▸ h5).congr_fun fun k => ?_
    simp only
    rw [← eω, hm]
  · have h4 := differentiableAt_of_exp (F := fun x => L.total (Complex.log x)) ht
      (H.differentiable_total (eD x hx h))
    rwa [Complex.exp_log hx] at h4
  · have h4 := H.total_eq (eD x hx h)
    have e4 : L.total (Complex.log ((p ^ 2) ^ 2 * x)) = L.total (Complex.log x + 4 *
        Complex.log p) := by
      rw [← ht (Complex.log x + _), Complex.exp_add, Complex.exp_log hx,
        show Complex.exp (4 * Complex.log p) = Complex.exp (Complex.log p) ^ 4 by
          exact_mod_cast Complex.exp_nat_mul (Complex.log p) 4, ep]
      congr 2; ring
    have e2 : L.total (Complex.log (p ^ 2 * x)) = L.total (Complex.log x + 2 * Complex.log p) := by
      rw [← ht (Complex.log x + _), Complex.exp_add, Complex.exp_log hx,
        show Complex.exp (2 * Complex.log p) = Complex.exp (Complex.log p) ^ 2 by
          exact_mod_cast Complex.exp_nat_mul (Complex.log p) 2, ep, mul_comm]
    simp only
    rw [e4, e2]
    rwa [eℓ, ep, Complex.exp_log hx] at h4
  · obtain ⟨B, hB, h⟩ := H.total_asymptotic N
    obtain ⟨C, -, hC⟩ := thetaKernel_kernelNorm hℓ (Complex.log c) hρ
    refine ⟨B * C, fun x hx hx' => ?_⟩
    have h4 := h (Complex.log x) (eD x hx fun n hn => by
      have := hx' n
      rw [hn, div_neg, div_self (mul_ne_zero hc (zpow_ne_zero _ hp0)), add_neg_cancel,
          norm_zero] at this
      linarith)
    rw [eℓ, ep, Complex.exp_log hx] at h4
    refine h4.trans ?_
    have h5 := hC (Complex.log x) fun n => by
      rw [Complex.exp_sub, ep, ec, Complex.exp_log hx, ← mul_div_assoc,
          mul_comm (p ^ n)]; exact hx' n
    gcongr

end MathlibExt.TwoLevel
