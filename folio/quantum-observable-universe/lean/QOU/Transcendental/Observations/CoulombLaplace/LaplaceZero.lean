import QOU.Transcendental.Observations.CoulombLaplace.LaplacePos

/-!
# CoulombLaplace: `laplace_zero`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 laplace_zero
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

variable {ℓ : ℕ} {b Λ : ℝ}

/-- The case `Λ = 0`: on the circles `Re (1/z) = a` the equation fixes `|F|²` exactly. -/
theorem laplace_zero
    (h : ∀ z ∈ H, z ^ 2 * lapl u (ℓ + 1) z = (2 * (ℓ + 1) * z - 2 * b) * lapl u ℓ z) :
    ∀ a : ℝ, 0 < a → lapl u ℓ ((a : ℂ)⁻¹) = 0 := by
  intro a ha
  let w : ℝ → ℂ := fun τ => a + τ * Complex.I
  have hw0 : ∀ τ, w τ ≠ 0 := fun τ h0 => by
    have := congrArg Complex.re h0; simp [w] at this; exact ha.ne' this
  have hwn : ∀ τ, Complex.normSq (w τ) = a ^ 2 + τ ^ 2 := fun τ => by
    simp [w, Complex.normSq_apply]; ring
  let γ : ℝ → ℂ := fun τ => (w τ)⁻¹
  have hre : ∀ τ, (γ τ).re = a / (a ^ 2 + τ ^ 2) := fun τ => by
    simp only [γ, Complex.inv_re, hwn]; simp [w]
  have hP : ∀ τ : ℝ, 0 < a ^ 2 + τ ^ 2 := fun τ => by positivity
  have hpos : ∀ τ, 0 < (γ τ).re := fun τ => by rw [hre]; exact div_pos ha (hP τ)
  have hγ : ∀ τ, HasDerivAt γ (-Complex.I / (w τ) ^ 2) τ := fun τ => by
    have h1 : HasDerivAt w Complex.I τ := by
      refine (((Complex.ofRealCLM.hasDerivAt (x := τ)).mul_const Complex.I).const_add
        (a : ℂ)).congr_deriv ?_
      simp
    refine ((hasDerivAt_inv (hw0 τ)).comp τ h1).congr_deriv ?_
    rw [div_eq_mul_inv]; ring
  let φ : ℝ → ℝ := fun τ => ‖lapl u ℓ (γ τ)‖ ^ 2 * ((a ^ 2 + τ ^ 2) ^ (2 * ℓ + 2))⁻¹
  have hφ : ∀ τ, HasDerivAt φ 0 τ := by
    intro τ
    have h1 := hasDerivAt_normSq (u := u) (hγ τ) (hpos τ) ℓ
    have h2 : HasDerivAt (fun τ : ℝ => (a ^ 2 + τ ^ 2) ^ (2 * ℓ + 2))
        ((2 * ℓ + 2 : ℕ) * (a ^ 2 + τ ^ 2) ^ (2 * ℓ + 1) * (2 * τ)) τ := by
      have := ((hasDerivAt_pow 2 τ).const_add (a ^ 2)).fun_pow (2 * ℓ + 2)
      simpa using this
    have h3 := h1.mul (h2.inv (pow_ne_zero _ (hP τ).ne'))
    refine h3.congr_deriv ?_
    have h4 := h _ (hpos τ)
    set f := lapl u ℓ (γ τ)
    set f1 := lapl u (ℓ + 1) (γ τ)
    have hg : γ τ * w τ = 1 := inv_mul_cancel₀ (hw0 τ)
    have e1 : -f1 * (-Complex.I / (w τ) ^ 2) = Complex.I * (2 * (ℓ + 1) * γ τ - 2 * b) * f := by
      have : (w τ ^ 2)⁻¹ = γ τ ^ 2 := by simp [γ]
      rw [div_eq_mul_inv, this]
      linear_combination Complex.I * h4
    have e2 : star f * f = ((‖f‖ ^ 2 : ℝ) : ℂ) := by
      rw [mul_comm]; push_cast; exact Complex.mul_conj' f
    have him : (γ τ).im = -τ / (a ^ 2 + τ ^ 2) := by
      simp only [γ, Complex.inv_im, hwn]; simp [w]
    have e3 : (star f * (-f1 * (-Complex.I / (w τ) ^ 2))).re
        = 2 * (ℓ + 1) * (τ / (a ^ 2 + τ ^ 2)) * ‖f‖ ^ 2 := by
      rw [e1, show star f * (Complex.I * (2 * (ℓ + 1) * γ τ - 2 * b) * f)
        = Complex.I * (2 * (ℓ + 1) * γ τ - 2 * b) * (star f * f) by ring, e2, Complex.re_mul_ofReal]
      congr 1
      simp [him]; ring
    rw [e3]
    have := (hP τ).ne'
    simp only [Pi.inv_apply]
    push_cast
    rw [show (a ^ 2 + τ ^ 2) ^ (2 * ℓ + 2) = (a ^ 2 + τ ^ 2) ^ (2 * ℓ + 1) * (a ^ 2 + τ ^ 2) by ring]
    field_simp
    ring
  have hconst : ∀ τ, φ τ = φ 0 := fun τ =>
    is_const_of_deriv_eq_zero (fun τ => (hφ τ).differentiableAt) (fun τ => (hφ τ).deriv) τ 0
  have hle : ∀ τ, φ 0 * (a ^ 2 + τ ^ 2) * (2 * a) ^ (2 * ℓ + 1)
      ≤ ‖u‖ ^ 2 * (2 * ℓ).factorial := by
    intro τ
    have h1 := norm_F_sq_le u ℓ (hpos τ)
    rw [hre] at h1
    refine le_trans (le_of_eq ?_) h1
    rw [← hconst τ]
    simp only [φ]
    have := (hP τ).ne'
    rw [← mul_div_assoc, div_pow]
    field_simp
    ring
  have h0 : φ 0 = 0 := by
    have hn : 0 ≤ φ 0 := by simp only [φ]; positivity
    by_contra hne
    have hp : 0 < φ 0 * (2 * a) ^ (2 * ℓ + 1) := mul_pos (lt_of_le_of_ne hn (Ne.symm hne)) (by positivity)
    set A := φ 0 * (2 * a) ^ (2 * ℓ + 1)
    set B := ‖u‖ ^ 2 * ((2 * ℓ).factorial : ℝ)
    have hB : 0 ≤ B := by positivity
    have h1 := hle (√(B / A + 1))
    rw [Real.sq_sqrt (by positivity)] at h1
    have h2 : φ 0 * (a ^ 2 + (B / A + 1)) * (2 * a) ^ (2 * ℓ + 1) = A * a ^ 2 + B + A := by
      have : A * (B / A) = B := by field_simp
      calc _ = A * a ^ 2 + A * (B / A) + A := by simp only [A]; ring
        _ = _ := by rw [this]
    rw [h2] at h1
    have : 0 < A * a ^ 2 := by positivity
    linarith
  have h1 : ‖lapl u ℓ (γ 0)‖ ^ 2 = 0 :=
    (mul_eq_zero.1 h0).resolve_right (inv_ne_zero (pow_ne_zero _ (hP 0).ne'))
  have := norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1)
  simpa [γ, w] using this

end QOU.Transcendental.Observations.CoulombLaplace
