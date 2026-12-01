/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Laurent
import MathlibExt.FormalWeierstrassLaurentODE
import MathlibExt.GroundRingCore

set_option autoImplicit false

/-!
# QOU.MassTheory.WeierstrassProjection — Formal Weierstrass Projection `℘_q`

Constructs the cleared-pole formal Weierstrass projection `P(Z) = Z^2 ℘_q(Z)` and its
cleared-pole formal derivative `Q(Z) = Z^3 ℘'_q(Z)` associated to invariants `g₂, g₃` in the
QOU ground ring `R_q = ℤ[q, q⁻¹]`, valued in `PowerSeries (LaurentPolynomial ℚ)` (`ℚ[q, q⁻¹]⟦Z⟧`),
and proves the Weierstrass differential equation unconditionally (`0` axioms, `0` opaques,
`0` `ℝ`/`ℂ` imports):

$$Q(Z)^2 = 4 P(Z)^3 - g_2(q) Z^4 P(Z) - g_3(q) Z^6.$$

Dividing by `Z^6` in the formal Laurent field `ℚ[q, q⁻¹]((Z))` recovers
`℘'_q(Z)^2 = 4 ℘_q(Z)^3 - g₂(q) ℘_q(Z) - g₃(q)`, while `P(0) = 1` and `Q(0) = -2` witness
the exact principal parts `Z^{-2}` and `-2 Z^{-3}`.

LaTeX label: `def:weierstrass-projection`

## References
- [leitner2026] §5/weierstrass-projection
- [lang2002algebra] https://doi.org/10.1007/978-0-387-09494-6

**Ground ring**: `R_q = ℤ[q, q⁻¹]` embedded into `R_q_rat = ℚ[q, q⁻¹]` (`LaurentPolynomial ℚ`).
-/

open QOU.GroundRing

namespace QOU.MassTheory.WeierstrassProjection

/-- Rational-coefficient Laurent ground ring `ℚ[q, q⁻¹]`, the minimal `ℚ`-algebra extension
of `R_q = ℤ[q, q⁻¹]` supporting the Hurwitz–Weierstrass denominators `20, 28, …`. -/
abbrev R_q_rat := LaurentPolynomial ℚ

/-- Canonical ring embedding `ℤ[q, q⁻¹] →+* ℚ[q, q⁻¹]` transporting ground-ring invariants
`g₂, g₃ ∈ R_q` into the formal Laurent coefficient ring (`q ↦ q`, `q⁻¹ ↦ q⁻¹`). -/
noncomputable def coeffEmbed : R_q →+* R_q_rat :=
  LaurentPolynomial.eval₂ (LaurentPolynomial.C.comp (Int.castRingHom ℚ))
    ⟨LaurentPolynomial.T 1, LaurentPolynomial.T (-1),
      by rw [← LaurentPolynomial.T_add]; simp,
      by rw [← LaurentPolynomial.T_add]; simp⟩

/-- Constant power-series embedding of a ground-ring invariant `g ∈ R_q` into `ℚ[q, q⁻¹]⟦Z⟧`. -/
noncomputable def coeffSeries (g : R_q) : PowerSeries R_q_rat :=
  PowerSeries.C (coeffEmbed g)

/-- **Cleared-pole formal Weierstrass projection** `P(Z) = Z^2 ℘_q(Z) ∈ ℚ[q, q⁻¹]⟦Z⟧`
associated to invariants `g₂, g₃ ∈ R_q`:
`P(Z) = 1 + (g₂/20) Z^4 + (g₃/28) Z^6 + ⋯`. -/
-- Ref: [leitner2026] §5/weierstrass-projection
noncomputable def weierstrassProjection (g2 g3 : R_q) : PowerSeries R_q_rat :=
  QOU.MathlibExt.weierstrassPSeries (coeffEmbed g2) (coeffEmbed g3)

/-- **Cleared-pole formal Weierstrass derivative** `Q(Z) = Z^3 ℘'_q(Z) ∈ ℚ[q, q⁻¹]⟦Z⟧`:
`Q(Z) = Z P'(Z) - 2 P(Z) = -2 + (g₂/10) Z^4 + (g₃/7) Z^6 + ⋯`. -/
-- Ref: [leitner2026] §5/weierstrass-projection
noncomputable def weierstrassProjectionDeriv (g2 g3 : R_q) : PowerSeries R_q_rat :=
  QOU.MathlibExt.weierstrassQSeries (coeffEmbed g2) (coeffEmbed g3)

/-- Principal-part normalization `P(0) = 1` (`℘_q(Z) = Z^{-2} + O(Z^2)`). -/
@[simp]
theorem weierstrassProjection_coeff_zero (g2 g3 : R_q) :
    PowerSeries.coeff 0 (weierstrassProjection g2 g3) = 1 :=
  QOU.MathlibExt.coeff_zero_weierstrassPSeries (coeffEmbed g2) (coeffEmbed g3)

/-- Principal-part slope normalization `Q(0) = -2` (`℘'_q(Z) = -2 Z^{-3} + O(Z)`). -/
@[simp]
theorem weierstrassProjectionDeriv_coeff_zero (g2 g3 : R_q) :
    PowerSeries.coeff 0 (weierstrassProjectionDeriv g2 g3) = -2 :=
  QOU.MathlibExt.coeff_zero_weierstrassQSeries (coeffEmbed g2) (coeffEmbed g3)

/-- **The formal Weierstrass differential equation (proved theorem, zero axioms):**
$$(Z^3 \wp'_q(Z))^2 = 4 (Z^2 \wp_q(Z))^3 - g_2 Z^4 (Z^2 \wp_q(Z)) - g_3 Z^6$$
in `ℚ[q, q⁻¹]⟦Z⟧`. -/
-- Ref: [leitner2026] §5/weierstrass-projection
-- Ref: [lang2002algebra] https://doi.org/10.1007/978-0-387-09494-6
theorem weierstrass_diff_eq (g2 g3 : R_q) :
    weierstrassProjectionDeriv g2 g3 ^ 2
      = 4 * weierstrassProjection g2 g3 ^ 3
          - coeffSeries g2 * PowerSeries.X ^ 4 * weierstrassProjection g2 g3
          - coeffSeries g3 * PowerSeries.X ^ 6 :=
  QOU.MathlibExt.formal_weierstrass_laurent_ode (coeffEmbed g2) (coeffEmbed g3)

/-- **The formal Weierstrass parametrization `(P, Q)` lies on the cleared-pole Descartes
Weierstrass cubic** with non-degenerate principal part `P(0) = 1`, `Q(0) = -2`. -/
theorem weierstrass_on_curve (g2 g3 : R_q) :
    ∃ x y : PowerSeries R_q_rat,
      x = weierstrassProjection g2 g3 ∧
      y = weierstrassProjectionDeriv g2 g3 ∧
      PowerSeries.coeff 0 x = 1 ∧
      PowerSeries.coeff 0 y = -2 ∧
      y ^ 2 = 4 * x ^ 3 - coeffSeries g2 * PowerSeries.X ^ 4 * x -
        coeffSeries g3 * PowerSeries.X ^ 6 :=
  ⟨_, _, rfl, rfl, weierstrassProjection_coeff_zero g2 g3,
    weierstrassProjectionDeriv_coeff_zero g2 g3, weierstrass_diff_eq g2 g3⟩

end QOU.MassTheory.WeierstrassProjection
