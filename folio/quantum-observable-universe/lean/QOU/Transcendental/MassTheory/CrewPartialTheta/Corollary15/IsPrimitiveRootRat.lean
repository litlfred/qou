import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevSeries

/-!
# Resurgence of partial theta series: Corollary 1.5: `isPrimitiveRoot_rat`

A step of `Corollary15`.

Archimedean step: T2 isPrimitiveRoot_rat
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum QOU.BraidKnot.QHabiro
open Complex Filter Topology
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

theorem isPrimitiveRoot_rat (α : ℚ) : IsPrimitiveRoot (exp (2 * π * I * α)) α.den := by
  have h1 := (isPrimitiveRoot_exp α.den α.den_ne_zero).zpow_of_gcd_eq_one α.num (by
    rw [Int.gcd_eq_natAbs]; simpa using α.reduced)
  have h2 : (α : ℂ) = α.num / α.den := by exact_mod_cast (Rat.num_div_den α).symm
  rwa [← exp_int_mul, show (α.num * (2 * π * I / α.den) : ℂ) = 2 * π * I * α by rw [h2]; ring] at h1

end QOU.MassTheory.CrewPartialTheta
