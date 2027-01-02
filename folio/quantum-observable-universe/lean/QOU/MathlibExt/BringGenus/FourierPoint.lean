import QOU.MathlibExt.BringGenus.LocalContact

/-! # Fourier coordinates of a point of Bring's curve

`bl s e` is the point with Fourier coordinates `e`, for a fifth root of unity `s`. `sum_cf` inverts
it, and `sum_sq_bl`, `sum_cube_bl` are the quadric and the cubic in these coordinates. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

/-- The point with the eigen-coordinates `e`, in the order `1, t, x t², x t³` of `eig`. -/
def bl {R : Type*} [CommRing R] (s : R) (e : Fin 4 → R) (i : Fin 5) : R :=
  s ^ (4 * (i : ℕ)) * e 3 + s ^ (3 * (i : ℕ)) * e 2 - s ^ (2 * (i : ℕ)) * e 1 + s ^ (i : ℕ) * e 0

theorem bringLin_eq {F : Type*} [CommRing F] (s x t : F) (i : Fin 5) :
    bringLin s x t i = bl s (eig x t) i := by
  simp only [bringLin, bl, eig, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

theorem bl_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (s : R) (e : Fin 4 → R)
    (i : Fin 5) : bl (φ s) (fun j => φ (e j)) i = φ (bl s e i) := by
  simp only [bl, map_add, map_sub, map_mul, map_pow]

section ring

variable {R : Type*} [CommRing R] {s : R} (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0)

/-- The coefficients of the eigen-coordinates as linear forms in the point, times 5. -/
def cf (s : R) (j : Fin 4) (i : Fin 5) : R :=
  ![s ^ (4 * (i : ℕ)), -s ^ (3 * (i : ℕ)), s ^ (2 * (i : ℕ)), s ^ (i : ℕ)] j

include hs in
theorem sum_cf (e : Fin 4 → R) (j : Fin 4) : ∑ i, cf s j i * bl s e i = 5 * e j := by
  have h5 : s ^ 5 = 1 := by linear_combination (s - 1) * hs
  fin_cases j <;> simp only [Fin.sum_univ_five, cf, bl, Fin.val_zero, Fin.val_one, Fin.val_two,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Fin.isValue, Fin.zero_eta,
    Fin.mk_one, Fin.reduceFinMk, show ((3 : Fin 5) : ℕ) = 3 from rfl,
    show ((4 : Fin 5) : ℕ) = 4 from rfl] <;> grind

theorem sum_bl (hs : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0) (l : Fin 5 → R) (e : Fin 4 → R) :
    ∑ i, l i * bl s e i = (∑ i, l i * s ^ (i : ℕ)) * e 0 + (-∑ i, l i * s ^ (2 * (i : ℕ))) * e 1 +
      (∑ i, l i * s ^ (3 * (i : ℕ))) * e 2 + (∑ i, l i * s ^ (4 * (i : ℕ))) * e 3 := by
  simp only [Fin.sum_univ_five, bl]
  ring

include hs in
theorem sum_bl_eq_zero (e : Fin 4 → R) : ∑ i, bl s e i = 0 := by
  have h5 : s ^ 5 = 1 := by linear_combination (s - 1) * hs
  simp only [Fin.sum_univ_five, bl, Fin.val_zero, Fin.val_one, Fin.val_two,
    show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl]
  grind

include hs in
theorem sum_sq_bl (e : Fin 4 → R) :
    ∑ i, bl s e i ^ 2 = 10 * (e 0 * e 3 - e 1 * e 2) := by
  have h5 : s ^ 5 = 1 := by linear_combination (s - 1) * hs
  simp only [Fin.sum_univ_five, bl, Fin.val_zero, Fin.val_one, Fin.val_two,
    show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl]
  grind

include hs in
theorem sum_cube_bl (e : Fin 4 → R) : ∑ i, bl s e i ^ 3 =
    15 * (e 0 ^ 2 * e 2 + e 0 * e 1 ^ 2 + e 2 ^ 2 * e 3 - e 1 * e 3 ^ 2) := by
  have h5 : s ^ 5 = 1 := by linear_combination (s - 1) * hs
  simp only [Fin.sum_univ_five, bl, Fin.val_zero, Fin.val_one, Fin.val_two,
    show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl]
  grind

end ring

end RiemannRoch
