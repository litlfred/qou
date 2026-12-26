import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The Markov condition at `z_D` forces the nucleon weight ratio `q²`

Take Jimbo's `Ř` on `V ⊗ V` (basis `uu, ud, du, dd`) and a diagonal pivotal weight
`K = diag(a, b)` on the closed strand. The Markov condition asks that the weighted partial
trace of `Ř` over the second strand be a scalar `μ` times the identity, and then
`z = μ / (a + b)`.

* `markov_forces_ratio`: over any `[CommRing R]` with unit `q : Rˣ`, the condition holds iff
  `b = a q⁻²`. So the `u : d` weight ratio is `q² : 1`, whatever the overall scale `a`.
* `markov_z_eq_zD`: the resulting Markov parameter is `z_D = q³/(q² + 1)`, for every unit scale `a`.
* `nucleon_weight_ratio`: on three strands the proton sector (`uud`) carries `a²b` and the
  neutron sector (`udd`) carries `ab²`, so neutron = `q⁻²` × proton, for every scale.
* `framed_unit_scale`: with the trace normalised (`a + b = 1`) and the framing factor
  `(1 + q²)³ q⁻³` of `def:mass-identity`, the weights are exactly `q` and `q⁻¹`.

So the `q⁻²` ratio follows from convention D's Markov condition, with no symmetric `K` assumed.
No measured value enters.
-/

namespace QOU.MassTheory.MarkovPivotalNucleonWeights

variable {R : Type*} [CommRing R]

/-- Jimbo's `Ř` table on `V ⊗ V` (basis `uu, ud, du, dd`), for unit `q : Rˣ`. -/
def Rcheck (q : Rˣ) : Fin 4 → Fin 4 → R
  | 0, 0 => (q : R)
  | 1, 2 => 1
  | 2, 1 => 1
  | 2, 2 => (q : R) - (↑q⁻¹ : R)
  | 3, 3 => (q : R)
  | _, _ => 0

/-- Weighted partial trace over the second strand, diagonal `u` entry. -/
def ptrU (q : Rˣ) (a b : R) : R := a * Rcheck q 0 0 + b * Rcheck q 1 1
/-- Diagonal `d` entry. -/
def ptrD (q : Rˣ) (a b : R) : R := a * Rcheck q 2 2 + b * Rcheck q 3 3
/-- Off-diagonal entries. -/
def ptrUD (q : Rˣ) (a b : R) : R := a * Rcheck q 0 2 + b * Rcheck q 1 3
def ptrDU (q : Rˣ) (a b : R) : R := a * Rcheck q 2 0 + b * Rcheck q 3 1

theorem ptr_offdiag (q : Rˣ) (a b : R) : ptrUD q a b = 0 ∧ ptrDU q a b = 0 := by
  simp [ptrUD, ptrDU, Rcheck]

/-- **The Markov condition fixes the ratio.** The partial trace is scalar iff `b = a q⁻²`. -/
theorem markov_forces_ratio (q : Rˣ) (a b : R) :
    ptrU q a b = ptrD q a b ↔ b = a * (↑q⁻¹ : R) ^ 2 := by
  simp only [ptrU, ptrD, Rcheck, mul_zero, add_zero]
  constructor
  · intro h
    have hbq : b * (q : R) = a * (↑q⁻¹ : R) := by linear_combination -h
    calc b = (b * (q : R)) * (↑q⁻¹ : R) := by rw [mul_assoc, q.mul_inv, mul_one]
      _ = (a * (↑q⁻¹ : R)) * (↑q⁻¹ : R) := by rw [hbq]
      _ = a * (↑q⁻¹ : R) ^ 2 := by ring
  · rintro rfl
    linear_combination (-a * (↑q⁻¹ : R)) * q.mul_inv

/-- **The Markov parameter is `z_D`, for every unit scale `a : Rˣ`.** -/
theorem markov_z_eq_zD (q u a d : Rˣ)
    (hu : (u : R) = (q : R) ^ 2 + 1)
    (hd : (d : R) = (a : R) + (a : R) * (↑q⁻¹ : R) ^ 2) :
    ptrU q (a : R) ((a : R) * (↑q⁻¹ : R) ^ 2) * (↑d⁻¹ : R) =
      (q : R) ^ 3 * (↑u⁻¹ : R) := by
  have hd_eq : (d : R) = (a : R) * (u : R) * (↑q⁻¹ : R) ^ 2 := by
    rw [hd, hu]
    linear_combination -(a : R) * ((q : R) * (↑q⁻¹ : R) + 1) * q.mul_inv
  have hd_inv : (↑d⁻¹ : R) = (↑a⁻¹ : R) * (↑u⁻¹ : R) * (q : R) ^ 2 := by
    symm
    apply Units.eq_inv_of_mul_eq_one_left
    rw [hd_eq]
    calc ((a : R) * (u : R) * (↑q⁻¹ : R) ^ 2) * ((↑a⁻¹ : R) * (↑u⁻¹ : R) * (q : R) ^ 2)
        = ((a : R) * (↑a⁻¹ : R)) * ((u : R) * (↑u⁻¹ : R)) * ((q : R) * (↑q⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [a.mul_inv, u.mul_inv, q.mul_inv]; ring
  simp only [ptrU, Rcheck, mul_zero, add_zero]
  rw [hd_inv]
  calc ((a : R) * (q : R)) * ((↑a⁻¹ : R) * (↑u⁻¹ : R) * (q : R) ^ 2)
      = ((a : R) * (↑a⁻¹ : R)) * ((q : R) ^ 3 * (↑u⁻¹ : R)) := by ring
    _ = (q : R) ^ 3 * (↑u⁻¹ : R) := by rw [a.mul_inv, one_mul]

/-- **Neutron = `q⁻²` × proton, for every scale.** Proton sector weight `a²b`, neutron `ab²`. -/
theorem nucleon_weight_ratio (q : Rˣ) (a : R) :
    a * (a * (↑q⁻¹ : R) ^ 2) ^ 2 = (↑q⁻¹ : R) ^ 2 * (a ^ 2 * (a * (↑q⁻¹ : R) ^ 2)) := by
  ring

/-- With `a + b = 1` and the framing factor `(1 + q²)³ q⁻³` of `def:mass-identity`, the proton
and neutron weights are `q` and `q⁻¹`. -/
theorem framed_unit_scale (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    let a := (q : R) ^ 2 * (↑u⁻¹ : R)
    let b := (↑u⁻¹ : R)
    a + b = 1 ∧ b = a * (↑q⁻¹ : R) ^ 2 ∧
      (1 + (q : R) ^ 2) ^ 3 * (↑q⁻¹ : R) ^ 3 * (a ^ 2 * b) = (q : R) ∧
      (1 + (q : R) ^ 2) ^ 3 * (↑q⁻¹ : R) ^ 3 * (a * b ^ 2) = (↑q⁻¹ : R) := by
  have hu' : 1 + (q : R) ^ 2 = (u : R) := by linear_combination -hu
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc (q : R) ^ 2 * (↑u⁻¹ : R) + (↑u⁻¹ : R)
        = ((q : R) ^ 2 + 1) * (↑u⁻¹ : R) := by ring
      _ = (u : R) * (↑u⁻¹ : R) := by rw [← hu]
      _ = 1 := u.mul_inv
  · linear_combination -(↑u⁻¹ : R) * ((q : R) * (↑q⁻¹ : R) + 1) * q.mul_inv
  · rw [hu']
    calc (u : R) ^ 3 * (↑q⁻¹ : R) ^ 3 * (((q : R) ^ 2 * (↑u⁻¹ : R)) ^ 2 * (↑u⁻¹ : R))
        = ((u : R) * (↑u⁻¹ : R)) ^ 3 * ((q : R) * (↑q⁻¹ : R)) ^ 3 * (q : R) := by ring
      _ = (q : R) := by rw [u.mul_inv, q.mul_inv, one_pow, one_mul, one_mul]
  · rw [hu']
    calc (u : R) ^ 3 * (↑q⁻¹ : R) ^ 3 * (((q : R) ^ 2 * (↑u⁻¹ : R)) * (↑u⁻¹ : R) ^ 2)
        = ((u : R) * (↑u⁻¹ : R)) ^ 3 * ((q : R) * (↑q⁻¹ : R)) ^ 2 * (↑q⁻¹ : R) := by ring
      _ = (↑q⁻¹ : R) := by rw [u.mul_inv, q.mul_inv, one_pow, one_pow, one_mul, one_mul]

end QOU.MassTheory.MarkovPivotalNucleonWeights
