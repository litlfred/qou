import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ.KzGen3Quad

/-!
# `KZPullbackGeneratorsKZ`, step 3 of 5: `kzGen3_braid`

Split from `QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZPullbackGeneratorsKZ.lean`.

Archimedean step: T1 kzGen3_braid
-/

namespace QOU.Mass.KZPullbackKZ

open QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace _root_.KZHolonomy
open QOU.MathlibExt.Braid

/-- **The two KZ generators satisfy the braid relation.** -/
theorem kzGen3_braid (c : ℂ) (t : ℝ) :
    kzGen3 c t 0 * kzGen3 c t 1 * kzGen3 c t 0 = kzGen3 c t 1 * kzGen3 c t 0 * kzGen3 c t 1 := by
  have h := Hecke.σ_braid (K := ℂ) (q := qOf t) (qi := (qOf t)⁻¹) (n := 2) 0 (by norm_num)
  have h' := congrArg (kzHeckeRep 2 c t) h
  simpa only [kzGen3, map_mul] using h'

end QOU.Mass.KZPullbackKZ
