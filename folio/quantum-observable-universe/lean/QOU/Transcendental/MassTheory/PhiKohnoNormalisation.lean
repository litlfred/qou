import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.GaussManin.TateCurveCusp

/-!
# Φ, germ route: the Kohno form `dx/y` and `dq/q` have the same vanishing period, up to `1/√(−1)`

Bean `qou-l4t2`, epic 08a2. Exploration only: **no instance** of `GermPeriodShare` and no term
of it; no core definition, axiom or master parameter changes; nothing is wired into compute.

`PhiVanishingCyclePeriod` (branch `claude/phi-germ-route-2026-12-04`) proves that the `π` of the
Φ equation is the period `2πi` of `dq/q` (Tate cusp, `G_m`). The germ route's own form is the
Kohno/Legendre `α = ½` integrand `f^{−1/2} dx = dx/y` on `y² = x(x−1)(x−λ)`
(`HeckeBurauCusp`, `TwistedLegendrePicardFuchs`). This file settles how the two normalise.

**Answer.** On the nodal fibre `λ = 0`, `y² = x²(x−1)`, there is a `G_m` parametrisation
`t ↦ (x(t), y(t))` with `dx/y = ε⁻¹ · dt/t`, where `ε² = −1` is the branch of `√(x−1)` at the
node. So the vanishing period of `dx/y` is `2πi/ε = ±2π`: the same norm `2π` as `∮ dq/q`, with
the unit phase `1/√(−1)` (the residue of Clemens Ch. 2). The double cover's factor `2` does not
appear in `dx/y`: it is cancelled exactly by `|u| = 2` in the Weierstrass change of variables
`u = 2ε` from the Tate cusp. It does appear in the *invariant* differential `dx/(2y)` of the
Legendre model, whose period has norm `π`, half that of `dq/q`.

Algebraic (any commutative ring with `ε² = −1`):
* `legendreCusp_on_curve`: `y(t)² = x(t)²(x(t) − 1)`.
* `legendreCusp_dx_over_y`: `y(t) = ε · t · x′(t)`, i.e. `dx/y = ε⁻¹ dt/t`.
* `legendreXDeriv_quotient_rule`: `x′` is the quotient-rule derivative of `x`.
* `legendreX_eq_tate`, `legendreY_eq_tate`: `x = u²·x_T`, `2y = u³(2y_T + x_T)` with `u = 2ε`,
  the Weierstrass isomorphism to the Tate cusp `y² + xy = x³` (`TateCurveCusp`).

Analytic (over `ℂ`):
* `hasDerivAt_legendreXC`: `x′` is the derivative of `x`.
* `legendreForm_eq_on_circle`: on `|t| = ½`, `x′(t)/y(t) = ε⁻¹ · t⁻¹`.
* `legendrePeriod_eq`: `∮_{|t|=½} dx/y = 2πi/ε`; `legendrePeriod_I`, `legendrePeriod_neg_I`:
  `= 2π`, `= −2π` for the two branches.
* `legendrePeriod_eq_gm`: `∮ dx/y = ε⁻¹ · ∮_{|q|=1} dq/q`.
* `norm_legendrePeriod`: `‖∮ dx/y‖ = 2π = ‖∮ dq/q‖` (`norm_legendrePeriod_eq_norm_gm`).
* `legendrePeriod_ne_gm`: as complex numbers they differ (`±2π` real vs `2πi`); the ratio is
  exactly the unit `ε⁻¹` (`norm_factor`).
* `invariantPeriod_eq`, `norm_invariantPeriod`: the invariant differential `dx/(2y)` has period
  `πi/ε`, norm `π`.
* `kohnoPeriodSum`, `norm_kohnoPeriodSum`: `g` vanishing cycles of `dx/y` have total period norm
  `π · (2g)`, the same as for `dq/q`. So the `G_m` cancellation in the Φ equation goes through
  unchanged with `dx/y` in place of `dq/q`.
* `kz_normalised_period`: with the KZ/Drinfeld coupling `ħ = 1/(2πi)`, `∮ ħ dq/q = 1`: that
  convention moves the whole `2πi` into the coupling. It is a convention of the connection,
  not of the form, and does not change the comparison above.

-- Ref: [clemens1980] C. H. Clemens, A Scrapbook of Complex Curve Theory, Plenum 1980, Ch. 2
--   (period over the vanishing cycle of a node = 2πi · residue).
-- Ref: [silverman1994] J. Silverman, Advanced Topics in the Arithmetic of Elliptic Curves,
--   GTM 151, Ch. V (Tate curve; nodal fibre and `G_m`).
-- Ref: [silverman1986] J. Silverman, The Arithmetic of Elliptic Curves, GTM 106, III.1
--   (Legendre form; invariant differential `dx/(2y + a₁x + a₃)`; change of variables `ω ↦ u⁻¹ω`).
-- Ref: [kohno1987] T. Kohno, Monodromy representations of braid groups and Yang–Baxter
--   equations, Ann. Inst. Fourier 37 (1987) 139–160.
-- Ref: [drinfeld1990] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and a group closely
--   connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991) 829–860 (KZ with `ħ/(2πi)`).
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiKohnoNormalisation

/-! ## Algebra: the Legendre nodal fibre is `G_m`, and `dx/y = ε⁻¹ dt/t` -/

section Algebra

variable {K : Type*} [CommRing K]

/-- `x(t) = −4t/(1−t)²`. -/
noncomputable def legendreX (t : K) : K := -4 * t * Ring.inverse ((1 - t) ^ 2)

/-- `x′(t) = −4(1+t)/(1−t)³`. -/
noncomputable def legendreXDeriv (t : K) : K := -4 * (1 + t) * Ring.inverse ((1 - t) ^ 3)

/-- `y(t) = −4ε t(1+t)/(1−t)³`, with `ε² = −1` the branch of `√(x − 1)` at the node. -/
noncomputable def legendreY (ε t : K) : K := -4 * ε * t * (1 + t) * Ring.inverse ((1 - t) ^ 3)

/-- **On the curve:** `y² = x²(x − 1)`, the Legendre fibre `y² = x(x−1)(x−λ)` at `λ = 0`. -/
theorem legendreCusp_on_curve (ε t : K) (hε : ε ^ 2 = -1) (ht : IsUnit (1 - t)) :
    legendreY ε t ^ 2 = legendreX t ^ 2 * (legendreX t - 1) := by
  have h : (1 - t) * Ring.inverse (1 - t) = 1 := Ring.mul_inverse_cancel _ ht
  unfold legendreX legendreY
  simp only [← Ring.inverse_pow]
  linear_combination (16 * t ^ 2 * (1 + t) ^ 2 * Ring.inverse (1 - t) ^ 6) * hε
    - 16 * t ^ 2 * Ring.inverse (1 - t) ^ 4 * ((1 - t) * Ring.inverse (1 - t) + 1) * h

/-- **`dx/y = ε⁻¹ · dt/t`:** `y(t) = ε · t · x′(t)`. A pure ring identity. -/
theorem legendreCusp_dx_over_y (ε t : K) : legendreY ε t = ε * t * legendreXDeriv t := by
  unfold legendreY legendreXDeriv; ring

/-- `x′` is the quotient-rule derivative of `x = N/D`, `N = −4t`, `D = (1−t)²`. -/
theorem legendreXDeriv_quotient_rule (t : K) (ht : IsUnit (1 - t)) :
    legendreXDeriv t = ((-4) * (1 - t) ^ 2 - (-4 * t) * (-2 * (1 - t))) *
      Ring.inverse (((1 - t) ^ 2) ^ 2) := by
  have h : (1 - t) * Ring.inverse (1 - t) = 1 := Ring.mul_inverse_cancel _ ht
  unfold legendreXDeriv
  simp only [← Ring.inverse_pow, ← pow_mul]
  linear_combination (4 * (1 + t) * Ring.inverse (1 - t) ^ 3) * h

open QOU.GaussManin.TateCurveCusp in
/-- **The Weierstrass isomorphism to the Tate cusp, `x`-part:** `x = u²·x_T` with `u = 2ε`. -/
theorem legendreX_eq_tate (ε t : K) (hε : ε ^ 2 = -1) :
    legendreX t = (2 * ε) ^ 2 * cuspX t := by
  unfold legendreX cuspX
  linear_combination (-4 * t * Ring.inverse ((1 - t) ^ 2)) * hε

open QOU.GaussManin.TateCurveCusp in
/-- **`y`-part:** `2y = u³(2y_T + x_T)` with `u = 2ε`. Together with `legendreX_eq_tate`, the
Legendre nodal fibre is the Tate cusp `y² + xy = x³` after `(x, y) ↦ (u²x, u³(y + x/2))`, under
which `dx/(2y)` becomes `u⁻¹ · dx_T/(2y_T + x_T) = u⁻¹ · dt/t`. -/
theorem legendreY_eq_tate (ε t : K) (hε : ε ^ 2 = -1) (ht : IsUnit (1 - t)) :
    2 * legendreY ε t = (2 * ε) ^ 3 * (2 * cuspY t + cuspX t) := by
  have h : (1 - t) * Ring.inverse (1 - t) = 1 := Ring.mul_inverse_cancel _ ht
  unfold legendreY cuspX cuspY
  simp only [← Ring.inverse_pow]
  linear_combination
    (-8 * ε * (2 * t ^ 2 * Ring.inverse (1 - t) ^ 3 + t * Ring.inverse (1 - t) ^ 2)) * hε
    + (-8 * ε * t * Ring.inverse (1 - t) ^ 2) * h

end Algebra

/-! ## Analysis: the vanishing period of `dx/y` -/

section Analysis

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

/-- `x(t) = −4t/(1−t)²` over `ℂ`. -/
noncomputable def legendreXC (t : ℂ) : ℂ := -4 * t / (1 - t) ^ 2

/-- `x′(t) = −4(1+t)/(1−t)³` over `ℂ`. -/
noncomputable def legendreXDerivC (t : ℂ) : ℂ := -4 * (1 + t) / (1 - t) ^ 3

/-- `y(t) = −4ε t(1+t)/(1−t)³` over `ℂ`. -/
noncomputable def legendreYC (ε t : ℂ) : ℂ := -4 * ε * t * (1 + t) / (1 - t) ^ 3

/-- Over `ℂ` the algebraic definitions are the analytic ones. -/
theorem legendreXC_eq (t : ℂ) : legendreXC t = legendreX t := by
  simp [legendreXC, legendreX, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem legendreYC_eq (ε t : ℂ) : legendreYC ε t = legendreY ε t := by
  simp [legendreYC, legendreY, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem legendreXDerivC_eq (t : ℂ) : legendreXDerivC t = legendreXDeriv t := by
  simp [legendreXDerivC, legendreXDeriv, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **`x′` is the derivative of `x`** (away from the pole `t = 1`). -/
theorem hasDerivAt_legendreXC (t : ℂ) (ht : t ≠ 1) :
    HasDerivAt legendreXC (legendreXDerivC t) t := by
  have h1 : (1 - t) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht)
  have hN : HasDerivAt (fun s : ℂ => -4 * s) (-4 * 1) t := (hasDerivAt_id t).const_mul (-4)
  have hD : HasDerivAt (fun s : ℂ => (1 - s) ^ 2) (2 * (1 - t) ^ 1 * (0 - 1)) t :=
    ((hasDerivAt_const t (1 : ℂ)).sub (hasDerivAt_id t)).pow 2 |>.congr_deriv (by simp)
  have hq := hN.div hD (pow_ne_zero 2 h1)
  unfold legendreXC legendreXDerivC
  convert hq using 1
  field_simp
  ring

/-- **Pointwise on the vanishing cycle:** on `|t| = ½`, `x′(t)/y(t) = ε⁻¹ · t⁻¹`. -/
theorem legendreForm_eq_on_circle (ε : ℂ) (hε : ε ≠ 0) (z : ℂ)
    (hz : z ∈ Metric.sphere (0 : ℂ) (1 / 2)) :
    legendreXDerivC z / legendreYC ε z = ε⁻¹ * z⁻¹ := by
  have hn : ‖z‖ = 1 / 2 := by simpa using hz
  have hz0 : z ≠ 0 := by rintro rfl; norm_num at hn
  have hz1 : (1 : ℂ) - z ≠ 0 := by
    intro h; have : z = 1 := by linear_combination -h
    rw [this] at hn; norm_num at hn
  have hz2 : (1 : ℂ) + z ≠ 0 := by
    intro h; have : z = -1 := by linear_combination h
    rw [this] at hn; norm_num at hn
  unfold legendreXDerivC legendreYC
  field_simp

/-- The vanishing period of the Kohno/Legendre `α = ½` form `dx/y` on the branch `ε`. -/
noncomputable def legendrePeriod (ε : ℂ) : ℂ :=
  ∮ z in C(0, 1 / 2), legendreXDerivC z / legendreYC ε z

/-- **`∮ dx/y = 2πi/ε`** (Clemens: `2πi` times the residue `1/√(−1)`). -/
theorem legendrePeriod_eq (ε : ℂ) (hε : ε ≠ 0) : legendrePeriod ε = 2 * π * I / ε := by
  have hc : legendrePeriod ε = ∮ z in C(0, 1 / 2), ε⁻¹ * z⁻¹ := by
    apply circleIntegral.integral_congr (by norm_num)
    intro z hz
    exact legendreForm_eq_on_circle ε hε z hz
  have h0 := circleIntegral.integral_sub_inv_of_mem_ball (c := 0) (w := 0) (R := 1 / 2)
    (by simp)
  simp only [sub_zero] at h0
  rw [hc, circleIntegral.integral_const_mul, h0]
  field_simp

/-- On the branch `ε = i` the period is `+2π`. -/
theorem legendrePeriod_I : legendrePeriod I = 2 * π := by
  rw [legendrePeriod_eq I I_ne_zero]; field_simp

/-- On the branch `ε = −i` the period is `−2π`. -/
theorem legendrePeriod_neg_I : legendrePeriod (-I) = -(2 * π) := by
  rw [legendrePeriod_eq (-I) (neg_ne_zero.mpr I_ne_zero)]
  field_simp

/-- **`∮ dx/y = ε⁻¹ · ∮_{|q|=1} dq/q`.** The two forms have the same period up to the factor
`1/√(−1)`. -/
theorem legendrePeriod_eq_gm (ε : ℂ) (hε : ε ≠ 0) :
    legendrePeriod ε = ε⁻¹ * ∮ z in C(0, 1), z⁻¹ := by
  rw [legendrePeriod_eq ε hε, gm_period]; field_simp

theorem norm_of_sq_eq_neg_one (ε : ℂ) (hε : ε ^ 2 = -1) : ‖ε‖ = 1 := by
  have h : ‖ε‖ ^ 2 = 1 := by rw [← norm_pow, hε, norm_neg, norm_one]
  have h0 : 0 ≤ ‖ε‖ := norm_nonneg _
  nlinarith [sq_nonneg (‖ε‖ - 1), sq_nonneg (‖ε‖ + 1)]

theorem ne_zero_of_sq_eq_neg_one (ε : ℂ) (hε : ε ^ 2 = -1) : ε ≠ 0 := by
  rintro rfl; norm_num at hε

/-- **The factor is a unit phase:** `|ε⁻¹| = 1`. -/
theorem norm_factor (ε : ℂ) (hε : ε ^ 2 = -1) : ‖ε⁻¹‖ = 1 := by
  rw [norm_inv, norm_of_sq_eq_neg_one ε hε, inv_one]

/-- **`‖∮ dx/y‖ = 2π`** on either branch. -/
theorem norm_legendrePeriod (ε : ℂ) (hε : ε ^ 2 = -1) : ‖legendrePeriod ε‖ = 2 * π := by
  rw [legendrePeriod_eq ε (ne_zero_of_sq_eq_neg_one ε hε), norm_div,
    norm_of_sq_eq_neg_one ε hε, div_one, norm_mul, norm_mul, Complex.norm_I, mul_one,
    Complex.norm_real, Complex.norm_two, Real.norm_eq_abs, abs_of_pos pi_pos]

/-- **Same `2π` share:** `‖∮ dx/y‖ = ‖∮ dq/q‖`. -/
theorem norm_legendrePeriod_eq_norm_gm (ε : ℂ) (hε : ε ^ 2 = -1) :
    ‖legendrePeriod ε‖ = ‖∮ z in C(0, 1), z⁻¹‖ := by
  rw [legendrePeriod_eq_gm ε (ne_zero_of_sq_eq_neg_one ε hε), norm_mul, norm_factor ε hε,
    one_mul]

/-- The two periods are not equal as complex numbers: `∮ dx/y` is real, `∮ dq/q` is
imaginary. -/
theorem legendrePeriod_ne_gm (ε : ℂ) (hε : ε ^ 2 = -1) :
    legendrePeriod ε ≠ ∮ z in C(0, 1), z⁻¹ := by
  intro h
  have hε0 := ne_zero_of_sq_eq_neg_one ε hε
  rw [legendrePeriod_eq_gm ε hε0] at h
  have hg : (∮ z in C(0, 1), z⁻¹) ≠ 0 := by
    rw [gm_period]; simp [pi_ne_zero, I_ne_zero]
  have h1 : ε⁻¹ = 1 := by
    have := mul_right_cancel₀ hg (h.trans (one_mul _).symm)
    exact this
  have : ε = 1 := by simpa using congrArg (·⁻¹) h1
  rw [this] at hε; norm_num at hε

/-- The **invariant differential** `dx/(2y)` of the Legendre Weierstrass model. -/
noncomputable def invariantPeriod (ε : ℂ) : ℂ :=
  ∮ z in C(0, 1 / 2), legendreXDerivC z / (2 * legendreYC ε z)

/-- **`∮ dx/(2y) = πi/ε`**: half the `dx/y` period. -/
theorem invariantPeriod_eq (ε : ℂ) (hε : ε ≠ 0) : invariantPeriod ε = π * I / ε := by
  have hc : invariantPeriod ε = ∮ z in C(0, 1 / 2), (1 / 2 : ℂ) *
      (legendreXDerivC z / legendreYC ε z) := by
    apply circleIntegral.integral_congr (by norm_num)
    intro z _
    simp only
    ring
  rw [hc, circleIntegral.integral_const_mul]
  change (1 / 2 : ℂ) * legendrePeriod ε = _
  rw [legendrePeriod_eq ε hε]; ring

/-- **`‖∮ dx/(2y)‖ = π`**, half of `‖∮ dq/q‖`. -/
theorem norm_invariantPeriod (ε : ℂ) (hε : ε ^ 2 = -1) : ‖invariantPeriod ε‖ = π := by
  rw [invariantPeriod_eq ε (ne_zero_of_sq_eq_neg_one ε hε), norm_div,
    norm_of_sq_eq_neg_one ε hε, div_one, norm_mul, Complex.norm_I, mul_one,
    Complex.norm_real, Real.norm_eq_abs, abs_of_pos pi_pos]

/-- The total `dx/y` period of `g` vanishing cycles (each a node of the Legendre type). -/
noncomputable def kohnoPeriodSum (ε : ℂ) (g : ℕ) : ℂ := ∑ _j : Fin g, legendrePeriod ε

/-- **Total `dx/y` period has norm `π · (2g)` = `π · b₁`**, exactly as for `dq/q`. -/
theorem norm_kohnoPeriodSum (ε : ℂ) (hε : ε ^ 2 = -1) (g : ℕ) :
    ‖kohnoPeriodSum ε g‖ = π * (2 * g) := by
  unfold kohnoPeriodSum
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, norm_mul,
    Complex.norm_natCast, norm_legendrePeriod ε hε]
  ring

/-- **Same total as `dq/q`:** `‖Σ_g ∮ dx/y‖ = ‖Σ_g ∮ dq/q‖`. -/
theorem norm_kohnoPeriodSum_eq_gm (ε : ℂ) (hε : ε ^ 2 = -1) (g : ℕ) :
    ‖kohnoPeriodSum ε g‖ = ‖∑ _j : Fin g, ∮ z in C(0, 1), z⁻¹‖ := by
  unfold kohnoPeriodSum
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, norm_mul,
    Complex.norm_natCast]
  rw [norm_legendrePeriod_eq_norm_gm ε hε]

/-- **KZ/Drinfeld coupling `ħ = 1/(2πi)`:** `∮ ħ · dq/q = 1`. The convention puts the whole
`2πi` into the coupling; it rescales the connection, not the form `dx/y` or `dq/q`. -/
theorem kz_normalised_period : (∮ z in C(0, 1), (1 / (2 * π * I)) * z⁻¹) = 1 := by
  rw [circleIntegral.integral_const_mul, gm_period]
  have : (2 * π * I : ℂ) ≠ 0 := by simp [pi_ne_zero, I_ne_zero]
  field_simp

end Analysis

end PhiKohnoNormalisation
end QOU.Archimedean
