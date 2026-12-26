import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

/-!
# The algebra of the inverse stereographic projection `R³ → S³`

Let `R` be a commutative ring, `x ∈ R³` and `h ∈ R` with `h (1 + x · x) = 1`. The point
`σ = (2h x, 1 - 2h)` of `R⁴` satisfies `σ · σ = 1` (`dot_sphR`). Write `D u = 2h u - 4h² (x · u) x` in
the first three coordinates and `4h² (x · u)` in the last one; this is the derivative of `σ`. Then

* `σ · D u = 0` (`dot_sphR_dsphR`);
* `D u · D v = 4h² (u · v)` (`dot_dsphR`): the chart is conformal;
* `det (σ, D u, D v, D w) = 8h³ u · (v × w)` (`alt4_sphR`): it keeps the orientation.

The determinant is the alternating form `alt4`, which is the determinant of a linear map on the images of
the standard basis (`det_eq_alt4`). A vector `d` with `x · d = 0` and `det (x, d, ·, ·) = 0`, where
`x · x = 1`, is zero (`eq_zero_of_alt4`). For a `2`-form `ω` the vector `*(x ∧ ω)` is orthogonal to `x`
(`dot_starR`) and represents `(x · x) ω` on the complement of `x` (`alt4_starR`).
-/

set_option autoImplicit false

namespace MathlibExt.Stereographic

variable {R : Type*} [CommRing R]

omit [CommRing R] in
private lemma upd [DecidableEq (Fin 4)] (m : Fin 4 → Fin 4 → R) (x : Fin 4 → R) :
    Function.update m 0 x 1 = m 1 ∧ Function.update m 0 x 2 = m 2 ∧
    Function.update m 0 x 3 = m 3 ∧ Function.update m 1 x 0 = m 0 ∧
    Function.update m 1 x 2 = m 2 ∧ Function.update m 1 x 3 = m 3 ∧
    Function.update m 2 x 0 = m 0 ∧ Function.update m 2 x 1 = m 1 ∧
    Function.update m 2 x 3 = m 3 ∧ Function.update m 3 x 0 = m 0 ∧
    Function.update m 3 x 1 = m 1 ∧ Function.update m 3 x 2 = m 2 := by
  have h : ∀ i j : Fin 4, (j : ℕ) ≠ i → Function.update m i x j = m j := fun i j hij =>
    Function.update_of_ne (fun e => hij (congrArg Fin.val e)) _ _
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> exact h _ _ (by simp)

/-- The determinant of four vectors of `R⁴`, as an alternating form. -/
def alt4 : (Fin 4 → R) [⋀^Fin 4]→ₗ[R] R where
  toFun v :=
    v 0 0 * (v 1 1 * (v 2 2 * v 3 3 - v 2 3 * v 3 2) - v 1 2 * (v 2 1 * v 3 3 - v 2 3 * v 3 1)
      + v 1 3 * (v 2 1 * v 3 2 - v 2 2 * v 3 1))
    - v 0 1 * (v 1 0 * (v 2 2 * v 3 3 - v 2 3 * v 3 2) - v 1 2 * (v 2 0 * v 3 3 - v 2 3 * v 3 0)
      + v 1 3 * (v 2 0 * v 3 2 - v 2 2 * v 3 0))
    + v 0 2 * (v 1 0 * (v 2 1 * v 3 3 - v 2 3 * v 3 1) - v 1 1 * (v 2 0 * v 3 3 - v 2 3 * v 3 0)
      + v 1 3 * (v 2 0 * v 3 1 - v 2 1 * v 3 0))
    - v 0 3 * (v 1 0 * (v 2 1 * v 3 2 - v 2 2 * v 3 1) - v 1 1 * (v 2 0 * v 3 2 - v 2 2 * v 3 0)
      + v 1 2 * (v 2 0 * v 3 1 - v 2 1 * v 3 0))
  map_update_add' m i x y := by
    obtain rfl | rfl | rfl | rfl : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    all_goals simp only [Function.update_self, upd, Pi.add_apply]; ring
  map_update_smul' m i c x := by
    obtain rfl | rfl | rfl | rfl : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    all_goals simp only [Function.update_self, upd, Pi.smul_apply, smul_eq_mul]; ring
  map_eq_zero_of_eq' v i j h hij := by
    have h' : ∀ k, v i k = v j k := fun k => congrFun h k
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | (simp at h'; simp only [h']; ring)

/-- `alt4` in coordinates. -/
theorem alt4_eq (a b c d : Fin 4 → R) : alt4 ![a, b, c, d] =
    a 0 * (b 1 * (c 2 * d 3 - c 3 * d 2) - b 2 * (c 1 * d 3 - c 3 * d 1)
      + b 3 * (c 1 * d 2 - c 2 * d 1))
    - a 1 * (b 0 * (c 2 * d 3 - c 3 * d 2) - b 2 * (c 0 * d 3 - c 3 * d 0)
      + b 3 * (c 0 * d 2 - c 2 * d 0))
    + a 2 * (b 0 * (c 1 * d 3 - c 3 * d 1) - b 1 * (c 0 * d 3 - c 3 * d 0)
      + b 3 * (c 0 * d 1 - c 1 * d 0))
    - a 3 * (b 0 * (c 1 * d 2 - c 2 * d 1) - b 1 * (c 0 * d 2 - c 2 * d 0)
      + b 2 * (c 0 * d 1 - c 1 * d 0)) := rfl

/-- An endomorphism of `R⁴` has the determinant of the images of the standard basis. -/
theorem det_eq_alt4 (L : (Fin 4 → R) →ₗ[R] Fin 4 → R) :
    LinearMap.det L = alt4 fun i => L (Pi.single i 1) := by
  have h1 : alt4 (Pi.basisFun R (Fin 4)) = 1 := by simp [alt4]
  have h2 := (Pi.basisFun R (Fin 4)).det_comp L (Pi.basisFun R (Fin 4))
  rw [Module.Basis.det_self, mul_one] at h2
  rw [← h2, alt4.eq_smul_basis_det (Pi.basisFun R (Fin 4)), h1, one_smul]
  congr 1
  ext i
  simp

/-- The point `(2h x, 1 - 2h)`. -/
def sphR (h : R) (x : Fin 3 → R) : Fin 4 → R :=
  ![2 * h * x 0, 2 * h * x 1, 2 * h * x 2, 1 - 2 * h]

/-- The derivative of the chart in the direction `u`. -/
def dsphR (h : R) (x u : Fin 3 → R) : Fin 4 → R :=
  ![2 * h * u 0 - 4 * h ^ 2 * (x ⬝ᵥ u) * x 0, 2 * h * u 1 - 4 * h ^ 2 * (x ⬝ᵥ u) * x 1,
    2 * h * u 2 - 4 * h ^ 2 * (x ⬝ᵥ u) * x 2, 4 * h ^ 2 * (x ⬝ᵥ u)]

section Chart

variable {h : R} {x : Fin 3 → R} (hx : h * (1 + x ⬝ᵥ x) = 1)
include hx

theorem dot_sphR : sphR h x ⬝ᵥ sphR h x = 1 := by
  simp only [sphR, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val] at *
  linear_combination (4 * h) * hx

theorem dot_sphR_dsphR (u : Fin 3 → R) : sphR h x ⬝ᵥ dsphR h x u = 0 := by
  simp only [sphR, dsphR, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val] at *
  linear_combination (-8 * h ^ 2 * (x 0 * u 0 + x 1 * u 1 + x 2 * u 2)) * hx

/-- The chart is conformal with factor `2h`. -/
theorem dot_dsphR (u v : Fin 3 → R) : dsphR h x u ⬝ᵥ dsphR h x v = 4 * h ^ 2 * (u ⬝ᵥ v) := by
  simp only [dsphR, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val] at *
  linear_combination (16 * h ^ 3 * (x 0 * u 0 + x 1 * u 1 + x 2 * u 2) *
    (x 0 * v 0 + x 1 * v 1 + x 2 * v 2)) * hx

/-- The volume form in the chart. -/
theorem alt4_sphR (u v w : Fin 3 → R) :
    alt4 ![sphR h x, dsphR h x u, dsphR h x v, dsphR h x w] = 8 * h ^ 3 * (u ⬝ᵥ crossProduct v w) := by
  rw [alt4_eq]
  simp only [sphR, dsphR, dotProduct, Fin.sum_univ_three, cross_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val] at *
  linear_combination (16 * h ^ 3 * (u 0 * v 1 * w 2 - u 0 * v 2 * w 1 - u 1 * v 0 * w 2
    + u 1 * v 2 * w 0 + u 2 * v 0 * w 1 - u 2 * v 1 * w 0)) * hx

end Chart

/-- The projection from the pole and its inverse: if `p · p = 1` and `c (1 - p₃) = 1`, then
`x = c (p₀, p₁, p₂)` has `h (1 + x · x) = 1` for every `h` with `2h = 1 - p₃`, and `σ = p`. -/
theorem sphR_proj {p : Fin 4 → R} {c h : R} (hp : p ⬝ᵥ p = 1) (hc : c * (1 - p 3) = 1)
    (hh : 2 * h = 1 - p 3) :
    h * (1 + (c • ![p 0, p 1, p 2]) ⬝ᵥ (c • ![p 0, p 1, p 2])) = 1 ∧ sphR h (c • ![p 0, p 1, p 2]) = p := by
  simp only [dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, Pi.smul_apply, smul_eq_mul,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at *
  constructor
  · have h2 : c * h * 2 = 1 := by linear_combination c * hh + hc
    linear_combination h * c ^ 2 * hp + (h * c * (1 + p 3) - h) * hc + h2
  · funext i
    fin_cases i <;> simp only [sphR, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    · linear_combination c * p 0 * hh + p 0 * hc
    · linear_combination c * p 1 * hh + p 1 * hc
    · linear_combination c * p 2 * hh + p 2 * hc
    · linear_combination -hh

/-- The derivative of the projection from the pole at `σ = sphR h x`, where `2h c = 1`. -/
def dsterR (c : R) (p d : Fin 4 → R) : Fin 3 → R := c • ![d 0, d 1, d 2] + (c ^ 2 * d 3) • ![p 0, p 1, p 2]

/-- On the tangent space of the sphere, `D` is the inverse of the derivative of the projection. -/
theorem dsphR_dsterR {h c : R} {x : Fin 3 → R} {d : Fin 4 → R} (hx : h * (1 + x ⬝ᵥ x) = 1)
    (hc : c * (2 * h) = 1) (hd : sphR h x ⬝ᵥ d = 0) : dsphR h x (dsterR c (sphR h x) d) = d := by
  have e : dsterR c (sphR h x) d = c • ![d 0 + d 3 * x 0, d 1 + d 3 * x 1, d 2 + d 3 * x 2] := by
    funext i
    fin_cases i <;> simp only [dsterR, sphR, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    · linear_combination (c * d 3 * x 0) * hc
    · linear_combination (c * d 3 * x 1) * hc
    · linear_combination (c * d 3 * x 2) * hc
  have cd : 4 * h ^ 2 * (x ⬝ᵥ (c • ![d 0 + d 3 * x 0, d 1 + d 3 * x 1, d 2 + d 3 * x 2])) = d 3 := by
    simp only [sphR, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at *
    linear_combination (2 * h * (x 0 * (d 0 + d 3 * x 0) + x 1 * (d 1 + d 3 * x 1) + x 2 * (d 2 + d 3 * x 2))) * hc
      + hd + (2 * d 3) * hx
  rw [e]
  funext i
  fin_cases i <;> simp only [dsphR, cd, Pi.smul_apply, smul_eq_mul, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  · linear_combination (d 0 + d 3 * x 0) * hc
  · linear_combination (d 1 + d 3 * x 1) * hc
  · linear_combination (d 2 + d 3 * x 2) * hc

theorem alt4_proj (x d u v : Fin 4 → R) (r s : R) :
    alt4 ![x, d, u - r • x, v - s • x] = alt4 ![x, d, u, v] := by
  rw [alt4_eq, alt4_eq]
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  ring

/-- A vector `d` orthogonal to `x`, where `x · x = 1`, is zero if `det (x, d, u, v) = 0` for all `u`, `v`
orthogonal to `x`. -/
theorem eq_zero_of_alt4 {x d : Fin 4 → R} (hx : x ⬝ᵥ x = 1) (hd : x ⬝ᵥ d = 0)
    (h : ∀ u v, x ⬝ᵥ u = 0 → x ⬝ᵥ v = 0 → alt4 ![x, d, u, v] = 0) : d = 0 := by
  have h' : ∀ u v, alt4 ![x, d, u, v] = 0 := fun u v => by
    rw [← alt4_proj x d u v (x ⬝ᵥ u) (x ⬝ᵥ v)]
    refine h _ _ ?_ ?_ <;> rw [dotProduct_sub, dotProduct_smul, hx, smul_eq_mul, mul_one, sub_self]
  have m01 := h' (Pi.single 2 1) (Pi.single 3 1)
  have m02 := h' (Pi.single 1 1) (Pi.single 3 1)
  have m03 := h' (Pi.single 1 1) (Pi.single 2 1)
  have m12 := h' (Pi.single 0 1) (Pi.single 3 1)
  have m13 := h' (Pi.single 0 1) (Pi.single 2 1)
  have m23 := h' (Pi.single 0 1) (Pi.single 1 1)
  rw [alt4_eq] at m01 m02 m03 m12 m13 m23
  simp at m01 m02 m03 m12 m13 m23
  simp only [dotProduct, Fin.sum_univ_four] at hx hd
  funext j
  fin_cases j
  · change d 0 = 0
    linear_combination (-(d 0)) * hx + x 0 * hd - x 1 * m01 + x 2 * m02 - x 3 * m03
  · change d 1 = 0
    linear_combination (-(d 1)) * hx + x 1 * hd + x 0 * m01 - x 2 * m12 + x 3 * m13
  · change d 2 = 0
    linear_combination (-(d 2)) * hx + x 2 * hd - x 0 * m02 + x 1 * m12 - x 3 * m23
  · change d 3 = 0
    linear_combination (-(d 3)) * hx + x 3 * hd + x 0 * m03 - x 1 * m13 + x 2 * m23

/-- The vector `*(x ∧ ω)` for a `2`-form with components `ω k l`. -/
def starR (x : Fin 4 → R) (ω : Fin 4 → Fin 4 → R) : Fin 4 → R :=
  ![-(x 1 * ω 2 3 - x 2 * ω 1 3 + x 3 * ω 1 2), x 0 * ω 2 3 - x 2 * ω 0 3 + x 3 * ω 0 2,
    -(x 0 * ω 1 3 - x 1 * ω 0 3 + x 3 * ω 0 1), x 0 * ω 1 2 - x 1 * ω 0 2 + x 2 * ω 0 1]

theorem dot_starR (x : Fin 4 → R) (ω : Fin 4 → Fin 4 → R) : x ⬝ᵥ starR x ω = 0 := by
  simp only [starR, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

/-- The `2`-form antisymmetrised from the matrix `m`, on `(u, v)`. -/
def formR (m : Fin 4 → Fin 4 → R) (u v : Fin 4 → R) : R := ∑ k, ∑ l, (m k l - m l k) * u k * v l

theorem alt4_starR (x u v : Fin 4 → R) (m : Fin 4 → Fin 4 → R) :
    alt4 ![x, starR x fun k l => m k l - m l k, u, v] =
      x ⬝ᵥ x * formR m u v - x ⬝ᵥ u * formR m x v - x ⬝ᵥ v * formR m u x := by
  rw [alt4_eq]
  simp only [starR, formR, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val]
  ring

end MathlibExt.Stereographic
