import MathlibExt.Electrical.RingKirchhoff
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-!
# Foster's theorem and affine solution sets over a commutative ring

* `lap_add`, `lap_sub`, `lap_zero`: the Laplacian is additive.
* `solutions_affine`: two solutions of `Δφ = J` differ by a harmonic function, and a solution plus a
  harmonic function is a solution.
* `foster_grounded`: **Foster's theorem from a grounded Green function.** If `G` is a Green function
  grounded at `r` (`Δ G(·, z) = 1_z` off `r` for `z ≠ r`, and `G(·, r) = 0`), then with
  `R(x, y) = G(x,x) + G(y,y) − G(x,y) − G(y,x)`,
  `∑_{x,y} c(x,y) R(x,y) = 2 (|V| − 1)`.
  No order, no `½` and no symmetry of `G` are needed; over an ordered field, with `G` the grounded
  inverse of the reduced Laplacian, `R` is the effective resistance and this is `Network.foster`.
* `lap_eq_lapOf`, `redLap`, `greenGround`, `greenGround_spec`, `foster_of_unit`: **"connected" replaced
  by "the reduced Laplacian is a unit".** If `det` of the Laplacian matrix with row and column `r`
  removed is a unit in `R`, its inverse, extended by `0`, is a grounded Green function, so Foster's
  theorem holds. (By the matrix-tree theorem this determinant is the spanning-tree polynomial:
  `RNetwork.det_redLap_eq_trees` in `MatrixTree.lean`.)
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {R : Type*} [CommRing R]

namespace RNetwork

variable (N : RNetwork V R)

theorem lap_add (φ ψ : V → R) : N.lap (φ + ψ) = N.lap φ + N.lap ψ := by
  funext x; simp only [lap, Pi.add_apply, ← sum_add_distrib]; congr 1; funext y; ring

theorem lap_sub (φ ψ : V → R) : N.lap (φ - ψ) = N.lap φ - N.lap ψ := by
  funext x; simp only [lap, Pi.sub_apply, ← sum_sub_distrib]; congr 1; funext y; ring

theorem lap_zero : N.lap 0 = 0 := by funext x; simp [lap]

/-- **The solutions of `Δφ = J` form an affine space over the harmonic functions.** -/
theorem solutions_affine {J : V → R} {φ : V → R} (hφ : N.lap φ = J) (ψ : V → R) :
    N.lap ψ = J ↔ N.lap (ψ - φ) = 0 := by
  rw [N.lap_sub, hφ, sub_eq_zero]

/-- **Foster's theorem from a grounded Green function.** -/
theorem foster_grounded (G : V → V → R) (r : V)
    (hG : ∀ x z, x ≠ r → z ≠ r → N.lap (fun y => G y z) x = if x = z then 1 else 0)
    (hr : ∀ y, G y r = 0) :
    ∑ x, ∑ y, N.c x y * (G x x + G y y - G x y - G y x) = 2 * ((Fintype.card V : R) - 1) := by
  have hsplit : ∀ x y, N.c x y * (G x x + G y y - G x y - G y x)
      = N.c x y * (G x x - G y x) + N.c y x * (G y y - G x y) := by
    intro x y; rw [N.symm y x]; ring
  simp_rw [hsplit, sum_add_distrib]
  rw [sum_comm (f := fun x y => N.c y x * (G y y - G x y))]
  have hdiag : ∑ x, ∑ y, N.c x y * (G x x - G y x) = (Fintype.card V : R) - 1 := by
    have : ∀ x, ∑ y, N.c x y * (G x x - G y x) = if x = r then 0 else 1 := by
      intro x
      by_cases hx : x = r
      · subst hx; simp [hr]
      · have := hG x x hx hx
        simp only [lap] at this
        simp [hx, this]
    simp_rw [this]
    have e : ∀ x : V, (if x = r then (0 : R) else 1) = 1 - if x = r then 1 else 0 := by
      intro x; split_ifs <;> ring
    simp_rw [e, sum_sub_distrib, sum_ite_eq']
    simp
  rw [hdiag, two_mul]

end RNetwork

end MathlibExt.Electrical

/-! ## Grounded Green function from a unit reduced Laplacian -/

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {R : Type*} [CommRing R]

namespace RNetwork

variable (N : RNetwork V R)

/-- The Laplacian as a matrix: `Δφ(x) = ∑_y L(x,y) φ(y)` with `L = lapOf c`. -/
theorem lap_eq_lapOf (φ : V → R) (x : V) : N.lap φ x = ∑ y, lapOf N.c x y * φ y := by
  have h1 : N.lap φ x = ∑ y ∈ univ.erase x, N.c x y * (φ x - φ y) := by
    rw [lap, ← add_sum_erase univ _ (mem_univ x)]; simp
  have h2 : ∑ y, lapOf N.c x y * φ y
      = degree N.c x * φ x + ∑ y ∈ univ.erase x, (- N.c x y) * φ y := by
    rw [← add_sum_erase univ _ (mem_univ x)]
    congr 1
    · simp [lapOf]
    · refine sum_congr rfl fun y hy => ?_
      rw [lapOf, if_neg (mem_erase.1 hy).1.symm]
  rw [h1, h2, degree]
  simp only [mul_sub, sum_sub_distrib, sum_mul, neg_mul, sum_neg_distrib]
  ring

/-- The reduced Laplacian: the Laplacian matrix with the row and column of `r` removed. -/
def redLap (r : V) : Matrix {x // x ≠ r} {x // x ≠ r} R := fun x y => lapOf N.c x y

/-- The grounded Green function, given that the reduced Laplacian is invertible. -/
noncomputable def greenGround (r : V) (y z : V) : R :=
  if h : y ≠ r ∧ z ≠ r then (N.redLap r)⁻¹ ⟨y, h.1⟩ ⟨z, h.2⟩ else 0

theorem greenGround_spec (r : V) (hu : IsUnit (N.redLap r).det) (x z : V) (hx : x ≠ r)
    (hz : z ≠ r) :
    N.lap (fun y => N.greenGround r y z) x = if x = z then 1 else 0 := by
  rw [lap_eq_lapOf]
  have hsplit : ∑ y, lapOf N.c x y * N.greenGround r y z
      = ∑ y : {y // y ≠ r}, lapOf N.c x y * N.greenGround r y z := by
    rw [← Fintype.sum_subtype_add_sum_subtype (fun y => y ≠ r)]
    have h0 : ∀ y : {y // ¬ y ≠ r}, lapOf N.c x y * N.greenGround r y z = 0 := fun y => by
      have hy : (y : V) = r := not_not.1 y.2
      simp [greenGround, hy]
    rw [sum_eq_zero fun y _ => h0 y, add_zero]
  rw [hsplit]
  have hmul := Matrix.mul_nonsing_inv (N.redLap r) hu
  have := congrFun (congrFun hmul ⟨x, hx⟩) ⟨z, hz⟩
  rw [Matrix.mul_apply] at this
  simp only [redLap] at this
  have e : ∀ y : {y // y ≠ r}, N.greenGround r y z = (N.redLap r)⁻¹ y ⟨z, hz⟩ := by
    intro y; simp [greenGround, y.2, hz]
  simp_rw [e]
  rw [this, Matrix.one_apply]
  simp [Subtype.ext_iff]

/-- **Foster's theorem whenever the reduced Laplacian is a unit.** -/
theorem foster_of_unit (r : V) (hu : IsUnit (N.redLap r).det) :
    ∑ x, ∑ y, N.c x y * (N.greenGround r x x + N.greenGround r y y - N.greenGround r x y
      - N.greenGround r y x) = 2 * ((Fintype.card V : R) - 1) :=
  N.foster_grounded _ r (fun x z hx hz => N.greenGround_spec r hu x z hx hz)
    (fun y => by simp [greenGround])

end RNetwork

end MathlibExt.Electrical
