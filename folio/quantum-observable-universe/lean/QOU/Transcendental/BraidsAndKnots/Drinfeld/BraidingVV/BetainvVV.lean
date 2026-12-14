import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.TVNeZero

/-!
# `BraidingVV`, step 9 of 17: `βinv_VV`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 βinv_VV
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

theorem βinv_VV : βinv c V V = (sV c)⁻¹ • Pp - (tV c)⁻¹ • Pm := by
  have hs := sV_ne_zero c
  have ht := tV_ne_zero c
  have h1 : βmat c V V * ((sV c)⁻¹ • Pp - (tV c)⁻¹ • Pm) = 1 := by
    rw [βmat_VV]
    simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul]
    rw [Pp_mul_Pp, Pm_mul_Pm, Pp_mul_Pm, Pm_mul_Pp]
    conv_rhs => rw [← Pp_add_Pm]
    match_scalars <;> field_simp
  calc βinv c V V = βinv c V V * (βmat c V V * ((sV c)⁻¹ • Pp - (tV c)⁻¹ • Pm)) := by
        rw [h1, Matrix.mul_one]
    _ = _ := by rw [← Matrix.mul_assoc, βinv_mul_βmat, Matrix.one_mul]

end Hecke
end QOU.KZ.Drinfeld
end
