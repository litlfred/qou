import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.LegendreFormEqOnCircle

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

The other archimedean statements of this file are one per module in the `PhiKohnoNormalisation/` chain; import `QOU.Transcendental.MassTheory.PhiKohnoNormalisation.InvariantPeriodEq` for all of them.

The earlier steps of this file are a chain of modules under `PhiKohnoNormalisation/`, one
archimedean step each (issue #12834).

Archimedean step: T3 legendrePeriod_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace PhiKohnoNormalisation
section Analysis
open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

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

/-- **`∮ dx/y = ε⁻¹ · ∮_{|q|=1} dq/q`.** The two forms have the same period up to the factor
`1/√(−1)`. -/
theorem legendrePeriod_eq_gm (ε : ℂ) (hε : ε ≠ 0) :
    legendrePeriod ε = ε⁻¹ * ∮ z in C(0, 1), z⁻¹ := by
  rw [legendrePeriod_eq ε hε, gm_period]; field_simp

/-- The two periods are not equal as complex numbers: `∮ dx/y` is real, `∮ dq/q` is
imaginary. -/
theorem legendrePeriod_ne_gm (ε : ℂ) (hε : ε ^ 2 = -1) :
    legendrePeriod ε ≠ ∮ z in C(0, 1), z⁻¹ := by
  have hg : (∮ z in C(0, 1), z⁻¹) ≠ 0 := by
    rw [gm_period]; simp [pi_ne_zero, I_ne_zero]
  exact ne_of_phase _ _ ε hε hg (legendrePeriod_eq_gm ε (ne_zero_of_sq_eq_neg_one ε hε))

/-- The **invariant differential** `dx/(2y)` of the Legendre Weierstrass model. -/
noncomputable def invariantPeriod (ε : ℂ) : ℂ :=
  ∮ z in C(0, 1 / 2), legendreXDerivC z / (2 * legendreYC ε z)

/-- The total `dx/y` period of `g` vanishing cycles (each a node of the Legendre type). -/
noncomputable def kohnoPeriodSum (ε : ℂ) (g : ℕ) : ℂ := ∑ _j : Fin g, legendrePeriod ε

end Analysis
end PhiKohnoNormalisation
end QOU.Archimedean
