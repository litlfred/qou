import Mathlib.Tactic

/-!
# Lever-1 kernel trace τ — quantum-integer (bar-even) form + SL₂ transfer structure

The lever-1 binding kernel trace has the proved closed form (`Lever1Tau.tau_kernel_closed_form`)

    τ(q) = 3(3q⁴ + 8q² + 3) / (4q(q+1)²).

This file records three structural facts about the prolongation operator `M`
(`a_D^(n+2) = τ a_D^(n+1) − a_D^(n)`) over `[CommRing R]` (§7c):

1. `transfer_det_one` — over **any `CommRing R`**: the depth-2 transfer operator `(τ, -1; 1, 0)` has
   determinant `1`, so `M ∈ SL₂(R)`.
2. `tau_quantum_integer_form` / `tau_bar_even` — over **any `CommRing K` with `[Invertible (2 : K)]`**
   and units `(q u : Kˣ)` witnessing `(u : K) = q + 1`: `τ` collapses onto the quantum integer
   `[2]_q = q + q⁻¹` alone, `τ = 3(3[2]² + 2) · (4([2] + 2))⁻¹`, hence is bar-even `τ(q⁻¹) = τ(q)`.
3. `transfer_det_neg` — sign-invariance of the transfer determinant.

See `computations/substrate/z2bn_pf_monodromy_synthesis.py` and
`docs/audits/2026-06-25-z2bn-pf-monodromy-synthesis.md`.
-/

namespace QOU.Mass.TauQuantumInteger

/-- Depth-2 recurrence transfer operator `(a, b; c, d)` over `R`. -/
structure SL2Transfer (R : Type*) where
  a : R
  b : R
  c : R
  d : R

/-- Determinant `a d − b c` of a rank-2 transfer operator. -/
def det2 {R : Type*} [CommRing R] (M : SL2Transfer R) : R :=
  M.a * M.d - M.b * M.c

/-- The depth-2 prolongation transfer operator `(t, -1; 1, 0)`. -/
def transferOp {R : Type*} [CommRing R] (t : R) : SL2Transfer R :=
  ⟨t, -1, 1, 0⟩

/-- **`M ∈ SL₂(R)` over ANY commutative ring:** `det2 (transferOp t) = 1`. -/
theorem transfer_det_one {R : Type*} [CommRing R] (t : R) :
    det2 (transferOp t) = 1 := by
  unfold det2 transferOp
  ring

/-- Unit inverse `(q · u⁻²)` of `([2]_q + 2) = (q + 1)² · q⁻¹` for `(u : K) = q + 1`. -/
theorem qint2_add_two_mul_inv {K : Type*} [CommRing K] (q u : Kˣ)
    (hu : (u : K) = (q : K) + 1) :
    (((q : K) + (↑q⁻¹ : K)) + 2) * ((q : K) * (↑u⁻¹ : K) ^ 2) = 1 := by
  have h1 : (((q : K) + (↑q⁻¹ : K)) + 2) * (q : K) = (u : K) ^ 2 := by
    rw [hu]
    linear_combination q.mul_inv
  calc (((q : K) + (↑q⁻¹ : K)) + 2) * ((q : K) * (↑u⁻¹ : K) ^ 2)
      = ((((q : K) + (↑q⁻¹ : K)) + 2) * (q : K)) * (↑u⁻¹ : K) ^ 2 := by ring
    _ = ((u : K) * (↑u⁻¹ : K)) ^ 2 := by rw [h1]; ring
    _ = 1 := by rw [u.mul_inv, one_pow]

/-- **τ is a rational function of the quantum integer `[2]_q = q + q⁻¹` alone:**
`τ(q) = 3(3[2]² + 2) · (4([2] + 2))⁻¹`, over any `[CommRing K] [Invertible (2 : K)]`
with units `q u : Kˣ` (`(u : K) = q + 1`). -/
theorem tau_quantum_integer_form {K : Type*} [CommRing K] [Invertible (2 : K)]
    (q u : Kˣ) :
    3 * (3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) *
        (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K) ^ 2)
      = 3 * (3 * ((q : K) + (↑q⁻¹ : K)) ^ 2 + 2) *
          (⅟(2 : K) ^ 2 * ((q : K) * (↑u⁻¹ : K) ^ 2)) := by
  have hqi : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  have hnum :
      (3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) * (↑q⁻¹ : K) =
        (3 * ((q : K) + (↑q⁻¹ : K)) ^ 2 + 2) * (q : K) := by
    linear_combination (3 * (q : K) ^ 3 + 2 * (q : K) - 3 * (↑q⁻¹ : K)) * hqi
  calc 3 * (3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) *
        (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K) ^ 2)
      = 3 * ((3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) * (↑q⁻¹ : K)) *
          (⅟(2 : K) ^ 2 * (↑u⁻¹ : K) ^ 2) := by ring
    _ = 3 * (3 * ((q : K) + (↑q⁻¹ : K)) ^ 2 + 2) *
          (⅟(2 : K) ^ 2 * ((q : K) * (↑u⁻¹ : K) ^ 2)) := by rw [hnum]; ring

/-- **τ is bar-even: `τ(q⁻¹) = τ(q)`** over any `[CommRing K] [Invertible (2 : K)]`
(note `(q⁻¹ + 1)⁻¹ = q · u⁻¹` when `(u : K) = q + 1`). -/
theorem tau_bar_even {K : Type*} [CommRing K] [Invertible (2 : K)] (q u : Kˣ) :
    3 * (3 * (↑q⁻¹ : K) ^ 4 + 8 * (↑q⁻¹ : K) ^ 2 + 3) *
        (⅟(2 : K) ^ 2 * (q : K) * ((q : K) * (↑u⁻¹ : K)) ^ 2)
      = 3 * (3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) *
          (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K) ^ 2) := by
  have hqi : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  have hnum :
      (3 * (↑q⁻¹ : K) ^ 4 + 8 * (↑q⁻¹ : K) ^ 2 + 3) * (q : K) ^ 3 =
        (3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) * (↑q⁻¹ : K) := by
    linear_combination
      (3 * ((q : K) ^ 2 * (↑q⁻¹ : K) ^ 2 + (q : K) * (↑q⁻¹ : K) + 1) * (↑q⁻¹ : K) +
        8 * (q : K) ^ 2 * (↑q⁻¹ : K) -
        3 * (q : K) ^ 3) * hqi
  calc 3 * (3 * (↑q⁻¹ : K) ^ 4 + 8 * (↑q⁻¹ : K) ^ 2 + 3) *
        (⅟(2 : K) ^ 2 * (q : K) * ((q : K) * (↑u⁻¹ : K)) ^ 2)
      = 3 * ((3 * (↑q⁻¹ : K) ^ 4 + 8 * (↑q⁻¹ : K) ^ 2 + 3) * (q : K) ^ 3) *
          (⅟(2 : K) ^ 2 * (↑u⁻¹ : K) ^ 2) := by ring
    _ = 3 * (3 * (q : K) ^ 4 + 8 * (q : K) ^ 2 + 3) *
          (⅟(2 : K) ^ 2 * (↑q⁻¹ : K) * (↑u⁻¹ : K) ^ 2) := by rw [hnum]; ring

/-- **Sign-invariance of the transfer determinant.** -/
theorem transfer_det_neg {R : Type*} [CommRing R] (t : R) :
    det2 (transferOp (-t)) = det2 (transferOp t) := by
  rw [transfer_det_one (-t), transfer_det_one t]

end QOU.Mass.TauQuantumInteger
