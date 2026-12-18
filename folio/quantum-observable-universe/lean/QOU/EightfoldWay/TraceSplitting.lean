import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

namespace QOU.Eightfold.TraceSplitting

open CategoryTheory

variable {k : Type*} [CommRing k] {C : Type*} [Category C] [Preadditive C] [Linear k C]
variable {U W : C}

/-- The candidate singlet projector `d⁻¹ • (e ≫ c)` on `W` for a unit scalar `d : kˣ`, where
`c : U ⟶ W` plays the coevaluation and `e : W ⟶ U` the evaluation. -/
def proj (c : U ⟶ W) (e : W ⟶ U) (d : kˣ) : W ⟶ W := (↑d⁻¹ : k) • (e ≫ c)

/-- The complementary (octet) projector `𝟙 − proj`. -/
def coproj (c : U ⟶ W) (e : W ⟶ U) (d : kˣ) : W ⟶ W := 𝟙 W - proj c e d

variable (c : U ⟶ W) (e : W ⟶ U) (d : kˣ)

theorem proj_idem (h : c ≫ e = (d : k) • 𝟙 U) :
    proj c e d ≫ proj c e d = proj c e d := by
  unfold proj
  have hcomp : (e ≫ c) ≫ (e ≫ c) = (d : k) • (e ≫ c) := by
    rw [Category.assoc, ← Category.assoc c, h]; simp
  rw [Linear.smul_comp, Linear.comp_smul, hcomp, smul_smul, smul_smul]
  congr 1
  rw [mul_assoc, d.inv_mul, mul_one]

theorem coev_comp_proj (h : c ≫ e = (d : k) • 𝟙 U) : c ≫ proj c e d = c := by
  unfold proj
  rw [Linear.comp_smul, ← Category.assoc, h, Linear.smul_comp, Category.id_comp,
    smul_smul, d.inv_mul, one_smul]

theorem proj_comp_ev (h : c ≫ e = (d : k) • 𝟙 U) : proj c e d ≫ e = e := by
  unfold proj
  rw [Linear.smul_comp, Category.assoc, h, Linear.comp_smul, Category.comp_id,
    smul_smul, d.inv_mul, one_smul]

theorem coproj_idem (h : c ≫ e = (d : k) • 𝟙 U) :
    coproj c e d ≫ coproj c e d = coproj c e d := by
  unfold coproj
  simp only [Preadditive.sub_comp, Preadditive.comp_sub, Category.id_comp, Category.comp_id,
    proj_idem c e d h]
  abel

theorem proj_comp_coproj (h : c ≫ e = (d : k) • 𝟙 U) :
    proj c e d ≫ coproj c e d = 0 := by
  unfold coproj
  rw [Preadditive.comp_sub, Category.comp_id, proj_idem c e d h, sub_self]

theorem coproj_comp_ev (h : c ≫ e = (d : k) • 𝟙 U) : coproj c e d ≫ e = 0 := by
  unfold coproj
  rw [Preadditive.sub_comp, Category.id_comp, proj_comp_ev c e d h, sub_self]

theorem coev_comp_coproj (h : c ≫ e = (d : k) • 𝟙 U) : c ≫ coproj c e d = 0 := by
  unfold coproj
  rw [Preadditive.comp_sub, Category.comp_id, coev_comp_proj c e d h, sub_self]

theorem proj_add_coproj : proj c e d + coproj c e d = 𝟙 W := by
  unfold coproj; abel

/-- The quantum dimension `[3]_q = q² + 1 + q⁻²` of the `U_q(sl₃)` fundamental is nonzero for
every unit `q` in a strictly ordered commutative ring. -/
theorem qint_three_ne_zero {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (q : Fˣ) : (q : F) ^ 2 + 1 + (↑q⁻¹ : F) ^ 2 ≠ 0 := by
  have hpos : (0 : F) < (q : F) ^ 2 + 1 + (↑q⁻¹ : F) ^ 2 := by positivity
  exact ne_of_gt hpos

end QOU.Eightfold.TraceSplitting
