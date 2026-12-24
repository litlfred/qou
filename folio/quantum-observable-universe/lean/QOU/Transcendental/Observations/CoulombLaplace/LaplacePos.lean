import QOU.Transcendental.Observations.CoulombLaplace.HasDerivAtNormSq

/-!
# CoulombLaplace: `laplace_pos`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 laplace_pos
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

variable {ℓ : ℕ} {b Λ : ℝ}

/-- The case `Λ = ω² > 0`: the edge point is `iω`. -/
theorem laplace_pos {ω : ℝ} (hω : 0 < ω) (hb : 0 ≤ b)
    (h : ∀ z ∈ H, (z ^ 2 + (ω : ℂ) ^ 2) * lapl u (ℓ + 1) z = (2 * (ℓ + 1) * z - 2 * b) * lapl u ℓ z) :
    ∀ ε : ℝ, 0 < ε → lapl u ℓ (ε + ω * Complex.I) = 0 := by
  set M : ℝ := b / ω ^ 2 with hM
  have hre : ∀ ε : ℝ, ((ε : ℂ) + ω * Complex.I).re = ε := fun ε => by simp
  let γ : ℝ → ℂ := fun ε => ε + ω * Complex.I
  have hγ : ∀ ε, HasDerivAt γ 1 ε := fun ε => by
    exact (Complex.ofRealCLM.hasDerivAt (x := ε)).add_const (ω * Complex.I)
  let ψ : ℝ → ℝ := fun ε => ‖lapl u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 2) * Real.exp (-(M * ε))
  let D : ℝ → ℝ := fun ε => 2 * (star (lapl u ℓ (γ ε)) * (-lapl u (ℓ + 1) (γ ε) * 1)).re
  have hψ : ∀ ε, 0 < ε → HasDerivAt ψ
      ((D ε * ε ^ (2 * ℓ + 2) + ‖lapl u ℓ (γ ε)‖ ^ 2 * ((2 * ℓ + 2 : ℕ) * ε ^ (2 * ℓ + 1)))
        * Real.exp (-(M * ε)) + ‖lapl u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 2)
        * (Real.exp (-(M * ε)) * -M)) ε := by
    intro ε hε
    have h1 := hasDerivAt_normSq (u := u) (hγ ε) (by rw [hre]; exact hε) ℓ
    have h2 := h1.mul (hasDerivAt_pow (2 * ℓ + 2) ε)
    have h3 : HasDerivAt (fun ε : ℝ => Real.exp (-(M * ε))) (Real.exp (-(M * ε)) * -M) ε := by
      simpa using ((hasDerivAt_id ε).const_mul M).neg.exp
    exact h2.mul h3
  -- the logarithmic derivative of `|F|²` is at most `−2ν/ε + M`
  have hD : ∀ ε, 0 < ε → ε * D ε ≤ (-(2 * ℓ + 2) + M * ε) * ‖lapl u ℓ (γ ε)‖ ^ 2 := by
    intro ε hε
    have hz : γ ε ∈ H := by show 0 < (γ ε).re; rw [hre]; exact hε
    have h1 := h _ hz
    set f := lapl u ℓ (γ ε)
    set f1 := lapl u (ℓ + 1) (γ ε)
    have e1 : (γ ε) ^ 2 + (ω : ℂ) ^ 2 = ε * (ε + 2 * ω * Complex.I) := by
      simp only [γ]; ring_nf; rw [Complex.I_sq]; ring
    rw [e1] at h1
    have e2 : (ε : ℂ) * ((ε ^ 2 + 4 * ω ^ 2 : ℝ) : ℂ) * (star f * f1)
        = (ε - 2 * ω * Complex.I) * (2 * (ℓ + 1) * γ ε - 2 * b) * (star f * f) := by
      have : ((ε ^ 2 + 4 * ω ^ 2 : ℝ) : ℂ)
          = (ε - 2 * ω * Complex.I) * (ε + 2 * ω * Complex.I) := by
        push_cast; ring_nf; rw [Complex.I_sq]; ring
      rw [this]
      linear_combination (ε - 2 * ω * Complex.I) * star f * h1
    have e3 : star f * f = ((‖f‖ ^ 2 : ℝ) : ℂ) := by
      rw [mul_comm]; push_cast; exact Complex.mul_conj' f
    have e4 := congrArg Complex.re e2
    rw [e3, ← Complex.ofReal_mul, Complex.re_ofReal_mul, Complex.re_mul_ofReal] at e4
    have e5 : ((ε - 2 * ω * Complex.I) * (2 * (ℓ + 1) * γ ε - 2 * b) : ℂ).re
        = ε * (2 * (ℓ + 1) * ε - 2 * b) + 4 * (ℓ + 1) * ω ^ 2 := by
      simp [γ]; ring
    rw [e5] at e4
    have e6 : D ε = -2 * (star f * f1).re := by
      simp only [D, mul_one, mul_neg, Complex.neg_re]; ring
    have hP : 0 < ε ^ 2 + 4 * ω ^ 2 := by positivity
    have hf : 0 ≤ ‖f‖ ^ 2 := sq_nonneg _
    have hMω : M * ω ^ 2 = b := by rw [hM]; field_simp
    have hM0 : 0 ≤ M := by positivity
    rw [e6]
    refine le_of_mul_le_mul_left ?_ hP
    have : (ε ^ 2 + 4 * ω ^ 2) * (ε * (-2 * (star f * f1).re))
        = -2 * ((ε * (2 * (ℓ + 1) * ε - 2 * b) + 4 * (ℓ + 1) * ω ^ 2) * ‖f‖ ^ 2) := by
      rw [← e4]; ring
    rw [this]
    have hl : (0 : ℝ) ≤ ℓ := ℓ.cast_nonneg
    have : (ε ^ 2 + 4 * ω ^ 2) * ((-(2 * ℓ + 2) + M * ε) * ‖f‖ ^ 2)
        - -2 * ((ε * (2 * (ℓ + 1) * ε - 2 * b) + 4 * (ℓ + 1) * ω ^ 2) * ‖f‖ ^ 2)
        = ((2 * ℓ + 2) * ε ^ 2 + M * ε ^ 3) * ‖f‖ ^ 2 + (4 * ε * (M * ω ^ 2 - b)) * ‖f‖ ^ 2 := by
      ring
    have h7 : 0 ≤ ((2 * ℓ + 2) * ε ^ 2 + M * ε ^ 3) * ‖f‖ ^ 2 := by positivity
    rw [hMω, sub_self, mul_zero, zero_mul, add_zero] at this
    linarith
  have hanti : AntitoneOn ψ (Ioi 0) := by
    refine antitoneOn_of_deriv_nonpos (convex_Ioi 0)
      (fun ε hε => (hψ ε hε).continuousAt.continuousWithinAt)
      (fun ε hε => (hψ ε (by simpa using hε)).differentiableAt.differentiableWithinAt)
      fun ε hε => ?_
    have hε' : 0 < ε := by simpa using hε
    rw [(hψ ε hε').deriv]
    have h1 := hD ε hε'
    have e : (D ε * ε ^ (2 * ℓ + 2) + ‖lapl u ℓ (γ ε)‖ ^ 2 * ((2 * ℓ + 2 : ℕ) * ε ^ (2 * ℓ + 1)))
        * Real.exp (-(M * ε)) + ‖lapl u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 2) * (Real.exp (-(M * ε)) * -M)
        = ε ^ (2 * ℓ + 1) * Real.exp (-(M * ε))
          * (ε * D ε - (-(2 * ℓ + 2) + M * ε) * ‖lapl u ℓ (γ ε)‖ ^ 2) := by
      push_cast; ring
    rw [e]
    exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
  -- the growth is incompatible with square integrability
  intro ε₀ h0
  have hle : ∀ ε, 0 < ε → ψ ε ≤ ‖u‖ ^ 2 * (2 * ℓ).factorial * ε := by
    intro ε hε
    have h1 := norm_F_sq_le u ℓ (z := γ ε) (by rw [hre]; exact hε)
    rw [hre] at h1
    have h2 : ‖lapl u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 1) ≤ ‖u‖ ^ 2 * (2 * ℓ).factorial := by
      refine le_trans ?_ h1
      gcongr
      linarith
    have h3 : Real.exp (-(M * ε)) ≤ 1 := Real.exp_le_one_iff.2 (by
      have : 0 ≤ M * ε := by positivity
      linarith)
    calc ψ ε = (‖lapl u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 1)) * ε * Real.exp (-(M * ε)) := by
          simp only [ψ]; ring
      _ ≤ (‖u‖ ^ 2 * (2 * ℓ).factorial) * ε * 1 := by gcongr
      _ = _ := mul_one _
  have hzero : ψ ε₀ ≤ 0 := by
    have ht : Tendsto (fun ε : ℝ => ‖u‖ ^ 2 * (2 * ℓ).factorial * ε) (𝓝[>] 0) (𝓝 0) := by
      have := (continuous_const.mul continuous_id : Continuous fun ε : ℝ =>
        ‖u‖ ^ 2 * (2 * ℓ).factorial * ε).tendsto 0
      simp only [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    refine ge_of_tendsto ht ?_
    filter_upwards [Ioo_mem_nhdsGT h0] with ε hε
    exact (hanti hε.1 h0 hε.2.le).trans (hle ε hε.1)
  have h1 : ‖lapl u ℓ (γ ε₀)‖ ^ 2 ≤ 0 := by
    by_contra hcon
    push_neg at hcon
    have : 0 < ψ ε₀ := by simp only [ψ]; positivity
    linarith
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h1 (sq_nonneg _)))

end QOU.Transcendental.Observations.CoulombLaplace
