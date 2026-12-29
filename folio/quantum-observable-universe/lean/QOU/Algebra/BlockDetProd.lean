import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.Tactic.LinearCombination

/-!
# Block determinants on `M × M`, basis-free

For a free module `M` of finite rank over a commutative ring `R`, the endomorphisms of
`M × M` written as `2 × 2` blocks of endomorphisms of `M`. This file proves, with no
coordinates:

* a shear `(a, b) ↦ (a + T b, b)` has determinant `1` (`det_shear`);
* the swap `(a, b) ↦ (b, a)` has determinant `(-1) ^ rank M` (`det_swap`);
* `det [[A, B], [0, 1]] = det A` (`det_blk_upper`);
* `det [[0, 1], [C, D]] = (-1) ^ rank M · det C` (`det_blk_antidiag`).

The shear is handled by a commutator: on `M × M × M` the block shears `E₁₂(T)` and
`E₂₃(1)` have commutator `E₁₃(T)`, and a determinant is unchanged by a commutator because
its values commute. Moving `E₁₃(T)` to `M × M` uses only `det_prodMap` and `det_conj`.
-/

namespace QOU.Algebra.BlockDetProd

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

open LinearMap

/-- The block endomorphism `[[P, Q], [S, U]]` of `M × M`: `(a, b) ↦ (P a + Q b, S a + U b)`. -/
def blk (P Q S U : M →ₗ[R] M) : (M × M) →ₗ[R] (M × M) :=
  (P.coprod Q).prod (S.coprod U)

@[simp] theorem blk_apply (P Q S U : M →ₗ[R] M) (x : M × M) :
    blk P Q S U x = (P x.1 + Q x.2, S x.1 + U x.2) := rfl

/-- Upper shear `(a, b) ↦ (a + T b, b)`. -/
def shear (T : M →ₗ[R] M) : (M × M) →ₗ[R] (M × M) := blk 1 T 0 1

/-- Block shears on `M × M × M`. -/
def e12 (T : M →ₗ[R] M) : (M × M × M) →ₗ[R] (M × M × M) where
  toFun x := (x.1 + T x.2.1, x.2.1, x.2.2)
  map_add' x y := by ext <;> simp [add_add_add_comm]
  map_smul' c x := by ext <;> simp [smul_add]

def e23 (T : M →ₗ[R] M) : (M × M × M) →ₗ[R] (M × M × M) where
  toFun x := (x.1, x.2.1 + T x.2.2, x.2.2)
  map_add' x y := by ext <;> simp [add_add_add_comm]
  map_smul' c x := by ext <;> simp [smul_add]

def e13 (T : M →ₗ[R] M) : (M × M × M) →ₗ[R] (M × M × M) where
  toFun x := (x.1 + T x.2.2, x.2.1, x.2.2)
  map_add' x y := by ext <;> simp [add_add_add_comm]
  map_smul' c x := by ext <;> simp [smul_add]

theorem e12_comp_neg (T : M →ₗ[R] M) : e12 T ∘ₗ e12 (-T) = LinearMap.id := by
  ext x <;> simp [e12]

theorem e23_comp_neg (T : M →ₗ[R] M) : e23 T ∘ₗ e23 (-T) = LinearMap.id := by
  ext x <;> simp [e23]

/-- The commutator `E₁₂(T) E₂₃(1) E₁₂(−T) E₂₃(−1) = E₁₃(T)`. -/
theorem commutator (T : M →ₗ[R] M) :
    e12 T ∘ₗ e23 1 ∘ₗ e12 (-T) ∘ₗ e23 (-1) = e13 T := by
  ext x <;> simp [e12, e23, e13]

theorem det_pair {N : Type*} [AddCommGroup N] [Module R N] (f g : N →ₗ[R] N)
    (h : f ∘ₗ g = LinearMap.id) : LinearMap.det f * LinearMap.det g = 1 := by
  rw [← LinearMap.det_comp, h, LinearMap.det_id]

theorem det_e13 (T : M →ₗ[R] M) : LinearMap.det (e13 T) = 1 := by
  rw [← commutator, LinearMap.det_comp, LinearMap.det_comp, LinearMap.det_comp]
  have h1 := det_pair _ _ (e12_comp_neg T)
  have h2 := det_pair _ _ (e23_comp_neg (1 : M →ₗ[R] M))
  linear_combination (LinearMap.det (e23 (1 : M →ₗ[R] M))
    * LinearMap.det (e23 (-1 : M →ₗ[R] M))) * h1 + h2

/-- The reordering `M × M × M ≃ (M × M) × M`, `(a, b, c) ↦ ((a, c), b)`. -/
def reorder : (M × M × M) ≃ₗ[R] ((M × M) × M) where
  toFun x := ((x.1, x.2.2), x.2.1)
  invFun y := (y.1.1, y.2, y.1.2)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

variable [Module.Free R M] [Module.Finite R M]

/-- The swap `M × M ≃ M × M`. -/
def swapE : (M × M) ≃ₗ[R] (M × M) where
  toFun x := (x.2, x.1)
  invFun x := (x.2, x.1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

theorem det_shear (T : M →ₗ[R] M) : LinearMap.det (shear T) = 1 := by
  have hc : ((reorder (R := R) (M := M)) : (M × M × M) →ₗ[R] ((M × M) × M)) ∘ₗ e13 T
      ∘ₗ ((reorder (R := R) (M := M)).symm : ((M × M) × M) →ₗ[R] (M × M × M))
      = (shear T).prodMap LinearMap.id := by
    ext y <;> simp [reorder, e13, shear]
  have := LinearMap.det_conj (e13 T) (reorder (R := R) (M := M))
  rw [hc, LinearMap.det_prodMap, LinearMap.det_id, mul_one, det_e13] at this
  exact this

/-- Lower shear `(a, b) ↦ (a, b + S a)`, by conjugating the upper shear with the swap. -/
theorem det_lower (S : M →ₗ[R] M) : LinearMap.det (blk 1 0 S 1) = 1 := by
  have hc : ((swapE (R := R) (M := M)) : (M × M) →ₗ[R] (M × M)) ∘ₗ shear S
      ∘ₗ ((swapE (R := R) (M := M)).symm : (M × M) →ₗ[R] (M × M)) = blk 1 0 S 1 := by
    ext y <;> simp [swapE, shear, add_comm]
  rw [← hc, LinearMap.det_conj, det_shear]

/-- The quarter turn `(a, b) ↦ (b, −a)` is a product of three shears. -/
theorem det_quarter : LinearMap.det (blk 0 1 (-1) 0 : (M × M) →ₗ[R] (M × M)) = 1 := by
  have h : shear (1 : M →ₗ[R] M) ∘ₗ blk 1 0 (-1) 1 ∘ₗ shear 1 = blk 0 1 (-1) 0 := by
    ext y <;> simp [shear]
  rw [← h, LinearMap.det_comp, LinearMap.det_comp, det_shear, det_lower]; ring

/-- The swap `(a, b) ↦ (b, a)` has determinant `(-1) ^ rank M`. -/
theorem det_swap :
    LinearMap.det (blk 0 1 1 0 : (M × M) →ₗ[R] (M × M)) = (-1) ^ Module.finrank R M := by
  have h : blk 0 1 (-1) 0 ∘ₗ (((-1 : R) • LinearMap.id).prodMap LinearMap.id)
      = (blk 0 1 1 0 : (M × M) →ₗ[R] (M × M)) := by
    ext y <;> simp
  rw [← h, LinearMap.det_comp, det_quarter, LinearMap.det_prodMap, LinearMap.det_smul,
    LinearMap.det_id]; ring

/-- `det [[A, B], [0, 1]] = det A`. -/
theorem det_blk_upper (A B : M →ₗ[R] M) :
    LinearMap.det (blk A B 0 1) = LinearMap.det A := by
  have h : shear B ∘ₗ A.prodMap LinearMap.id = blk A B 0 1 := by
    ext y <;> simp [shear]
  rw [← h, LinearMap.det_comp, det_shear, LinearMap.det_prodMap, LinearMap.det_id]; ring

/-- `det [[0, 1], [C, D]] = (-1) ^ rank M · det C`. -/
theorem det_blk_antidiag (C D : M →ₗ[R] M) :
    LinearMap.det (blk 0 1 C D) = (-1) ^ Module.finrank R M * LinearMap.det C := by
  have h : blk 0 1 1 0 ∘ₗ shear D ∘ₗ C.prodMap LinearMap.id = blk 0 1 C D := by
    ext y <;> simp [shear]
  rw [← h, LinearMap.det_comp, LinearMap.det_comp, det_swap, det_shear,
    LinearMap.det_prodMap, LinearMap.det_id]; ring

end QOU.Algebra.BlockDetProd
