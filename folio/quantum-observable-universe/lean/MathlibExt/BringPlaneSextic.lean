import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The plane model of Bring's curve, and `A₅` as a group of collineations of it

Bring's curve is `Σ xₖ = Σ xₖ² = Σ xₖ³ = 0` in `ℙ⁴`. The Hulek–Craig model is the plane sextic
`F = X(Y⁵ + Z⁵) + (XYZ)² - X⁴YZ - 2(YZ)³`. This file proves that the two are birational, by an
explicit map with an explicit inverse, and that the `A₅` of even permutations of the `xₖ` acts on
the plane model by collineations. `K` is a commutative ring with a root `ζ` of
`z⁴ + z³ + z² + z + 1`, in which the few integers named in the statements are invertible, and an
integral domain where a statement needs it. `K = ℂ` is the classical case.

## The map

The sextic has six nodes, `[1:0:0]` and `[w:w²:1]` with `w⁵ = 1`. The cubics through them are
spanned by `L₀, …, L₃` (`cubics`), on which the collineation `S = diag(1, ζ⁻¹, ζ)` acts with four
different eigenvalues. So `S` permutes cyclically the five cubics
`xₖ = ζᵏ L₀ - ζ⁻ᵏ L₁ - ζ²ᵏ L₂ + ζ⁻²ᵏ L₃` (`toBring`), a finite Fourier transform. Then

* `sum_toBring`, `sum_cube_toBring`: `Σ xₖ = 0` and `Σ xₖ³ = 0` for every point of the plane;
* `sum_sq_toBring`: `Σ xₖ² = 10 F`. So the sextic is the preimage of Bring's curve;
* `toPlane_toBring`, `toBring_toPlane`: the inverse Fourier transform followed by
  `[l₁² - l₀l₂ : l₀l₃ : l₁l₃]` is the inverse map;
* `sextic_exceptional`, `bring_exceptional`: on each curve the scalar in these two identities
  vanishes only at finitely many points, which are listed;
* `plane_model`: the summary.

## The collineations

`S` and an involution `R` permute the five cubics by the 5-cycle `(0 1 2 3 4)` and by
`(1 2)(3 4)`, which generate `A₅` (`mem_of_rot_flip`). The five cubics do not see a cube root of
unity, so they determine the lift of a permutation to `GL₃` only up to that scalar. To get a
homomorphism we use ten linear forms `ell x y = -ell y x`, one for each pair of indices, which
`R` and `S` permute in the same way (`ell_rot`, `ell_flip`). They span the dual space, so a
permutation has only one lift (`Lifts.unique`), and lifts multiply. This is the 3-dimensional
representation of `A₅` inside the exterior square of its 4-dimensional one.

* `exists_collineations`: an injective homomorphism from `A₅` to `GL₃(K)`, injective also modulo
  scalars, that preserves `F` and induces the permutation action on Bring's curve.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §2.1, §2.3.
-- Ref: [dye-1995] Dye, A plane sextic curve of genus 4 with A₅ for collineation group.
-/

set_option autoImplicit false

namespace BringPlaneSextic

open Equiv Finset

section Ring

variable {K : Type*} [CommRing K]

/-- The plane sextic `X(Y⁵ + Z⁵) + (XYZ)² - X⁴YZ - 2(YZ)³` of Hulek and Craig. -/
def sextic (v : Fin 3 → K) : K :=
  v 0 * (v 1 ^ 5 + v 2 ^ 5) + (v 0 * v 1 * v 2) ^ 2 - v 0 ^ 4 * v 1 * v 2 - 2 * (v 1 * v 2) ^ 3

/-- The four cubics through the six nodes of the sextic. -/
def cubics (v : Fin 3 → K) : Fin 4 → K :=
  ![v 0 ^ 2 * v 1 - v 1 ^ 2 * v 2, v 0 ^ 2 * v 2 - v 1 * v 2 ^ 2,
    v 0 * v 1 ^ 2 - v 2 ^ 3, v 0 * v 2 ^ 2 - v 1 ^ 3]

/-- The coordinate `xₖ` of a point of `ℙ⁴` in terms of the four cubics. -/
def ofCubics (z : K) (l : Fin 4 → K) (k : Fin 5) : K :=
  z ^ (k : ℕ) * l 0 - z ^ (4 * (k : ℕ)) * l 1 - z ^ (2 * (k : ℕ)) * l 2 + z ^ (3 * (k : ℕ)) * l 3

/-- The map from the plane to `ℙ⁴`. -/
def toBring (z : K) (v : Fin 3 → K) (k : Fin 5) : K := ofCubics z (cubics v) k

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

theorem pow_five : z ^ 5 = 1 := by linear_combination (z - 1) * hz

theorem sum_toBring (v : Fin 3 → K) : ∑ k, toBring z v k = 0 := by
  have h5 := pow_five hz
  simp only [Fin.sum_univ_five, toBring, ofCubics]
  generalize cubics v = l
  simp
  grind

theorem sum_sq_ofCubics (l : Fin 4 → K) :
    ∑ k, ofCubics z l k ^ 2 = -10 * (l 0 * l 1 + l 2 * l 3) := by
  have h5 := pow_five hz
  simp only [Fin.sum_univ_five, ofCubics]
  simp
  grind

theorem sum_cube_ofCubics (l : Fin 4 → K) :
    ∑ k, ofCubics z l k ^ 3 =
      -15 * (l 1 * l 3 ^ 2 - l 0 ^ 2 * l 3 - l 0 * l 2 ^ 2 + l 1 ^ 2 * l 2) := by
  have h5 := pow_five hz
  simp only [Fin.sum_univ_five, ofCubics]
  simp
  grind

theorem sum_sq_toBring (v : Fin 3 → K) : ∑ k, toBring z v k ^ 2 = 10 * sextic v := by
  rw [show (∑ k, toBring z v k ^ 2) = ∑ k, ofCubics z (cubics v) k ^ 2 from rfl,
    sum_sq_ofCubics hz]
  simp only [cubics, sextic, Matrix.cons_val]
  ring

theorem sum_cube_toBring (v : Fin 3 → K) : ∑ k, toBring z v k ^ 3 = 0 := by
  rw [show (∑ k, toBring z v k ^ 3) = ∑ k, ofCubics z (cubics v) k ^ 3 from rfl,
    sum_cube_ofCubics hz]
  simp only [cubics, Matrix.cons_val]
  ring

end Ring

/-! ## The inverse map -/

section Inverse

variable {K : Type*} [CommRing K]

/-- Five times the four cubics, recovered from `x ∈ ℙ⁴` by the inverse Fourier transform. -/
def fourier (z : K) (x : Fin 5 → K) : Fin 4 → K :=
  ![∑ k : Fin 5, z ^ (4 * (k : ℕ)) * x k, -∑ k : Fin 5, z ^ (k : ℕ) * x k,
    -∑ k : Fin 5, z ^ (3 * (k : ℕ)) * x k, ∑ k : Fin 5, z ^ (2 * (k : ℕ)) * x k]

/-- The point of the plane with given values of the four cubics. -/
def ofValues (l : Fin 4 → K) : Fin 3 → K := ![l 1 ^ 2 - l 0 * l 2, l 0 * l 3, l 1 * l 3]

/-- The inverse map from `ℙ⁴` to the plane. -/
def toPlane (z : K) (x : Fin 5 → K) : Fin 3 → K := ofValues (fourier z x)

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

theorem fourier_ofCubics (l : Fin 4 → K) : fourier z (ofCubics z l) = fun i => 5 * l i := by
  have h5 := pow_five hz
  funext i
  fin_cases i <;> simp [fourier, ofCubics, Fin.sum_univ_five] <;> grind

theorem ofCubics_fourier {x : Fin 5 → K} (hx : ∑ k, x k = 0) :
    ofCubics z (fourier z x) = fun k => 5 * x k := by
  have h5 := pow_five hz
  rw [Fin.sum_univ_five] at hx
  funext k
  fin_cases k <;> simp [fourier, ofCubics, Fin.sum_univ_five] <;> grind

omit hz in
theorem ofValues_cubics (v : Fin 3 → K) :
    ofValues (cubics v) = fun i => (v 0 ^ 2 - v 1 * v 2) * (v 0 * v 2 ^ 2 - v 1 ^ 3) * v i := by
  funext i
  fin_cases i <;> simp [ofValues, cubics] <;> ring

/-- The scalar in `toBring (toPlane x) = c • x`, on the Clebsch cubic surface. -/
def surfaceFactor (l : Fin 4 → K) : K :=
  -(l 3 * (2 * l 0 ^ 3 * l 3 + l 0 ^ 2 * l 2 ^ 2 - l 0 * l 1 * l 3 ^ 2 - l 1 ^ 4))

omit hz in
theorem cubics_ofValues {l : Fin 4 → K}
    (hl : l 1 * l 3 ^ 2 - l 0 ^ 2 * l 3 - l 0 * l 2 ^ 2 + l 1 ^ 2 * l 2 = 0) :
    cubics (ofValues l) = fun i => surfaceFactor l * l i := by
  funext i
  fin_cases i <;> simp [ofValues, cubics, surfaceFactor] <;> grind

/-- **`toPlane` undoes `toBring`** up to a scalar. -/
theorem toPlane_toBring (v : Fin 3 → K) :
    toPlane z (toBring z v) =
      fun i => 25 * ((v 0 ^ 2 - v 1 * v 2) * (v 0 * v 2 ^ 2 - v 1 ^ 3)) * v i := by
  have h : toPlane z (toBring z v) = ofValues fun i => 5 * cubics v i :=
    congrArg ofValues (fourier_ofCubics hz (cubics v))
  rw [h]
  funext i
  have := congrFun (ofValues_cubics v) i
  fin_cases i <;> simp [ofValues] at this ⊢ <;> linear_combination 25 * this

/-- **`toBring` undoes `toPlane`** up to a scalar, on the Clebsch cubic surface. -/
theorem toBring_toPlane {x : Fin 5 → K} (h1 : ∑ k, x k = 0) (h3 : ∑ k, x k ^ 3 = 0)
    (h15 : IsUnit (15 : K)) :
    toBring z (toPlane z x) = fun k => 5 * surfaceFactor (fourier z x) * x k := by
  have hx := ofCubics_fourier hz h1
  have hs := sum_cube_ofCubics hz (fourier z x)
  rw [hx] at hs
  have hc : (15 : K) * (fourier z x 1 * fourier z x 3 ^ 2 - fourier z x 0 ^ 2 * fourier z x 3 -
      fourier z x 0 * fourier z x 2 ^ 2 + fourier z x 1 ^ 2 * fourier z x 2) = 0 := by
    have : ∑ k, (5 * x k) ^ 3 = 125 * ∑ k, x k ^ 3 := by
      rw [mul_sum]; exact sum_congr rfl fun k _ => by ring
    rw [this, h3] at hs
    linear_combination hs
  have hl := h15.mul_right_eq_zero.1 hc
  funext k
  have hk := congrFun hx k
  change ofCubics z (cubics (ofValues (fourier z x))) k = _
  rw [cubics_ofValues hl]
  simp only [ofCubics] at hk ⊢
  linear_combination surfaceFactor (fourier z x) * hk

end Inverse

/-! ## The collineations -/

section Collineations

variable {K : Type*} [CommRing K]

/-- `y z^m + y' z^(-m)`. -/
def twist (z : K) (m : Fin 5) (v : Fin 3 → K) : K :=
  z ^ (m : ℕ) * v 1 + z ^ (4 * (m : ℕ)) * v 2

/-- Ten linear forms, one for each ordered pair up to sign, that `A₅` permutes. -/
def ell (z : K) (x y : Fin 5) (v : Fin 3 → K) : K :=
  match y - x with
  | 0 => 0
  | 1 => v 0 - 2 * (2 + (z + z ^ 4)) * twist z (x + 3) v
  | 2 => (3 + 2 * (z + z ^ 4)) * v 0 - 2 * (1 + (z + z ^ 4)) * twist z (x + 1) v
  | 3 => -((3 + 2 * (z + z ^ 4)) * v 0 - 2 * (1 + (z + z ^ 4)) * twist z (y + 1) v)
  | 4 => -(v 0 - 2 * (2 + (z + z ^ 4)) * twist z (y + 3) v)

/-- The order-5 collineation `diag(1, ζ⁻¹, ζ)`. -/
def rotFun (z : K) (v : Fin 3 → K) : Fin 3 → K := ![v 0, z ^ 4 * v 1, z * v 2]

/-- `√5` times the order-2 collineation. -/
def flipFun (z : K) (v : Fin 3 → K) : Fin 3 → K :=
  ![v 0 + 2 * v 1 + 2 * v 2, v 0 + (z ^ 2 + z ^ 3) * v 1 + (z + z ^ 4) * v 2,
    v 0 + (z + z ^ 4) * v 1 + (z ^ 2 + z ^ 3) * v 2]

/-- The involution `(1 2)(3 4)`. -/
def flipPerm : Perm (Fin 5) := swap 1 2 * swap 3 4

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

theorem ell_rot (x y : Fin 5) (v : Fin 3 → K) :
    ell z (finRotate 5 x) (finRotate 5 y) (rotFun z v) = ell z x y v := by
  have h5 := pow_five hz
  fin_cases x <;> fin_cases y <;> simp [ell, twist, rotFun, finRotate_apply] <;> grind

theorem ell_flip (x y : Fin 5) (v : Fin 3 → K) :
    ell z (flipPerm x) (flipPerm y) (flipFun z v) = (1 + 2 * (z + z ^ 4)) * ell z x y v := by
  have h5 := pow_five hz
  have h : flipPerm 0 = 0 ∧ flipPerm 1 = 2 ∧ flipPerm 2 = 1 ∧ flipPerm 3 = 4 ∧ flipPerm 4 = 3 := by
    decide
  obtain ⟨p0, p1, p2, p3, p4⟩ := h
  fin_cases x <;> fin_cases y <;>
    simp [ell, twist, flipFun, p0, p1, p2, p3, p4, show (-1 : Fin 5) = 4 from rfl,
      show (-2 : Fin 5) = 3 from rfl, show (-3 : Fin 5) = 2 from rfl,
      show (-4 : Fin 5) = 1 from rfl] <;> grind

theorem toBring_rot (k : Fin 5) (v : Fin 3 → K) :
    toBring z (rotFun z v) (finRotate 5 k) = toBring z v k := by
  have h5 := pow_five hz
  fin_cases k <;> simp [toBring, ofCubics, cubics, rotFun, finRotate_apply] <;> grind

theorem toBring_flip (k : Fin 5) (v : Fin 3 → K) :
    toBring z (flipFun z v) (flipPerm k) = 5 * (1 + 2 * (z + z ^ 4)) * toBring z v k := by
  have h5 := pow_five hz
  have h : flipPerm 0 = 0 ∧ flipPerm 1 = 2 ∧ flipPerm 2 = 1 ∧ flipPerm 3 = 4 ∧ flipPerm 4 = 3 := by
    decide
  obtain ⟨p0, p1, p2, p3, p4⟩ := h
  fin_cases k <;> simp [toBring, ofCubics, cubics, flipFun, p0, p1, p2, p3, p4] <;> grind

theorem sqrtFive_sq : (1 + 2 * (z + z ^ 4)) ^ 2 = 5 := by
  have h5 := pow_five hz
  grind

/-- `rotFun` as a linear automorphism. -/
def rotEquiv : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K) where
  toFun := rotFun z
  invFun v := ![v 0, z * v 1, z ^ 4 * v 2]
  map_add' v w := by ext i; fin_cases i <;> simp [rotFun] <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp [rotFun] <;> ring
  left_inv v := by
    have h5 := pow_five hz
    ext i; fin_cases i <;> simp [rotFun] <;> grind
  right_inv v := by
    have h5 := pow_five hz
    ext i; fin_cases i <;> simp [rotFun] <;> grind

theorem flipFun_flipFun (v : Fin 3 → K) : flipFun z (flipFun z v) = fun i => 5 * v i := by
  have h5 := pow_five hz
  ext i; fin_cases i <;> simp [flipFun] <;> grind

/-- The order-2 collineation `(1/√5) flipFun`, with `√5 = 1 + 2(ζ + ζ⁻¹)`. For an inverse `u` of
`5` the scalar `1/√5` is `u √5`. -/
def flipEquiv {u : K} (hu : 5 * u = 1) : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K) :=
  have hinv : ∀ v : Fin 3 → K, (u * (1 + 2 * (z + z ^ 4))) • flipFun z
      ((u * (1 + 2 * (z + z ^ 4))) • flipFun z v) = v := fun v => by
    have hs := sqrtFive_sq hz
    have hlin : ∀ (c : K) (w : Fin 3 → K), flipFun z (c • w) = c • flipFun z w := fun c w => by
      ext i; fin_cases i <;> simp [flipFun] <;> ring
    rw [hlin, flipFun_flipFun hz, smul_smul]
    ext i
    simp only [Pi.smul_apply, smul_eq_mul]
    linear_combination 5 * u ^ 2 * v i * hs + (5 * u + 1) * v i * hu
  { toFun := fun v => (u * (1 + 2 * (z + z ^ 4))) • flipFun z v
    invFun := fun v => (u * (1 + 2 * (z + z ^ 4))) • flipFun z v
    map_add' := fun v w => by ext i; fin_cases i <;> simp [flipFun] <;> ring
    map_smul' := fun c v => by ext i; fin_cases i <;> simp [flipFun] <;> ring
    left_inv := hinv
    right_inv := hinv }

theorem flipEquiv_apply {u : K} (hu : 5 * u = 1) (v : Fin 3 → K) :
    flipEquiv hz hu v = (u * (1 + 2 * (z + z ^ 4))) • flipFun z v := rfl

omit hz in
theorem ell_smul (c : K) (x y : Fin 5) (v : Fin 3 → K) :
    ell z x y (c • v) = c * ell z x y v := by
  unfold ell twist
  split <;> simp <;> ring

omit hz in
theorem toBring_smul (c : K) (k : Fin 5) (v : Fin 3 → K) :
    toBring z (c • v) k = c ^ 3 * toBring z v k := by
  simp [toBring, ofCubics, cubics]; ring

/-- `T` acts on the ten linear forms and on the five cubic forms as the permutation `σ` of the
indices. -/
def Lifts (z : K) (σ : Perm (Fin 5)) (T : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K)) : Prop :=
  (∀ x y v, ell z (σ x) (σ y) (T v) = ell z x y v) ∧
    ∀ k v, toBring z (T v) (σ k) = toBring z v k

omit hz in
theorem Lifts.one : Lifts z 1 1 := ⟨fun _ _ _ => rfl, fun _ _ => rfl⟩

omit hz in
theorem Lifts.mul {σ σ' : Perm (Fin 5)} {T T' : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K)}
    (h : Lifts z σ T) (h' : Lifts z σ' T') : Lifts z (σ * σ') (T * T') :=
  ⟨fun x y v => (h.1 (σ' x) (σ' y) (T' v)).trans (h'.1 x y v),
    fun k v => (h.2 (σ' k) (T' v)).trans (h'.2 k v)⟩

omit hz in
theorem Lifts.inv {σ : Perm (Fin 5)} {T : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K)}
    (h : Lifts z σ T) : Lifts z σ⁻¹ T⁻¹ := by
  refine ⟨fun x y v => ?_, fun k v => ?_⟩
  · have := h.1 (σ⁻¹ x) (σ⁻¹ y) (T⁻¹ v)
    simp only [Perm.inv_def, Equiv.apply_symm_apply] at this
    exact this.symm.trans (congrArg _ (LinearEquiv.apply_symm_apply T v))
  · have := h.2 (σ⁻¹ k) (T⁻¹ v)
    rw [Perm.inv_def, Equiv.apply_symm_apply] at this
    exact this.symm.trans (congrArg (fun u => toBring z u k) (LinearEquiv.apply_symm_apply T v))

theorem lifts_rot : Lifts z (finRotate 5) (rotEquiv hz) := ⟨ell_rot hz, toBring_rot hz⟩

theorem lifts_flip {u : K} (hu : 5 * u = 1) : Lifts z flipPerm (flipEquiv hz hu) := by
  have hs := sqrtFive_sq hz
  refine ⟨fun x y v => ?_, fun k v => ?_⟩
  · rw [flipEquiv_apply, ell_smul, ell_flip hz]
    linear_combination u * ell z x y v * hs + ell z x y v * hu
  · rw [flipEquiv_apply, toBring_smul, toBring_flip hz]
    have h4 : (1 + 2 * (z + z ^ 4)) ^ 4 = 25 := by
      linear_combination ((1 + 2 * (z + z ^ 4)) ^ 2 + 5) * hs
    linear_combination 5 * u ^ 3 * toBring z v k * h4 +
      ((5 * u) ^ 2 + 5 * u + 1) * toBring z v k * hu

/-- The ten linear forms separate vectors, so a permutation has at most one lift. -/
theorem eq_of_ell_eq (h : IsUnit (10 : K)) {v w : Fin 3 → K}
    (hv : ∀ x y, ell z x y v = ell z x y w) : v = w := by
  have h5 := pow_five hz
  have e0 := hv 2 3
  have e1 := hv 3 4
  have e2 := hv 4 0
  have e3 := hv 0 1
  have e4 := hv 1 2
  simp [ell, twist, show (-1 : Fin 5) = 4 from rfl, show (-2 : Fin 5) = 3 from rfl,
    show (-3 : Fin 5) = 2 from rfl, show (-4 : Fin 5) = 1 from rfl] at e0 e1 e2 e3 e4
  have c0 : 10 * v 0 = 10 * w 0 := by
    linear_combination (2) * e0 + (2) * e1 + (2) * e2 + (2) * e3 + (2) * e4 + (8*(v 1 - w 1)
        + 4*(v 2 - w 2)*z^16 - 4*(v 2 - w 2)*z^15 + 4*(v 2 - w 2)*z^13 + 8*(v 2 - w 2)*z^12 -
        8*(v 2 - w 2)*z^11 - 4*(v 2 - w 2)*z^10 + 4*(v 2 - w 2)*z^9 + 12*(v 2 - w 2)*z^8 -
        4*(v 2 - w 2)*z^7 - 8*(v 2 - w 2)*z^6 - 4*(v 2 - w 2)*z^2 + 8*(v 2 - w 2) + z^4*(4*(v 1 -
        w 1) + 12*(v 2 - w 2)) + z*(4*(v 1 - w 1) - 4*(v 2 - w 2))) * hz
  have c1 : 10 * v 1 = 10 * w 1 := by
    linear_combination (-(1 - (z + z ^ 4)) * z ^ 0) * e0 + (-(1 - (z + z ^ 4)) * z ^ 4) * e1 +
        (-(1 - (z + z ^ 4)) * z ^ 8) * e2 + (-(1 - (z + z ^ 4)) * z ^ 12) * e3 + (-(1 - (z +
        z ^ 4)) * z ^ 16) * e4 + (-(v 0 - w 0)*z^11 + (v 0 - w 0)*z^7 + (v 0 - w 0)*z^2 + (v 0 -
        w 0) + 4*(v 1 - w 1)*z^21 - 2*(v 1 - w 1)*z^20 + 2*(v 1 - w 1)*z^19 + 6*(v 1 - w 1)
        + 2*(v 2 - w 2)*z^36 - 2*(v 2 - w 2)*z^35 + 4*(v 2 - w 2)*z^33 - 2*(v 2 - w 2)*z^32 +
        4*(v 2 - w 2)*z^25 + 2*(v 2 - w 2)*z^22 + 6*(v 2 - w 2)*z^17 - 4*(v 2 - w 2)
        + z^24*(2*(v 1 - w 1) - 2*(v 2 - w 2)) + z^23*(-2*(v 1 - w 1) - 2*(v 2 - w 2))
        + z^18*(-2*(v 1 - w 1) - 2*(v 2 - w 2)) + z^16*(-(v 0 - w 0) + 2*(v 1 - w 1) - 2*(v 2 -
        w 2)) + z^15*((v 0 - w 0) - 2*(v 2 - w 2)) + z^14*(2*(v 1 - w 1) + 2*(v 2 - w 2))
        + z^13*(-(v 0 - w 0) - 2*(v 1 - w 1) - 2*(v 2 - w 2)) + z^12*((v 0 - w 0) + 2*(v 2 -
        w 2)) + z^10*((v 0 - w 0) + 2*(v 1 - w 1) - 2*(v 2 - w 2)) + z^9*(-(v 0 - w 0) + 2*(v 1 -
        w 1) + 6*(v 2 - w 2)) + z^8*(-2*(v 1 - w 1) - 4*(v 2 - w 2)) + z^6*(-(v 0 - w 0)
        - 2*(v 1 - w 1) + 2*(v 2 - w 2)) + z^5*(4*(v 1 - w 1) - 2*(v 2 - w 2)) + z^4*(2*(v 1 -
        w 1) + 2*(v 2 - w 2)) + z^3*(-2*(v 1 - w 1) - 2*(v 2 - w 2)) + z*(-2*(v 0 - w 0)
        - 4*(v 1 - w 1) + 6*(v 2 - w 2))) * hz
  have c2 : 10 * v 2 = 10 * w 2 := by
    linear_combination (-(1 - (z + z ^ 4)) * z ^ 0) * e0 + (-(1 - (z + z ^ 4)) * z ^ 1) * e1 +
        (-(1 - (z + z ^ 4)) * z ^ 2) * e2 + (-(1 - (z + z ^ 4)) * z ^ 3) * e3 + (-(1 - (z +
        z ^ 4)) * z ^ 4) * e4 + ((v 0 - w 0) + 2*(v 1 - w 1)*z^12 - 2*(v 1 - w 1)*z^11 + 2*(v 1 -
        w 1)*z^7 - 4*(v 1 - w 1)*z^2 - 4*(v 1 - w 1) + 2*(v 2 - w 2)*z^24 - 2*(v 2 - w 2)*z^23 +
        4*(v 2 - w 2)*z^21 - 2*(v 2 - w 2)*z^20 + 2*(v 2 - w 2)*z^19 - 2*(v 2 - w 2)*z^18 +
        2*(v 2 - w 2)*z^16 + 2*(v 2 - w 2)*z^14 - 2*(v 2 - w 2)*z^13 - 2*(v 2 - w 2)*z^8 -
        2*(v 2 - w 2)*z^6 + 6*(v 2 - w 2) + z^10*(2*(v 1 - w 1) + 2*(v 2 - w 2)) + z^9*(2*(v 1 -
        w 1) + 2*(v 2 - w 2)) + z^5*(2*(v 1 - w 1) + 4*(v 2 - w 2)) + z^4*(-(v 0 - w 0)
        - 2*(v 1 - w 1) + 2*(v 2 - w 2)) + z^3*(4*(v 1 - w 1) - 2*(v 2 - w 2)) + z*(-(v 0 - w 0)
        + 6*(v 1 - w 1) - 4*(v 2 - w 2))) * hz
  funext i
  fin_cases i
  · exact h.mul_left_cancel c0
  · exact h.mul_left_cancel c1
  · exact h.mul_left_cancel c2

theorem Lifts.unique (h : IsUnit (10 : K)) {σ : Perm (Fin 5)}
    {T T' : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K)} (hT : Lifts z σ T) (hT' : Lifts z σ T') : T = T' := by
  ext1 v
  refine eq_of_ell_eq hz h fun x y => ?_
  have h1 := hT.1 (σ⁻¹ x) (σ⁻¹ y) v
  have h2 := hT'.1 (σ⁻¹ x) (σ⁻¹ y) v
  simp only [Perm.inv_def, Equiv.apply_symm_apply] at h1 h2
  rw [h1, h2]

omit hz in
/-- A permutation whose lift is a scalar is the identity: look at the points `[0:1:0]` and
`[0:0:1]`, whose images are `[ζ^(3k)]` and `[ζ^(2k)]`. -/
theorem Lifts.eq_one_of_scalar [IsDomain K] (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (h : (5 : K)
    ≠ 0)
    {σ : Perm (Fin 5)} {T : (Fin 3 → K) ≃ₗ[K] (Fin 3 → K)} (hT : Lifts z σ T) {c : K}
    (hc : ∀ v, T v = c • v) : σ = 1 := by
  have h5 := pow_five hz
  have hz0 : z ≠ 0 := by rintro rfl; simp at h5
  haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have hz1 : z ≠ 1 := by rintro rfl; exact h (by linear_combination hz)
  have hord : orderOf z = 5 := orderOf_eq_prime h5 hz1
  ext k
  have a := hT.2 k ![0, 1, 0]
  have b := hT.2 k ![0, 0, 1]
  rw [hc, toBring_smul] at a b
  simp [toBring, ofCubics, cubics] at a b
  have key : z ^ ((σ k : Fin 5) : ℕ) = z ^ (k : ℕ) := by
    have hc0 : c ^ 3 ≠ 0 := by
      intro h0; rw [h0, zero_mul] at a; exact pow_ne_zero _ hz0 a.symm
    have h2 : z ^ (2 * ((σ k : Fin 5) : ℕ)) ≠ 0 := pow_ne_zero _ hz0
    apply mul_left_cancel₀ (mul_ne_zero hc0 h2)
    have e1 : z ^ (3 * ((σ k : Fin 5) : ℕ)) =
        z ^ (2 * ((σ k : Fin 5) : ℕ)) * z ^ ((σ k : Fin 5) : ℕ) := by rw [← pow_add]; congr 1; ring
    have e2 : z ^ (3 * (k : ℕ)) = z ^ (2 * (k : ℕ)) * z ^ (k : ℕ) := by
      rw [← pow_add]; congr 1; ring
    rw [mul_assoc, ← e1, a, e2, ← b]
  have := pow_injOn_Iio_orderOf (x := z) (by simp [hord]) (by simp [hord]) key
  simpa using this

end Collineations

/-! ## The permutations `(0 1 2 3 4)` and `(1 2)(3 4)` generate `A₅` -/

/-- Representatives of the four double cosets of the 5-cycle in `A₅`. -/
def coset : Fin 4 → Perm (Fin 5) :=
  ![1, flipPerm, flipPerm * finRotate 5 ^ 2 * flipPerm,
    flipPerm * finRotate 5 ^ 2 * flipPerm * finRotate 5 ^ 3 * flipPerm]

set_option maxRecDepth 100000 in
theorem exists_word : ∀ σ : Perm (Fin 5), Perm.sign σ = 1 → ∃ (i : Fin 4) (a b : Fin 5),
    σ = finRotate 5 ^ (a : ℕ) * coset i * finRotate 5 ^ (b : ℕ) := by
  decide

theorem mem_of_rot_flip {H : Subgroup (Perm (Fin 5))} (hr : finRotate 5 ∈ H)
    (hf : flipPerm ∈ H) {σ : Perm (Fin 5)} (hσ : σ ∈ alternatingGroup (Fin 5)) : σ ∈ H := by
  obtain ⟨i, a, b, rfl⟩ := exists_word σ hσ
  refine H.mul_mem (H.mul_mem (H.pow_mem hr _) ?_) (H.pow_mem hr _)
  fin_cases i
  · exact H.one_mem
  · exact hf
  · exact H.mul_mem (H.mul_mem hf (H.pow_mem hr _)) hf
  · exact H.mul_mem (H.mul_mem (H.mul_mem (H.mul_mem hf (H.pow_mem hr _)) hf) (H.pow_mem hr _)) hf

section Main

variable {K : Type*} [CommRing K] {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

theorem exists_lift {u : K} (hu : 5 * u = 1)
    {σ : Perm (Fin 5)} (hσ : σ ∈ alternatingGroup (Fin 5)) :
    ∃ T, Lifts z σ T := by
  let H : Subgroup (Perm (Fin 5)) :=
    { carrier := {σ | ∃ T, Lifts z σ T}
      one_mem' := ⟨1, Lifts.one⟩
      mul_mem' := fun ⟨T, hT⟩ ⟨T', hT'⟩ => ⟨T * T', hT.mul hT'⟩
      inv_mem' := fun ⟨T, hT⟩ => ⟨T⁻¹, hT.inv⟩ }
  exact mem_of_rot_flip (H := H) ⟨_, lifts_rot hz⟩ ⟨_, lifts_flip hz hu⟩ hσ

/-- **`A₅` acts on the plane model of Bring's curve by collineations.** There is a homomorphism `ρ`
from `A₅` to `GL₃(K)` that preserves the sextic, induces the permutation of the coordinates of
Bring's curve, and stays injective in `PGL₃(K)`.

Cited result: s40879-023-00706-0#theorem:2.12 -/
theorem exists_collineations [IsDomain K] (h : IsUnit (10 : K)) :
    ∃ ρ : alternatingGroup (Fin 5) →* ((Fin 3 → K) ≃ₗ[K] (Fin 3 → K)),
      (∀ g v, sextic (ρ g v) = sextic v) ∧
      (∀ g v k, toBring z (ρ g v) (g.1 k) = toBring z v k) ∧
      ∀ g (c : K), (∀ v, ρ g v = c • v) → g = 1 := by
  have h5 : (5 : K) ≠ 0 := fun h0 => h.ne_zero (by linear_combination 2 * h0)
  obtain ⟨t, ht⟩ := isUnit_iff_exists_inv.1 h
  choose T hT using fun g : alternatingGroup (Fin 5) =>
    exists_lift hz (u := 2 * t) (by linear_combination ht) g.2
  refine ⟨⟨⟨T, (hT 1).unique hz h Lifts.one⟩,
    fun g g' => (hT (g * g')).unique hz h ((hT g).mul (hT g'))⟩, fun g v => ?_,
    fun g v k => (hT g).2 k v, fun g c hc => Subtype.ext ((hT g).eq_one_of_scalar hz h5 hc)⟩
  refine h.mul_left_cancel ?_
  change 10 * sextic (T g v) = _
  rw [← sum_sq_toBring hz, ← sum_sq_toBring hz, ← Equiv.sum_comp g.1]
  exact sum_congr rfl fun k _ => by rw [(hT g).2]

/-! ## The two curves are birational -/

omit hz in
/-- On the sextic, `toPlane ∘ toBring` is a non-zero multiple of the identity away from the six
nodes `[1:0:0]`, `[w:w²:1]` (`w⁵ = 1`) and the two points `[0:1:0]`, `[0:0:1]`. -/
theorem sextic_exceptional [IsDomain K] {v : Fin 3 → K} (hv : sextic v = 0)
    (h0 : (v 0 ^ 2 - v 1 * v 2) * (v 0 * v 2 ^ 2 - v 1 ^ 3) = 0) :
    (v 1 = 0 ∧ v 2 = 0) ∨ (v 0 = 0 ∧ v 2 = 0) ∨ (v 0 = 0 ∧ v 1 = 0) ∨
      (v 2 ≠ 0 ∧ v 0 ^ 5 = v 2 ^ 5 ∧ v 1 * v 2 = v 0 ^ 2) := by
  unfold sextic at hv
  rcases eq_or_ne (v 2) 0 with h2 | h2
  · rw [h2] at h0
    have : v 0 ^ 2 * v 1 ^ 3 = 0 := by linear_combination -h0
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inr (Or.inl ⟨pow_eq_zero_iff (by norm_num) |>.1 h, h2⟩)
    · exact Or.inl ⟨pow_eq_zero_iff (by norm_num) |>.1 h, h2⟩
  rcases mul_eq_zero.1 h0 with h | h
  · have key : v 0 * (v 0 ^ 5 - v 2 ^ 5) ^ 2 = 0 := by
      have e : v 0 ^ 2 = v 1 * v 2 := by linear_combination h
      grind
    rcases mul_eq_zero.1 key with h' | h'
    · refine Or.inr (Or.inr (Or.inl ⟨h', ?_⟩))
      rw [h'] at h
      exact (mul_eq_zero.1 (show v 1 * v 2 = 0 by linear_combination -h)).resolve_right h2
    · have e := pow_eq_zero_iff (by norm_num) |>.1 h'
      exact Or.inr (Or.inr (Or.inr ⟨h2, sub_eq_zero.1 e, by linear_combination -h⟩))
  · have key : v 1 ^ 3 * (v 1 ^ 5 - v 2 ^ 5) ^ 2 = 0 := by
      have e : v 0 * v 2 ^ 2 = v 1 ^ 3 := by linear_combination h
      grind
    rcases mul_eq_zero.1 key with h' | h'
    · have e := pow_eq_zero_iff (by norm_num) |>.1 h'
      refine Or.inr (Or.inr (Or.inl ⟨?_, e⟩))
      rw [e] at h
      exact (mul_eq_zero.1 (show v 0 * v 2 ^ 2 = 0 by linear_combination h)).resolve_right
        (pow_ne_zero _ h2)
    · have e := pow_eq_zero_iff (by norm_num) |>.1 h'
      have e1 : v 0 * v 2 ^ 2 = v 1 ^ 3 := by linear_combination h
      refine Or.inr (Or.inr (Or.inr ⟨h2, ?_, ?_⟩))
      · apply mul_left_cancel₀ (pow_ne_zero 10 h2)
        calc v 2 ^ 10 * v 0 ^ 5 = (v 0 * v 2 ^ 2) ^ 5 := by ring
          _ = (v 1 ^ 5) ^ 3 := by rw [e1]; ring
          _ = v 2 ^ 10 * v 2 ^ 5 := by rw [sub_eq_zero.1 e]; ring
      · apply mul_left_cancel₀ (pow_ne_zero 4 h2)
        calc v 2 ^ 4 * (v 1 * v 2) = v 1 * v 2 ^ 5 := by ring
          _ = (v 1 ^ 3) ^ 2 := by rw [← sub_eq_zero.1 e]; ring
          _ = v 2 ^ 4 * v 0 ^ 2 := by rw [← e1]; ring

omit hz in
/-- On Bring's curve, `toBring ∘ toPlane` is a non-zero multiple of the identity away from a
finite set. In the coordinates `l` (the four cubics) the set consists of three coordinate points
and of the points with `l₃ = 1`, `l₀(l₀¹⁰ + 11 l₀⁵ - 1) = 0`, `5 l₁ = 3 l₀¹² + 34 l₀⁷ + 5 l₀²`,
`l₂ = -l₀ l₁`; the statement is homogeneous. -/
theorem bring_exceptional [IsDomain K] {l : Fin 4 → K} (hq : l 0 * l 1 + l 2 * l 3 = 0)
    (hc : l 1 * l 3 ^ 2 - l 0 ^ 2 * l 3 - l 0 * l 2 ^ 2 + l 1 ^ 2 * l 2 = 0)
    (h0 : surfaceFactor l = 0) :
    (l 3 = 0 ∧ ((l 0 = 0 ∧ l 1 = 0) ∨ (l 0 = 0 ∧ l 2 = 0) ∨ (l 1 = 0 ∧ l 2 = 0))) ∨
      (l 3 ≠ 0 ∧ l 0 * (l 0 ^ 10 + 11 * l 0 ^ 5 * l 3 ^ 5 - l 3 ^ 10) = 0 ∧
        5 * l 1 * l 3 ^ 11 = 3 * l 0 ^ 12 + 34 * l 0 ^ 7 * l 3 ^ 5 + 5 * l 0 ^ 2 * l 3 ^ 10 ∧
        l 2 * l 3 = -(l 0 * l 1)) := by
  unfold surfaceFactor at h0
  rcases eq_or_ne (l 3) 0 with h3 | h3
  · refine Or.inl ⟨h3, ?_⟩
    rw [h3] at hq hc
    have e1 : l 0 * l 1 = 0 := by linear_combination hq
    rcases mul_eq_zero.1 e1 with h | h
    · rw [h] at hc
      have : l 1 ^ 2 * l 2 = 0 := by linear_combination hc
      rcases mul_eq_zero.1 this with h' | h'
      · exact Or.inl ⟨h, pow_eq_zero_iff (by norm_num) |>.1 h'⟩
      · exact Or.inr (Or.inl ⟨h, h'⟩)
    · rw [h] at hc
      have : l 0 * l 2 ^ 2 = 0 := by linear_combination -hc
      rcases mul_eq_zero.1 this with h' | h'
      · exact Or.inl ⟨h', h⟩
      · exact Or.inr (Or.inr ⟨h, pow_eq_zero_iff (by norm_num) |>.1 h'⟩)
  · have q2 : l 1 * l 3 ^ 4 - l 0 ^ 2 * l 3 ^ 3 - l 0 ^ 3 * l 1 ^ 2 - l 0 * l 1 ^ 3 * l 3 = 0 := by
      linear_combination l 3 ^ 2 * hc + (l 0 * (l 2 * l 3 - l 0 * l 1) - l 1 ^ 2 * l 3) * hq
    have q3 : 2 * l 0 ^ 3 * l 3 ^ 3 + l 0 ^ 4 * l 1 ^ 2 - l 0 * l 1 * l 3 ^ 4 -
        l 1 ^ 4 * l 3 ^ 2 = 0 := by
      linear_combination -l 3 * h0 - l 0 ^ 2 * (l 2 * l 3 - l 0 * l 1) * hq
    have q4 : l 0 ^ 2 * l 3 ^ 3 *
        (l 0 * (l 0 ^ 10 + 11 * l 0 ^ 5 * l 3 ^ 5 - l 3 ^ 10)) = 0 := by
      linear_combination (l 0 ^ 11 - 2 * l 0 ^ 9 * l 1 * l 3 - 2 * l 0 ^ 7 * l 1 ^ 2 * l 3 ^ 2 +
          l 0 ^ 6 * l 3 ^
          5 + 3 * l 0 ^ 5 * l 1 ^ 3 * l 3 ^ 3 - l 0 ^ 4 * l 1 * l 3 ^ 6 - l 0 ^ 2 * l 1
          ^ 2 * l 3 ^ 7 - l 0 * l 3 ^ 10 - l 1 ^ 3 * l 3 ^ 8) * q2 + (l 0 ^ 10 - l 0 ^ 8 * l 1 *
              l 3 - 3 * l 0 ^ 6 * l 1 ^ 2 * l 3 ^ 2 + 6 * l 0 ^ 5 * l 3 ^
          5 + 2 * l 0 ^ 3 * l 1 * l 3 ^ 6 + l 0 * l 1 ^ 2 * l 3 ^ 7 - l 3 ^ 10) * q3
    refine Or.inr ⟨h3, ?_, ?_, by linear_combination hq⟩
    · rcases mul_eq_zero.1 q4 with h | h
      · have : l 0 = 0 := pow_eq_zero_iff (by norm_num) |>.1
          ((mul_eq_zero.1 h).resolve_right (pow_ne_zero _ h3))
        rw [this, zero_mul]
      · exact h
    · apply mul_left_cancel₀ (pow_ne_zero 3 h3)
      linear_combination (-3 * l 0 ^ 10 + 6 * l 0 ^ 8 * l 1 * l 3 + 6 * l 0 ^ 6 * l 1 ^ 2 *
          l 3 ^ 2 - 4 * l 0 ^ 5
          * l 3 ^ 5 - 9 * l 0 ^ 4 * l 1 ^ 3 * l 3 ^ 3 + 5 * l 0 ^ 3 * l 1 * l 3 ^ 6 + 5
          * l 0 * l 1 ^ 2 * l 3 ^ 7 + 5 * l 3 ^ 10) * q2 + (-3 * l 0 ^ 9 + 3 * l 0 ^ 7 * l 1 *
              l 3 + 9 * l 0 ^ 5 * l 1 ^ 2 * l 3 ^ 2 - 19 * l 0 ^ 4
          * l 3 ^ 5 - 5 * l 0 ^ 2 * l 1 * l 3 ^ 6) * q3

/-- **The plane sextic is a model of Bring's curve.** `toBring` maps the plane to the surface
`Σ xₖ = Σ xₖ³ = 0`, and the sextic is the preimage of Bring's curve. `toPlane` maps Bring's curve
to the sextic. Both composites are the identity up to a scalar, which vanishes only at the finitely
many points of `sextic_exceptional` and `bring_exceptional`.

Cited result: s40879-023-00706-0#proposition:2.9 -/
theorem plane_model [IsDomain K] (h : IsUnit (30 : K)) :
    (∀ v : Fin 3 → K, sextic v = 0 ↔ ∑ k, toBring z v k = 0 ∧ ∑ k, toBring z v k ^ 2 = 0 ∧
      ∑ k, toBring z v k ^ 3 = 0) ∧
    (∀ v : Fin 3 → K, toPlane z (toBring z v) =
      (25 * ((v 0 ^ 2 - v 1 * v 2) * (v 0 * v 2 ^ 2 - v 1 ^ 3))) • v) ∧
    ∀ x : Fin 5 → K, ∑ k, x k = 0 → ∑ k, x k ^ 2 = 0 → ∑ k, x k ^ 3 = 0 →
      sextic (toPlane z x) = 0 ∧
        toBring z (toPlane z x) = (5 * surfaceFactor (fourier z x)) • x := by
  have h10 : (10 : K) ≠ 0 := fun h0 => h.ne_zero (by linear_combination 3 * h0)
  have h15 : IsUnit (15 : K) := isUnit_of_mul_isUnit_left (y := 2) (by
    rw [show (15 : K) * 2 = 30 by norm_num]; exact h)
  refine ⟨fun v => ?_, fun v => toPlane_toBring hz v, fun x h1 h2 h3 => ?_⟩
  · rw [sum_toBring hz, sum_cube_toBring hz, sum_sq_toBring hz]
    simp [h10]
  · have e := toBring_toPlane hz h1 h3 h15
    refine ⟨(mul_eq_zero.1 ?_).resolve_left h10, e⟩
    rw [← sum_sq_toBring hz, e]
    have : ∀ k, (5 * surfaceFactor (fourier z x) * x k) ^ 2 =
        (5 * surfaceFactor (fourier z x)) ^ 2 * x k ^ 2 := fun k => by ring
    simp only [this]
    rw [← mul_sum, h2, mul_zero]

end Main

end BringPlaneSextic
