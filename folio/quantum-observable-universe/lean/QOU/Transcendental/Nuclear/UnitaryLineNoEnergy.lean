/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Nuclear.HadronChargeLineCoulomb

set_option autoImplicit false

/-!
# A unitary charge-line braiding carries no real pair energy (transcendental boundary)

Relocated behind `QOU/Transcendental/` under bean `qou-dk7p` (`Complex.log` / `Real.log`).
Audit `docs/audits/2026-11-21-neutron-heavier-sign.md` §37: if `t` is a unitary braiding phase
(`‖t‖ = 1`), the monodromy has modulus one for every pair of charges, so the real part of its
complex logarithm vanishes.
-/

namespace QOU.QBeta.UnitaryLineNoEnergy

open QOU.QBeta.HadronChargeLineCoulomb

/-- The monodromy of a unitary line braiding has modulus one. -/
theorem norm_monodromy_of_unitary (t : ℂ) (ht : ‖t‖ = 1) (Q Q' : ℤ) :
    ‖monodromy t Q Q'‖ = 1 := by
  have ht0 : t ≠ 0 := by intro h; simp [h] at ht
  rw [monodromy_eq t ht0, norm_zpow, ht, one_zpow]

/-- Hence the real pair energy `Re log` of a unitary monodromy is zero for all charges. -/
theorem re_log_monodromy_of_unitary (t : ℂ) (ht : ‖t‖ = 1) (Q Q' : ℤ) :
    (Complex.log (monodromy t Q Q')).re = 0 := by
  rw [Complex.log_re, norm_monodromy_of_unitary t ht, Real.log_one]

end QOU.QBeta.UnitaryLineNoEnergy
