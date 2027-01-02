import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.IdealIntegralAct

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 6 of 12: `idealIntegral_eq_crossIntegral`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.idealIntegral_eq_crossIntegral`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The integral over the ideal simplex with corners `∞, 0, z, 1`. -/
noncomputable def crossIntegral (z : ℂ) : ℝ := idealIntegral ![1, 0] ![0, 1] ![z, 1] ![1, 1]

/-- **The integral depends only on the cross-ratio.** -/
theorem idealIntegral_eq_crossIntegral {a b c e : Fin 2 → ℂ} (h₁ : area a b ≠ 0) (h₂ : area a c ≠ 0)
    (h₃ : area a e ≠ 0) (h₄ : area b c ≠ 0) (h₅ : area b e ≠ 0) (h₆ : area c e ≠ 0) :
    idealIntegral a b c e = crossIntegral (area a e * area b c / (area a c * area b e)) := by
  set z := area a e * area b c / (area a c * area b e) with hz
  have hα : area e b / area a b ≠ 0 := div_ne_zero (by rw [area_symm]; exact neg_ne_zero.2 h₅) h₁
  have hβ : area a e / area a b ≠ 0 := div_ne_zero h₃ h₁
  have hz0 : z ≠ 0 := div_ne_zero (mul_ne_zero h₃ h₄) (mul_ne_zero h₂ h₅)
  have hg : area ((area e b / area a b) • a) ((area a e / area a b) • b) ≠ 0 := by
    rw [area_smul_left, area_smul_right]; exact mul_ne_zero hα (mul_ne_zero hβ h₁)
  set g := mkU _ _ hg with hgd
  have c₀ : colVec (g : Plane) 0 = _ := colVec_mkU _ _ hg
  have c₁ : colVec (g : Plane) 1 = (area a e / area a b) • b := funext fun i => matEntry_mkP _ i 1
  have v (x y : ℂ) : mulColumn g ![x, y] = x • (area e b / area a b) • a + y • (area a e / area a b) • b := by
    rw [← c₀, ← c₁]
    funext i
    simp [mulColumn, colVec]; ring
  have hk : area a e / area a c ≠ 0 := div_ne_zero h₃ h₂
  have e₁ : mulColumn g ![1, 0] = (area e b / area a b) • a := by rw [v]; simp
  have e₂ : mulColumn g ![0, 1] = (area a e / area a b) • b := by rw [v]; simp
  have e₄ : mulColumn g ![1, 1] = e := by
    rw [v, one_smul, one_smul]
    funext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    field_simp
    unfold area
    fin_cases i <;> simp <;> ring
  have e₃ : mulColumn g ![z, 1] = (area a e / area a c) • c := by
    rw [v, one_smul, hz]
    funext i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    have h₅' : area e b = -area b e := area_symm b e
    rw [h₅']
    field_simp
    unfold area
    fin_cases i <;> simp <;> ring
  have hz1 : z - 1 ≠ 0 := by
    have : z - 1 = -(area a b * area c e) / (area a c * area b e) := by
      rw [hz]; field_simp; unfold area; ring
    rw [this]
    exact div_ne_zero (neg_ne_zero.2 (mul_ne_zero h₁ h₆)) (mul_ne_zero h₂ h₅)
  have key := idealIntegral_act g (by rw [c₀, c₁]; exact hg) (a := ![1, 0]) (b := ![0, 1]) (c := ![z, 1]) (e := ![1, 1])
    (by simp [area]) (by simp [area]) (by simp [area]) (by simpa [area] using hz0) (by simp [area]) (by simpa [area] using hz1)
  rw [e₁, e₂, e₃, e₄, idealIntegral_scale h₁ h₂ h₃ h₄ h₅ h₆ hα hβ hk] at key
  exact key

end MathlibExt.GeneralLinear
