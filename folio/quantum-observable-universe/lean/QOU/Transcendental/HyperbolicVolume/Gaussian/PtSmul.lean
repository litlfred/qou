import QOU.Core.HyperbolicVolume.ParabolicColours
import QOU.Transcendental.HyperbolicVolume.Moebius

/-!
# The point at infinity of a vector over the Gaussian integers

Archimedean step: T3 `pt_smul`
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Mat2 SLtwo

/-- The point at infinity of a vector over the Gaussian integers. -/
def pt (v : Vec GaussianInt) : Option ℂ :=
  if v.b = 0 then none else some (GaussianInt.toComplex v.a / GaussianInt.toComplex v.b)

/-- Matrices over the Gaussian integers as complex matrices. -/
abbrev toSL : SLtwo GaussianInt →* SL2 := mapSL GaussianInt.toComplex

/-- **The point of a vector is equivariant.** -/
theorem pt_smul (g : SLtwo GaussianInt) {v : Vec GaussianInt} (hv : v ≠ ⟨0, 0⟩) :
    pt (g • v) = smulB (toSL g) (pt v) := by
  have h0 : ∀ z : GaussianInt, GaussianInt.toComplex z = 0 ↔ z = 0 :=
    fun z => GaussianInt.toComplex_eq_zero
  by_cases hb : v.b = 0
  · have ha : v.a ≠ 0 := fun h => hv (Vec.ext h hb)
    rw [pt, pt, if_pos hb, smulB_none, smul_a, smul_b, hb]
    simp only [mul_zero, add_zero, toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e10_ofE,
      e00_ofE, h0, mul_eq_zero, ha, or_false, map_mul]
    split_ifs with h
    · rfl
    · rw [mul_div_mul_right _ _ (by rwa [Ne, h0])]
  · have hb' : GaussianInt.toComplex v.b ≠ 0 := by rwa [Ne, h0]
    rw [pt, pt, if_neg hb, smulB_some, smul_a, smul_b]
    simp only [toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e10_ofE, e00_ofE, e01_ofE,
      e11_ofE]
    have h1 : GaussianInt.toComplex (Mat2.e10 (ent g)) * (GaussianInt.toComplex v.a /
        GaussianInt.toComplex v.b) + GaussianInt.toComplex (Mat2.e11 (ent g))
        = GaussianInt.toComplex (Mat2.e10 (ent g) * v.a + Mat2.e11 (ent g) * v.b)
          / GaussianInt.toComplex v.b := by
      rw [map_add, map_mul, map_mul]; field_simp
    have h2 : GaussianInt.toComplex (Mat2.e00 (ent g)) * (GaussianInt.toComplex v.a /
        GaussianInt.toComplex v.b) + GaussianInt.toComplex (Mat2.e01 (ent g))
        = GaussianInt.toComplex (Mat2.e00 (ent g) * v.a + Mat2.e01 (ent g) * v.b)
          / GaussianInt.toComplex v.b := by
      rw [map_add, map_mul, map_mul]; field_simp
    rw [h1, h2]
    simp only [div_eq_zero_iff, hb', or_false, h0]
    split_ifs with h
    · rfl
    · rw [div_div_div_cancel_right₀ hb']

end QOU.HyperbolicVolume
