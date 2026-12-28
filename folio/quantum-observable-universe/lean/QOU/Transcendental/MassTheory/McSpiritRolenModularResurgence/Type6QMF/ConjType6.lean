import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.ExtendsOfPos

/-!
# The Type-6 function is a holomorphic quantum modular form: `conj_type6`

A step of `Type6QMF`.

Archimedean step: T2 conj_type6
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

/-- `f(-z̄)` is the conjugate of `f(z)`. -/
theorem conj_type6 (z : ℂ) : conj (type6 (-conj z)) = type6 z := by
  rw [type6, type6, map_sub, map_one, map_mul, Complex.conj_tsum]
  congr 2
  · exact Complex.conj_ofNat 4
  refine tsum_congr fun n => ?_
  rw [map_mul, qpow, qpow, ← exp_conj]
  simp [Complex.conj_ofNat]

end QOU.MassTheory.McSpiritRolenModularResurgence
