import QOU.Core.HyperbolicVolume.SL2
import QOU.Core.QuaternionPoincareExtension

/-!
# Two forms of `SL(2, ℂ)`

`SLtwo ℂ` acts on `ℍ³` through Hermitian forms, and `SL2C` through the Poincaré extension. `toSL2C`
translates the first into the second; it respects products and sends the generators `Tm`, `Dm` and
`Jm` to the translation, the diagonal element and the inversion.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo QOU.Core.MobiusDivisionRing QOU.Core.QuaternionPoincare

/-- An element of `SLtwo ℂ`, with the same entries, in `SL2C`. -/
def toSL2C (g : SL2) : SL2C :=
  slMk (e00 (ent g)) (e01 (ent g)) (e10 (ent g)) (e11 (ent g)) (det_SL g)

theorem toSL2C_mul (g h : SL2) : toSL2C (g * h) = toSL2C g * toSL2C h := by
  obtain ⟨a0, a1, a2, a3⟩ := slMk_entries _ _ _ _ (det_SL g)
  obtain ⟨b0, b1, b2, b3⟩ := slMk_entries _ _ _ _ (det_SL h)
  obtain ⟨c0, c1, c2, c3⟩ := slMk_entries _ _ _ _ (det_SL (g * h))
  obtain ⟨m0, m1, m2, m3⟩ := sl_mul_entries (toSL2C g) (toSL2C h)
  simp only [toSL2C, a0, a1, a2, a3, b0, b1, b2, b3] at m0 m1 m2 m3
  simp only [ent_mul, e00_mul, e01_mul, e10_mul, e11_mul] at c0 c1 c2 c3
  refine Subtype.ext (funext fun i => funext fun j => ?_)
  fin_cases i <;> fin_cases j
  · exact c0.trans m0.symm
  · exact c1.trans m1.symm
  · exact c2.trans m2.symm
  · exact c3.trans m3.symm

theorem toSL2C_gen (b : ℂ) {l : ℂ} (hl : l ≠ 0) :
    (toSL2C (Tm b)).1 = translation b ∧ (toSL2C (Dm l hl)).1 = diagonal l l⁻¹ ∧
      (toSL2C Jm).1 = matS := by
  refine ⟨?_, ?_, ?_⟩ <;> refine funext fun i => funext fun j => ?_ <;>
    fin_cases i <;> fin_cases j <;> rfl

end QOU.HyperbolicVolume
