/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic

/-!
# The Galois action on `q` and the odd elements of `S₅`: the same swap

Owner, 2026-12-07: *"Is there galois action? Should be equivalent."* Audit:
`docs/audits/2026-12-07-podles-bring-galois-connection.md` §4.

## Quantum side (root of unity)

Let `q` be a root of the tenth cyclotomic polynomial `Φ₁₀(q) = q⁴ − q³ + q² − q + 1` (for
example `q = e^{iπ/5}`, level 3, Fibonacci) in any commutative ring, with inverse `qi`. Then

* `cyclotomic_ten_pow_three`: `q³` is again a root (the Galois automorphism `q ↦ q³` of `ℚ(ζ₁₀)`);
* `qdim_golden`: the quantum dimension `d = [2]_q = q + q⁻¹` satisfies `d² = d + 1`;
* `qdim_galois_sum`: `[2]_q + [2]_{q³} = 1`. So `q ↦ q³` acts on `[2]_q` as `φ ↦ 1 − φ`, the
  `√5 ↦ −√5` swap (the corpus's `DegreeFiveForcing.fib_galois_swap`,
  `DegreeThreeFromQuadric.fib_galois_twin_negative`).

## Group side (icosahedral)

With `c = (0 1 2 3 4)` and `τ : i ↦ 2i` (the 4-cycle `(1 2 4 3)`):

* `tau_conj`: `τ c τ⁻¹ = c²`, and `tau_odd`: `τ` is odd;
* `conj_to_sq_odd`: **every** `g ∈ S₅` with `g c g⁻¹ = c²` is odd. So `c` and `c²` lie in different
  `A₅`-classes, which an odd element swaps.

## The equivalence

The 3-dimensional icosahedral character takes the value `φ = 1 + 2 cos(2π/5)` on the class of `c`
and `1 − φ` on the class of `c²` (cited: the character table of `A₅`). At `q = e^{iπ/5}`,
`[2]_q = φ` and `[2]_{q³} = 1 − φ`. So, on that character, **the Galois automorphism `q ↦ q³`
acts exactly as conjugation by an odd permutation**: both exchange the two 5-cycle classes. On
Bring's quaternion cone the odd permutations are the orientation-reversing symmetries
(`BringConeTwoIAction.twist_det_eq_sign`).

Scope and labels. The arithmetic and the group facts are Derived. Reading the root-of-unity `q`
(a fusion-category parameter) and the classical icosahedral `A₅` (which acts on `SU(2)` only at
`q = 1`) as the same symmetry is a **Reading**: at generic `q` the binary icosahedral group is not
a quantum subgroup of `SU_q(2)` (Podleś, CMP 170 (1995) 1), and at roots of unity it survives
only as a module category (Kirillov–Ostrik 2002; Ocneanu). No measured value enters.
-/

namespace QOU.QuantumGroup.GaloisOuterSwap

section Quantum

/-! Over any commutative ring, with `qi` an inverse of `q` (so no field is needed). -/

variable {R : Type*} [CommRing R] {q qi : R}

/-- `q ↦ q³` preserves the roots of `Φ₁₀`. -/
theorem cyclotomic_ten_pow_three (hq : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0) :
    (q ^ 3) ^ 4 - (q ^ 3) ^ 3 + (q ^ 3) ^ 2 - q ^ 3 + 1 = 0 := by
  linear_combination (1 + q - q ^ 3 - q ^ 4 - q ^ 5 + q ^ 7 + q ^ 8) * hq

/-- `q⁵ = −1` on the roots of `Φ₁₀`. -/
theorem pow_five_eq_neg_one (hq : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0) : q ^ 5 = -1 := by
  linear_combination (q + 1) * hq

/-- The quantum dimension `[2]_q = q + q⁻¹` is golden. -/
theorem qdim_golden (hq : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0) (hi : q * qi = 1) :
    (q + qi) ^ 2 = (q + qi) + 1 := by
  linear_combination qi ^ 2 * hq +
    (-qi * q ^ 3 + qi * q ^ 2 - qi * q + qi - q ^ 2 + q + 1) * hi

/-- `q ↦ q³` sends `[2]_q` to `1 − [2]_q`: the `√5 ↦ −√5` swap (`qi³` inverts `q³`). -/
theorem qdim_galois_sum (hq : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0) (hi : q * qi = 1) :
    (q + qi) + (q ^ 3 + qi ^ 3) = 1 := by
  linear_combination qi ^ 3 * (q ^ 2 + q + 1) * hq +
    (-qi ^ 2 * q ^ 5 - qi ^ 2 * q ^ 3 + qi ^ 2 * q ^ 2 - qi ^ 2 * q - qi * q ^ 4 - qi * q ^ 2 +
      qi * q - qi - q ^ 3 - q + 1) * hi

/-- The two Galois-conjugate quantum dimensions differ unless `5 = 0`: `(d − d')² = 5`. -/
theorem qdim_galois_sub_sq (hq : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0) (hi : q * qi = 1) :
    ((q + qi) - (q ^ 3 + qi ^ 3)) ^ 2 = 5 := by
  have hs := qdim_galois_sum hq hi
  have hg := qdim_golden hq hi
  have : q ^ 3 + qi ^ 3 = 1 - (q + qi) := by linear_combination hs
  rw [this]; linear_combination 4 * hg

end Quantum

section Group

open Equiv

/-- The 5-cycle `(0 1 2 3 4)`. -/
def c5 : Perm (Fin 5) := finRotate 5

/-- Multiplication by 2 on `ℤ/5`: the 4-cycle `(1 2 4 3)`. -/
def tau : Perm (Fin 5) := swap 1 2 * swap 2 4 * swap 4 3

theorem tau_apply : tau 0 = 0 ∧ tau 1 = 2 ∧ tau 2 = 4 ∧ tau 3 = 1 ∧ tau 4 = 3 := by decide

theorem c5_even : Perm.sign c5 = 1 ∧ Perm.sign (c5 ^ 2) = 1 := by decide

theorem tau_conj : tau * c5 * tau⁻¹ = c5 ^ 2 := by decide

theorem tau_odd : Perm.sign tau = -1 := by decide

set_option maxRecDepth 100000 in
/-- Every element conjugating `c` to `c²` is odd: `c`, `c²` are not conjugate in `A₅`. -/
theorem conj_to_sq_odd : ∀ g : Perm (Fin 5), g * c5 = c5 ^ 2 * g → Perm.sign g = -1 := by
  decide

theorem not_conj_in_alternating (g : Perm (Fin 5)) (hg : Perm.sign g = 1) :
    g * c5 * g⁻¹ ≠ c5 ^ 2 := by
  intro h
  have : g * c5 = c5 ^ 2 * g := by rw [← h]; group
  have := conj_to_sq_odd g this
  rw [hg] at this; exact absurd this (by decide)

end Group

end QOU.QuantumGroup.GaloisOuterSwap
