/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.FormalBorelDividedPower

/-!
# Content-Block Formalisation: `thm:formal-borel-divided-power-basis`

Packages the four clauses of `thm:formal-borel-divided-power-basis` (`DP-6`, bean `qou-yn6b`,
milestone `qou-ifwe`) from `MathlibExt.FormalBorelDividedPower` over arbitrary commutative rings,
`ℚ`-algebras, and strict ordered commutative rings (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`
imports).

-- Ref: [berthelot1974] P. Berthelot, LNM 407 (1974).
-- Ref: [keigher1997] W. F. Keigher, Comm. Algebra 25 (1997) 1845–1859.
-- Ref: [ecalle1981] J. Écalle, Les fonctions résurgentes, Tome I (1981).
-- Ref: [sauzin2014] D. Sauzin, arXiv:1405.0356 (2014).
-- Ref: [sokal1980] A. D. Sokal, J. Math. Phys. 21 (1980) 261–263.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

open MathlibExt.DividedPowerHurwitzRing
open MathlibExt.DividedPowerHurwitzRing.HurwitzSeries
open MathlibExt.FormalBorelDividedPower

/-- **Formal Borel transform as divided-power change of basis over `R`
(`thm:formal-borel-divided-power-basis`).** -/
theorem formal_borel_divided_power_basis.{u} :
    (∀ {R : Type u} [CommRing R] (f g : PowerSeries R) (n : ℕ) (a : R),
      formalBorel R (PowerSeries.monomial n a) = a • (dpGamma n : HurwitzSeries R) ∧
      formalBorel R (borelConv f g) = formalBorel R f * formalBorel R g ∧
      (formalBorel R).symm (formalBorel R f) = f) ∧
    (∀ {R : Type u} [CommRing R] (f : PowerSeries R) (a : R),
      formalBorel R (geomSeries a) = expDPScaled a ∧
      toHurwitz R (geomSeries (1 : R)) = formalBorel R (factorialSeries R) ∧
      dpDeriv (formalBorel R f) = formalBorel R (shiftSeries f) ∧
      ∀ n : ℕ,
        ((dpGamma 1 : HurwitzSeries R) * formalBorel R f).coeff (n + 1) =
          ((n + 1 : ℕ) : R) * PowerSeries.coeff n f) ∧
    (∀ {A : Type u} [CommRing A] [Algebra ℚ A] (f : PowerSeries A),
      toHurwitz A (borelDivSeries f) = formalBorel A f) ∧
    (∀ {R : Type u} [CommRing R] (f : PowerSeries R) (m : ℕ),
      (toHurwitz2 R f).coeff m = (m.factorial : R) * (toHurwitz R f).coeff m ∧
      (toHurwitz2 R (geomSeries (-1 : R))).coeff m = (-1 : R) ^ m * ((m.factorial : R) ^ 2) ∧
      (∀ q : R, toQHurwitz q (geomSeries (1 : R)) m = qFactPoly q m) ∧
      toQHurwitz (1 : R) f m = (toHurwitz R f).coeff m) ∧
    (∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
       (a : ℕ → R) (C A : R),
      ClearedGevrey1 a C A ↔
        ∀ n : ℕ,
          |(formalBorel R (PowerSeries.mk a)).coeff n| ≤
            (C • toHurwitz R (geomSeries A)).coeff n) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro R _ f g n a
    exact ⟨formalBorel_monomial n a, formalBorel_borelConv f g, (formalBorel R).symm_apply_apply f⟩
  · intro R _ f a
    exact ⟨formalBorel_geomSeries_eq_expDPScaled a,
      toHurwitz_geomSeries_eq_formalBorel_factorial,
      dpDeriv_formalBorel f,
      (gamma1_mul_formalBorel f).2⟩
  · intro A _ _ f
    exact toHurwitz_borelDiv_eq_formalBorel f
  · intro R _ f m
    exact ⟨coeff_toHurwitz2_eq_mul_toHurwitz f m, toHurwitz2_altGeom_eq_ohtsuki_jet m,
      fun q => toQHurwitz_geomSeries_one q m, toQHurwitz_at_one_eq_toHurwitz f m⟩
  · intro R _ _ _ a C A
    exact clearedGevrey1_iff_toHurwitz_geom a C A

end QOU.AppendixSurreals
