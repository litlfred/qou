import QOU.MassTheory.MTower.Cushion

/-!
# F15d addendum: the resistance drop as the mechanism; current and voltage drives

Bean `qou-mx0b`. Pre-registration
`computations/probes/mtower/mx0b/f15d_addendum_preregistration.md`. Owner, verbatim: "can only lower
the effective resistance.---> dont we need that -- to give the energy needed to jump out of local
minimal". Nothing adopted (#10604).

* `R_antitone`: the cushion resistance `R(y) = e·(M + yC)⁻¹e` is antitone in the coupling.
* C1 `released_current_oneport`, `released_current_twoport`: under a current drive the energy
  released on joining, `I²(R_sep − R_joined)`, is `≥ 0` (the binding sign, derived), and
  `released_mono` makes it nondecreasing in the coupling.
* V2 `absorbed_voltage_rises`: under a voltage drive the absorbed power `V²/R` rises on joining
  (the opposite sign).
* V3 `sherman_morrison_R`: for a rank-one coupler `C = ggᵀ`,
  `R(y) = R(0) − y (g·M⁻¹e)²/(1 + y g·M⁻¹g)`; `cauchy_schwarz_inv`:
  `(g·M⁻¹e)² ≤ (e·M⁻¹e)(g·M⁻¹g)`; `voltage_ratio_rank_one`: then the one-port voltage binding
  obeys `Δ_A ≤ (A − 1) Δ_2` (equality only when `(g·M⁻¹e)² = (e·M⁻¹e)(g·M⁻¹g)`).

No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.Cushion

open Matrix QOU.MassTheory.MTower.LogDetSubmodular

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The cushion resistance is antitone in the coupling. -/
theorem R_antitone {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef) (e : n → ℝ)
    {y₁ y₂ : ℝ} (h₁ : 0 ≤ y₁) (h₁₂ : y₁ ≤ y₂) : R M C e y₂ ≤ R M C e y₁ := by
  have h := inv_quad_antitone (posDef_shift hM hC h₁) (hC.smul (by linarith : 0 ≤ y₂ - y₁)) e
  have e1 : M + y₁ • C + (y₂ - y₁) • C = M + y₂ • C := by
    rw [add_assoc, ← add_smul]; congr 2; ring
  rw [e1] at h
  exact h

/-- **C1, one port.** `I²(R(0) − R_A) ≥ 0` with `R_A = (R(0) + (A−1)R(Ac))/A`. -/
theorem released_current_oneport {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef)
    (e : n → ℝ) (I A c : ℝ) (hA : 1 ≤ A) (hc : 0 ≤ c) :
    0 ≤ I ^ 2 * (R M C e 0 - (R M C e 0 + (A - 1) * R M C e (A * c)) / A) := by
  have h := cushion_kappa_le_one hM hC e (by positivity : 0 ≤ A * c)
  have hA0 : 0 < A := by linarith
  apply mul_nonneg (sq_nonneg I)
  rw [sub_nonneg, div_le_iff₀ hA0]
  nlinarith

/-- **C1, two port.** `I²(2R(0) − 2R(Ac)) ≥ 0`. -/
theorem released_current_twoport {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef)
    (e : n → ℝ) (I y : ℝ) (hy : 0 ≤ y) :
    0 ≤ I ^ 2 * (2 * R M C e 0 - 2 * R M C e y) := by
  have h := cushion_kappa_le_one hM hC e hy
  exact mul_nonneg (sq_nonneg I) (by linarith)

/-- **C1, monotone.** More coupling releases at least as much energy. -/
theorem released_mono {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef) (e : n → ℝ)
    (I : ℝ) {y₁ y₂ : ℝ} (h₁ : 0 ≤ y₁) (h₁₂ : y₁ ≤ y₂) :
    I ^ 2 * (R M C e 0 - R M C e y₁) ≤ I ^ 2 * (R M C e 0 - R M C e y₂) := by
  have h := R_antitone hM hC e h₁ h₁₂
  exact mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg I)

/-- **V2.** Under a voltage drive the absorbed power rises on joining: `V²/R_joined ≥ V²/R_sep`. -/
theorem absorbed_voltage_rises (V Rj Rs : ℝ) (hj : 0 < Rj) (hjs : Rj ≤ Rs) :
    0 ≤ V ^ 2 * (1 / Rj - 1 / Rs) := by
  apply mul_nonneg (sq_nonneg V)
  rw [sub_nonneg]
  exact one_div_le_one_div_of_le hj hjs

/-! ### V3 — rank-one couplers -/

/-- **Sherman–Morrison for the cushion.** With `u = M⁻¹e`, `v = M⁻¹g`,
`(M + y ggᵀ)x = e` is solved by `x = u − (y (g·u)/(1 + y g·v)) v`. -/
theorem sherman_morrison_solves {M : Matrix n n ℝ} (hM : M.PosDef) (e g : n → ℝ) {y : ℝ}
    (hy : 0 ≤ y) :
    (M + y • vecMulVec g g) *ᵥ (M⁻¹ *ᵥ e - (y * (g ⬝ᵥ (M⁻¹ *ᵥ e)) /
        (1 + y * (g ⬝ᵥ (M⁻¹ *ᵥ g)))) • (M⁻¹ *ᵥ g)) = e := by
  have hMi : M * M⁻¹ = 1 := mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hM.det_pos.ne')
  have hb : 0 ≤ g ⬝ᵥ (M⁻¹ *ᵥ g) := quad_nonneg hM.inv.posSemidef g
  have hden : 1 + y * (g ⬝ᵥ (M⁻¹ *ᵥ g)) ≠ 0 := by positivity
  set a := g ⬝ᵥ (M⁻¹ *ᵥ e)
  set b := g ⬝ᵥ (M⁻¹ *ᵥ g)
  have hMu : M *ᵥ (M⁻¹ *ᵥ e) = e := by rw [mulVec_mulVec, hMi, one_mulVec]
  have hMv : M *ᵥ (M⁻¹ *ᵥ g) = g := by rw [mulVec_mulVec, hMi, one_mulVec]
  have hvmv : ∀ z : n → ℝ, vecMulVec g g *ᵥ z = (g ⬝ᵥ z) • g := by
    intro z; ext i; simp [vecMulVec, mulVec, dotProduct, Finset.mul_sum, mul_comm, mul_left_comm]
  rw [add_mulVec, mulVec_sub, mulVec_smul, hMu, hMv, smul_mulVec, hvmv, dotProduct_sub,
    dotProduct_smul]
  ext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  change e i - y * a / (1 + y * b) * g i + y * ((a - y * a / (1 + y * b) * b) * g i) = e i
  have ed := mul_inv_cancel₀ hden
  simp only [div_eq_mul_inv]
  linear_combination (-y * a * g i) * ed

/-- **Sherman–Morrison form of the cushion resistance.** -/
theorem sherman_morrison_R {M : Matrix n n ℝ} (hM : M.PosDef) (e g : n → ℝ) {y : ℝ}
    (hy : 0 ≤ y) :
    R M (vecMulVec g g) e y = R M (vecMulVec g g) e 0 -
      y * (g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2 / (1 + y * (g ⬝ᵥ (M⁻¹ *ᵥ g))) := by
  have hC : (vecMulVec g g).PosSemidef := by simpa using posSemidef_vecMulVec_self_star g
  have hP := posDef_shift hM hC hy
  have hsol := sherman_morrison_solves hM e g hy
  have hinv : (M + y • vecMulVec g g)⁻¹ *ᵥ e = M⁻¹ *ᵥ e - (y * (g ⬝ᵥ (M⁻¹ *ᵥ e)) /
      (1 + y * (g ⬝ᵥ (M⁻¹ *ᵥ g)))) • (M⁻¹ *ᵥ g) := by
    conv_lhs => rw [← hsol]
    rw [mulVec_mulVec, nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP.det_pos.ne'), one_mulVec]
  have hsym : e ⬝ᵥ (M⁻¹ *ᵥ g) = g ⬝ᵥ (M⁻¹ *ᵥ e) := dot_symm hM.inv.isHermitian e g
  unfold R
  rw [hinv]
  simp only [zero_smul, add_zero]
  rw [dotProduct_sub, dotProduct_smul, smul_eq_mul, hsym]
  ring

/-- **Cauchy–Schwarz in the `M⁻¹` form.** -/
theorem cauchy_schwarz_inv {M : Matrix n n ℝ} (hM : M.PosDef) (e g : n → ℝ) :
    (g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2 ≤ (e ⬝ᵥ (M⁻¹ *ᵥ e)) * (g ⬝ᵥ (M⁻¹ *ᵥ g)) := by
  have hP := hM.inv.posSemidef
  have hsym : e ⬝ᵥ (M⁻¹ *ᵥ g) = g ⬝ᵥ (M⁻¹ *ᵥ e) := dot_symm hM.inv.isHermitian e g
  set A := e ⬝ᵥ (M⁻¹ *ᵥ e)
  set B := g ⬝ᵥ (M⁻¹ *ᵥ e)
  set Cg := g ⬝ᵥ (M⁻¹ *ᵥ g)
  have key : ∀ t : ℝ, 0 ≤ A - 2 * t * B + t ^ 2 * Cg := by
    intro t
    have h := quad_nonneg hP (e - t • g)
    rw [mulVec_sub, mulVec_smul, dotProduct_sub, sub_dotProduct, sub_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_dotProduct, dotProduct_smul, hsym] at h
    simp only [smul_eq_mul] at h
    nlinarith
  have hA : 0 ≤ A := quad_nonneg hP e
  have hC : 0 ≤ Cg := quad_nonneg hP g
  rcases hC.lt_or_eq with hCp | hC0
  · have := key (B / Cg)
    have e1 : A - 2 * (B / Cg) * B + (B / Cg) ^ 2 * Cg = A - B ^ 2 / Cg := by
      have eC := mul_inv_cancel₀ hCp.ne'
      simp only [div_eq_mul_inv]
      linear_combination B ^ 2 * Cg⁻¹ * eC
    rw [e1, sub_nonneg, div_le_iff₀ hCp] at this
    linarith
  · have hB : B = 0 := by
      by_contra hB
      have := key ((A + 1) / (2 * B))
      rw [← hC0] at this
      have e1 : A - 2 * ((A + 1) / (2 * B)) * B + ((A + 1) / (2 * B)) ^ 2 * 0 = -1 := by
        have eB := mul_inv_cancel₀ hB
        simp only [div_eq_mul_inv, mul_inv]
        linear_combination -(A + 1) * eB
      linarith
    rw [hB, ← hC0]; simp

/-- **V3, scalar core.** For `R(y) = R₀ − yα/(1 + yβ)` with `0 ≤ α ≤ R₀β`, `R₀ > 0`, the one-port
voltage binding `Δ_A = A/(R₀ + (A−1)R(Ac)) − 1/R₀` obeys `Δ_A ≤ (A − 1)Δ_2` for `A ≥ 2`. -/
theorem voltage_ratio_scalar (R0 α β c A : ℝ) (hR0 : 0 < R0) (hα : 0 ≤ α) (hβ : 0 ≤ β)
    (hαβ : α ≤ R0 * β) (hc : 0 ≤ c) (hA : 2 ≤ A) :
    A / (R0 + (A - 1) * (R0 - A * c * α / (1 + A * c * β))) - 1 / R0 ≤
      (A - 1) * (2 / (R0 + (R0 - 2 * c * α / (1 + 2 * c * β))) - 1 / R0) := by
  have h1 : 0 < 1 + A * c * β := by positivity
  have h2 : 0 < 1 + 2 * c * β := by positivity
  have hA0 : 0 < A := by linarith
  have hAc : 0 ≤ (A - 1) * c := mul_nonneg (by linarith) hc
  have hcb : 0 ≤ R0 * (c * β) := mul_nonneg hR0.le (mul_nonneg hc hβ)
  have DA : 0 < R0 * (1 + A * c * β) - (A - 1) * c * α := by
    have := mul_le_mul_of_nonneg_left hαβ hAc
    nlinarith
  have D2 : 0 < R0 * (1 + 2 * c * β) - c * α := by
    have := mul_le_mul_of_nonneg_left hαβ hc
    nlinarith
  have kA : R0 + (A - 1) * (R0 - A * c * α / (1 + A * c * β)) =
      A * (R0 * (1 + A * c * β) - (A - 1) * c * α) / (1 + A * c * β) := by
    have e1 := mul_inv_cancel₀ h1.ne'
    simp only [div_eq_mul_inv]
    linear_combination -A * R0 * e1
  have k2 : R0 + (R0 - 2 * c * α / (1 + 2 * c * β)) =
      2 * (R0 * (1 + 2 * c * β) - c * α) / (1 + 2 * c * β) := by
    have e2 := mul_inv_cancel₀ h2.ne'
    simp only [div_eq_mul_inv]
    linear_combination -2 * R0 * e2
  have eA : A / (R0 + (A - 1) * (R0 - A * c * α / (1 + A * c * β))) - 1 / R0 =
      (A - 1) * c * α / (R0 * (R0 * (1 + A * c * β) - (A - 1) * c * α)) := by
    rw [kA, div_div_eq_mul_div, div_sub_div _ _ (mul_ne_zero hA0.ne' DA.ne') hR0.ne',
      div_eq_div_iff (mul_ne_zero (mul_ne_zero hA0.ne' DA.ne') hR0.ne')
        (mul_ne_zero hR0.ne' DA.ne')]
    ring
  have e2 : (A - 1) * (2 / (R0 + (R0 - 2 * c * α / (1 + 2 * c * β))) - 1 / R0) =
      (A - 1) * c * α / (R0 * (R0 * (1 + 2 * c * β) - c * α)) := by
    rw [k2, div_div_eq_mul_div, div_sub_div _ _ (mul_ne_zero two_ne_zero D2.ne') hR0.ne',
      mul_div_assoc', div_eq_div_iff (mul_ne_zero (mul_ne_zero two_ne_zero D2.ne') hR0.ne')
        (mul_ne_zero hR0.ne' D2.ne')]
    ring
  rw [eA, e2]
  apply div_le_div_of_nonneg_left (mul_nonneg hAc hα) (by positivity)
  have : 0 ≤ (A - 2) * c * (R0 * β - α) := by
    have : 0 ≤ A - 2 := by linarith
    have : 0 ≤ R0 * β - α := by linarith
    positivity
  apply mul_le_mul_of_nonneg_left _ hR0.le
  nlinarith

/-- **V3.** For a rank-one coupler the one-port voltage binding is at most `(A − 1)` times the
pair's: `Δ_A ≤ (A − 1) Δ_2` (`A ≥ 2`). With `A = 3, 4` this is `2` and `3`, below AME. -/
theorem voltage_ratio_rank_one {M : Matrix n n ℝ} (hM : M.PosDef) (e g : n → ℝ) (he : e ≠ 0)
    (c A : ℝ) (hc : 0 ≤ c) (hA : 2 ≤ A) :
    A / (R M (vecMulVec g g) e 0 + (A - 1) * R M (vecMulVec g g) e (A * c)) -
        1 / R M (vecMulVec g g) e 0 ≤
      (A - 1) * (2 / (R M (vecMulVec g g) e 0 + R M (vecMulVec g g) e (2 * c)) -
        1 / R M (vecMulVec g g) e 0) := by
  have hR0e : R M (vecMulVec g g) e 0 = e ⬝ᵥ (M⁻¹ *ᵥ e) := by simp [R]
  have hR0 : 0 < e ⬝ᵥ (M⁻¹ *ᵥ e) := by simpa using hM.inv.dotProduct_mulVec_pos he
  rw [sherman_morrison_R hM e g (by positivity : 0 ≤ A * c),
    sherman_morrison_R hM e g (by positivity : 0 ≤ 2 * c), hR0e]
  have hcs := cauchy_schwarz_inv hM e g
  have hβ : 0 ≤ g ⬝ᵥ (M⁻¹ *ᵥ g) := quad_nonneg hM.inv.posSemidef g
  have h := voltage_ratio_scalar (e ⬝ᵥ (M⁻¹ *ᵥ e)) ((g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2)
    (g ⬝ᵥ (M⁻¹ *ᵥ g)) c A hR0 (sq_nonneg _) hβ hcs hc hA
  have r1 : A * c * (g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2 / (1 + A * c * (g ⬝ᵥ (M⁻¹ *ᵥ g))) =
      (A * c) * (g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2 / (1 + (A * c) * (g ⬝ᵥ (M⁻¹ *ᵥ g))) := by ring
  have r2 : 2 * c * (g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2 / (1 + 2 * c * (g ⬝ᵥ (M⁻¹ *ᵥ g))) =
      (2 * c) * (g ⬝ᵥ (M⁻¹ *ᵥ e)) ^ 2 / (1 + (2 * c) * (g ⬝ᵥ (M⁻¹ *ᵥ g))) := by ring
  rw [r1, r2] at h
  exact h

end QOU.MassTheory.MTower.Cushion
