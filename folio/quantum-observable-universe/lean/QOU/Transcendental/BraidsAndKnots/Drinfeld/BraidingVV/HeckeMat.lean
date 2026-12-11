import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.QVEq

/-!
# `BraidingVV`, step 14 of 17: `hecke_mat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 hecke_mat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

/-- **The Hecke skein relation in `D_ℏ`** (matrix form): with `s = e^{iπℏ/2}`, `q = e^{iπℏ}`,
`s·β − s⁻¹·β⁻¹ = (q − q⁻¹)·1` on `V ⊗ V`. -/
theorem hecke_mat :
    sV c • βmat c V V - (sV c)⁻¹ • βinv c V V = (qV c - (qV c)⁻¹) • 1 := by
  have hs := sV_ne_zero c
  rw [βmat_VV, βinv_VV, tV_eq, qV_eq]
  conv_rhs => rw [← Pp_add_Pm]
  match_scalars <;> field_simp <;> ring

end Hecke

end QOU.KZ.Drinfeld
end
