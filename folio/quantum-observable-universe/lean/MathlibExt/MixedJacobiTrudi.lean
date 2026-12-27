/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.MeridianDeterminant

set_option autoImplicit false

/-!
# Mixed Jacobi–Trudi determinants are eigenvectors

`h`, `hs` are two sequences in a commutative algebra `C`, indexed by the integers. Each row `i` of the
determinant `A_w` is a standard row `h_{w_i}, h_{w_i + 1}, …` or a starred row
`hs_{w_i}, hs_{w_i - 1}, …`. If `h` and `hs` satisfy the relations (6)–(9) of Hadji and Morton through
sequences `y`, `ys` in a second algebra, and the entries are eigenvectors of `cl ∘ r`, then `A_w` is an
eigenvector of `cl ∘ r` (`mixed_eigen`). This is Theorem 3.1 of Hadji–Morton with any set of starred
rows; the scalar is `value`.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace MathlibExt.MeridianDeterminant

open Finset

variable {R A C : Type*} [CommRing R] [CommRing C] [CommRing A] [Algebra R C] [Algebra R A] {N : ℕ}

/-- the entry in column `j` and row `i`; the rows with `star i` are starred -/
def entry (h hs : ℤ → C) (star : Fin N → Bool) (w : Fin N → ℤ) (j : ℕ) (i : Fin N) : C :=
  if star i then hs (w i - j) else h (w i + j)

/-- the weight of a row -/
def rowWeight (s v : Rˣ) (star : Fin N → Bool) (w : Fin N → ℤ) (i : Fin N) : R :=
  if star i then ((v⁻¹ * s ^ (2 * w i + 1) : Rˣ) : R) else ((v * s ^ (1 - 2 * w i) : Rˣ) : R)

/-- the eigenvalue of the determinant with index vector `w` -/
def value (s v : Rˣ) (δ : R) (star : Fin N → Bool) (w : Fin N → ℤ) : R :=
  ((s ^ (-2 * ((univ.filter fun i => star i).card : ℤ)) : Rˣ) : R) *
    (∑ i, rowWeight s v star w i - v * s * ∑ j ∈ range N, (s : R) ^ (2 * j) + δ)

theorem mixed_eigen {l r : C →ₐ[R] A} {cl : A →ₗ[R] C} (hcl : ∀ Y X, cl (Y * l X) = cl Y * X)
    {δ : R} (hc : cl 1 = algebraMap R C δ) {s v : Rˣ} {a : Aˣ} {h hs : ℤ → C} {y ys : ℤ → A}
    (r1 : ∀ n, y n = ((s⁻¹ : Rˣ) : R) • (a * y (n - 1)) + l (h n))
    (r2 : ∀ n, y n = (s : R) • (a * y (n - 1)) + r (h n))
    (r3 : ∀ n, ys n = (s : R) • (((a⁻¹ : Aˣ) : A) * ys (n - 1)) + l (hs n))
    (r4 : ∀ n, ys n = ((s⁻¹ : Rˣ) : R) • (((a⁻¹ : Aˣ) : A) * ys (n - 1)) + r (hs n))
    (e1 : ∀ n, cl (r (h n)) = ((v : R) * (((s ^ (1 - 2 * n) : Rˣ) : R) - s) + δ) • h n)
    (e2 : ∀ n, cl (r (hs n)) =
      (((v⁻¹ : Rˣ) : R) * (((s ^ (2 * n - 1) : Rˣ) : R) - ((s⁻¹ : Rˣ) : R)) + δ) • hs n)
    (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
    (star : Fin N → Bool) (w : Fin N → ℤ) :
    cl (r (D N (entry h hs star w))) = value s v δ star w • D N (entry h hs star w) := by
  have ss : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  have aa : (a : A) * ((a⁻¹ : Aˣ) : A) = 1 := a.mul_inv
  have SS : algebraMap R A s * algebraMap R A ((s⁻¹ : Rˣ) : R) = 1 := by rw [← map_mul, ss, map_one]
  let dS : Aˣ := -(Units.map (algebraMap R A).toMonoidHom s⁻¹ * a)
  have hdS : (dS : A) = -(algebraMap R A ((s⁻¹ : Rˣ) : R) * a) := by simp [dS]
  have key := eigen (n := N) (l := l) (r := r) (cl := cl) hcl hc (t := (s : R) ^ 2)
    (b := algebraMap R A ((s⁻¹ : Rˣ) : R) * a) (m := entry h hs star w)
    (Y := fun j i => if star i then ys (w i - j) else y (w i + j - 1))
    (d := fun i => if star i then dS else 1) (e := fun i => if star i then (s : R) ^ 2 else 1)
    (α := rowWeight s v star w) (β := fun j => (s : R) ^ (2 * j) * (δ - v * s)) ?_ ?_ ?_
  · have hp : ∏ i, (if star i then (s : R) ^ 2 else 1) =
        ((s ^ (2 * ((univ.filter fun i => star i).card : ℤ)) : Rˣ) : R) := by
      rw [prod_ite, prod_const, prod_const_one, mul_one, zpow_mul, zpow_natCast,
        Units.val_pow_eq_pow_val]
      norm_cast
    rw [hp] at key
    have := congrArg (((s ^ (-2 * ((univ.filter fun i => star i).card : ℤ)) : Rˣ) : R) • ·) key
    simp only [smul_smul] at this
    rw [← Units.val_mul, ← zpow_add, show -2 * ((univ.filter fun i => star i).card : ℤ) +
      2 * ((univ.filter fun i => star i).card : ℤ) = 0 by ring, zpow_zero, Units.val_one,
      one_smul] at this
    rw [this, value, ← sum_mul]
    congr 2
    have : ∑ j ∈ range N, ((s : R) ^ 2) ^ j = ∑ j ∈ range N, (s : R) ^ (2 * j) :=
      sum_congr rfl fun j _ => (pow_mul _ _ _).symm
    rw [this]; ring
  · intro j i
    by_cases hi : star i
    · simp only [entry, hi, if_true, hdS]
      have := r3 (w i - j)
      rw [show w i - ((j + 1 : ℕ) : ℤ) = w i - j - 1 by push_cast; ring]
      rw [Algebra.smul_def] at this
      linear_combination (-(algebraMap R A ((s⁻¹ : Rˣ) : R) * a)) * this -
        (a * ((a⁻¹ : Aˣ) : A) * ys (w i - j - 1)) * SS - ys (w i - j - 1) * aa
    · simp only [entry, hi]
      have := r1 (w i + j)
      rw [Algebra.smul_def] at this
      rw [show w i + ((j + 1 : ℕ) : ℤ) - 1 = w i + j by push_cast; ring]
      simp only [Bool.false_eq_true, if_false, Units.val_one]
      linear_combination this
  · intro j i
    by_cases hi : star i
    · simp only [entry, hi, if_true, hdS]
      have := r4 (w i - j)
      rw [show w i - ((j + 1 : ℕ) : ℤ) = w i - j - 1 by push_cast; ring]
      rw [Algebra.smul_def] at this
      simp only [Algebra.smul_def, map_pow]
      linear_combination (-(algebraMap R A s * a)) * this -
        (a * ((a⁻¹ : Aˣ) : A) * ys (w i - j - 1)) * SS - ys (w i - j - 1) * aa -
        algebraMap R A s * a * (ys (w i - j) - r (hs (w i - j))) * SS
    · simp only [entry, hi]
      have := r2 (w i + j)
      rw [Algebra.smul_def] at this
      rw [show w i + ((j + 1 : ℕ) : ℤ) - 1 = w i + j by push_cast; ring]
      simp only [Bool.false_eq_true, if_false, Units.val_one, Algebra.smul_def, map_pow, map_one]
      linear_combination this - algebraMap R A s * a * y (w i + j - 1) * SS
  · intro j i
    have zp : ∀ n : ℤ, ((s ^ (n + 2 * (j : ℤ)) : Rˣ) : R) = ((s ^ n : Rˣ) : R) * (s : R) ^ (2 * j) := by
      intro n
      rw [zpow_add, Units.val_mul, zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val, pow_mul]
      norm_cast
    by_cases hi : star i
    · simp only [entry, hi, if_true, rowWeight]
      rw [e2, smul_smul]
      congr 1
      have h1 := zp (2 * (w i - j) - 1)
      rw [show 2 * (w i - j) - 1 + 2 * (j : ℤ) = 2 * w i + 1 - 2 by ring, zpow_sub,
        Units.val_mul] at h1
      have h2 : ((s ^ (2 : ℤ))⁻¹ : Rˣ) = (s⁻¹) ^ 2 := by simp [zpow_ofNat]
      rw [h2, Units.val_pow_eq_pow_val] at h1
      rw [Units.val_mul, ← pow_mul]
      linear_combination (-(s : R) ^ 2 * ((v⁻¹ : Rˣ) : R)) * h1 +
        ((s ^ (2 * w i + 1) : Rˣ) : R) * ((v⁻¹ : Rˣ) : R) * (s * ((s⁻¹ : Rˣ) : R) + 1) * ss +
        (s : R) ^ (2 * j) * s * hδ - (s : R) ^ (2 * j) * (s * ((v⁻¹ : Rˣ) : R) - δ) * ss
    · simp only [entry, hi, rowWeight]
      simp only [Bool.false_eq_true, if_false, mul_one]
      rw [e1, smul_smul]
      congr 1
      have h1 := zp (1 - 2 * (w i + j))
      rw [show 1 - 2 * (w i + j) + 2 * (j : ℤ) = 1 - 2 * w i by ring] at h1
      rw [Units.val_mul, h1, ← pow_mul]; ring

end MathlibExt.MeridianDeterminant
