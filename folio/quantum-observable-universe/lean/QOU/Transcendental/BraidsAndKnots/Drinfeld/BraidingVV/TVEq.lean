import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV.SVMulTV

/-!
# `BraidingVV`, step 12 of 17: `tV_eq`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BraidingVV.lean`.

Archimedean step: T1 tV_eq
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Hecke
variable (c : ℂ)

/-- **The Hecke skein relation in `D_ℏ`** (matrix form): with `s = e^{iπℏ/2}`, `q = e^{iπℏ}`,
`s·β − s⁻¹·β⁻¹ = (q − q⁻¹)·1` on `V ⊗ V`. -/
theorem tV_eq : tV c = ((sV c) ^ 3)⁻¹ := by
  unfold tV sV; rw [← Complex.exp_nat_mul, ← Complex.exp_neg]; ring_nf

end Hecke
end QOU.KZ.Drinfeld
end
