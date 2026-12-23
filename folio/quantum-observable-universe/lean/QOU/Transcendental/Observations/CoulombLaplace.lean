import QOU.Transcendental.Observations.CoulombFormDomain
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# No Coulomb bound state at energy `≥ 0`

Let `u ∈ L²(0, ∞)`. Its weighted Laplace transform `F(z) = ∫₀^∞ r^ℓ e^{−zr} u(r) dr` is analytic for
`Re z > 0`. If `u` is a weak solution of the radial Coulomb equation with energy `Λ`, then `F` solves a
first-order equation (`ν = ℓ + 1`):

  `(z² + Λ) F′(z) = −(2νz − 2b) F(z)`.

For `Λ ≥ 0` the coefficient `z² + Λ` vanishes on the edge of the half plane, and `F` grows there like
`(Re z)^{−ν}`. Square integrability of `u` allows only `(Re z)^{−(ν − 1/2)}`. So `F = 0` and `u = 0`
(`eq_zero_of_laplace`). For `Λ < 0` the zero `√−Λ` lies inside the half plane and there is no
contradiction: that is where the bound states are.

Archimedean step: T3 eq_zero_of_laplace
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `∫₀^∞ r^k e^{−zr} u(r) dr`. -/
noncomputable def F (u : L2) (k : ℕ) (z : ℂ) : ℂ :=
  ∫ r in Ioi (0 : ℝ), (r : ℂ) ^ k * Complex.exp (-(z * r)) * u r

variable {u : L2}

theorem norm_kernel (k : ℕ) (z : ℂ) {r : ℝ} (hr : 0 < r) :
    ‖(r : ℂ) ^ k * Complex.exp (-(z * r))‖ = expPoly z.re (X ^ k) r := by
  rw [norm_mul, norm_pow, Complex.norm_real, Complex.norm_exp, Real.norm_of_nonneg hr.le]
  simp [expPoly, mul_comm]

theorem kernel_measurable (k : ℕ) (z : ℂ) :
    AEStronglyMeasurable (fun r : ℝ => (r : ℂ) ^ k * Complex.exp (-(z * r)) * u r)
      (volume.restrict (Ioi 0)) :=
  ((by fun_prop : Continuous fun r : ℝ => (r : ℂ) ^ k
    * Complex.exp (-(z * r))).aestronglyMeasurable).mul (Lp.memLp u).1

theorem bound_integrable (u : L2) (k : ℕ) {q : ℝ} (hq : 0 < q) :
    Integrable (fun r => expPoly q (X ^ k) r * ‖u r‖) (volume.restrict (Ioi 0)) :=
  ((by simpa using (expPoly_memLp hq (X ^ k)).re :
    MemLp (expPoly q (X ^ k)) 2 (volume.restrict (Ioi 0)))).integrable_mul (Lp.memLp u).norm

theorem hasDerivAt_F (u : L2) (k : ℕ) {z : ℂ} (hz : 0 < z.re) :
    HasDerivAt (F u k) (-F u (k + 1) z) z := by
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := volume.restrict (Ioi (0 : ℝ))) (x₀ := z) (ε := z.re / 2)
    (F := fun z r => (r : ℂ) ^ k * Complex.exp (-(z * r)) * u r)
    (F' := fun z r => -((r : ℂ) ^ (k + 1) * Complex.exp (-(z * r)) * u r))
    (bound := fun r => expPoly (z.re / 2) (X ^ (k + 1)) r * ‖u r‖)
    (half_pos hz) (Eventually.of_forall fun w => kernel_measurable k w) ?_
    (kernel_measurable (k + 1) z).neg ?_ (bound_integrable u (k + 1) (half_pos hz)) ?_
  · have h2 := h.2
    rw [integral_neg] at h2
    exact h2
  · refine (bound_integrable u k hz).mono' (kernel_measurable k z) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
    rw [norm_mul, norm_kernel k z hr]
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr w hw
    have hr' : (0 : ℝ) < r := hr
    rw [norm_neg, norm_mul, norm_kernel _ w hr]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    have h1 : z.re / 2 ≤ w.re := by
      have h2 := (Complex.abs_re_le_norm (w - z)).trans_lt (mem_ball_iff_norm.1 hw)
      rw [Complex.sub_re] at h2
      linarith [(abs_lt.1 h2).1]
    simp only [expPoly, eval_pow, eval_X]
    gcongr
  · refine Eventually.of_forall fun r w _ => ?_
    have h1 : HasDerivAt (fun w : ℂ => Complex.exp (-(w * r))) (Complex.exp (-(w * r)) * -(1 * r)) w :=
      ((hasDerivAt_id w).mul_const (r : ℂ)).neg.cexp
    have h2 := (h1.const_mul ((r : ℂ) ^ k)).mul_const (u r)
    refine h2.congr_deriv ?_
    ring

/-- The right half plane. -/
def H : Set ℂ := {z | 0 < z.re}

theorem isOpen_H : IsOpen H := isOpen_lt continuous_const Complex.continuous_re

theorem isPreconnected_H : IsPreconnected H :=
  ((convex_Ioi (0 : ℝ)).linear_preimage Complex.reLm).isPreconnected

theorem analytic_F (u : L2) (k : ℕ) : AnalyticOnNhd ℂ (F u k) H :=
  DifferentiableOn.analyticOnNhd
    (fun _ hz => (hasDerivAt_F u k hz).differentiableAt.differentiableWithinAt) isOpen_H

/-- On the real axis `F` is an inner product with a Laguerre function. -/
theorem F_real (u : L2) (k : ℕ) {q : ℝ} (hq : 0 < q) : F u k q = ⟪E hq (X ^ k), u⟫ := by
  rw [F, L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [(expPoly_memLp hq (X ^ k)).coeFn_toLp] with r h1
  rw [E, h1, RCLike.inner_apply]
  simp only [expPoly, Complex.conj_ofReal, eval_pow, eval_X]
  push_cast; ring

/-- The Cauchy–Schwarz bound: `|F(z)|² ≤ ‖u‖² ∫ r^{2k} e^{−2 Re z · r}`. -/
theorem norm_F_sq_le (u : L2) (k : ℕ) {z : ℂ} (hz : 0 < z.re) :
    ‖F u k z‖ ^ 2 * (2 * z.re) ^ (2 * k + 1) ≤ ‖u‖ ^ 2 * (2 * k).factorial := by
  -- replace `u` by `|u|` and use the inner product with the real kernel
  have hv : MemLp (fun r => ((‖u r‖ : ℝ) : ℂ)) 2 (volume.restrict (Ioi 0)) :=
    (Lp.memLp u).norm.ofReal
  let v : L2 := hv.toLp _
  have hvn : ‖v‖ = ‖u‖ := by
    refine le_antisymm (Lp.norm_le_norm_of_ae_le ?_) (Lp.norm_le_norm_of_ae_le ?_) <;>
    · filter_upwards [hv.coeFn_toLp] with r h1
      simp [v, h1]
  have h1 : ‖F u k z‖ ≤ ‖⟪E hz (X ^ k), v⟫‖ := by
    have e : ⟪E hz (X ^ k), v⟫ = ((∫ r in Ioi 0, expPoly z.re (X ^ k) r * ‖u r‖ : ℝ) : ℂ) := by
      rw [L2.inner_def, ← integral_complex_ofReal]
      refine integral_congr_ae ?_
      filter_upwards [(expPoly_memLp hz (X ^ k)).coeFn_toLp, hv.coeFn_toLp] with r h1 h2
      simp only [v]
      rw [E, h1, h2]; simp [mul_comm]
    rw [e, Complex.norm_real]
    refine (norm_integral_le_of_norm_le (bound_integrable u k hz) ?_).trans (le_abs_self _)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
    rw [norm_mul, norm_kernel k z hr]
  have h2 := h1.trans (norm_inner_le_norm (𝕜 := ℂ) (E hz (X ^ k)) v)
  have h3 : ‖E hz (X ^ k)‖ ^ 2 * (2 * z.re) ^ (2 * k + 1) = (2 * k).factorial := by
    have h4 := inner_E hz hz (X ^ k) (X ^ k)
    rw [inner_self_eq_norm_sq_to_K] at h4
    have h5 : ‖E hz (X ^ k)‖ ^ 2 = I (add_pos hz hz) (X ^ k * X ^ k) :=
      Complex.ofReal_injective (by rw [Complex.ofReal_pow]; exact h4)
    have h6 := CoulombRadialIntegralReal.radialReal_X_pow (a := 0) (by norm_num) (add_pos hz hz)
      (2 * k)
    rw [h5, ← pow_add, ← two_mul k, I, h6, two_mul z.re]
    have e : (0 : ℝ) + ((2 * k : ℕ) : ℝ) + 1 = ((2 * k + 1 : ℕ) : ℝ) := by push_cast; ring
    rw [e, Real.rpow_natCast, Nat.cast_add, Nat.cast_one, Real.Gamma_nat_eq_factorial,
      one_div, inv_pow]
    have : (z.re + z.re) ^ (2 * k + 1) ≠ 0 := by positivity
    field_simp
  calc ‖F u k z‖ ^ 2 * (2 * z.re) ^ (2 * k + 1)
      ≤ (‖E hz (X ^ k)‖ * ‖v‖) ^ 2 * (2 * z.re) ^ (2 * k + 1) := by gcongr
    _ = ‖v‖ ^ 2 * (‖E hz (X ^ k)‖ ^ 2 * (2 * z.re) ^ (2 * k + 1)) := by ring
    _ = _ := by rw [h3, hvn]

/-- If `F` vanishes on the half plane then `u = 0`. -/
theorem eq_zero_of_F {k : ℕ} (h : ∀ z ∈ H, F u k z = 0) : u = 0 := by
  have hall : ∀ n, ∀ z ∈ H, F u (k + n) z = 0 := by
    intro n
    induction n with
    | zero => exact h
    | succ n ih =>
      intro z hz
      have h1 := hasDerivAt_F u (k + n) hz
      have h2 : HasDerivAt (F u (k + n)) 0 z :=
        (hasDerivAt_const z (0 : ℂ)).congr_of_eventuallyEq
          (Filter.eventually_of_mem (isOpen_H.mem_nhds hz) ih)
      exact neg_eq_zero.1 (h1.unique h2)
  refine eq_zero_of_inner one_pos k fun Q => ?_
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ => rw [mul_add, E_add, inner_add_left, hP, hQ, add_zero]
  | monomial n a =>
    rw [← C_mul_X_pow_eq_monomial, show X ^ k * (C a * X ^ n) = C a * (X ^ (k + n) : ℝ[X]) by ring,
      E_smul, inner_smul_left, ← F_real u _ one_pos, hall n _ (by simp [H]), mul_zero]

/-- An analytic identity on the positive axis extends to the half plane. -/
theorem extend {G : ℂ → ℂ} (hG : AnalyticOnNhd ℂ G H) (h : ∀ q : ℝ, 0 < q → G q = 0) :
    ∀ z ∈ H, G z = 0 := by
  have h1 : (1 : ℂ) ∈ H := by simp [H]
  have := hG.eqOn_zero_of_preconnected_of_frequently_eq_zero isPreconnected_H h1 (by
    have ht : Tendsto (fun n : ℕ => (((1 : ℝ) + 1 / ((n : ℝ) + 1) : ℝ) : ℂ)) atTop (𝓝[≠] 1) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, Eventually.of_forall fun n => ?_⟩
      · have := (tendsto_one_div_add_atTop_nhds_zero_nat : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0)).const_add (1 : ℝ)
        rw [add_zero] at this
        exact_mod_cast (Complex.continuous_ofReal.tendsto (1 : ℝ)).comp this
      · have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        simp only [mem_compl_iff, mem_singleton_iff]
        intro h
        have h' : (1 : ℝ) + 1 / ((n : ℝ) + 1) = 1 := by exact_mod_cast h
        linarith
    exact ht.frequently (Frequently.of_forall fun n => h _ (by positivity)))
  exact fun z hz => this hz

variable {ℓ : ℕ} {b Λ : ℝ}

/-- Derivative of `|F|²` along a path. -/
theorem hasDerivAt_normSq {γ : ℝ → ℂ} {γ' : ℂ} {t : ℝ} (hγ : HasDerivAt γ γ' t)
    (h0 : 0 < (γ t).re) (k : ℕ) :
    HasDerivAt (fun t => ‖F u k (γ t)‖ ^ 2)
      (2 * (star (F u k (γ t)) * (-F u (k + 1) (γ t) * γ')).re) t := by
  have h1 : HasDerivAt (fun t => F u k (γ t)) (-F u (k + 1) (γ t) * γ') t :=
    (hasDerivAt_F u k h0).comp t hγ
  have h2 := h1.norm_sq
  convert h2 using 2
  simp [mul_comm]

/-- The case `Λ = ω² > 0`: the edge point is `iω`. -/
theorem laplace_pos {ω : ℝ} (hω : 0 < ω) (hb : 0 ≤ b)
    (h : ∀ z ∈ H, (z ^ 2 + (ω : ℂ) ^ 2) * F u (ℓ + 1) z = (2 * (ℓ + 1) * z - 2 * b) * F u ℓ z) :
    ∀ ε : ℝ, 0 < ε → F u ℓ (ε + ω * Complex.I) = 0 := by
  set M : ℝ := b / ω ^ 2 with hM
  have hre : ∀ ε : ℝ, ((ε : ℂ) + ω * Complex.I).re = ε := fun ε => by simp
  let γ : ℝ → ℂ := fun ε => ε + ω * Complex.I
  have hγ : ∀ ε, HasDerivAt γ 1 ε := fun ε => by
    exact (Complex.ofRealCLM.hasDerivAt (x := ε)).add_const (ω * Complex.I)
  let ψ : ℝ → ℝ := fun ε => ‖F u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 2) * Real.exp (-(M * ε))
  let D : ℝ → ℝ := fun ε => 2 * (star (F u ℓ (γ ε)) * (-F u (ℓ + 1) (γ ε) * 1)).re
  have hψ : ∀ ε, 0 < ε → HasDerivAt ψ
      ((D ε * ε ^ (2 * ℓ + 2) + ‖F u ℓ (γ ε)‖ ^ 2 * ((2 * ℓ + 2 : ℕ) * ε ^ (2 * ℓ + 1)))
        * Real.exp (-(M * ε)) + ‖F u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 2)
        * (Real.exp (-(M * ε)) * -M)) ε := by
    intro ε hε
    have h1 := hasDerivAt_normSq (u := u) (hγ ε) (by rw [hre]; exact hε) ℓ
    have h2 := h1.mul (hasDerivAt_pow (2 * ℓ + 2) ε)
    have h3 : HasDerivAt (fun ε : ℝ => Real.exp (-(M * ε))) (Real.exp (-(M * ε)) * -M) ε := by
      simpa using ((hasDerivAt_id ε).const_mul M).neg.exp
    exact h2.mul h3
  -- the logarithmic derivative of `|F|²` is at most `−2ν/ε + M`
  have hD : ∀ ε, 0 < ε → ε * D ε ≤ (-(2 * ℓ + 2) + M * ε) * ‖F u ℓ (γ ε)‖ ^ 2 := by
    intro ε hε
    have hz : γ ε ∈ H := by show 0 < (γ ε).re; rw [hre]; exact hε
    have h1 := h _ hz
    set f := F u ℓ (γ ε)
    set f1 := F u (ℓ + 1) (γ ε)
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
    have e : (D ε * ε ^ (2 * ℓ + 2) + ‖F u ℓ (γ ε)‖ ^ 2 * ((2 * ℓ + 2 : ℕ) * ε ^ (2 * ℓ + 1)))
        * Real.exp (-(M * ε)) + ‖F u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 2) * (Real.exp (-(M * ε)) * -M)
        = ε ^ (2 * ℓ + 1) * Real.exp (-(M * ε))
          * (ε * D ε - (-(2 * ℓ + 2) + M * ε) * ‖F u ℓ (γ ε)‖ ^ 2) := by
      push_cast; ring
    rw [e]
    exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
  -- the growth is incompatible with square integrability
  intro ε₀ h0
  have hle : ∀ ε, 0 < ε → ψ ε ≤ ‖u‖ ^ 2 * (2 * ℓ).factorial * ε := by
    intro ε hε
    have h1 := norm_F_sq_le u ℓ (z := γ ε) (by rw [hre]; exact hε)
    rw [hre] at h1
    have h2 : ‖F u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 1) ≤ ‖u‖ ^ 2 * (2 * ℓ).factorial := by
      refine le_trans ?_ h1
      gcongr
      linarith
    have h3 : Real.exp (-(M * ε)) ≤ 1 := Real.exp_le_one_iff.2 (by
      have : 0 ≤ M * ε := by positivity
      linarith)
    calc ψ ε = (‖F u ℓ (γ ε)‖ ^ 2 * ε ^ (2 * ℓ + 1)) * ε * Real.exp (-(M * ε)) := by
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
  have h1 : ‖F u ℓ (γ ε₀)‖ ^ 2 ≤ 0 := by
    by_contra hcon
    push_neg at hcon
    have : 0 < ψ ε₀ := by simp only [ψ]; positivity
    linarith
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm h1 (sq_nonneg _)))

/-- The case `Λ = 0`: on the circles `Re (1/z) = a` the equation fixes `|F|²` exactly. -/
theorem laplace_zero
    (h : ∀ z ∈ H, z ^ 2 * F u (ℓ + 1) z = (2 * (ℓ + 1) * z - 2 * b) * F u ℓ z) :
    ∀ a : ℝ, 0 < a → F u ℓ ((a : ℂ)⁻¹) = 0 := by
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
  let φ : ℝ → ℝ := fun τ => ‖F u ℓ (γ τ)‖ ^ 2 * ((a ^ 2 + τ ^ 2) ^ (2 * ℓ + 2))⁻¹
  have hφ : ∀ τ, HasDerivAt φ 0 τ := by
    intro τ
    have h1 := hasDerivAt_normSq (u := u) (hγ τ) (hpos τ) ℓ
    have h2 : HasDerivAt (fun τ : ℝ => (a ^ 2 + τ ^ 2) ^ (2 * ℓ + 2))
        ((2 * ℓ + 2 : ℕ) * (a ^ 2 + τ ^ 2) ^ (2 * ℓ + 1) * (2 * τ)) τ := by
      have := ((hasDerivAt_pow 2 τ).const_add (a ^ 2)).pow (2 * ℓ + 2)
      simpa using this
    have h3 := h1.mul (h2.inv (pow_ne_zero _ (hP τ).ne'))
    refine h3.congr_deriv ?_
    have h4 := h _ (hpos τ)
    set f := F u ℓ (γ τ)
    set f1 := F u (ℓ + 1) (γ τ)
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
  have h1 : ‖F u ℓ (γ 0)‖ ^ 2 = 0 :=
    (mul_eq_zero.1 h0).resolve_right (inv_ne_zero (pow_ne_zero _ (hP 0).ne'))
  have := norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1)
  simpa [γ, w] using this

/-- **No square-integrable weak solution at energy `Λ ≥ 0`.** -/
theorem eq_zero_of_laplace (hb : 0 ≤ b) (hΛ : 0 ≤ Λ)
    (h : ∀ (q : ℝ) (hq : 0 < q),
      ⟪E hq (X ^ ℓ * (C (2 * ((ℓ : ℝ) + 1) * q - 2 * b) - C (q ^ 2 + Λ) * X)), u⟫ = 0) : u = 0 := by
  have hode : ∀ z ∈ H, (z ^ 2 + (Λ : ℂ)) * F u (ℓ + 1) z - (2 * (ℓ + 1) * z - 2 * b) * F u ℓ z = 0 := by
    refine extend ?_ fun q hq => ?_
    · refine AnalyticOnNhd.sub (AnalyticOnNhd.mul (fun z _ => by fun_prop) (analytic_F u _))
        (AnalyticOnNhd.mul (fun z _ => by fun_prop) (analytic_F u _))
    · have h1 := h q hq
      rw [show X ^ ℓ * (C (2 * ((ℓ : ℝ) + 1) * q - 2 * b) - C (q ^ 2 + Λ) * X)
          = C (2 * ((ℓ : ℝ) + 1) * q - 2 * b) * X ^ ℓ + C (-(q ^ 2 + Λ)) * (X ^ (ℓ + 1) : ℝ[X]) by
          rw [C_neg]; ring, E_add, E_smul, E_smul, inner_add_left, inner_smul_left, inner_smul_left,
        ← F_real, ← F_real, Complex.conj_ofReal, Complex.conj_ofReal] at h1
      push_cast at h1
      linear_combination -h1
  refine eq_zero_of_F (k := ℓ) ?_
  rcases hΛ.eq_or_lt with rfl | hΛ
  · refine extend (analytic_F u ℓ) fun q hq => ?_
    have := laplace_zero (u := u) (ℓ := ℓ) (b := b) (fun z hz => by
      have := hode z hz
      rw [Complex.ofReal_zero, add_zero] at this
      exact sub_eq_zero.1 this) q⁻¹ (inv_pos.2 hq)
    simpa using this
  · set ω := √Λ with hω
    have hω0 : 0 < ω := Real.sqrt_pos.2 hΛ
    have hω2 : (ω : ℂ) ^ 2 = Λ := by exact_mod_cast Real.sq_sqrt hΛ.le
    have h1 := laplace_pos (u := u) (ℓ := ℓ) (b := b) hω0 hb (fun z hz => by
      rw [hω2]; exact sub_eq_zero.1 (hode z hz))
    -- shift the ray to the real axis
    have h2 : ∀ z ∈ H, F u ℓ (z + ω * Complex.I) = 0 := by
      refine extend (fun z hz => ?_) fun q hq => h1 q hq
      have hz' : z + ω * Complex.I ∈ H := by
        show 0 < (z + ω * Complex.I).re
        simpa using hz
      exact (analytic_F u ℓ _ hz').comp_of_eq (by fun_prop) rfl
    intro z hz
    have := h2 (z - ω * Complex.I) (by
      show 0 < (z - ω * Complex.I).re
      simpa using hz)
    simpa using this

end QOU.Transcendental.Observations.CoulombLaplace
