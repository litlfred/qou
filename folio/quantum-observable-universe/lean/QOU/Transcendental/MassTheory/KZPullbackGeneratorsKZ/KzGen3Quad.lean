import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ.KzGen3Eq

/-!
# `KZPullbackGeneratorsKZ`, step 2 of 5: `kzGen3_quad`

Split from `QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZPullbackGeneratorsKZ.lean`.

Archimedean step: T1 kzGen3_quad
-/

namespace QOU.Mass.KZPullbackKZ

open QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace _root_.KZHolonomy
open QOU.MathlibExt.Braid

/-- **The KZ generators satisfy the Hecke quadratic**, `q = e^t`. -/
theorem kzGen3_quad (c : ℂ) (t : ℝ) (j : Fin 2) :
    kzGen3 c t j * kzGen3 c t j = (qOf t - (qOf t)⁻¹) • kzGen3 c t j + 1 := by
  have h := Hecke.σ_quadratic_qou (K := ℂ) (q := qOf t) (qi := (qOf t)⁻¹) (n := 2)
    (mul_inv_cancel₀ (qOf_ne_zero t)) j
  have h' := congrArg (kzHeckeRep 2 c t) h
  simpa only [kzGen3, map_mul, map_add, map_smul, map_one] using h'

end QOU.Mass.KZPullbackKZ
