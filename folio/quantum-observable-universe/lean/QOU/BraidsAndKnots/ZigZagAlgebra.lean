import QOU.BraidsAndKnots.GLnKZAlgebra

/-!
# Zigzag matrices on `V^{⊗3}`, `V = ℂ²` (the algebraic part)

The algebraic half of `QOU/Transcendental/BraidsAndKnots/ZigZag.lean`, moved out of the
transcendental boundary by the per-theorem strangler (owner 2026-12-04, bean `qou-tnz5`).
Finite matrix algebra over `ℂ` (as a field; no norm, limit or exponential):

* the `SL₂`-invariant form `ε` and the evaluation / coevaluation matrices `E1, E2, E1', E2'`;
* the zigzags `zig M = E1 · M · E2`, `zag M = E1' · M · E2'`, with `zig 1 = zag 1 = −1`;
* `zig_mul_comm`, `eq_smul_one_of_commute`: a zigzag of a matrix commuting with `g^{⊗3}` commutes
  with `SL₂`, hence is a scalar;
* `conj13`: conjugation by the flip `P₁₃` as a `ℂ`-algebra map, `conj13_A`, `conj13_B`, and
  `E1'_P`, `P_E2'`: it exchanges the two residues and the two zigzags.

What stays behind the boundary is the KZ associator in these zigzags and the norm bound that makes
its zigzag scalar nonzero. Names are unchanged (namespace `QOU.KZ.ZigZag`).

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S4)
-/

noncomputable section

namespace QOU.KZ.ZigZag

open Finset QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues QOU.KZ.GLnKZ

/-! ### Enumerating `(Fin 3 → Fin 2)` -/

/-- `Fin 2 × Fin 2 × Fin 2 ≃ (Fin 3 → Fin 2)`. -/
def e3 : Fin 2 × Fin 2 × Fin 2 ≃ (Fin 3 → Fin 2) where
  toFun p := ![p.1, p.2.1, p.2.2]
  invFun x := (x 0, x 1, x 2)
  left_inv p := by simp
  right_inv x := by funext i; fin_cases i <;> rfl

theorem sum3 {M : Type*} [AddCommMonoid M] (f : (Fin 3 → Fin 2) → M) :
    ∑ x, f x = ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2, f ![i, j, k] := by
  rw [← e3.sum_comp, Fintype.sum_prod_type,
    Fintype.sum_congr _ _ (fun _ => Fintype.sum_prod_type _)]
  rfl

theorem forall3 {p : (Fin 3 → Fin 2) → Prop} (h : ∀ i j k : Fin 2, p ![i, j, k]) : ∀ x, p x := by
  intro x
  have := h (x 0) (x 1) (x 2)
  have e : ![x 0, x 1, x 2] = x := e3.right_inv x
  rwa [e] at this

/-! ### The invariant form and the zigzag matrices -/

/-- `ε`, as a matrix of coefficients: `ε(e₀ ⊗ e₁) = 1`, `ε(e₁ ⊗ e₀) = −1`. -/
def eps : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; -1, 0]

/-- `1 ⊗ ε : V^{⊗3} → V`. -/
def E1 : Matrix (Fin 2) (Fin 3 → Fin 2) ℂ := Matrix.of fun a x => if x 0 = a then eps (x 1) (x 2) else 0
/-- `η ⊗ 1 : V → V^{⊗3}`. -/
def E2 : Matrix (Fin 3 → Fin 2) (Fin 2) ℂ := Matrix.of fun y b => if y 2 = b then eps (y 0) (y 1) else 0
/-- `ε ⊗ 1 : V^{⊗3} → V`. -/
def E1' : Matrix (Fin 2) (Fin 3 → Fin 2) ℂ := Matrix.of fun a x => if x 2 = a then eps (x 0) (x 1) else 0
/-- `1 ⊗ η : V → V^{⊗3}`. -/
def E2' : Matrix (Fin 3 → Fin 2) (Fin 2) ℂ := Matrix.of fun y b => if y 0 = b then eps (y 1) (y 2) else 0

/-- The first zigzag `(1 ⊗ ε) ∘ M ∘ (η ⊗ 1)`. -/
def zig (M : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ := E1 * M * E2
/-- The second zigzag `(ε ⊗ 1) ∘ M ∘ (1 ⊗ η)`. -/
def zag (M : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ := E1' * M * E2'

theorem zig_one : zig 1 = -1 := by
  ext a b
  simp only [zig, Matrix.mul_one, Matrix.mul_apply, E1, E2, Matrix.of_apply]
  rw [sum3]
  fin_cases a <;> fin_cases b <;> simp [eps, Fin.sum_univ_two]

theorem zag_one : zag 1 = -1 := by
  ext a b
  simp only [zag, Matrix.mul_one, Matrix.mul_apply, E1', E2', Matrix.of_apply]
  rw [sum3]
  fin_cases a <;> fin_cases b <;> simp [eps, Fin.sum_univ_two]

/-! ### Equivariance under `SL₂` -/

/-- `g^{⊗3}` on `V^{⊗3}`. -/
def G3 (g : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ i, g (x i) (y i)

/-- `g^{⊗3}` commutes with every permutation of the tensor legs. -/
theorem commute_permP_G3 (σ : Equiv.Perm (Fin 3)) (g : Matrix (Fin 2) (Fin 2) ℂ) :
    Commute (permP ℂ 2 σ) (G3 g) := by
  show permP ℂ 2 σ * G3 g = G3 g * permP ℂ 2 σ
  ext x y
  simp only [Matrix.mul_apply, permP, permMat, G3, Matrix.of_apply, ite_mul, one_mul, zero_mul,
    mul_ite, mul_one, mul_zero]
  have h1 : ∀ z : Fin 3 → Fin 2, (z ∘ σ = x ↔ z = x ∘ σ.symm) := fun z => by
    constructor
    · rintro rfl; funext i; simp
    · rintro rfl; funext i; simp
  simp only [h1, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [Finset.sum_ite_eq Finset.univ (y ∘ σ)]
  simp only [Finset.mem_univ, if_true]
  rw [← Equiv.prod_comp σ]
  simp

theorem E1_G3' (g : Matrix (Fin 2) (Fin 2) ℂ) :
    E1 * G3 g = (g 0 0 * g 1 1 - g 0 1 * g 1 0) • (g * E1) := by
  ext a y
  revert y
  refine forall3 fun i j k => ?_
  simp only [Matrix.mul_apply, Matrix.smul_apply, E1, G3, Matrix.of_apply, smul_eq_mul]
  rw [sum3]
  fin_cases a <;> fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [eps, Fin.sum_univ_two, Fin.prod_univ_three] <;> ring

theorem G3_E2' (g : Matrix (Fin 2) (Fin 2) ℂ) :
    G3 g * E2 = (g 0 0 * g 1 1 - g 0 1 * g 1 0) • (E2 * g) := by
  ext y b
  revert y
  refine forall3 fun i j k => ?_
  simp only [Matrix.mul_apply, Matrix.smul_apply, E2, G3, Matrix.of_apply, smul_eq_mul]
  rw [sum3]
  fin_cases b <;> fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [eps, Fin.sum_univ_two, Fin.prod_univ_three] <;> ring

/-- If `M` commutes with `g^{⊗3}` and `det g = 1`, then `zig M` commutes with `g`. -/
theorem zig_mul_comm (M : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ) (g : Matrix (Fin 2) (Fin 2) ℂ)
    (hg : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1) (hM : Commute (G3 g) M) :
    zig M * g = g * zig M := by
  have h1 := E1_G3' g
  have h2 := G3_E2' g
  rw [hg, one_smul] at h1 h2
  simp only [zig]
  calc E1 * M * E2 * g = E1 * (M * G3 g) * E2 := by
        rw [Matrix.mul_assoc, ← h2]; simp only [Matrix.mul_assoc]
    _ = E1 * G3 g * M * E2 := by rw [← hM.eq]; simp only [Matrix.mul_assoc]
    _ = g * (E1 * M * E2) := by rw [h1]; simp only [Matrix.mul_assoc]

/-- A `2 × 2` matrix commuting with both unipotent generators of `SL₂` is scalar. -/
theorem eq_smul_one_of_commute (Z : Matrix (Fin 2) (Fin 2) ℂ)
    (hu : Z * !![1, 1; 0, 1] = !![1, 1; 0, 1] * Z) (hl : Z * !![1, 0; 1, 1] = !![1, 0; 1, 1] * Z) :
    Z = Z 0 0 • 1 := by
  have u01 := congrFun (congrFun hu 0) 1
  have u11 := congrFun (congrFun hu 1) 1
  have l00 := congrFun (congrFun hl 0) 0
  have u00 := congrFun (congrFun hu 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at u01 u11 l00 u00
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply] <;>
    first | exact l00 | exact u00 | linear_combination (-1 : ℂ) * u01

section Conj

variable {c : ℂ}

/-- Conjugation by the flip `P₁₃` of the outer legs, as a `ℂ`-algebra map. -/
def conj13 : Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ →ₐ[ℂ]
    Matrix (Fin 3 → Fin 2) (Fin 3 → Fin 2) ℂ where
  toFun X := P 2 (0 : Fin 3) 2 * X * P 2 0 2
  map_one' := by rw [Matrix.mul_one, P_mul_self]
  map_mul' X Y := by
    rw [show P 2 (0 : Fin 3) 2 * (X * Y) * P 2 0 2 =
      P 2 0 2 * X * (P 2 0 2 * P 2 0 2) * Y * P 2 0 2 by rw [P_mul_self]; simp only [Matrix.mul_one,
        Matrix.mul_assoc]]
    simp only [Matrix.mul_assoc]
  map_zero' := by simp
  map_add' X Y := by simp [Matrix.mul_add, Matrix.add_mul]
  commutes' r := by
    simp only [Algebra.algebraMap_eq_smul_one, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
      P_mul_self]

theorem conj13_A : conj13 (c • P 2 (0 : Fin 3) 1) = c • P 2 1 2 := by
  show P 2 (0 : Fin 3) 2 * (c • P 2 0 1) * P 2 0 2 = c • P 2 1 2
  rw [Matrix.mul_smul, Matrix.smul_mul, P_mul_P, P, flipP, permP_mul]
  congr 2
  decide

theorem conj13_B : conj13 (c • P 2 (1 : Fin 3) 2) = c • P 2 0 1 := by
  show P 2 (0 : Fin 3) 2 * (c • P 2 1 2) * P 2 0 2 = c • P 2 0 1
  rw [Matrix.mul_smul, Matrix.smul_mul, P_mul_P, P, flipP, permP_mul]
  congr 2
  decide

theorem E1'_P : E1' * P 2 (0 : Fin 3) 2 = -E1 := by
  ext a x
  revert x
  refine forall3 fun i j k => ?_
  simp only [Matrix.mul_apply, Matrix.neg_apply, E1, E1', P, flipP, permP, permMat,
    Matrix.of_apply]
  rw [sum3]
  fin_cases a <;> fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [eps, Fin.sum_univ_two, Equiv.swap_apply_of_ne_of_ne, funext_iff, Fin.forall_fin_succ]

theorem P_E2' : P 2 (0 : Fin 3) 2 * E2' = -E2 := by
  ext y b
  revert y
  refine forall3 fun i j k => ?_
  simp only [Matrix.mul_apply, Matrix.neg_apply, E2, E2', P, flipP, permP, permMat,
    Matrix.of_apply]
  rw [sum3]
  fin_cases b <;> fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [eps, Fin.sum_univ_two, Equiv.swap_apply_of_ne_of_ne, funext_iff, Fin.forall_fin_succ]

end Conj

end QOU.KZ.ZigZag
