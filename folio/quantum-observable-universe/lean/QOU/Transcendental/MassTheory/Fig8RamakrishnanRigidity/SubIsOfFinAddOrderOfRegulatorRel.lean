import QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity.Fig8ClassMemAlgBloch

/-!
# `Fig8RamakrishnanRigidity`, step 4 of 5: `sub_isOfFinAddOrder_of_regulator_rel`

Split from `QOU.Transcendental.MassTheory.Fig8RamakrishnanRigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8RamakrishnanRigidity.lean`.

Archimedean step: T1 sub_isOfFinAddOrder_of_regulator_rel
-/

namespace QOU.Archimedean.Fig8Motive

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator
open QOU.Archimedean.Fig8WeightTwoPrimitive

/-- **Under the conjecture, volume relations come from the Bloch group**, up to torsion and
up to the conjugation-fixed part: `m•ξ − n•η` minus its complex conjugate is torsion. -/
theorem sub_isOfFinAddOrder_of_regulator_rel [h : RamakrishnanRigidity]
    {ξ η : PreBloch ℂ} (hξ : ξ ∈ algBloch) (hη : η ∈ algBloch) {m n : ℤ}
    (hrel : (m : ℝ) * regulator ξ = (n : ℝ) * regulator η) :
    IsOfFinAddOrder ((m • ξ - n • η) - conjP (m • ξ - n • η)) := by
  apply h.torsion_of_regulator_eq_zero
  · exact algBloch.sub_mem (algBloch.zsmul_mem hξ m) (algBloch.zsmul_mem hη n)
  · rw [map_sub, map_zsmul, map_zsmul, zsmul_eq_mul, zsmul_eq_mul, hrel, sub_self]

end QOU.Archimedean.Fig8Motive
