import QOU.MassTheory.MTower.LogDetSubmodular
import Mathlib.Tactic.LinearCombination

/-!
# F15d: the resistance network as a collision cushion

Bean `qou-mx0b`, front F15d. Pre-registration
`computations/probes/mtower/mx0b/f15d_cushion_preregistration.md`. Formalise first; nothing is
adopted (#10604).

A nucleon is a positive definite grounded network `M`. `A` nucleons are glued pairwise on `K_A`
by a PSD coupler `C`, so the glued operator is `I ⊗ (M + A C) − J ⊗ C`. The energy absorbed for a
unit injected current `e` is the Dirichlet energy `e·L⁻¹e` (Thomson). Write
`R(y) = e·(M + yC)⁻¹e`.

* `resolvent_convex` (decisive): `y ↦ R(y)` is convex on `y ≥ 0`. This uses the variational form
  `R(y) = max_x [2e·x − x·(M + yC)x]` (`LogDetSubmodular.variational_bound`).
* `glued_row_one`, `glued_row_other`: with `M u = e` and `(M + A C) w = e`, the block vector
  `x₁ = (u + (A−1)w)/A`, `x_b = (u − w)/A` solves the glued system for a source at nucleon 1.
  So the one-port cushion is `R_A = (R(0) + (A−1)R(A))/A`. For the two-port source
  `e₁ − e₂`, `x₁ = w`, `x₂ = −w`, `x_b = 0` solves it (`glued_two_port_row_one`,
  `glued_two_port_row_two`, `glued_two_port_row_other`), so `E_B = 2R(A)`.
* `cushion_oneport_K3`, `cushion_oneport_K4`: with `D(A) = R(0) − R_A`,
  `D(3) ≤ 2 D(2)` and `D(4) ≤ 3 D(2)`.
* `cushion_twoport_K3`, `cushion_twoport_K4`: with `D_B(A) = 2(R(0) − R(A))`,
  `D_B(3) ≤ (3/2) D_B(2)` and `D_B(4) ≤ 2 D_B(2)`.

No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.Cushion

open Matrix QOU.MassTheory.MTower.LogDetSubmodular

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The cushion resistance `R(y) = e·(M + yC)⁻¹e`. -/
noncomputable def R (M C : Matrix n n ℝ) (e : n → ℝ) (y : ℝ) : ℝ :=
  e ⬝ᵥ ((M + y • C)⁻¹ *ᵥ e)

theorem posDef_shift {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef) {y : ℝ}
    (hy : 0 ≤ y) : (M + y • C).PosDef :=
  hM.add_posSemidef (hC.smul hy)

/-- **Decisive: the cushion resistance is convex in the coupling.** -/
theorem resolvent_convex {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef) (e : n → ℝ)
    {y₁ y₂ t : ℝ} (h₁ : 0 ≤ y₁) (h₂ : 0 ≤ y₂) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    R M C e (t * y₁ + (1 - t) * y₂) ≤ t * R M C e y₁ + (1 - t) * R M C e y₂ := by
  set y := t * y₁ + (1 - t) * y₂ with hy
  have hy0 : 0 ≤ y := by
    have : 0 ≤ 1 - t := by linarith
    positivity
  have hP := posDef_shift hM hC hy0
  set x := (M + y • C)⁻¹ *ᵥ e with hx
  have hMx : (M + y • C) *ᵥ x = e := by
    rw [hx, mulVec_mulVec, mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hP.det_pos.ne'),
      one_mulVec]
  have hRy : R M C e y = e ⬝ᵥ x := rfl
  have hquad : x ⬝ᵥ ((M + y • C) *ᵥ x) = e ⬝ᵥ x := by rw [hMx, dotProduct_comm]
  have v₁ := variational_bound (posDef_shift hM hC h₁) e x
  have v₂ := variational_bound (posDef_shift hM hC h₂) e x
  have lin : ∀ z : ℝ, x ⬝ᵥ ((M + z • C) *ᵥ x) = x ⬝ᵥ (M *ᵥ x) + z * (x ⬝ᵥ (C *ᵥ x)) := by
    intro z
    rw [add_mulVec, dotProduct_add, smul_mulVec, dotProduct_smul, smul_eq_mul]
  rw [lin] at hquad v₁ v₂
  have hR1 : R M C e y₁ = e ⬝ᵥ ((M + y₁ • C)⁻¹ *ᵥ e) := rfl
  have hR2 : R M C e y₂ = e ⬝ᵥ ((M + y₂ • C)⁻¹ *ᵥ e) := rfl
  rw [hRy, hR1, hR2]
  nlinarith [mul_le_mul_of_nonneg_left v₁ ht0, mul_le_mul_of_nonneg_left v₂ (by linarith : 0 ≤ 1 - t)]

/-! ### The glued block system -/

/-- Row 1 of the glued system `(M + A C)x₁ − C Σ_b x_b = e`. -/
theorem glued_row_one (M C : Matrix n n ℝ) (A : ℝ) (hA : A ≠ 0) (e u w : n → ℝ)
    (hu : M *ᵥ u = e) (hw : (M + A • C) *ᵥ w = e) :
    (M + A • C) *ᵥ ((1 / A) • (u + (A - 1) • w)) -
        C *ᵥ ((1 / A) • (u + (A - 1) • w) + (A - 1) • ((1 / A) • (u - w))) = e := by
  ext i
  have hu' := congrFun hu i
  have hw' := congrFun hw i
  simp only [add_mulVec, smul_mulVec, mulVec_add, mulVec_sub, mulVec_smul, Pi.add_apply,
    Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at hu' hw' ⊢
  have eA := mul_inv_cancel₀ hA
  simp only [one_div]
  linear_combination A⁻¹ * hu' + (A - 1) * A⁻¹ * hw' + e i * eA

/-- Row `b ≠ 1` of the glued system: `(M + A C)x_b − C Σ x = 0`. -/
theorem glued_row_other (M C : Matrix n n ℝ) (A : ℝ) (hA : A ≠ 0) (e u w : n → ℝ)
    (hu : M *ᵥ u = e) (hw : (M + A • C) *ᵥ w = e) :
    (M + A • C) *ᵥ ((1 / A) • (u - w)) -
        C *ᵥ ((1 / A) • (u + (A - 1) • w) + (A - 1) • ((1 / A) • (u - w))) = 0 := by
  ext i
  have hu' := congrFun hu i
  have hw' := congrFun hw i
  simp only [add_mulVec, smul_mulVec, mulVec_add, mulVec_sub, mulVec_smul, Pi.add_apply,
    Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hu' hw' ⊢
  have eA := mul_inv_cancel₀ hA
  simp only [one_div]
  linear_combination A⁻¹ * hu' - A⁻¹ * hw'

/-- Two-port source `e₁ − e₂`, row 1: `(M + A C)w − C (w − w) = e`. -/
theorem glued_two_port_row_one (M C : Matrix n n ℝ) (A : ℝ) (e w : n → ℝ)
    (hw : (M + A • C) *ᵥ w = e) : (M + A • C) *ᵥ w - C *ᵥ (w + -w) = e := by
  simp [hw]

/-- Two-port source, row 2: `(M + A C)(−w) − C (w − w) = −e`. -/
theorem glued_two_port_row_two (M C : Matrix n n ℝ) (A : ℝ) (e w : n → ℝ)
    (hw : (M + A • C) *ᵥ w = e) : (M + A • C) *ᵥ (-w) - C *ᵥ (w + -w) = -e := by
  simp [mulVec_neg, hw]

/-- Two-port source, other rows: `(M + A C)·0 − C (w − w) = 0`. -/
theorem glued_two_port_row_other (M C : Matrix n n ℝ) (A : ℝ) (w : n → ℝ) :
    (M + A • C) *ᵥ (0 : n → ℝ) - C *ᵥ (w + -w) = 0 := by
  simp

/-! ### The ratio bounds -/

/-- One-port cushion drop `D(A) = R(0) − (R(0) + (A−1)R(A))/A = ((A−1)/A)(R(0) − R(A))`. -/
noncomputable def dropOne (R0 RA A : ℝ) : ℝ := R0 - (R0 + (A - 1) * RA) / A

/-- **One-port, `K₃`.** Convexity `R(2c) ≤ R(0)/3 + 2R(3c)/3` gives `D(3) ≤ 2 D(2)`. -/
theorem cushion_oneport_K3 (R0 R2 R3 : ℝ) (hconv : R2 ≤ (1 / 3) * R0 + (2 / 3) * R3) :
    dropOne R0 R3 3 ≤ 2 * dropOne R0 R2 2 := by
  unfold dropOne; linarith

/-- **One-port, `K₄`.** Convexity `R(2c) ≤ R(0)/2 + R(4c)/2` gives `D(4) ≤ 3 D(2)`. -/
theorem cushion_oneport_K4 (R0 R2 R4 : ℝ) (hconv : R2 ≤ (1 / 2) * R0 + (1 / 2) * R4) :
    dropOne R0 R4 4 ≤ 3 * dropOne R0 R2 2 := by
  unfold dropOne; linarith

/-- **Two-port, `K₃`.** `D_B(A) = 2(R(0) − R(A))`: `D_B(3) ≤ (3/2) D_B(2)`. -/
theorem cushion_twoport_K3 (R0 R2 R3 : ℝ) (hconv : R2 ≤ (1 / 3) * R0 + (2 / 3) * R3) :
    2 * (R0 - R3) ≤ (3 / 2) * (2 * (R0 - R2)) := by linarith

/-- **Two-port, `K₄`.** `D_B(4) ≤ 2 D_B(2)`. -/
theorem cushion_twoport_K4 (R0 R2 R4 : ℝ) (hconv : R2 ≤ (1 / 2) * R0 + (1 / 2) * R4) :
    2 * (R0 - R4) ≤ 2 * (2 * (R0 - R2)) := by linarith

/-- The convexity instances used above, from `resolvent_convex`. -/
theorem convex_instances {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef) (e : n → ℝ)
    {c : ℝ} (hc : 0 ≤ c) :
    R M C e (2 * c) ≤ (1 / 3) * R M C e 0 + (2 / 3) * R M C e (3 * c) ∧
      R M C e (2 * c) ≤ (1 / 2) * R M C e 0 + (1 / 2) * R M C e (4 * c) := by
  constructor
  · have h := resolvent_convex hM hC e (le_refl 0) (by positivity : 0 ≤ 3 * c)
      (by norm_num : (0 : ℝ) ≤ 1 / 3) (by norm_num : (1 / 3 : ℝ) ≤ 1)
    have e1 : (1 / 3 : ℝ) * 0 + (1 - 1 / 3) * (3 * c) = 2 * c := by ring
    rw [e1] at h; linarith
  · have h := resolvent_convex hM hC e (le_refl 0) (by positivity : 0 ≤ 4 * c)
      (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (1 / 2 : ℝ) ≤ 1)
    have e1 : (1 / 2 : ℝ) * 0 + (1 - 1 / 2) * (4 * c) = 2 * c := by ring
    rw [e1] at h; linarith

/-- **κ ≤ 1 (the sign).** The glued cushion never exceeds the free one: `R(y) ≤ R(0)`. -/
theorem cushion_kappa_le_one {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef)
    (e : n → ℝ) {y : ℝ} (hy : 0 ≤ y) : R M C e y ≤ R M C e 0 := by
  have h := inv_quad_antitone hM (hC.smul hy) e
  simpa [R] using h

/-- **The cushion no-go (one port).** For every positive definite nucleon network, PSD coupler,
port vector and coupling `c ≥ 0`: `D(3) ≤ 2 D(2)` and `D(4) ≤ 3 D(2)`. -/
theorem cushion_oneport_nogo {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef)
    (e : n → ℝ) {c : ℝ} (hc : 0 ≤ c) :
    dropOne (R M C e 0) (R M C e (3 * c)) 3 ≤ 2 * dropOne (R M C e 0) (R M C e (2 * c)) 2 ∧
      dropOne (R M C e 0) (R M C e (4 * c)) 4 ≤ 3 * dropOne (R M C e 0) (R M C e (2 * c)) 2 :=
  ⟨cushion_oneport_K3 _ _ _ (convex_instances hM hC e hc).1,
    cushion_oneport_K4 _ _ _ (convex_instances hM hC e hc).2⟩

/-- **The cushion no-go (two port).** `D_B(3) ≤ (3/2) D_B(2)` and `D_B(4) ≤ 2 D_B(2)`. -/
theorem cushion_twoport_nogo {M C : Matrix n n ℝ} (hM : M.PosDef) (hC : C.PosSemidef)
    (e : n → ℝ) {c : ℝ} (hc : 0 ≤ c) :
    2 * (R M C e 0 - R M C e (3 * c)) ≤ (3 / 2) * (2 * (R M C e 0 - R M C e (2 * c))) ∧
      2 * (R M C e 0 - R M C e (4 * c)) ≤ 2 * (2 * (R M C e 0 - R M C e (2 * c))) :=
  ⟨cushion_twoport_K3 _ _ _ (convex_instances hM hC e hc).1,
    cushion_twoport_K4 _ _ _ (convex_instances hM hC e hc).2⟩

end QOU.MassTheory.MTower.Cushion
