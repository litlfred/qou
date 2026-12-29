import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic


/-!
# Bar self-duality of the Hoefsmit seminormal generators of `H₄(q)`

Ring-first (`[CommRing R]`, units `q, u2, u3 : Rˣ` with `u2 = q² + 1`, `u3 = q⁴ + q² + 1`).
For each of the three non-linear cells `(2,2)`, `(3,1)`, `(2,1,1)` of `H₄(q)`, the Hoefsmit
seminormal generators `S_i` (the matrices `S0_22R … S2_211R` of
`QOU.Nuclear.TypeBHiggsPoleSplit`, written here as their action on coordinate vectors
`Fin n → R`) satisfy, for every ring endomorphism `σ` with `σ q = q⁻¹`:

* `σ (S_i x) = (S_i - h) (σ x)` with `h = q - q⁻¹` (`bar_gen…`), and
* `(S_i - h) ∘ S_i = id = S_i ∘ (S_i - h)` (`shift_gen…`, `gen…_shift`),

so `σ` carries each generator to its inverse. Only `σ q = q⁻¹` is assumed:
`σ(u2⁻¹) = q² u2⁻¹` and `σ(u3⁻¹) = q⁴ u3⁻¹` are derived.

Consequence (`bar_equivariant`, specialised in `figure_8_bar_equivariant` and its `(3,1)`,
`(2,1,1)` analogues): for the action `ρ` of words in `σ₁, σ₂, σ₃` and the braid bar
`σᵢ ↦ σᵢ⁻¹` on words, `σ (ρ(w) x) = ρ(bar w) (σ x)` for every word `w` and vector `x`.
For the figure-eight cell `(2,2)` this is the joint action of the coefficient bar and the
braid group on the cell. The three generators satisfy the relations of `H₄(q)` on each cell: the two
braid relations, the commutation of the first and the third, and the quadratic relation
(`rho22_hecke`, `rho31_hecke`, `rho211_hecke`), so each `ρ` is a representation of `H₄(q)`.
-/

namespace QOU.BringsSurface.HoefsmitBarSelfDual

variable {R : Type*} [CommRing R]

/-- The Hecke parameter `h = q - q⁻¹`. -/
def h (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

theorem sigma_qinv (σ : R →+* R) (q : Rˣ) (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) :
    σ ((q⁻¹ : Rˣ) : R) = (q : R) := by
  have e : σ ((q : R) * ((q⁻¹ : Rˣ) : R)) = 1 := by rw [q.mul_inv, map_one]
  rw [map_mul, hσ] at e
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination (q : R) * e - σ ((q⁻¹ : Rˣ) : R) * h1

theorem inv_mul_u2 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) :
    ((u2⁻¹ : Rˣ) : R) * ((q : R) ^ 2 + 1) = 1 := by
  rw [← hu2]; exact u2.inv_mul

theorem inv_mul_u3 (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    ((u3⁻¹ : Rˣ) : R) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) = 1 := by
  rw [← hu3]; exact u3.inv_mul

theorem sigma_u2inv (σ : R →+* R) (q u2 : Rˣ) (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R))
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) :
    σ ((u2⁻¹ : Rˣ) : R) = (q : R) ^ 2 * ((u2⁻¹ : Rˣ) : R) := by
  have e : σ (((u2⁻¹ : Rˣ) : R) * ((q : R) ^ 2 + 1)) = 1 := by
    rw [inv_mul_u2 q u2 hu2, map_one]
  rw [map_mul, map_add, map_pow, map_one, hσ] at e
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  linear_combination (-(σ ((u2⁻¹ : Rˣ) : R)) * ((u2⁻¹ : Rˣ) : R) *
      ((q : R) * ((q⁻¹ : Rˣ) : R) + 1)) * h1 - σ ((u2⁻¹ : Rˣ) : R) * hc +
    (q : R) ^ 2 * ((u2⁻¹ : Rˣ) : R) * e

theorem sigma_u3inv (σ : R →+* R) (q u3 : Rˣ) (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R))
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    σ ((u3⁻¹ : Rˣ) : R) = (q : R) ^ 4 * ((u3⁻¹ : Rˣ) : R) := by
  have e : σ (((u3⁻¹ : Rˣ) : R) * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) = 1 := by
    rw [inv_mul_u3 q u3 hu3, map_one]
  rw [map_mul, map_add, map_add, map_pow, map_pow, map_one, hσ] at e
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  linear_combination (-(σ ((u3⁻¹ : Rˣ) : R)) * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1) *
      (((u3⁻¹ : Rˣ) : R) * ((q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 + 1) +
        (q : R) ^ 2 * ((u3⁻¹ : Rˣ) : R))) * h1 - σ ((u3⁻¹ : Rˣ) : R) * hd +
    (q : R) ^ 4 * ((u3⁻¹ : Rˣ) : R) * e

/-- `f - h`, pointwise: the inverse of a Hecke generator `f` in the normalisation
`(T - q)(T + q⁻¹) = 0`. -/
def shift {n : ℕ} (q : Rˣ) (f : (Fin n → R) → Fin n → R) (x : Fin n → R) : Fin n → R :=
  fun k => f x k - h q * x k

/-! ## Words and the braid bar -/

/-- The braid part of the bar involution on words: `σᵢ ↦ σᵢ⁻¹`. -/
def braidBar {ι : Type*} : FreeGroup ι →* FreeGroup ι :=
  FreeGroup.lift fun i => (FreeGroup.of i)⁻¹

/-- **Generator test for bar-equivariance.** If `β` carries each generator `ρ(sᵢ)` to its
inverse, `β ∘ ρ(sᵢ) = ρ(sᵢ)⁻¹ ∘ β`, then `β ∘ ρ(w) = ρ(bar w) ∘ β` for every word `w`. -/
theorem bar_equivariant {ι X : Type*} (β : X → X) (ρ : FreeGroup ι →* Equiv.Perm X)
    (hgen : ∀ i x, β (ρ (FreeGroup.of i) x) = (ρ (FreeGroup.of i))⁻¹ (β x))
    (w : FreeGroup ι) (x : X) : β (ρ w x) = ρ (braidBar w) (β x) := by
  induction w using FreeGroup.induction_on generalizing x with
  | one => simp
  | of i => simpa [braidBar] using hgen i x
  | inv_of i =>
      have e := hgen i ((ρ (FreeGroup.of i))⁻¹ x)
      simp only [Equiv.Perm.coe_inv, Equiv.apply_symm_apply] at e
      simp only [map_inv, braidBar, FreeGroup.lift_apply_of, inv_inv]
      rw [e, Equiv.Perm.coe_inv, Equiv.apply_symm_apply]
  | mul a b iha ihb =>
      simp only [map_mul, Equiv.Perm.mul_apply, iha, ihb]

/-- The Hoefsmit generator `S0_22R` of the `(2,2)` cell acting on coordinate vectors
(`x ↦ S0_22R *ᵥ x`, written out entry by entry). -/
def gen22_0 (q : Rˣ) (x : Fin 2 → R) : Fin 2 → R :=
  ![((q : R)) * x 0,
    (-((q⁻¹ : Rˣ) : R)) * x 1]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen22_0`: `σ ∘ (gen22_0 x) = (gen22_0 - h) (σ ∘ x)`. -/
theorem bar_gen22_0 (σ : R →+* R) (q : Rˣ)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 2 → R) :
    (fun k => σ (gen22_0 q x k)) = shift q (gen22_0 q) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen22_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination
  · simp [gen22_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination

set_option linter.unusedSimpArgs false in
/-- `gen22_0 - h` is a left inverse of `gen22_0` (the Hecke quadratic relation). -/
theorem shift_gen22_0 (q : Rˣ) (x : Fin 2 → R) :
    shift q (gen22_0 q) (gen22_0 q x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen22_0, shift, h]
    linear_combination (x 0) * h1
  · simp [gen22_0, shift, h]
    linear_combination (x 1) * h1

set_option linter.unusedSimpArgs false in
/-- `gen22_0 - h` is a right inverse of `gen22_0`. -/
theorem gen22_0_shift (q : Rˣ) (x : Fin 2 → R) :
    gen22_0 q (shift q (gen22_0 q) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen22_0, shift, h]
    linear_combination (x 0) * h1
  · simp [gen22_0, shift, h]
    linear_combination (x 1) * h1

/-- `gen22_0` as a permutation of `Fin 2 → R`. -/
def perm22_0 (q : Rˣ) : Equiv.Perm (Fin 2 → R) where
  toFun := gen22_0 q
  invFun := shift q (gen22_0 q)
  left_inv := shift_gen22_0 q
  right_inv := gen22_0_shift q

/-- The Hoefsmit generator `S1_22R` of the `(2,2)` cell acting on coordinate vectors
(`x ↦ S1_22R *ᵥ x`, written out entry by entry). -/
def gen22_1 (q u2 : Rˣ) (x : Fin 2 → R) : Fin 2 → R :=
  ![(-((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)) * x 0 + (1) * x 1,
    (((u2⁻¹ : Rˣ) : R)^2*((q : R)^4 + (q : R)^2 + 1)) * x 0 + ((q : R)^3*((u2⁻¹ : Rˣ) : R)) * x 1]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen22_1`: `σ ∘ (gen22_1 x) = (gen22_1 - h) (σ ∘ x)`. -/
theorem bar_gen22_1 (σ : R →+* R) (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 2 → R) :
    (fun k => σ (gen22_1 q u2 x k)) = shift q (gen22_1 q u2) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen22_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination (-σ (x 0)*(q : R)*((u2⁻¹ : Rˣ) : R)) * h1 +
        (-σ (x 0)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hc
  · simp [gen22_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination (((u2⁻¹ : Rˣ) : R)*(σ (x 0)*(q : R)^3*((q⁻¹ : Rˣ) : R)^3*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^2*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^2*((u2⁻¹ : Rˣ) : R) + σ (x 0)*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*((u2⁻¹ : Rˣ) : R) + σ (x 1)*(q : R)*((q⁻¹ : Rˣ) : R)^2 - σ (x 1)*(q : R) +
        σ (x 1)*((q⁻¹ : Rˣ) : R))) * h1 +
        (-σ (x 1)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hc

set_option linter.unusedSimpArgs false in
/-- `gen22_1 - h` is a left inverse of `gen22_1` (the Hecke quadratic relation). -/
theorem shift_gen22_1 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (x : Fin 2 → R) :
    shift q (gen22_1 q u2) (gen22_1 q u2 x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen22_1, shift, h]
    linear_combination (-((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        x 0*((u2⁻¹ : Rˣ) : R) - x 0 - x 1*(q : R))) * h1 +
        (x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) + x 0*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) + x 0 +
            x 1*(q : R) - x 1*((q⁻¹ : Rˣ) : R)) * hc
  · simp [gen22_1, shift, h]
    linear_combination (-(q : R)*((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R)^2 -
        x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) - x 0*((u2⁻¹ : Rˣ) : R) - x 1*(q : R))) * h1 +
        (x 0*(q : R)^5*((u2⁻¹ : Rˣ) : R)^2 - x 0*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)^2 +
            x 1*(q : R)^4*((u2⁻¹ : Rˣ) : R) + x 1*((u2⁻¹ : Rˣ) : R) + x 1) * hc

set_option linter.unusedSimpArgs false in
/-- `gen22_1 - h` is a right inverse of `gen22_1`. -/
theorem gen22_1_shift (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (x : Fin 2 → R) :
    gen22_1 q u2 (shift q (gen22_1 q u2) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen22_1, shift, h]
    linear_combination (-((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        x 0*((u2⁻¹ : Rˣ) : R) - x 0 - x 1*(q : R))) * h1 +
        (x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) + x 0*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) + x 0 +
            x 1*(q : R) - x 1*((q⁻¹ : Rˣ) : R)) * hc
  · simp [gen22_1, shift, h]
    linear_combination (-(q : R)*((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R)^2 -
        x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) - x 0*((u2⁻¹ : Rˣ) : R) - x 1*(q : R))) * h1 +
        (x 0*(q : R)^5*((u2⁻¹ : Rˣ) : R)^2 - x 0*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)^2 +
            x 1*(q : R)^4*((u2⁻¹ : Rˣ) : R) + x 1*((u2⁻¹ : Rˣ) : R) + x 1) * hc

/-- `gen22_1` as a permutation of `Fin 2 → R`. -/
def perm22_1 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) : Equiv.Perm (Fin 2 → R) where
  toFun := gen22_1 q u2
  invFun := shift q (gen22_1 q u2)
  left_inv := shift_gen22_1 q u2 hu2
  right_inv := gen22_1_shift q u2 hu2

/-- The Hoefsmit generator `S2_22R` of the `(2,2)` cell acting on coordinate vectors
(`x ↦ S2_22R *ᵥ x`, written out entry by entry). -/
def gen22_2 (q : Rˣ) (x : Fin 2 → R) : Fin 2 → R :=
  ![((q : R)) * x 0,
    (-((q⁻¹ : Rˣ) : R)) * x 1]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen22_2`: `σ ∘ (gen22_2 x) = (gen22_2 - h) (σ ∘ x)`. -/
theorem bar_gen22_2 (σ : R →+* R) (q : Rˣ)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 2 → R) :
    (fun k => σ (gen22_2 q x k)) = shift q (gen22_2 q) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen22_2, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination
  · simp [gen22_2, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination

set_option linter.unusedSimpArgs false in
/-- `gen22_2 - h` is a left inverse of `gen22_2` (the Hecke quadratic relation). -/
theorem shift_gen22_2 (q : Rˣ) (x : Fin 2 → R) :
    shift q (gen22_2 q) (gen22_2 q x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen22_2, shift, h]
    linear_combination (x 0) * h1
  · simp [gen22_2, shift, h]
    linear_combination (x 1) * h1

set_option linter.unusedSimpArgs false in
/-- `gen22_2 - h` is a right inverse of `gen22_2`. -/
theorem gen22_2_shift (q : Rˣ) (x : Fin 2 → R) :
    gen22_2 q (shift q (gen22_2 q) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen22_2, shift, h]
    linear_combination (x 0) * h1
  · simp [gen22_2, shift, h]
    linear_combination (x 1) * h1

/-- `gen22_2` as a permutation of `Fin 2 → R`. -/
def perm22_2 (q : Rˣ) : Equiv.Perm (Fin 2 → R) where
  toFun := gen22_2 q
  invFun := shift q (gen22_2 q)
  left_inv := shift_gen22_2 q
  right_inv := gen22_2_shift q

/-- The Hoefsmit generator `S0_31R` of the `(3,1)` cell acting on coordinate vectors
(`x ↦ S0_31R *ᵥ x`, written out entry by entry). -/
def gen31_0 (q : Rˣ) (x : Fin 3 → R) : Fin 3 → R :=
  ![((q : R)) * x 0,
    ((q : R)) * x 1,
    (-((q⁻¹ : Rˣ) : R)) * x 2]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen31_0`: `σ ∘ (gen31_0 x) = (gen31_0 - h) (σ ∘ x)`. -/
theorem bar_gen31_0 (σ : R →+* R) (q : Rˣ)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 3 → R) :
    (fun k => σ (gen31_0 q x k)) = shift q (gen31_0 q) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen31_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination
  · simp [gen31_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination
  · simp [gen31_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination

set_option linter.unusedSimpArgs false in
/-- `gen31_0 - h` is a left inverse of `gen31_0` (the Hecke quadratic relation). -/
theorem shift_gen31_0 (q : Rˣ) (x : Fin 3 → R) :
    shift q (gen31_0 q) (gen31_0 q x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen31_0, shift, h]
    linear_combination (x 0) * h1
  · simp [gen31_0, shift, h]
    linear_combination (x 1) * h1
  · simp [gen31_0, shift, h]
    linear_combination (x 2) * h1

set_option linter.unusedSimpArgs false in
/-- `gen31_0 - h` is a right inverse of `gen31_0`. -/
theorem gen31_0_shift (q : Rˣ) (x : Fin 3 → R) :
    gen31_0 q (shift q (gen31_0 q) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen31_0, shift, h]
    linear_combination (x 0) * h1
  · simp [gen31_0, shift, h]
    linear_combination (x 1) * h1
  · simp [gen31_0, shift, h]
    linear_combination (x 2) * h1

/-- `gen31_0` as a permutation of `Fin 3 → R`. -/
def perm31_0 (q : Rˣ) : Equiv.Perm (Fin 3 → R) where
  toFun := gen31_0 q
  invFun := shift q (gen31_0 q)
  left_inv := shift_gen31_0 q
  right_inv := gen31_0_shift q

/-- The Hoefsmit generator `S1_31R` of the `(3,1)` cell acting on coordinate vectors
(`x ↦ S1_31R *ᵥ x`, written out entry by entry). -/
def gen31_1 (q u2 : Rˣ) (x : Fin 3 → R) : Fin 3 → R :=
  ![((q : R)) * x 0,
    (-((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)) * x 1 + (1) * x 2,
    (((u2⁻¹ : Rˣ) : R)^2*((q : R)^4 + (q : R)^2 + 1)) * x 1 + ((q : R)^3*((u2⁻¹ : Rˣ) : R)) * x 2]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen31_1`: `σ ∘ (gen31_1 x) = (gen31_1 - h) (σ ∘ x)`. -/
theorem bar_gen31_1 (σ : R →+* R) (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 3 → R) :
    (fun k => σ (gen31_1 q u2 x k)) = shift q (gen31_1 q u2) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen31_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination
  · simp [gen31_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination (-σ (x 1)*(q : R)*((u2⁻¹ : Rˣ) : R)) * h1 +
        (-σ (x 1)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hc
  · simp [gen31_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination (((u2⁻¹ : Rˣ) : R)*(σ (x 1)*(q : R)^3*((q⁻¹ : Rˣ) : R)^3*((u2⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^2*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^2*((u2⁻¹ : Rˣ) : R) + σ (x 1)*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        σ (x 1)*((u2⁻¹ : Rˣ) : R) + σ (x 2)*(q : R)*((q⁻¹ : Rˣ) : R)^2 - σ (x 2)*(q : R) +
        σ (x 2)*((q⁻¹ : Rˣ) : R))) * h1 +
        (-σ (x 2)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hc

set_option linter.unusedSimpArgs false in
/-- `gen31_1 - h` is a left inverse of `gen31_1` (the Hecke quadratic relation). -/
theorem shift_gen31_1 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    shift q (gen31_1 q u2) (gen31_1 q u2 x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen31_1, shift, h]
    linear_combination (x 0) * h1
  · simp [gen31_1, shift, h]
    linear_combination (-((u2⁻¹ : Rˣ) : R)*(x 1*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        x 1*((u2⁻¹ : Rˣ) : R) - x 1 - x 2*(q : R))) * h1 +
        (x 1*(q : R)^2*((u2⁻¹ : Rˣ) : R) + x 1*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) + x 1 +
            x 2*(q : R) - x 2*((q⁻¹ : Rˣ) : R)) * hc
  · simp [gen31_1, shift, h]
    linear_combination (-(q : R)*((u2⁻¹ : Rˣ) : R)*(x 1*(q : R)^2*((u2⁻¹ : Rˣ) : R)^2 -
        x 1*(q : R)^2*((u2⁻¹ : Rˣ) : R) - x 1*((u2⁻¹ : Rˣ) : R) - x 2*(q : R))) * h1 +
        (x 1*(q : R)^5*((u2⁻¹ : Rˣ) : R)^2 - x 1*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)^2 +
            x 2*(q : R)^4*((u2⁻¹ : Rˣ) : R) + x 2*((u2⁻¹ : Rˣ) : R) + x 2) * hc

set_option linter.unusedSimpArgs false in
/-- `gen31_1 - h` is a right inverse of `gen31_1`. -/
theorem gen31_1_shift (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    gen31_1 q u2 (shift q (gen31_1 q u2) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen31_1, shift, h]
    linear_combination (x 0) * h1
  · simp [gen31_1, shift, h]
    linear_combination (-((u2⁻¹ : Rˣ) : R)*(x 1*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        x 1*((u2⁻¹ : Rˣ) : R) - x 1 - x 2*(q : R))) * h1 +
        (x 1*(q : R)^2*((u2⁻¹ : Rˣ) : R) + x 1*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) + x 1 +
            x 2*(q : R) - x 2*((q⁻¹ : Rˣ) : R)) * hc
  · simp [gen31_1, shift, h]
    linear_combination (-(q : R)*((u2⁻¹ : Rˣ) : R)*(x 1*(q : R)^2*((u2⁻¹ : Rˣ) : R)^2 -
        x 1*(q : R)^2*((u2⁻¹ : Rˣ) : R) - x 1*((u2⁻¹ : Rˣ) : R) - x 2*(q : R))) * h1 +
        (x 1*(q : R)^5*((u2⁻¹ : Rˣ) : R)^2 - x 1*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)^2 +
            x 2*(q : R)^4*((u2⁻¹ : Rˣ) : R) + x 2*((u2⁻¹ : Rˣ) : R) + x 2) * hc

/-- `gen31_1` as a permutation of `Fin 3 → R`. -/
def perm31_1 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) : Equiv.Perm (Fin 3 → R) where
  toFun := gen31_1 q u2
  invFun := shift q (gen31_1 q u2)
  left_inv := shift_gen31_1 q u2 hu2
  right_inv := gen31_1_shift q u2 hu2

/-- The Hoefsmit generator `S2_31R` of the `(3,1)` cell acting on coordinate vectors
(`x ↦ S2_31R *ᵥ x`, written out entry by entry). -/
def gen31_2 (q u3 : Rˣ) (x : Fin 3 → R) : Fin 3 → R :=
  ![(-((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R)) * x 0 + (1) * x 1,
    (((u3⁻¹ : Rˣ) : R)^2*((q : R)^2 + 1)^2*((q : R)^4 + 1)) * x 0 +
        ((q : R)^5*((u3⁻¹ : Rˣ) : R)) * x 1,
    ((q : R)) * x 2]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen31_2`: `σ ∘ (gen31_2 x) = (gen31_2 - h) (σ ∘ x)`. -/
theorem bar_gen31_2 (σ : R →+* R) (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 3 → R) :
    (fun k => σ (gen31_2 q u3 x k)) = shift q (gen31_2 q u3) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  funext k
  fin_cases k
  · simp [gen31_2, shift, h, hσ, sigma_qinv σ q hσ, sigma_u3inv σ q u3 hσ hu3]
    linear_combination (-σ (x 0)*(q : R)*((u3⁻¹ : Rˣ) : R)*((q : R)^2 + 1)) * h1 +
        (-σ (x 0)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hd
  · simp [gen31_2, shift, h, hσ, sigma_qinv σ q hσ, sigma_u3inv σ q u3 hσ hu3]
    linear_combination (((u3⁻¹ : Rˣ) : R)*(σ (x 0)*(q : R)^7*((q⁻¹ : Rˣ) : R)^7*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^7*((q⁻¹ : Rˣ) : R)^5*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^7*((q⁻¹ : Rˣ) : R)^3*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^7*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^6*((q⁻¹ : Rˣ) : R)^6*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^6*((q⁻¹ : Rˣ) : R)^4*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^6*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^6*((u3⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^5*((q⁻¹ : Rˣ) : R)^5*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^5*((q⁻¹ : Rˣ) : R)^3*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^5*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^4*((q⁻¹ : Rˣ) : R)^4*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^4*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^4*((u3⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^3*((q⁻¹ : Rˣ) : R)^3*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^2*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 0)*(q : R)^2*((u3⁻¹ : Rˣ) : R) + σ (x 0)*(q : R)*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 0)*((u3⁻¹ : Rˣ) : R) + σ (x 1)*(q : R)^3*((q⁻¹ : Rˣ) : R)^4 - σ (x 1)*(q : R)^3 +
        σ (x 1)*(q : R)^2*((q⁻¹ : Rˣ) : R)^3 + σ (x 1)*(q : R)*((q⁻¹ : Rˣ) : R)^2 -
        σ (x 1)*(q : R) + σ (x 1)*((q⁻¹ : Rˣ) : R))) * h1 +
        (-σ (x 1)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hd
  · simp [gen31_2, shift, h, hσ, sigma_qinv σ q hσ, sigma_u3inv σ q u3 hσ hu3]
    linear_combination

set_option linter.unusedSimpArgs false in
/-- `gen31_2 - h` is a left inverse of `gen31_2` (the Hecke quadratic relation). -/
theorem shift_gen31_2 (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    shift q (gen31_2 q u3) (gen31_2 q u3 x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  funext k
  fin_cases k
  · simp [gen31_2, shift, h]
    linear_combination (-((u3⁻¹ : Rˣ) : R)*(x 0*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 0*(q : R)*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 0*((u3⁻¹ : Rˣ) : R) - x 0 - x 1*(q : R)^3 - x 1*(q : R))) * h1 +
        (x 0*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 0*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) + x 0 + x 1*(q : R) -
            x 1*((q⁻¹ : Rˣ) : R)) * hd
  · simp [gen31_2, shift, h]
    linear_combination (-(q : R)*((u3⁻¹ : Rˣ) : R)*(x 0*(q : R)^6*((u3⁻¹ : Rˣ) : R)^2 -
        x 0*(q : R)^6*((u3⁻¹ : Rˣ) : R) + 2*x 0*(q : R)^4*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 0*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 0*((u3⁻¹ : Rˣ) : R)^2 - 2*x 0*((u3⁻¹ : Rˣ) : R) -
        x 1*(q : R)^3)) * h1 +
        (x 0*(q : R)^9*((u3⁻¹ : Rˣ) : R)^2 + x 0*(q : R)^7*((u3⁻¹ : Rˣ) : R)^2 -
            x 0*(q : R)*((u3⁻¹ : Rˣ) : R)^2 - x 0*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R)^2 +
            x 1*(q : R)^6*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 1*((u3⁻¹ : Rˣ) : R) + x 1) * hd
  · simp [gen31_2, shift, h]
    linear_combination (x 2) * h1

set_option linter.unusedSimpArgs false in
/-- `gen31_2 - h` is a right inverse of `gen31_2`. -/
theorem gen31_2_shift (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    gen31_2 q u3 (shift q (gen31_2 q u3) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  funext k
  fin_cases k
  · simp [gen31_2, shift, h]
    linear_combination (-((u3⁻¹ : Rˣ) : R)*(x 0*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 0*(q : R)*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 0*((u3⁻¹ : Rˣ) : R) - x 0 - x 1*(q : R)^3 - x 1*(q : R))) * h1 +
        (x 0*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 0*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) + x 0 + x 1*(q : R) -
            x 1*((q⁻¹ : Rˣ) : R)) * hd
  · simp [gen31_2, shift, h]
    linear_combination (-(q : R)*((u3⁻¹ : Rˣ) : R)*(x 0*(q : R)^6*((u3⁻¹ : Rˣ) : R)^2 -
        x 0*(q : R)^6*((u3⁻¹ : Rˣ) : R) + 2*x 0*(q : R)^4*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 0*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 0*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 0*((u3⁻¹ : Rˣ) : R)^2 - 2*x 0*((u3⁻¹ : Rˣ) : R) -
        x 1*(q : R)^3)) * h1 +
        (x 0*(q : R)^9*((u3⁻¹ : Rˣ) : R)^2 + x 0*(q : R)^7*((u3⁻¹ : Rˣ) : R)^2 -
            x 0*(q : R)*((u3⁻¹ : Rˣ) : R)^2 - x 0*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R)^2 +
            x 1*(q : R)^6*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 1*((u3⁻¹ : Rˣ) : R) + x 1) * hd
  · simp [gen31_2, shift, h]
    linear_combination (x 2) * h1

/-- `gen31_2` as a permutation of `Fin 3 → R`. -/
def perm31_2 (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 +
    (q : R) ^ 2 + 1) : Equiv.Perm (Fin 3 → R) where
  toFun := gen31_2 q u3
  invFun := shift q (gen31_2 q u3)
  left_inv := shift_gen31_2 q u3 hu3
  right_inv := gen31_2_shift q u3 hu3

/-- The Hoefsmit generator `S0_211R` of the `(2,1,1)` cell acting on coordinate vectors
(`x ↦ S0_211R *ᵥ x`, written out entry by entry). -/
def gen211_0 (q : Rˣ) (x : Fin 3 → R) : Fin 3 → R :=
  ![((q : R)) * x 0,
    (-((q⁻¹ : Rˣ) : R)) * x 1,
    (-((q⁻¹ : Rˣ) : R)) * x 2]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen211_0`: `σ ∘ (gen211_0 x) = (gen211_0 - h) (σ ∘ x)`. -/
theorem bar_gen211_0 (σ : R →+* R) (q : Rˣ)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 3 → R) :
    (fun k => σ (gen211_0 q x k)) = shift q (gen211_0 q) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen211_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination
  · simp [gen211_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination
  · simp [gen211_0, shift, h, hσ, sigma_qinv σ q hσ]
    linear_combination

set_option linter.unusedSimpArgs false in
/-- `gen211_0 - h` is a left inverse of `gen211_0` (the Hecke quadratic relation). -/
theorem shift_gen211_0 (q : Rˣ) (x : Fin 3 → R) :
    shift q (gen211_0 q) (gen211_0 q x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen211_0, shift, h]
    linear_combination (x 0) * h1
  · simp [gen211_0, shift, h]
    linear_combination (x 1) * h1
  · simp [gen211_0, shift, h]
    linear_combination (x 2) * h1

set_option linter.unusedSimpArgs false in
/-- `gen211_0 - h` is a right inverse of `gen211_0`. -/
theorem gen211_0_shift (q : Rˣ) (x : Fin 3 → R) :
    gen211_0 q (shift q (gen211_0 q) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  funext k
  fin_cases k
  · simp [gen211_0, shift, h]
    linear_combination (x 0) * h1
  · simp [gen211_0, shift, h]
    linear_combination (x 1) * h1
  · simp [gen211_0, shift, h]
    linear_combination (x 2) * h1

/-- `gen211_0` as a permutation of `Fin 3 → R`. -/
def perm211_0 (q : Rˣ) : Equiv.Perm (Fin 3 → R) where
  toFun := gen211_0 q
  invFun := shift q (gen211_0 q)
  left_inv := shift_gen211_0 q
  right_inv := gen211_0_shift q

/-- The Hoefsmit generator `S1_211R` of the `(2,1,1)` cell acting on coordinate vectors
(`x ↦ S1_211R *ᵥ x`, written out entry by entry). -/
def gen211_1 (q u2 : Rˣ) (x : Fin 3 → R) : Fin 3 → R :=
  ![(-((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)) * x 0 + (1) * x 1,
    (((u2⁻¹ : Rˣ) : R)^2*((q : R)^4 + (q : R)^2 + 1)) * x 0 + ((q : R)^3*((u2⁻¹ : Rˣ) : R)) * x 1,
    (-((q⁻¹ : Rˣ) : R)) * x 2]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen211_1`: `σ ∘ (gen211_1 x) = (gen211_1 - h) (σ ∘ x)`. -/
theorem bar_gen211_1 (σ : R →+* R) (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 3 → R) :
    (fun k => σ (gen211_1 q u2 x k)) = shift q (gen211_1 q u2) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen211_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination (-σ (x 0)*(q : R)*((u2⁻¹ : Rˣ) : R)) * h1 +
        (-σ (x 0)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hc
  · simp [gen211_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination (((u2⁻¹ : Rˣ) : R)*(σ (x 0)*(q : R)^3*((q⁻¹ : Rˣ) : R)^3*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^2*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*(q : R)^2*((u2⁻¹ : Rˣ) : R) + σ (x 0)*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        σ (x 0)*((u2⁻¹ : Rˣ) : R) + σ (x 1)*(q : R)*((q⁻¹ : Rˣ) : R)^2 - σ (x 1)*(q : R) +
        σ (x 1)*((q⁻¹ : Rˣ) : R))) * h1 +
        (-σ (x 1)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hc
  · simp [gen211_1, shift, h, hσ, sigma_qinv σ q hσ, sigma_u2inv σ q u2 hσ hu2]
    linear_combination

set_option linter.unusedSimpArgs false in
/-- `gen211_1 - h` is a left inverse of `gen211_1` (the Hecke quadratic relation). -/
theorem shift_gen211_1 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    shift q (gen211_1 q u2) (gen211_1 q u2 x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen211_1, shift, h]
    linear_combination (-((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        x 0*((u2⁻¹ : Rˣ) : R) - x 0 - x 1*(q : R))) * h1 +
        (x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) + x 0*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) + x 0 +
            x 1*(q : R) - x 1*((q⁻¹ : Rˣ) : R)) * hc
  · simp [gen211_1, shift, h]
    linear_combination (-(q : R)*((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R)^2 -
        x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) - x 0*((u2⁻¹ : Rˣ) : R) - x 1*(q : R))) * h1 +
        (x 0*(q : R)^5*((u2⁻¹ : Rˣ) : R)^2 - x 0*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)^2 +
            x 1*(q : R)^4*((u2⁻¹ : Rˣ) : R) + x 1*((u2⁻¹ : Rˣ) : R) + x 1) * hc
  · simp [gen211_1, shift, h]
    linear_combination (x 2) * h1

set_option linter.unusedSimpArgs false in
/-- `gen211_1 - h` is a right inverse of `gen211_1`. -/
theorem gen211_1_shift (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    gen211_1 q u2 (shift q (gen211_1 q u2) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hc := inv_mul_u2 q u2 hu2
  funext k
  fin_cases k
  · simp [gen211_1, shift, h]
    linear_combination (-((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R) +
        x 0*((u2⁻¹ : Rˣ) : R) - x 0 - x 1*(q : R))) * h1 +
        (x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) + x 0*((q⁻¹ : Rˣ) : R)^2*((u2⁻¹ : Rˣ) : R) + x 0 +
            x 1*(q : R) - x 1*((q⁻¹ : Rˣ) : R)) * hc
  · simp [gen211_1, shift, h]
    linear_combination (-(q : R)*((u2⁻¹ : Rˣ) : R)*(x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R)^2 -
        x 0*(q : R)^2*((u2⁻¹ : Rˣ) : R) - x 0*((u2⁻¹ : Rˣ) : R) - x 1*(q : R))) * h1 +
        (x 0*(q : R)^5*((u2⁻¹ : Rˣ) : R)^2 - x 0*((q⁻¹ : Rˣ) : R)*((u2⁻¹ : Rˣ) : R)^2 +
            x 1*(q : R)^4*((u2⁻¹ : Rˣ) : R) + x 1*((u2⁻¹ : Rˣ) : R) + x 1) * hc
  · simp [gen211_1, shift, h]
    linear_combination (x 2) * h1

/-- `gen211_1` as a permutation of `Fin 3 → R`. -/
def perm211_1 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) : Equiv.Perm (Fin 3 → R) where
  toFun := gen211_1 q u2
  invFun := shift q (gen211_1 q u2)
  left_inv := shift_gen211_1 q u2 hu2
  right_inv := gen211_1_shift q u2 hu2

/-- The Hoefsmit generator `S2_211R` of the `(2,1,1)` cell acting on coordinate vectors
(`x ↦ S2_211R *ᵥ x`, written out entry by entry). -/
def gen211_2 (q u3 : Rˣ) (x : Fin 3 → R) : Fin 3 → R :=
  ![(-((q⁻¹ : Rˣ) : R)) * x 0,
    (-((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R)) * x 1 + (1) * x 2,
    (((u3⁻¹ : Rˣ) : R)^2*((q : R)^2 + 1)^2*((q : R)^4 + 1)) * x 1 +
        ((q : R)^5*((u3⁻¹ : Rˣ) : R)) * x 2]

set_option linter.unusedSimpArgs false in
/-- Bar self-duality of `gen211_2`: `σ ∘ (gen211_2 x) = (gen211_2 - h) (σ ∘ x)`. -/
theorem bar_gen211_2 (σ : R →+* R) (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (x : Fin 3 → R) :
    (fun k => σ (gen211_2 q u3 x k)) = shift q (gen211_2 q u3) (fun k => σ (x k)) := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  funext k
  fin_cases k
  · simp [gen211_2, shift, h, hσ, sigma_qinv σ q hσ, sigma_u3inv σ q u3 hσ hu3]
    linear_combination
  · simp [gen211_2, shift, h, hσ, sigma_qinv σ q hσ, sigma_u3inv σ q u3 hσ hu3]
    linear_combination (-σ (x 1)*(q : R)*((u3⁻¹ : Rˣ) : R)*((q : R)^2 + 1)) * h1 +
        (-σ (x 1)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hd
  · simp [gen211_2, shift, h, hσ, sigma_qinv σ q hσ, sigma_u3inv σ q u3 hσ hu3]
    linear_combination (((u3⁻¹ : Rˣ) : R)*(σ (x 1)*(q : R)^7*((q⁻¹ : Rˣ) : R)^7*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^7*((q⁻¹ : Rˣ) : R)^5*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^7*((q⁻¹ : Rˣ) : R)^3*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^7*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^6*((q⁻¹ : Rˣ) : R)^6*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^6*((q⁻¹ : Rˣ) : R)^4*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^6*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^6*((u3⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^5*((q⁻¹ : Rˣ) : R)^5*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^5*((q⁻¹ : Rˣ) : R)^3*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^5*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^4*((q⁻¹ : Rˣ) : R)^4*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^4*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^4*((u3⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^3*((q⁻¹ : Rˣ) : R)^3*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 1)*(q : R)^2*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) +
        2*σ (x 1)*(q : R)^2*((u3⁻¹ : Rˣ) : R) + σ (x 1)*(q : R)*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        σ (x 1)*((u3⁻¹ : Rˣ) : R) + σ (x 2)*(q : R)^3*((q⁻¹ : Rˣ) : R)^4 - σ (x 2)*(q : R)^3 +
        σ (x 2)*(q : R)^2*((q⁻¹ : Rˣ) : R)^3 + σ (x 2)*(q : R)*((q⁻¹ : Rˣ) : R)^2 -
        σ (x 2)*(q : R) + σ (x 2)*((q⁻¹ : Rˣ) : R))) * h1 +
        (-σ (x 2)*((q : R) - ((q⁻¹ : Rˣ) : R))) * hd

set_option linter.unusedSimpArgs false in
/-- `gen211_2 - h` is a left inverse of `gen211_2` (the Hecke quadratic relation). -/
theorem shift_gen211_2 (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 +
    (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    shift q (gen211_2 q u3) (gen211_2 q u3 x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  funext k
  fin_cases k
  · simp [gen211_2, shift, h]
    linear_combination (x 0) * h1
  · simp [gen211_2, shift, h]
    linear_combination (-((u3⁻¹ : Rˣ) : R)*(x 1*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 1*((u3⁻¹ : Rˣ) : R) - x 1 - x 2*(q : R)^3 - x 2*(q : R))) * h1 +
        (x 1*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 1*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) + x 1 + x 2*(q : R) -
            x 2*((q⁻¹ : Rˣ) : R)) * hd
  · simp [gen211_2, shift, h]
    linear_combination (-(q : R)*((u3⁻¹ : Rˣ) : R)*(x 1*(q : R)^6*((u3⁻¹ : Rˣ) : R)^2 -
        x 1*(q : R)^6*((u3⁻¹ : Rˣ) : R) + 2*x 1*(q : R)^4*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 1*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 1*((u3⁻¹ : Rˣ) : R)^2 - 2*x 1*((u3⁻¹ : Rˣ) : R) -
        x 2*(q : R)^3)) * h1 +
        (x 1*(q : R)^9*((u3⁻¹ : Rˣ) : R)^2 + x 1*(q : R)^7*((u3⁻¹ : Rˣ) : R)^2 -
            x 1*(q : R)*((u3⁻¹ : Rˣ) : R)^2 - x 1*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R)^2 +
            x 2*(q : R)^6*((u3⁻¹ : Rˣ) : R) + x 2*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 2*((u3⁻¹ : Rˣ) : R) + x 2) * hd

set_option linter.unusedSimpArgs false in
/-- `gen211_2 - h` is a right inverse of `gen211_2`. -/
theorem gen211_2_shift (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 +
    (q : R) ^ 2 + 1) (x : Fin 3 → R) :
    gen211_2 q u3 (shift q (gen211_2 q u3) x) = x := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hd := inv_mul_u3 q u3 hu3
  funext k
  fin_cases k
  · simp [gen211_2, shift, h]
    linear_combination (x 0) * h1
  · simp [gen211_2, shift, h]
    linear_combination (-((u3⁻¹ : Rˣ) : R)*(x 1*(q : R)^3*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R) +
        x 1*((u3⁻¹ : Rˣ) : R) - x 1 - x 2*(q : R)^3 - x 2*(q : R))) * h1 +
        (x 1*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 1*((q⁻¹ : Rˣ) : R)^2*((u3⁻¹ : Rˣ) : R) + x 1 + x 2*(q : R) -
            x 2*((q⁻¹ : Rˣ) : R)) * hd
  · simp [gen211_2, shift, h]
    linear_combination (-(q : R)*((u3⁻¹ : Rˣ) : R)*(x 1*(q : R)^6*((u3⁻¹ : Rˣ) : R)^2 -
        x 1*(q : R)^6*((u3⁻¹ : Rˣ) : R) + 2*x 1*(q : R)^4*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 1*(q : R)^4*((u3⁻¹ : Rˣ) : R) + x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R)^2 -
        2*x 1*(q : R)^2*((u3⁻¹ : Rˣ) : R) + x 1*((u3⁻¹ : Rˣ) : R)^2 - 2*x 1*((u3⁻¹ : Rˣ) : R) -
        x 2*(q : R)^3)) * h1 +
        (x 1*(q : R)^9*((u3⁻¹ : Rˣ) : R)^2 + x 1*(q : R)^7*((u3⁻¹ : Rˣ) : R)^2 -
            x 1*(q : R)*((u3⁻¹ : Rˣ) : R)^2 - x 1*((q⁻¹ : Rˣ) : R)*((u3⁻¹ : Rˣ) : R)^2 +
            x 2*(q : R)^6*((u3⁻¹ : Rˣ) : R) + x 2*(q : R)^2*((u3⁻¹ : Rˣ) : R) +
            x 2*((u3⁻¹ : Rˣ) : R) + x 2) * hd

/-- `gen211_2` as a permutation of `Fin 3 → R`. -/
def perm211_2 (q u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 +
    (q : R) ^ 2 + 1) : Equiv.Perm (Fin 3 → R) where
  toFun := gen211_2 q u3
  invFun := shift q (gen211_2 q u3)
  left_inv := shift_gen211_2 q u3 hu3
  right_inv := gen211_2_shift q u3 hu3


/-! ## The three cells as representations of words -/

/-- The figure-eight `(2,2)` cell: `σ₁, σ₂, σ₃ ↦ S0_22R, S1_22R, S2_22R (= S0_22R)`. -/
def rho22 (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) :
    FreeGroup (Fin 3) →* Equiv.Perm (Fin 2 → R) :=
  FreeGroup.lift ![perm22_0 q, perm22_1 q u2 hu2, perm22_2 q]

/-- The `(3,1)` cell. -/
def rho31 (q u2 u3 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    FreeGroup (Fin 3) →* Equiv.Perm (Fin 3 → R) :=
  FreeGroup.lift ![perm31_0 q, perm31_1 q u2 hu2, perm31_2 q u3 hu3]

/-- The `(2,1,1)` cell. -/
def rho211 (q u2 u3 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    FreeGroup (Fin 3) →* Equiv.Perm (Fin 3 → R) :=
  FreeGroup.lift ![perm211_0 q, perm211_1 q u2 hu2, perm211_2 q u3 hu3]

/-- **Bar–braid compatibility on the figure-eight `(2,2)` cell.** For every word `w` in
`σ₁, σ₂, σ₃` and every `x`, `σ (ρ(w) x) = ρ(bar w) (σ x)`. -/
theorem figure_8_bar_equivariant (σ : R →+* R) (q u2 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R))
    (w : FreeGroup (Fin 3)) (x : Fin 2 → R) :
    (fun k => σ (rho22 q u2 hu2 w x k)) =
      rho22 q u2 hu2 (braidBar w) (fun k => σ (x k)) := by
  refine bar_equivariant (fun y k => σ (y k)) (rho22 q u2 hu2) (fun i y => ?_) w x
  fin_cases i
  · exact bar_gen22_0 σ q hσ y
  · exact bar_gen22_1 σ q u2 hu2 hσ y
  · exact bar_gen22_2 σ q hσ y

/-- The same compatibility on the `(3,1)` cell. -/
theorem cell31_bar_equivariant (σ : R →+* R) (q u2 u3 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (w : FreeGroup (Fin 3)) (x : Fin 3 → R) :
    (fun k => σ (rho31 q u2 u3 hu2 hu3 w x k)) =
      rho31 q u2 u3 hu2 hu3 (braidBar w) (fun k => σ (x k)) := by
  refine bar_equivariant (fun y k => σ (y k)) (rho31 q u2 u3 hu2 hu3) (fun i y => ?_) w x
  fin_cases i
  · exact bar_gen31_0 σ q hσ y
  · exact bar_gen31_1 σ q u2 hu2 hσ y
  · exact bar_gen31_2 σ q u3 hu3 hσ y

/-- The same compatibility on the `(2,1,1)` cell. -/
theorem cell211_bar_equivariant (σ : R →+* R) (q u2 u3 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1)
    (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) (w : FreeGroup (Fin 3)) (x : Fin 3 → R) :
    (fun k => σ (rho211 q u2 u3 hu2 hu3 w x k)) =
      rho211 q u2 u3 hu2 hu3 (braidBar w) (fun k => σ (x k)) := by
  refine bar_equivariant (fun y k => σ (y k)) (rho211 q u2 u3 hu2 hu3) (fun i y => ?_) w x
  fin_cases i
  · exact bar_gen211_0 σ q hσ y
  · exact bar_gen211_1 σ q u2 hu2 hσ y
  · exact bar_gen211_2 σ q u3 hu3 hσ y

/-- The relations of `H₄(q)` for the images of the three generators. -/
def IsHeckeFour {n : ℕ} (q : Rˣ) (ρ : FreeGroup (Fin 3) →* Equiv.Perm (Fin n → R)) : Prop :=
  ρ (.of 0) * ρ (.of 1) * ρ (.of 0) = ρ (.of 1) * ρ (.of 0) * ρ (.of 1) ∧
  ρ (.of 1) * ρ (.of 2) * ρ (.of 1) = ρ (.of 2) * ρ (.of 1) * ρ (.of 2) ∧
  ρ (.of 0) * ρ (.of 2) = ρ (.of 2) * ρ (.of 0) ∧
  ∀ i x, ρ (.of i) (ρ (.of i) x) = ((q : R) - ((q⁻¹ : Rˣ) : R)) • ρ (.of i) x + x

theorem quad_of_shift {n : ℕ} (q : Rˣ) (f : Equiv.Perm (Fin n → R))
    (h : ∀ x, shift q f (f x) = x) (x : Fin n → R) :
    f (f x) = ((q : R) - ((q⁻¹ : Rˣ) : R)) • f x + x := by
  funext k
  have e := congrFun (h x) k
  simp only [shift, QOU.BringsSurface.HoefsmitBarSelfDual.h] at e
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  linear_combination e

theorem rho22_hecke (q u2 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1) :
    IsHeckeFour q (rho22 q u2 hu2) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ku2 : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by rw [← hu2]; exact u2.mul_inv
  have e0 : rho22 q u2 hu2 (.of 0) = perm22_0 q := by simp [rho22]
  have e1 : rho22 q u2 hu2 (.of 1) = perm22_1 q u2 hu2 := by simp [rho22]
  have e2 : rho22 q u2 hu2 (.of 2) = perm22_2 q := by simp [rho22]
  have b1 : perm22_0 q * perm22_1 q u2 hu2 * perm22_0 q = perm22_1 q u2 hu2 * perm22_0 q * perm22_1 q u2 hu2 := by
    refine Equiv.ext fun x => ?_
    change gen22_0 q (gen22_1 q u2 (gen22_0 q x)) = gen22_1 q u2 (gen22_0 q (gen22_1 q u2 x))
    funext k
    fin_cases k <;> simp [gen22_0, gen22_1] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ; generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; grind)
  have b2 : perm22_1 q u2 hu2 * perm22_2 q * perm22_1 q u2 hu2 = perm22_2 q * perm22_1 q u2 hu2 * perm22_2 q := by
    refine Equiv.ext fun x => ?_
    change gen22_1 q u2 (gen22_2 q (gen22_1 q u2 x)) = gen22_2 q (gen22_1 q u2 (gen22_2 q x))
    funext k
    fin_cases k <;> simp [gen22_1, gen22_2] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ; generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; grind)
  have b3 : perm22_0 q * perm22_2 q = perm22_2 q * perm22_0 q := by
    refine Equiv.ext fun x => ?_
    change gen22_0 q (gen22_2 q x) = gen22_2 q (gen22_0 q x)
    funext k
    fin_cases k <;> simp [gen22_0, gen22_2]
  refine ⟨by rw [e0, e1, b1], by rw [e1, e2, b2], by rw [e0, e2, b3], fun i => ?_⟩
  refine quad_of_shift q _ ?_
  fin_cases i
  · change ∀ x, shift q (rho22 q u2 hu2 (.of 0)) _ = x
    rw [e0]; exact shift_gen22_0 q
  · change ∀ x, shift q (rho22 q u2 hu2 (.of 1)) _ = x
    rw [e1]; exact shift_gen22_1 q u2 hu2
  · change ∀ x, shift q (rho22 q u2 hu2 (.of 2)) _ = x
    rw [e2]; exact shift_gen22_2 q

theorem rho31_hecke (q u2 u3 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    IsHeckeFour q (rho31 q u2 u3 hu2 hu3) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ku2 : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by rw [← hu2]; exact u2.mul_inv
  have ku3 : ((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((u3⁻¹ : Rˣ) : R) = 1 := by rw [← hu3]; exact u3.mul_inv
  have e0 : rho31 q u2 u3 hu2 hu3 (.of 0) = perm31_0 q := by simp [rho31]
  have e1 : rho31 q u2 u3 hu2 hu3 (.of 1) = perm31_1 q u2 hu2 := by simp [rho31]
  have e2 : rho31 q u2 u3 hu2 hu3 (.of 2) = perm31_2 q u3 hu3 := by simp [rho31]
  have b1 : perm31_0 q * perm31_1 q u2 hu2 * perm31_0 q = perm31_1 q u2 hu2 * perm31_0 q * perm31_1 q u2 hu2 := by
    refine Equiv.ext fun x => ?_
    change gen31_0 q (gen31_1 q u2 (gen31_0 q x)) = gen31_1 q u2 (gen31_0 q (gen31_1 q u2 x))
    funext k
    fin_cases k <;> simp [gen31_0, gen31_1] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b2 : perm31_1 q u2 hu2 * perm31_2 q u3 hu3 * perm31_1 q u2 hu2 = perm31_2 q u3 hu3 * perm31_1 q u2 hu2 * perm31_2 q u3 hu3 := by
    refine Equiv.ext fun x => ?_
    change gen31_1 q u2 (gen31_2 q u3 (gen31_1 q u2 x)) = gen31_2 q u3 (gen31_1 q u2 (gen31_2 q u3 x))
    funext k
    fin_cases k <;> simp [gen31_1, gen31_2] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b3 : perm31_0 q * perm31_2 q u3 hu3 = perm31_2 q u3 hu3 * perm31_0 q := by
    refine Equiv.ext fun x => ?_
    change gen31_0 q (gen31_2 q u3 x) = gen31_2 q u3 (gen31_0 q x)
    funext k
    fin_cases k <;> simp [gen31_0, gen31_2] <;> ring
  refine ⟨by rw [e0, e1, b1], by rw [e1, e2, b2], by rw [e0, e2, b3], fun i => ?_⟩
  refine quad_of_shift q _ ?_
  fin_cases i
  · change ∀ x, shift q (rho31 q u2 u3 hu2 hu3 (.of 0)) _ = x
    rw [e0]; exact shift_gen31_0 q
  · change ∀ x, shift q (rho31 q u2 u3 hu2 hu3 (.of 1)) _ = x
    rw [e1]; exact shift_gen31_1 q u2 hu2
  · change ∀ x, shift q (rho31 q u2 u3 hu2 hu3 (.of 2)) _ = x
    rw [e2]; exact shift_gen31_2 q u3 hu3

theorem rho211_hecke (q u2 u3 : Rˣ) (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    IsHeckeFour q (rho211 q u2 u3 hu2 hu3) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ku2 : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by rw [← hu2]; exact u2.mul_inv
  have ku3 : ((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((u3⁻¹ : Rˣ) : R) = 1 := by rw [← hu3]; exact u3.mul_inv
  have e0 : rho211 q u2 u3 hu2 hu3 (.of 0) = perm211_0 q := by simp [rho211]
  have e1 : rho211 q u2 u3 hu2 hu3 (.of 1) = perm211_1 q u2 hu2 := by simp [rho211]
  have e2 : rho211 q u2 u3 hu2 hu3 (.of 2) = perm211_2 q u3 hu3 := by simp [rho211]
  have b1 : perm211_0 q * perm211_1 q u2 hu2 * perm211_0 q = perm211_1 q u2 hu2 * perm211_0 q * perm211_1 q u2 hu2 := by
    refine Equiv.ext fun x => ?_
    change gen211_0 q (gen211_1 q u2 (gen211_0 q x)) = gen211_1 q u2 (gen211_0 q (gen211_1 q u2 x))
    funext k
    fin_cases k <;> simp [gen211_0, gen211_1] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b2 : perm211_1 q u2 hu2 * perm211_2 q u3 hu3 * perm211_1 q u2 hu2 = perm211_2 q u3 hu3 * perm211_1 q u2 hu2 * perm211_2 q u3 hu3
      := by
    refine Equiv.ext fun x => ?_
    change gen211_1 q u2 (gen211_2 q u3 (gen211_1 q u2 x)) = gen211_2 q u3 (gen211_1 q u2 (gen211_2 q u3 x))
    funext k
    fin_cases k <;> simp [gen211_1, gen211_2] <;>
      (generalize ((q⁻¹ : Rˣ) : R) = p at * ;
        generalize ((u2⁻¹ : Rˣ) : R) = v2 at * ; generalize ((u3⁻¹ : Rˣ) : R) = v3 at * ; grind)
  have b3 : perm211_0 q * perm211_2 q u3 hu3 = perm211_2 q u3 hu3 * perm211_0 q := by
    refine Equiv.ext fun x => ?_
    change gen211_0 q (gen211_2 q u3 x) = gen211_2 q u3 (gen211_0 q x)
    funext k
    fin_cases k <;> simp [gen211_0, gen211_2] <;> ring
  refine ⟨by rw [e0, e1, b1], by rw [e1, e2, b2], by rw [e0, e2, b3], fun i => ?_⟩
  refine quad_of_shift q _ ?_
  fin_cases i
  · change ∀ x, shift q (rho211 q u2 u3 hu2 hu3 (.of 0)) _ = x
    rw [e0]; exact shift_gen211_0 q
  · change ∀ x, shift q (rho211 q u2 u3 hu2 hu3 (.of 1)) _ = x
    rw [e1]; exact shift_gen211_1 q u2 hu2
  · change ∀ x, shift q (rho211 q u2 u3 hu2 hu3 (.of 2)) _ = x
    rw [e2]; exact shift_gen211_2 q u3 hu3

/-- **Every item of the page.** On each cell of `H₄(q)` of dimension greater than one, `(2,2)`, `(3,1)`
and `(2,1,1)`, the coefficient bar intertwines the action of a word `w` with that of `bar w`. On the
first basis vector `e` of the figure-eight cell, `*(σ₁ e) = q⁻¹ e` and `σ₁ (* e) = q e`, so for
`q² ≠ 1` the coefficient bar does not commute with the braid action. The three actions satisfy the
relations of `H₄(q)`. -/
theorem bar_braid_every_item (σ : R →+* R) (q u2 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) (hσ : σ (q : R) = ((q⁻¹ : Rˣ) : R)) :
    (∀ (w : FreeGroup (Fin 3)) (x : Fin 2 → R),
      (fun k => σ (rho22 q u2 hu2 w x k)) =
        rho22 q u2 hu2 (braidBar w) (fun k => σ (x k))) ∧
    (∀ (u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) (w : FreeGroup (Fin 3))
      (x : Fin 3 → R),
      (fun k => σ (rho31 q u2 u3 hu2 hu3 w x k)) =
          rho31 q u2 u3 hu2 hu3 (braidBar w) (fun k => σ (x k)) ∧
        (fun k => σ (rho211 q u2 u3 hu2 hu3 w x k)) =
          rho211 q u2 u3 hu2 hu3 (braidBar w) (fun k => σ (x k))) ∧
    ((fun k => σ (rho22 q u2 hu2 (FreeGroup.of 0) ![1, 0] k)) = ((q⁻¹ : Rˣ) : R) • ![1, 0] ∧
      rho22 q u2 hu2 (FreeGroup.of 0) (fun k => σ ((![1, 0] : Fin 2 → R) k)) = (q : R) • ![1, 0]) ∧
    ((q : R) ^ 2 ≠ 1 →
      ¬ ∀ (w : FreeGroup (Fin 3)) (x : Fin 2 → R),
        (fun k => σ (rho22 q u2 hu2 w x k)) = rho22 q u2 hu2 w (fun k => σ (x k)))  ∧
    IsHeckeFour q (rho22 q u2 hu2) ∧
    ∀ (u3 : Rˣ) (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1),
      IsHeckeFour q (rho31 q u2 u3 hu2 hu3) ∧ IsHeckeFour q (rho211 q u2 u3 hu2 hu3) := by
  have he : ∀ x : Fin 2 → R, rho22 q u2 hu2 (FreeGroup.of 0) x = gen22_0 q x := fun x => by
    rw [rho22, FreeGroup.lift_apply_of]; rfl
  have h1 : (fun k => σ (rho22 q u2 hu2 (FreeGroup.of 0) ![1, 0] k)) =
      ((q⁻¹ : Rˣ) : R) • ![1, 0] := by
    rw [he]; funext k; fin_cases k <;> simp [gen22_0, hσ]
  have h2 : rho22 q u2 hu2 (FreeGroup.of 0) (fun k => σ ((![1, 0] : Fin 2 → R) k)) =
      (q : R) • ![1, 0] := by
    rw [he]; funext k; fin_cases k <;> simp [gen22_0]
  refine ⟨figure_8_bar_equivariant σ q u2 hu2 hσ, fun u3 hu3 w x =>
    ⟨cell31_bar_equivariant σ q u2 u3 hu2 hu3 hσ w x,
      cell211_bar_equivariant σ q u2 u3 hu2 hu3 hσ w x⟩, ⟨h1, h2⟩, fun hq h => hq ?_,
    rho22_hecke q u2 hu2, fun u3 hu3 => ⟨rho31_hecke q u2 u3 hu2 hu3, rho211_hecke q u2 u3 hu2 hu3⟩⟩
  have e := congrFun ((h1.symm.trans (h _ _)).trans h2) 0
  have e' : ((q⁻¹ : Rˣ) : R) = q := by simpa using e
  have hqq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [e'] at hqq
  rw [pow_two, hqq]

end QOU.BringsSurface.HoefsmitBarSelfDual
