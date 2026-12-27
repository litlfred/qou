import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.AltSumLogs

/-!
# The Rogers dilogarithm of four points of the projective line with chosen logarithms

Let `p i j` be the determinants of pairs of vectors in `ℂ²`, so that the Plücker relation holds, and let `c i j` be a logarithm of
`± p i j`. Four vectors have the cross ratio `z = p₀₃ p₁₂ / (p₀₂ p₁₃)`, and `1 - z = p₀₁ p₂₃ / (p₀₂ p₁₃)`. The `c i j` give logarithms of
both, and so a value of the Rogers dilogarithm modulo `π²`. The five-term relation holds for five vectors, for all choices.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §§2, 3

Archimedean step: T3 rogQuad_five_term
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

variable {A : Type*}

/-- The point of the cover given by four labels. -/
noncomputable def quadLift (p c : A → A → ℂ) (i j k l : A) : ℂ × ℂ × ℂ :=
  (p i l * p j k / (p i k * p j l), c i l + c j k - c i k - c j l, -(c i j + c k l - c i k - c j l))

/-- **The Rogers dilogarithm of four labels**, modulo `π²`. -/
noncomputable def rogQuad (p c : A → A → ℂ) (i j k l : A) : CModPiSq := rog (quadLift p c i j k l)

/-- `c i j` is a logarithm of `± p i j ≠ 0`. -/
def IsLogPair (p c : A → A → ℂ) (i j : A) : Prop := p i j ≠ 0 ∧ exp (2 * c i j) = p i j ^ 2

/-- The Plücker relation of four labels. -/
def Plucker (p : A → A → ℂ) (i j k l : A) : Prop := p i j * p k l - p i k * p j l + p i l * p j k = 0

/-- **The five-term relation for five vectors with chosen logarithms.** -/
theorem rogQuad_five_term {p c : A → A → ℂ} {i j k l m : A} (h01 : IsLogPair p c i j) (h02 : IsLogPair p c i k) (h03 : IsLogPair p c i l)
    (h04 : IsLogPair p c i m) (h12 : IsLogPair p c j k) (h13 : IsLogPair p c j l) (h14 : IsLogPair p c j m) (h23 : IsLogPair p c k l)
    (h24 : IsLogPair p c k m) (h34 : IsLogPair p c l m) (r0 : Plucker p j k l m) (r1 : Plucker p i k l m) (r2 : Plucker p i j l m) :
    rogQuad p c j k l m - rogQuad p c i k l m + rogQuad p c i j l m - rogQuad p c i j k m + rogQuad p c i j k l = 0 := by
  obtain ⟨n01, e01⟩ := h01
  obtain ⟨n02, e02⟩ := h02
  obtain ⟨n03, e03⟩ := h03
  obtain ⟨n04, e04⟩ := h04
  obtain ⟨n12, e12⟩ := h12
  obtain ⟨n13, e13⟩ := h13
  obtain ⟨n14, e14⟩ := h14
  obtain ⟨n23, e23⟩ := h23
  obtain ⟨n24, e24⟩ := h24
  obtain ⟨n34, e34⟩ := h34
  simp only [Plucker] at r0 r1 r2
  let x := p j m * p k l / (p j l * p k m)
  let y := p i m * p k l / (p i l * p k m)
  have hx1 : 1 - x = p j k * p l m / (p j l * p k m) := by simp only [x]; field_simp; linear_combination -r0
  have hy1 : 1 - y = p i k * p l m / (p i l * p k m) := by simp only [y]; field_simp; linear_combination -r1
  have hxy : x - y = p k l * p i j * p l m / (p k m * p j l * p i l) := by simp only [x, y]; field_simp; linear_combination -r2
  have hx : x ≠ 0 := div_ne_zero (mul_ne_zero n14 n23) (mul_ne_zero n13 n24)
  have hy : y ≠ 0 := div_ne_zero (mul_ne_zero n04 n23) (mul_ne_zero n03 n24)
  have hx1' : 1 - x ≠ 0 := by rw [hx1]; exact div_ne_zero (mul_ne_zero n12 n34) (mul_ne_zero n13 n24)
  have hy1' : 1 - y ≠ 0 := by rw [hy1]; exact div_ne_zero (mul_ne_zero n02 n34) (mul_ne_zero n03 n24)
  have hxy' : x - y ≠ 0 := by
    rw [hxy]; exact div_ne_zero (mul_ne_zero (mul_ne_zero n23 n01) n34) (mul_ne_zero (mul_ne_zero n24 n13) n03)
  have hg : Good x y := ⟨sub_ne_zero.1 hxy', hx, (sub_ne_zero.1 hx1').symm, hy, (sub_ne_zero.1 hy1').symm⟩
  have key := altSum_logs hg (α := c j m + c k l - c j l - c k m) (β := c j k + c l m - c j l - c k m) (γ := c i m + c k l - c i l - c k m)
    (δ := c i k + c l m - c i l - c k m) (ε := c k l + c i j + c l m - c k m - c j l - c i l)
    (by simp only [mul_sub, mul_add, exp_sub, exp_add, e14, e23, e13, e24, x]; field_simp)
    (by rw [hx1]; simp only [mul_sub, mul_add, exp_sub, exp_add, e12, e34, e13, e24]; field_simp)
    (by simp only [mul_sub, mul_add, exp_sub, exp_add, e04, e23, e03, e24, y]; field_simp)
    (by rw [hy1]; simp only [mul_sub, mul_add, exp_sub, exp_add, e02, e34, e03, e24]; field_simp)
    (by rw [hxy]; simp only [mul_sub, mul_add, exp_sub, exp_add, e23, e01, e34, e24, e13, e03]; field_simp)
  have f2 : five x y 2 = p i m * p j l / (p i l * p j m) := by
    show y / x = _
    simp only [x, y]; field_simp
  have f3 : five x y 3 = p i m * p j k / (p i k * p j m) := by
    rw [five_three hg, hx1, hy1]
    simp only [x, y]; field_simp
  have f4 : five x y 4 = p i l * p j k / (p i k * p j l) := by
    show (1 - x) / (1 - y) = _
    rw [hx1, hy1]; field_simp
  have w0 : liftOfLogs x y (c j m + c k l - c j l - c k m) (c j k + c l m - c j l - c k m) (c i m + c k l - c i l - c k m)
      (c i k + c l m - c i l - c k m) (c k l + c i j + c l m - c k m - c j l - c i l) =
      ![quadLift p c j k l m, quadLift p c i k l m, quadLift p c i j l m, quadLift p c i j k m, quadLift p c i j k l] := by
    funext a
    fin_cases a
    · rfl
    · rfl
    · refine Prod.ext f2 (Prod.ext ?_ ?_) <;> simp [liftOfLogs, quadLift] <;> ring
    · refine Prod.ext f3 (Prod.ext ?_ ?_) <;> simp [liftOfLogs, quadLift] <;> ring
    · refine Prod.ext f4 (Prod.ext ?_ ?_) <;> simp [liftOfLogs, quadLift] <;> ring
  rw [w0] at key
  exact key

end ExtendedBloch
