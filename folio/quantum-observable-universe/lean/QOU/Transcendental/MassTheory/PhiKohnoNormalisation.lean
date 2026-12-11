import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import QOU.Transcendental.FormalGroups.GmPeriod
import QOU.GaussManin.TateCurveCusp
import QOU.Core.LegendreNodalFibre
import QOU.Core.PeriodPhaseAlgebra
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.HasDerivAtLegendreXC
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.LegendreFormEqOnCircle
import QOU.Transcendental.MassTheory.PhiKohnoNormalisation.LegendrePeriodEq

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

Archimedean step: T3 invariantPeriod_eq

The earlier statements of this file are a chain of modules under
`PhiKohnoNormalisation/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhiKohnoNormalisation

/-! ## Algebra: the Legendre nodal fibre is `G_m`, and `dx/y = ε⁻¹ dt/t` -/



/-! ## Analysis: the vanishing period of `dx/y` -/

section Analysis

open Complex Real
open QOU.Transcendental.FormalGroups.GmPeriod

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

/-- The total `dx/y` period of `g` vanishing cycles (each a node of the Legendre type). -/
noncomputable def kohnoPeriodSum (ε : ℂ) (g : ℕ) : ℂ := ∑ _j : Fin g, legendrePeriod ε

/-! The norm laws (`‖∮ dx/y‖ = 2π`, `‖∮ dx/(2y)‖ = π`, the branch values `±2π`, the total over `g`
cycles `π·b₁`, equality of norms with `dq/q`) and the `ħ = 1/(2πi)` normalisation are the
Core lemmas of `QOU.Core.PeriodPhaseAlgebra` applied to `legendrePeriod_eq`, `invariantPeriod_eq`
and `gm_period`: the only `π` is in those period identities. -/

end Analysis

end PhiKohnoNormalisation
end QOU.Archimedean
