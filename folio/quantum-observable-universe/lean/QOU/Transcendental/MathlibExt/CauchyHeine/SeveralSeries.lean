import QOU.Transcendental.MathlibExt.CauchyHeine.SeveralSaddles
import QOU.Transcendental.MathlibExt.CauchyHeine.SeriesTail

/-!
# Jumps that are convergent series

One step of the chain in `SeveralSaddles.lean`.

Archimedean step: T3 borel_eq_sum_series
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The Borel transform when the jump on `iℝ₊` is a finite sum of convergent series in `e^{−ω/t}`**, each times one
function `F j`. The singular points are `a₁` and `c j + nωi`, and the coefficients of the series are the factors. -/
theorem borel_eq_sum_series {r A a a₁ : ℝ} {κ : ℂ} {L U D G Φ₀ : ℂ → ℂ} (S : Sectors r A a L U D) (haA : a ≤ A) (ha₁ : a ≤ a₁)
    (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a₁ / t)) * G (-(t : ℂ))) (h₀ : IsSlitContinuation (r / 2) G Φ₀)
    {ι : Type*} [Fintype ι] {F Φ : ι → ℂ → ℂ} {σ : ι → ℤˣ} {p : ι → ℕ → ℂ} {c : ι → ℂ}
    (hΦ : ∀ j, IsSlitContinuation (r / 2) (F j) (Φ j))
    (dF : ∀ j, ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → DifferentiableAt ℂ (F j) τ)
    (hF : ∀ j, ∃ (K : ℕ) (C : ℝ), ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r / 2 → τ.re ≤ 0 → ‖τ ^ K * F j τ‖ ≤ C)
    {ω ρ : ℝ} (hω : 0 < ω) (hp : ∀ j, Summable fun n => ‖p j n‖ * ρ ^ n) (hρ : ∀ t ∈ Ioc 0 (r / 2), Real.exp (-(ω / t)) ≤ ρ)
    (hc : ∀ j, a ≤ (c j).im)
    (hj : ∀ t ∈ Ioc 0 (r / 2), ∃ v : ι → ℂ, (∀ j, HasSum (fun n => p j n * (Real.exp (-(ω / t)) : ℂ) ^ n) (v j)) ∧
      L (t * I) - U (t * I) = ∑ j, v j * (exp (I * c j * (t : ℂ)⁻¹) * F j (t * (((σ j : ℤ) : ℂ) * I)))) :
    ∃ (b : ℕ → ℂ) (B : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, b n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => b (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      ∀ N : ℕ, ∃ H : ℂ → ℂ, DifferentiableOn ℂ H {ζ | -A < ζ.im ∧ ζ.im < ω * N} ∧
        ∀ ζ ∈ Metric.ball (0 : ℂ) a, ζ.im < ω * N →
          B ζ = H ζ + (2 * Real.pi * I)⁻¹ * (κ * Φ₀ (a₁ - ζ) -
            ∑ j, ∑ n ∈ Finset.range N, ((σ j : ℤ) : ℂ) * p j n * Φ j (((σ j : ℤ) : ℂ) * (ζ - (c j + (ω * n : ℝ) * I)))) := by
  classical
  obtain ⟨b, B, asy, dB, sB, h⟩ := borel_eq_sum_slit S haA ha₁ hκ h₀ (ι := ι × ℕ) (F := fun j => F j.1) (Φ := fun j => Φ j.1)
    (σ := fun j => σ j.1) (p := fun j => p j.1 j.2) (c := fun j => c j.1 + (ω * j.2 : ℝ) * I) (fun j => hΦ j.1) (fun j => dF j.1)
    (fun j => hF j.1)
  refine ⟨b, B, asy, dB, sB, fun N => ?_⟩
  choose! v hv hs using hj
  obtain ⟨H, dH, e⟩ := h (Finset.univ ×ˢ Finset.range N) (ω * N) fun ε hε => by
    have key : ∀ j, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖v t j * (exp (I * c j * (t : ℂ)⁻¹) * F j (t * (((σ j : ℤ) : ℂ) * I))) -
          ∑ n ∈ Finset.range N, p j n * (Real.exp (-(ω / t)) : ℂ) ^ n *
            (exp (I * c j * (t : ℂ)⁻¹) * F j (t * (((σ j : ℤ) : ℂ) * I)))‖ ≤ C * Real.exp ((ε - ω * N) / t) := fun j => by
      obtain ⟨K, C, hC⟩ := hF j
      refine series_tail (K := K) (C := C) (hp j) hρ (fun t ht => hv t ht j) (fun t ht => ?_) N hε
      have t0 := ht.1
      have nσ : ‖(((σ j : ℤ) : ℂ))‖ = 1 := by rcases Int.units_eq_one_or (σ j) with h | h <;> simp [h]
      have nτ : ‖(t * (((σ j : ℤ) : ℂ) * I) : ℂ)‖ = t := by
        rw [norm_mul, norm_mul, nσ, norm_I, norm_real, Real.norm_of_nonneg t0.le, mul_one, mul_one]
      have h1 := hC (t * (((σ j : ℤ) : ℂ) * I)) (norm_pos_iff.1 (by rw [nτ]; exact t0)) (by rw [nτ]; exact ht.2)
        (le_of_eq (by simp))
      have h2 : ‖exp (I * c j * (t : ℂ)⁻¹)‖ ≤ 1 := by
        rw [norm_exp, ← ofReal_inv, re_mul_ofReal, I_mul_re]
        refine Real.exp_le_one_iff.2 ?_
        have := S.a_pos.le.trans (hc j)
        have t1 := inv_pos.2 t0
        nlinarith [mul_nonneg this t1.le]
      rw [norm_mul, norm_pow, nτ] at h1
      rw [norm_mul, norm_mul, norm_pow, norm_real, Real.norm_of_nonneg t0.le]
      refine le_trans ?_ h1
      gcongr
      exact mul_le_of_le_one_left (norm_nonneg _) h2
    choose C hC using key
    refine ⟨∑ j, C j, fun t ht => ?_⟩
    rw [hs t ht, Finset.sum_product, ← Finset.sum_sub_distrib, Finset.sum_mul]
    refine norm_sum_le_of_le _ fun j _ => ?_
    refine le_trans (le_of_eq ?_) (hC j t ht)
    congr 2
    refine Finset.sum_congr rfl fun n _ => ?_
    have t0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.1.ne'
    have : exp (I * (c j + (ω * n : ℝ) * I) * (t : ℂ)⁻¹) = (Real.exp (-(ω / t)) : ℂ) ^ n * exp (I * c j * (t : ℂ)⁻¹) := by
      rw [ofReal_exp, ← exp_nat_mul, ← exp_add]; congr 1
      push_cast
      rw [div_eq_mul_inv]
      linear_combination (ω * n * (t : ℂ)⁻¹) * I_sq
    rw [this]; ring
  refine ⟨H, dH, fun ζ hζ hi => ?_⟩
  rw [e ζ hζ hi fun j _ => ?_, Finset.sum_product]
  have im := (abs_im_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ)
  have : 0 ≤ ω * j.2 := by positivity
  simp only [add_im, mul_im, ofReal_re, ofReal_im, I_re, I_im, mul_zero, mul_one, zero_mul, add_zero]
  linarith [le_abs_self ζ.im, hc j.1]

end Complex.CauchyHeine
