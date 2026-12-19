import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.Ring.Basic

/-!
# Hecke crossings on `V^{⊗3}` as `Module.End`, and Specht vectors

First step of restating `BlockBraidCore` without `Matrix` (owner card 2026-12-19,
"Restate on End of the tensor"; bean `qou-ijqk`).

* `hecke x` is the Jimbo generator on `R^n ⊗ R^n` in the polynomial normalisation
  `Ť = x · Ř`: `e_i ⊗ e_i ↦ x² e_i ⊗ e_i`; for `i < j`, `e_i ⊗ e_j ↦ x e_j ⊗ e_i`; for `i > j`,
  `e_i ⊗ e_j ↦ x e_j ⊗ e_i + (x² - 1) e_i ⊗ e_j`. Its eigenvalues are `x²` and `-1`.
* `cross0`, `cross1` are the two crossings on `(R^n ⊗ R^n) ⊗ R^n`.
* `sV1, sV2` (in `V^{⊗3}`, `V = R^2`, weight `(2,1)`) and `sW1, sW2` (in `W^{⊗3}`, `W = R^3`,
  weight `(1,1,1)`) span a copy of the `(2,1)` Specht module: on `(s₁, s₂)` the crossings act by
  `T₀ = [[x², x], [0, -1]]` and `T₁ = [[-1, 0], [x, x²]]` (columns), which is `x` times the
  repository's `stdGen0`, `stdGen1`. These are the test vectors for the faithfulness step.

Everything is over a generic commutative ring; no `Matrix`, no field, no ordering.
-/

open TensorProduct

namespace QOU.StandardModel.RankTwoColourJunction.EndForm

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Basis vector `e_i` of `Fin n → R`. -/
abbrev e (R : Type*) [CommRing R] {n : ℕ} (i : Fin n) : Fin n → R := Pi.single i 1

/-- Image of `e_i ⊗ e_j` under `x · Ř` (Jimbo, polynomial normalisation). -/
noncomputable def heckeImg (x : R) (ij : Fin n × Fin n) : (Fin n → R) ⊗[R] (Fin n → R) :=
  if ij.1 = ij.2 then (x ^ 2) • (e R ij.1 ⊗ₜ e R ij.2)
  else if ij.1 < ij.2 then x • (e R ij.2 ⊗ₜ e R ij.1)
  else x • (e R ij.2 ⊗ₜ e R ij.1) + (x ^ 2 - 1) • (e R ij.1 ⊗ₜ e R ij.2)

noncomputable def hecke (x : R) : Module.End R ((Fin n → R) ⊗[R] (Fin n → R)) :=
  ((Pi.basisFun R (Fin n)).tensorProduct (Pi.basisFun R (Fin n))).constr R (heckeImg x)

@[simp] theorem hecke_tmul (x : R) (i j : Fin n) :
    hecke x (e R i ⊗ₜ e R j) = heckeImg x (i, j) := by
  have := ((Pi.basisFun R (Fin n)).tensorProduct (Pi.basisFun R (Fin n))).constr_basis R
    (heckeImg x) (i, j)
  simpa [hecke, Module.Basis.tensorProduct_apply] using this


/-- Three tensor factors, bracketed `(V ⊗ V) ⊗ V`. -/
abbrev T3 (R : Type*) [CommRing R] (n : ℕ) :=
  ((Fin n → R) ⊗[R] (Fin n → R)) ⊗[R] (Fin n → R)

/-- First crossing on `V^3`. -/
noncomputable def cross0 (x : R) : Module.End R (T3 R n) := (hecke x).rTensor _

/-- Second crossing on `V^3`, conjugated through the associator. -/
noncomputable def cross1 (x : R) : Module.End R (T3 R n) :=
  (TensorProduct.assoc R _ _ _).symm.toLinearMap ∘ₗ (hecke x).lTensor _ ∘ₗ
    (TensorProduct.assoc R _ _ _).toLinearMap

@[simp] theorem cross0_tmul (x : R) (a b c : Fin n) :
    cross0 x (e R a ⊗ₜ e R b ⊗ₜ e R c) = heckeImg x (a, b) ⊗ₜ e R c := by
  simp [cross0]

theorem cross1_tmul (x : R) (a b c : Fin n) :
    cross1 x (e R a ⊗ₜ e R b ⊗ₜ e R c) =
      (TensorProduct.assoc R _ _ _).symm (e R a ⊗ₜ heckeImg x (b, c)) := by
  simp [cross1]

/-- `w a b c = e_a ⊗ e_b ⊗ e_c`. -/
abbrev w (R : Type*) [CommRing R] {n : ℕ} (a b c : Fin n) : T3 R n := e R a ⊗ₜ e R b ⊗ₜ e R c

/-- Specht vectors in `V^3`, `V = R^2`, weight `(2,1)`. -/
noncomputable def sV1 (x : R) : T3 R 2 := (-(x * (x ^ 2 + 1))) • w R 0 0 1 + w R 0 1 0 + x • w R 1 0 0
noncomputable def sV2 (x : R) : T3 R 2 := (-(x ^ 2)) • w R 0 0 1 + (-(x ^ 3)) • w R 0 1 0 + (x ^ 2 + 1) • w R 1 0 0

theorem cross0_sV1 (x : R) : cross0 x (sV1 x) = x ^ 2 • sV1 x := by
  simp only [sV1, w, map_add, map_smul, map_neg, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sV1 (x : R) : cross1 x (sV1 x) = -sV1 x + x • sV2 x := by
  simp only [sV1, sV2, w, map_add, map_smul, map_neg, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module

theorem cross0_sV2 (x : R) : cross0 x (sV2 x) = x • sV1 x - sV2 x := by
  simp only [sV1, sV2, w, map_add, map_smul, map_neg, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sV2 (x : R) : cross1 x (sV2 x) = x ^ 2 • sV2 x := by
  simp only [sV2, w, map_add, map_smul, map_neg, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module


/-- Specht vectors in `W^3`, `W = R^3`, weight `(1,1,1)`, shape `(2,1)`. -/
noncomputable def sW1 (x : R) : T3 R 3 :=
  (-x) • w R 0 1 2 + (1 - x ^ 2) • w R 0 2 1 + (-(x ^ 2)) • w R 1 0 2 + x • w R 1 2 0 +
    (x * (1 - x ^ 2)) • w R 2 0 1 + x ^ 2 • w R 2 1 0
noncomputable def sW2 (x : R) : T3 R 3 :=
  (-(x ^ 2)) • w R 0 1 2 + (-(x ^ 3)) • w R 0 2 1 + w R 2 0 1 + x • w R 2 1 0

theorem cross0_sW1 (x : R) : cross0 x (sW1 x) = x ^ 2 • sW1 x := by
  simp only [sW1, w, map_add, map_smul, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sW1 (x : R) : cross1 x (sW1 x) = -sW1 x + x • sW2 x := by
  simp only [sW1, sW2, w, map_add, map_smul, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module

theorem cross0_sW2 (x : R) : cross0 x (sW2 x) = x • sW1 x - sW2 x := by
  simp only [sW1, sW2, w, map_add, map_smul, cross0_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    add_tmul, smul_add, smul_smul, smul_neg, ← smul_tmul', tmul_add]
  module

theorem cross1_sW2 (x : R) : cross1 x (sW2 x) = x ^ 2 • sW2 x := by
  simp only [sW2, w, map_add, map_smul, cross1_tmul, heckeImg]
  simp only [Fin.isValue, Fin.reduceEq, Fin.reduceLT, if_true, if_false, reduceIte,
    tmul_add, tmul_smul, map_add, map_smul, TensorProduct.assoc_symm_tmul, smul_add, smul_smul, smul_neg]
  module

/-! ### Coordinates on `V^{⊗3}` -/

/-- The tensor basis of `(R^n ⊗ R^n) ⊗ R^n`. -/
noncomputable abbrev basis3 (R : Type*) [CommRing R] (n : ℕ) :
    Module.Basis ((Fin n × Fin n) × Fin n) R (T3 R n) :=
  ((Pi.basisFun R (Fin n)).tensorProduct (Pi.basisFun R (Fin n))).tensorProduct
    (Pi.basisFun R (Fin n))

theorem basis3_apply (a b c : Fin n) : basis3 R n ((a, b), c) = w R a b c := by
  simp [basis3, Module.Basis.tensorProduct_apply]

/-- Coordinate of `e_a ⊗ e_b ⊗ e_c`. -/
noncomputable def coord (a b c : Fin n) : T3 R n →ₗ[R] R := (basis3 R n).coord ((a, b), c)

@[simp] theorem coord_w (a b c a' b' c' : Fin n) :
    coord a b c (w R a' b' c' : T3 R n) = if a' = a ∧ b' = b ∧ c' = c then 1 else 0 := by
  rw [← basis3_apply, coord, Module.Basis.coord_apply, Module.Basis.repr_self,
    Finsupp.single_apply]
  by_cases h : a' = a ∧ b' = b ∧ c' = c
  · obtain ⟨rfl, rfl, rfl⟩ := h; simp
  · rw [if_neg, if_neg h]; intro h'; simp only [Prod.mk.injEq] at h'; tauto

/-! ### Specht embeddings -/

/-- The `(2,1)` Specht action on `R^2`, columns `[[x², x], [0, -1]]`, `[[-1, 0], [x, x²]]`. -/
noncomputable def rho0 (x : R) : Module.End R (Fin 2 → R) :=
  (Pi.basisFun R (Fin 2)).constr R ![x ^ 2 • e R 0, x • e R 0 - e R 1]
noncomputable def rho1 (x : R) : Module.End R (Fin 2 → R) :=
  (Pi.basisFun R (Fin 2)).constr R ![-e R 0 + x • e R 1, x ^ 2 • e R 1]

/-- Specht embedding into `V^{⊗3}`. -/
noncomputable def iotaV (x : R) : (Fin 2 → R) →ₗ[R] T3 R 2 :=
  (Pi.basisFun R (Fin 2)).constr R ![sV1 x, sV2 x]
/-- Specht embedding into `W^{⊗3}`. -/
noncomputable def iotaW (x : R) : (Fin 2 → R) →ₗ[R] T3 R 3 :=
  (Pi.basisFun R (Fin 2)).constr R ![sW1 x, sW2 x]

@[simp] theorem iotaV_e (x : R) (i : Fin 2) : iotaV x (e R i) = ![sV1 x, sV2 x] i := by
  simpa [iotaV] using (Pi.basisFun R (Fin 2)).constr_basis R ![sV1 x, sV2 x] i
@[simp] theorem iotaW_e (x : R) (i : Fin 2) : iotaW x (e R i) = ![sW1 x, sW2 x] i := by
  simpa [iotaW] using (Pi.basisFun R (Fin 2)).constr_basis R ![sW1 x, sW2 x] i
@[simp] theorem rho0_e (x : R) (i : Fin 2) : rho0 x (e R i) = ![x ^ 2 • e R 0, x • e R 0 - e R 1] i := by
  simpa [rho0] using (Pi.basisFun R (Fin 2)).constr_basis R ![x ^ 2 • e R 0, x • e R 0 - e R 1] i
@[simp] theorem rho1_e (x : R) (i : Fin 2) : rho1 x (e R i) = ![-e R 0 + x • e R 1, x ^ 2 • e R 1] i := by
  simpa [rho1] using (Pi.basisFun R (Fin 2)).constr_basis R ![-e R 0 + x • e R 1, x ^ 2 • e R 1] i

theorem cross0_iotaV (x : R) : cross0 x ∘ₗ iotaV x = iotaV x ∘ₗ rho0 x := by
  refine (Pi.basisFun R (Fin 2)).ext fun i => ?_
  fin_cases i <;> simp [cross0_sV1, cross0_sV2, map_sub]
theorem cross1_iotaV (x : R) : cross1 x ∘ₗ iotaV x = iotaV x ∘ₗ rho1 x := by
  refine (Pi.basisFun R (Fin 2)).ext fun i => ?_
  fin_cases i <;> simp [cross1_sV1, cross1_sV2, map_sub]
theorem cross0_iotaW (x : R) : cross0 x ∘ₗ iotaW x = iotaW x ∘ₗ rho0 x := by
  refine (Pi.basisFun R (Fin 2)).ext fun i => ?_
  fin_cases i <;> simp [cross0_sW1, cross0_sW2, map_sub]
theorem cross1_iotaW (x : R) : cross1 x ∘ₗ iotaW x = iotaW x ∘ₗ rho1 x := by
  refine (Pi.basisFun R (Fin 2)).ext fun i => ?_
  fin_cases i <;> simp [cross1_sW1, cross1_sW2, map_sub]

/-- `iotaV` is injective over a domain when `x⁴ + x² + 1 ≠ 0`. -/
theorem iotaV_injective [IsDomain R] (x : R) (h3 : x ^ 4 + x ^ 2 + 1 ≠ 0) :
    Function.Injective (iotaV x) := by
  rw [injective_iff_map_eq_zero]
  intro v hv
  have hv' : iotaV x v = v 0 • sV1 x + v 1 • sV2 x := by
    conv_lhs => rw [show v = v 0 • e R 0 + v 1 • e R 1 by ext i; fin_cases i <;> simp]
    simp
  rw [hv'] at hv
  have c1 := congrArg (coord 0 1 0) hv
  have c2 := congrArg (coord 1 0 0) hv
  simp [sV1, sV2] at c1 c2
  have hb : v 1 = 0 := by
    have : v 1 * (x ^ 4 + x ^ 2 + 1) = 0 := by linear_combination c2 - x * c1
    exact (mul_eq_zero.mp this).resolve_right h3
  have ha : v 0 = 0 := by rw [hb] at c1; linear_combination c1
  ext i; fin_cases i <;> simp [ha, hb]

/-- `iotaW` is injective over a domain when `x ≠ 0`. -/
theorem iotaW_injective [IsDomain R] (x : R) (h0 : x ≠ 0) : Function.Injective (iotaW x) := by
  rw [injective_iff_map_eq_zero]
  intro v hv
  have hv' : iotaW x v = v 0 • sW1 x + v 1 • sW2 x := by
    conv_lhs => rw [show v = v 0 • e R 0 + v 1 • e R 1 by ext i; fin_cases i <;> simp]
    simp
  rw [hv'] at hv
  have c1 := congrArg (coord 1 0 2) hv
  have c2 := congrArg (coord 2 0 1) hv
  simp [sW1, sW2] at c1 c2
  have ha : v 0 = 0 := c1.resolve_right h0
  have hb : v 1 = 0 := by rw [ha] at c2; linear_combination c2
  ext i; fin_cases i <;> simp [ha, hb]

/-! ### Block crossings and transfer along the Specht embeddings -/

section Transfer

variable {M N M' N' : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N']

/-- The two rescaled Hecke idempotents of an endomorphism with eigenvalues `x²`, `-1`:
`E 0 = T + 1`, `E 1 = x² - T`. -/
def idem (x : R) (T : Module.End R M) : Fin 2 → Module.End R M :=
  ![T + 1, x ^ 2 • 1 - T]

theorem idem_comp {f : M →ₗ[R] M'} {T : Module.End R M} {T' : Module.End R M'} (x : R)
    (h : T' ∘ₗ f = f ∘ₗ T) (α : Fin 2) : idem x T' α ∘ₗ f = f ∘ₗ idem x T α := by
  ext v
  have hv := LinearMap.congr_fun h v
  simp only [LinearMap.comp_apply] at hv
  fin_cases α <;> simp [idem, hv, map_sub, map_smul]

/-- The block crossing `Σ t_{αβ} E_α(A) ⊗ E_β(B)` on `M ⊗ N`. -/
noncomputable def blockS (q p : R) (t : Fin 2 → Fin 2 → R) (A : Module.End R M)
    (B : Module.End R N) : Module.End R (M ⊗[R] N) :=
  ∑ α, ∑ β, t α β • TensorProduct.map (idem q A α) (idem p B β)

theorem blockS_comp {f : M →ₗ[R] M'} {g : N →ₗ[R] N'} {A : Module.End R M}
    {A' : Module.End R M'} {B : Module.End R N} {B' : Module.End R N'} (q p : R)
    (t : Fin 2 → Fin 2 → R) (hA : A' ∘ₗ f = f ∘ₗ A) (hB : B' ∘ₗ g = g ∘ₗ B) :
    blockS q p t A' B' ∘ₗ TensorProduct.map f g = TensorProduct.map f g ∘ₗ blockS q p t A B := by
  have hA' : ∀ α m, idem q A' α (f m) = f (idem q A α m) := fun α m => by
    simpa using LinearMap.congr_fun (idem_comp q hA α) m
  have hB' : ∀ β n, idem p B' β (g n) = g (idem p B β n) := fun β n => by
    simpa using LinearMap.congr_fun (idem_comp p hB β) n
  apply TensorProduct.ext'
  intro m n
  simp [blockS, LinearMap.sum_apply, hA', hB', map_sum, map_smul]

/-- The braid relation descends along an injective intertwiner. -/
theorem braid_descends {F : M →ₗ[R] M'} (hF : Function.Injective F)
    {S0 S1 : Module.End R M} {S0' S1' : Module.End R M'}
    (h0 : S0' ∘ₗ F = F ∘ₗ S0) (h1 : S1' ∘ₗ F = F ∘ₗ S1)
    (hb : S0' * S1' * S0' = S1' * S0' * S1') : S0 * S1 * S0 = S1 * S0 * S1 := by
  have key : F ∘ₗ (S0 * S1 * S0) = F ∘ₗ (S1 * S0 * S1) := by
    simp only [Module.End.mul_eq_comp]
    calc F ∘ₗ (S0 ∘ₗ S1) ∘ₗ S0 = ((S0' ∘ₗ S1') ∘ₗ S0') ∘ₗ F := by
            simp only [LinearMap.comp_assoc, h0, h1]; simp only [← LinearMap.comp_assoc, h0, h1]
      _ = ((S1' ∘ₗ S0') ∘ₗ S1') ∘ₗ F := by
            simpa only [Module.End.mul_eq_comp] using congrArg (· ∘ₗ F) hb
      _ = F ∘ₗ (S1 ∘ₗ S0) ∘ₗ S1 := by
            simp only [LinearMap.comp_assoc, h0, h1]; simp only [← LinearMap.comp_assoc, h0, h1]
  ext v
  exact hF (by simpa using LinearMap.congr_fun key v)

end Transfer

end QOU.StandardModel.RankTwoColourJunction.EndForm
