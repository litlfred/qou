import QOU.BringsSurface.QuaternionConjugationOrientation
import QOU.StandardModel.BringTwistFlipsHypercharge

/-!
# The `S₅ × C₂` action on the quaternion cone, through `2I`

Bean `qou-h0zz` (owner card, 2026-12-04: "Build the action via 2I"). Question from
`QuaternionConjugationOrientation.lean`: does Bring's reflection `c` act on the cone
`ℍ = BringCone R` as conjugation `p ↦ p̄`, or as `L_w ∘ (p ↦ p̄)`? The second would make the
cone chirality `Γᵢ` the hypercharge sign.

## The action

* **`A₅` through `2I`.** `A₅` lifts to the binary icosahedral group `2I ⊂ ℍ` over `ℚ(√5)`. Let
  `σ` be the Galois automorphism `√5 ↦ −√5`. Then `g · p = g p σ(g)⁻¹` is the standard
  4-dimensional representation of `A₅` (the restriction of `std ⊗ sgn = H⁰(B, K)`), checked
  on characters: `trace_leftRight` gives `tr(p ↦ a p b) = 4 Re a Re b`, and
  `char_identity`, `char_order_two`, `char_order_three`, `char_order_five` evaluate it on the
  five classes of `A₅` to `4, 0, 1, −1, −1`, the character of `std`.
* **Odd elements of `S₅`** act on `std ⊗ sgn` with determinant `−1`
  (`twist_det_eq_sign`, checked on all 120 permutations in the basis `eⱼ − e₄`): they
  reverse the cone's orientation.
* **The reflection `c`** generates the central `C₂`. In the copies `[2,1,1,1]^±` of
  `prop:bring-reflection-parity` it acts by the scalar `±1`; in the reflection-odd copy, where
  the hypercharge sign lives (`prop:hypercharge-sign-is-bring-orientation`), it is `−1`.

## Answer

`c = −1` is **neither** conjugation **nor** `L_w ∘` conjugation. It has determinant `+1`
(`neg_one_det`), while both of those have determinant `−1` (`star_coord_det`,
`leftMul_star_det`), so `c_ne_star_type` separates them whenever `2 ≠ 0`. And `−1` commutes
with every `Γ_u` (`neg_comm_chiralGammaU`). So **the cone chirality grading cannot see the
reflection**, just as the unit tangent bundle cannot (`prop:braid-chirality-blind-to-hypercharge-sign`).
On the cone the orientation is reversed by the odd elements of `S₅`, not by `c`.

This is a scope-(a) negative: it concerns the cone carrying `H⁰(B, K)` with `c` central. It
does not exclude a cone on which `c` acts non-centrally.

Cited: the lift `A₅ → 2I ⊂ ℍ_{ℚ(√5)}` and the real parts of its elements
(`0, ±½, ±φ/2, ±1/(2φ)` by order); Conway–Smith, *On Quaternions and Octonions*, ch. 3.
Ring arithmetic only. No empirical value enters.
-/

namespace QOU.Tetraplectic

open Matrix

variable {R : Type*} [CommRing R]

/-- Coordinate matrix of right multiplication by `q`. -/
def rightMulMat (q : BringCone R) : Matrix (Fin 4) (Fin 4) R :=
  !![q.re, -q.imI, -q.imJ, -q.imK;
     q.imI, q.re, q.imK, -q.imJ;
     q.imJ, -q.imK, q.re, q.imI;
     q.imK, q.imJ, -q.imI, q.re]

theorem coord_rightMul (q p : BringCone R) : coord (p * q) = rightMulMat q *ᵥ coord p := by
  funext k
  fin_cases k <;> simp [coord, rightMulMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;>
    ring

/-- **Trace of `p ↦ a p b` is `4 Re a Re b`.** -/
theorem trace_leftRight (a b : BringCone R) :
    (leftMulMat a * rightMulMat b).trace = 4 * a.re * b.re := by
  simp [Matrix.trace, Fin.sum_univ_four, Matrix.mul_apply, leftMulMat, rightMulMat]
  ring

section Characters

variable {K : Type*} [CommRing K]

/-- Identity class: `4 · 1 · 1 = 4`. -/
theorem char_identity : 4 * (1 : K) * 1 = 4 := by ring

/-- Order 2 in `A₅` lifts to order 4 in `2I`, real part `0`. -/
theorem char_order_two (r : K) : 4 * 0 * r = 0 := by ring

/-- Order 3 lifts to real part `½` (or `−½` for the other lift; the sign cancels), fixed by
`σ`. Here `c = 1/2`. -/
theorem char_order_three (c : K) (h2 : 2 * c = 1) : 4 * c * c = 1 := by
  linear_combination (2 * c + 1) * h2

/-- Order 5: real parts `φ/2` and `σ(φ/2) = −1/(2φ)`, for either class (`φ ↔ −1/φ`).
Here `c = 1/2`, and `φ − 1 = 1/φ` by `φ² = φ + 1`. -/
theorem char_order_five (φ c : K) (hφ : φ ^ 2 = φ + 1) (h2 : 2 * c = 1) :
    4 * (φ * c) * (-(c * (φ - 1))) = -1 := by
  linear_combination (-4 * c ^ 2) * hφ - (2 * c + 1) * h2

end Characters

/-- The basis `eⱼ − e₄` of the traceless strand charges: the action `y ↦ y ∘ g⁻¹` has matrix
`M g k j = [g j = k] − [g 4 = k]`. -/
def permMat4 (g : Equiv.Perm (Fin 5)) : Matrix (Fin 4) (Fin 4) ℤ :=
  fun k j => (if g j.castSucc = k.castSucc then 1 else 0) - (if g 4 = k.castSucc then 1 else 0)

/-- The basis vector `eⱼ − e₄`. -/
def basisVec (j : Fin 4) : Fin 5 → ℤ := fun i => (if i = j.castSucc then 1 else 0) -
  (if i = 4 then 1 else 0)

/-- `permMat4` is the matrix of `y ↦ y ∘ g⁻¹` in the basis `eⱼ − e₄`. -/
theorem permMat4_spec : ∀ (g : Equiv.Perm (Fin 5)) (j : Fin 4) (i : Fin 5),
    basisVec j (g⁻¹ i) = ∑ k, permMat4 g k j * basisVec k i := by
  decide +kernel

/-- **On `std`, the determinant of `g` is its sign.** -/
theorem permMat4_det : ∀ g : Equiv.Perm (Fin 5),
    (permMat4 g).det = ((Equiv.Perm.sign g : ℤˣ) : ℤ) := by
  decide +kernel

/-- **On `std ⊗ sgn = H⁰(B, K)` too:** the twisted matrix `sgn(g) · M g` has determinant
`sgn(g)⁴ · sgn(g) = sgn(g)`. Odd elements reverse the cone's orientation. -/
theorem twist_det_eq_sign (g : Equiv.Perm (Fin 5)) :
    (((Equiv.Perm.sign g : ℤˣ) : ℤ) • permMat4 g).det = ((Equiv.Perm.sign g : ℤˣ) : ℤ) := by
  rw [Matrix.det_smul, permMat4_det, Fintype.card_fin]
  rcases Int.units_eq_one_or (Equiv.Perm.sign g) with h | h <;> rw [h] <;> norm_num

/-- `L_w ∘ conjugation` has determinant `−(N w)²`, so `−1` for a unit. -/
theorem leftMul_star_det (w : BringCone R) :
    (leftMulMat w * Matrix.diagonal ![1, -1, -1, -1]).det = -(Quaternion.normSq w) ^ 2 := by
  rw [Matrix.det_mul, leftMul_det, star_coord_det]; ring

/-- **The central reflection `c = −1` preserves orientation.** -/
theorem neg_one_det : (-1 : Matrix (Fin 4) (Fin 4) R).det = 1 := by
  rw [Matrix.det_neg, Matrix.det_one, Fintype.card_fin]; norm_num

/-- `−1` commutes with every chirality grading `Γ_u`. -/
theorem neg_comm_chiralGammaU (u p : BringCone R) :
    chiralGammaU u (-p) = -(chiralGammaU u p) := by
  simp [chiralGammaU, leftMul, reebM_i]

/-- **`c = −1` is neither conjugation nor `L_w ∘` conjugation** (for a unit `w`), when
`2 ≠ 0`: the determinants are `+1` against `−1`. -/
theorem c_ne_star_type (h2 : (2 : R) ≠ 0) (w : BringCone R) (hw : Quaternion.normSq w = 1) :
    (-1 : Matrix (Fin 4) (Fin 4) R) ≠ Matrix.diagonal ![1, -1, -1, -1] ∧
      (-1 : Matrix (Fin 4) (Fin 4) R) ≠ leftMulMat w * Matrix.diagonal ![1, -1, -1, -1] := by
  have hne : (1 : R) ≠ -1 := by
    intro h; apply h2; linear_combination h
  constructor
  · intro h; have := congrArg Matrix.det h; rw [neg_one_det, star_coord_det] at this
    exact hne this
  · intro h; have := congrArg Matrix.det h
    rw [neg_one_det, leftMul_star_det, hw] at this; exact hne (by simpa using this)

end QOU.Tetraplectic
