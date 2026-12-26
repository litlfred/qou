/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.RacahContiguous

/-!
# Tetrahedra with integer colours, where all quantum integers are invertible

A tetrahedron has vertices `0, 1, 2, 3` and an integer colour on each of its six edges.  Its value
`tet` is the Racah sum of the colours, and zero if a face has odd perimeter; it is then also zero
if a face violates the triangle inequality (`tet_eq_zero`).  A face has the weight `tri`, the
inverse of its theta network.

This file works in a ring in which every `[n]`, `n ≥ 1`, is a unit.  The results are used through
`MathlibExt.QuantumSixJ.QuantumCharacteristic`, which carries them to every commutative ring.

## Main results

* `tri_mul_tet_edge_zero`, `tri_mul_tet_up_up`, `tri_mul_tet_up_down`, `tri_mul_tet_down_up`,
  `tri_mul_tet_down_down`: a tetrahedron with an edge of colour `0` or `1` has one term, and times
  the weight of a face it is `1` or one quantum integer.
* `tet_up_up`, `tet_up_down`, `tet_down_up`, `tet_down_down`: the contiguous relations of the Racah
  sum, in terms of the colours.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 6 and 7.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R]

/-- Three colours form a face: even perimeter and the triangle inequalities. -/
def Adm (a b c : ℤ) : Prop := 2 ∣ a + b + c ∧ c ≤ a + b ∧ a ≤ b + c ∧ b ≤ a + c

/-- `[n]!` for `n : ℤ`; the value at negative `n` is never used. -/
def zFact (δ : R) (n : ℤ) : R := qFact δ n.toNat

/-- **The weight of a face**: the inverse of the theta network of its three colours,
`(-1) ^ s [m]! [n]! [p]! / [s + 1]!`, where `s` is half the perimeter and `m, n, p` are the
strand counts. -/
noncomputable def tri (δ : R) (a b c : ℤ) : R :=
  (-1) ^ ((a + b + c) / 2).toNat *
    (zFact δ ((a + b - c) / 2) * zFact δ ((b + c - a) / 2) * zFact δ ((a + c - b) / 2)) *
    rFact δ ((a + b + c) / 2 + 1)

/-- The value of the loop of colour `x`: `(-1) ^ x [x + 1]`. -/
def loopZ (δ : R) (x : ℤ) : R := (-1) ^ x.toNat * zInt δ (x + 1)

/-- **The Racah sum of a tetrahedron** with colour `eᵢⱼ` on the edge from `i` to `j`; zero if a
face has odd perimeter. -/
noncomputable def tet (δ : R) (e01 e02 e03 e12 e13 e23 : ℤ) : R :=
  if 2 ∣ e01 + e02 + e12 ∧ 2 ∣ e01 + e03 + e13 ∧ 2 ∣ e02 + e03 + e23 then
    rSum δ ((e01 + e02 + e12) / 2) ((e01 + e03 + e13) / 2) ((e02 + e03 + e23) / 2)
      ((e01 + e02 + e12) / 2 + (e01 + e03 + e13) / 2 + (e02 + e03 + e23) / 2 - e01 - e02 - e03)
      ((e01 + e02 + e12) / 2 + (e01 + e03 + e13) / 2 - e01)
      ((e01 + e02 + e12) / 2 + (e02 + e03 + e23) / 2 - e02)
      ((e01 + e03 + e13) / 2 + (e02 + e03 + e23) / 2 - e03)
  else 0

variable {δ : R}

/-- The value of a tetrahedron from its half perimeters. -/
theorem tet_eq {e01 e02 e03 e12 e13 e23 α A B : ℤ} (h1 : e01 + e02 + e12 = 2 * α)
    (h2 : e01 + e03 + e13 = 2 * A) (h3 : e02 + e03 + e23 = 2 * B) :
    tet δ e01 e02 e03 e12 e13 e23 =
      rSum δ α A B (α + A + B - e01 - e02 - e03) (α + A - e01) (α + B - e02) (A + B - e03) := by
  have k : ∀ z : ℤ, 2 * z / 2 = z := fun z => by omega
  rw [tet, if_pos ⟨⟨α, h1⟩, ⟨A, h2⟩, ⟨B, h3⟩⟩, h1, h2, h3, k, k, k]

theorem rSum_perm₁ (α A B C P Q S : ℤ) : rSum δ α A B C P Q S = rSum δ α A C B P S Q := by
  simp only [rSum, show P + Q + S = P + S + Q by ring]
  exact sum_congr rfl fun s _ => by simp only [rTerm]; ring

/-- The value of a tetrahedron from its half perimeters, with the faces in the order used by the
contiguous relations. -/
theorem tet_eq' {e01 e02 e03 e12 e13 e23 α A B C : ℤ} (h1 : e01 + e02 + e12 = 2 * α)
    (h2 : e01 + e03 + e13 = 2 * A) (h3 : e12 + e13 + e23 = 2 * B) (h4 : e02 + e03 + e23 = 2 * C) :
    tet δ e01 e02 e03 e12 e13 e23 =
      rSum δ α A B C (α + A - e01) (α + B - e12) (A + B - e13) := by
  rw [tet_eq h1 h2 h4, rSum_perm₁]
  congr 1 <;> omega

/-- **A tetrahedron with a bad face is zero.** -/
theorem tet_eq_zero {e01 e02 e03 e12 e13 e23 : ℤ}
    (h : ¬(Adm e01 e02 e12 ∧ Adm e01 e03 e13 ∧ Adm e02 e03 e23 ∧ Adm e12 e13 e23)) :
    tet δ e01 e02 e03 e12 e13 e23 = 0 := by
  by_cases hp : 2 ∣ e01 + e02 + e12 ∧ 2 ∣ e01 + e03 + e13 ∧ 2 ∣ e02 + e03 + e23
  · obtain ⟨⟨α, h1⟩, ⟨A, h2⟩, ⟨B, h3⟩⟩ := hp
    rw [tet_eq h1 h2 h3]
    refine rSum_eq_zero ?_
    unfold Adm at h
    omega
  · rw [tet, if_neg hp]

theorem rSum_perm₂ (α A B C P Q S : ℤ) : rSum δ α A B C P Q S = rSum δ α B A C Q P S := by
  simp only [rSum, show P + Q + S = Q + P + S by ring]
  exact sum_congr rfl fun s _ => by simp only [rTerm]; ring

theorem rSum_perm₃ (α A B C P Q S : ℤ) : rSum δ α A B C P Q S = rSum δ A α B C P S Q := by
  simp only [rSum, show P + Q + S = P + S + Q by ring]
  exact sum_congr rfl fun s _ => by simp only [rTerm]; ring

/-- Exchange of the last two vertices. -/
theorem tet_swap (e01 e02 e03 e12 e13 e23 : ℤ) :
    tet δ e01 e02 e03 e12 e13 e23 = tet δ e01 e03 e02 e13 e12 e23 := by
  by_cases hp : 2 ∣ e01 + e02 + e12 ∧ 2 ∣ e01 + e03 + e13 ∧ 2 ∣ e02 + e03 + e23
  · obtain ⟨⟨α, h1⟩, ⟨A, h2⟩, ⟨B, h3⟩⟩ := hp
    rw [tet_eq h1 h2 h3, tet_eq h2 h1 (show e03 + e02 + e23 = 2 * B by omega), rSum_perm₃]
    congr 1 <;> omega
  · rw [tet, if_neg hp, tet, if_neg (by omega)]

/-- Exchange of the second and third vertex. -/
theorem tet_swap' (e01 e02 e03 e12 e13 e23 : ℤ) :
    tet δ e01 e02 e03 e12 e13 e23 = tet δ e02 e01 e03 e12 e23 e13 := by
  by_cases hp : 2 ∣ e01 + e02 + e12 ∧ 2 ∣ e01 + e03 + e13 ∧ 2 ∣ e02 + e03 + e23
  · obtain ⟨⟨α, h1⟩, ⟨A, h2⟩, ⟨B, h3⟩⟩ := hp
    rw [tet_eq h1 h2 h3, tet_eq (show e02 + e01 + e12 = 2 * α by omega) h3 h2, rSum_perm₂]
    congr 1 <;> omega
  · rw [tet, if_neg hp, tet, if_neg (by omega)]

theorem tri_swap (a b c : ℤ) : tri δ a b c = tri δ b a c := by
  simp only [tri, show a + b + c = b + a + c by ring, show a + b - c = b + a - c by ring]
  ring

theorem tri_swap' (a b c : ℤ) : tri δ a b c = tri δ a c b := by
  simp only [tri, show a + b + c = a + c + b by ring, show b + c - a = c + b - a by ring]
  ring

/-! ## Tetrahedra with an edge of colour zero or one -/

section
variable (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1)))
include hu

theorem zFact_mul_rFact {n : ℤ} (h : 0 ≤ n) : zFact δ n * rFact δ n = 1 := by
  obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le h
  exact qFact_mul_rFact hu k

theorem zFact_mul_rFact_pred {n : ℤ} (h : 0 ≤ n) : zFact δ n * rFact δ (n - 1) = zInt δ n := by
  rw [rFact_pred hu]
  linear_combination zInt δ n * zFact_mul_rFact hu h

theorem zFact_succ_mul_rFact {n : ℤ} (h : 0 ≤ n + 1) :
    zFact δ (n + 1) * rFact δ n = zInt δ (n + 1) := by
  have := zFact_mul_rFact_pred hu (n := n + 1) h
  rwa [add_sub_cancel_right] at this

end

theorem neg_one_pow_mul_self (n : ℕ) : ((-1 : R) ^ n) * (-1) ^ n = 1 := by
  rw [← mul_pow]; simp

/-- The value of `tri` from the half perimeter. -/
theorem tri_eq {a b c s : ℤ} (h : a + b + c = 2 * s) : tri δ a b c =
    (-1) ^ s.toNat * (zFact δ (s - c) * zFact δ (s - a) * zFact δ (s - b)) * rFact δ (s + 1) := by
  rw [tri, show (a + b + c) / 2 = s by omega, show (a + b - c) / 2 = s - c by omega,
    show (b + c - a) / 2 = s - a by omega, show (a + c - b) / 2 = s - b by omega]

section
variable (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1)))
include hu

/-- Both colours go up along the edge of colour one. -/
theorem tri_mul_tet_up_up {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 0 ≤ i)
    (h : Adm x (i + 1) (j + 1)) :
    tri δ x (i + 1) (j + 1) * tet δ x (i + 1) i (j + 1) j 1 = zInt δ (a - x + 1) := by
  unfold Adm at h
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a + 1 = n := ⟨(a + 1).toNat, by omega⟩
  rw [tri_eq (s := a + 1) (by omega),
    tet_eq (α := a + 1) (A := a) (B := i + 1) (by omega) (by omega) (by omega),
    rSum_eq_single (s := n) (by omega) (by omega), rTerm, hn, Int.toNat_natCast,
    show (n : ℤ) - n = 0 by ring, show (n : ℤ) - a = 1 by omega,
    show (n : ℤ) - (n + a + (i + 1) - x - (i + 1) - i) = n - (j + 1) by omega,
    show (n : ℤ) + a - x - n = n - x - 1 by omega, show (n : ℤ) + (i + 1) - (i + 1) - n = 0 by ring,
    show a + (i + 1) - i - (n : ℤ) = 0 by omega, rFact_zero]
  have e1 := zFact_mul_rFact hu (n := n - (j + 1)) (by omega)
  have e2 := zFact_mul_rFact hu (n := n - (i + 1)) (by omega)
  have e3 := zFact_mul_rFact_pred hu (n := n - x) (by omega)
  have e4 := qFact_mul_rFact hu (n + 1)
  have e5 : rFact δ 1 = 1 := by simpa using qFact_mul_rFact hu 1
  have e6 := neg_one_pow_mul_self (R := R) n
  push_cast at e4
  rw [e5, show a - x + 1 = n - x by omega, ← e3]
  linear_combination
    (zFact δ (n - (j + 1)) * rFact δ (n - (j + 1)) * (zFact δ (n - (i + 1)) * rFact δ (n - (i + 1)))
      * (zFact δ (n - x) * rFact δ (n - x - 1)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e6
    + (zFact δ (n - (i + 1)) * rFact δ (n - (i + 1)) * (zFact δ (n - x) * rFact δ (n - x - 1))
      * (qFact δ (n + 1) * rFact δ (n + 1))) * e1
    + ((zFact δ (n - x) * rFact δ (n - x - 1)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e2
    + (zFact δ (n - x) * rFact δ (n - x - 1)) * e4

/-- The first colour goes up and the second goes down along the edge of colour one. -/
theorem tri_mul_tet_up_down {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 0 ≤ i)
    (h : Adm x (i + 1) (j - 1)) :
    tri δ x (i + 1) (j - 1) * tet δ x (i + 1) i (j - 1) j 1 = zInt δ (a - j + 1) := by
  unfold Adm at h
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a = n := ⟨a.toNat, by omega⟩
  subst hn
  rw [tri_eq (s := n) (by omega),
    tet_eq (α := n) (A := n) (B := i + 1) (by omega) (by omega) (by omega),
    rSum_eq_single (s := n) (by omega) (by omega), rTerm, Int.toNat_natCast,
    show (n : ℤ) - n = 0 by ring,
    show (n : ℤ) - (n + n + (i + 1) - x - (i + 1) - i) = n - j by omega,
    show (n : ℤ) + n - x - n = n - x by omega, show (n : ℤ) + (i + 1) - (i + 1) - n = 0 by ring,
    show n + (i + 1) - i - (n : ℤ) = 1 by omega, rFact_zero]
  have e1 := zFact_mul_rFact hu (n := n - x) (by omega)
  have e2 := zFact_mul_rFact hu (n := n - (i + 1)) (by omega)
  have e3 := zFact_succ_mul_rFact hu (n := n - j) (by omega)
  have e4 := qFact_mul_rFact hu (n + 1)
  have e5 : rFact δ 1 = 1 := by simpa using qFact_mul_rFact hu 1
  have e6 := neg_one_pow_mul_self (R := R) n
  push_cast at e4
  rw [e5, ← e3, show (n : ℤ) - (j - 1) = n - j + 1 by ring]
  linear_combination
    (zFact δ (n - x) * rFact δ (n - x) * (zFact δ (n - (i + 1)) * rFact δ (n - (i + 1)))
      * (zFact δ (n - j + 1) * rFact δ (n - j)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e6
    + (zFact δ (n - (i + 1)) * rFact δ (n - (i + 1)) * (zFact δ (n - j + 1) * rFact δ (n - j))
      * (qFact δ (n + 1) * rFact δ (n + 1))) * e1
    + ((zFact δ (n - j + 1) * rFact δ (n - j)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e2
    + (zFact δ (n - j + 1) * rFact δ (n - j)) * e4

/-- The first colour goes down and the second goes up along the edge of colour one. -/
theorem tri_mul_tet_down_up {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 1 ≤ i)
    (h : Adm x (i - 1) (j + 1)) :
    tri δ x (i - 1) (j + 1) * tet δ x (i - 1) i (j + 1) j 1 = zInt δ (a - i + 1) := by
  unfold Adm at h
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a = n := ⟨a.toNat, by omega⟩
  subst hn
  rw [tri_eq (s := n) (by omega),
    tet_eq (α := n) (A := n) (B := i) (by omega) (by omega) (by omega),
    rSum_eq_single (s := n) (by omega) (by omega), rTerm, Int.toNat_natCast,
    show (n : ℤ) - n = 0 by ring,
    show (n : ℤ) - (n + n + i - x - (i - 1) - i) = n - (j + 1) by omega,
    show (n : ℤ) + n - x - n = n - x by omega, show (n : ℤ) + i - (i - 1) - n = 1 by ring,
    show n + i - i - (n : ℤ) = 0 by omega, rFact_zero]
  have e1 := zFact_mul_rFact hu (n := n - x) (by omega)
  have e2 := zFact_mul_rFact hu (n := n - (j + 1)) (by omega)
  have e3 := zFact_succ_mul_rFact hu (n := n - i) (by omega)
  have e4 := qFact_mul_rFact hu (n + 1)
  have e5 : rFact δ 1 = 1 := by simpa using qFact_mul_rFact hu 1
  have e6 := neg_one_pow_mul_self (R := R) n
  push_cast at e4
  rw [e5, ← e3, show (n : ℤ) - (i - 1) = n - i + 1 by ring]
  linear_combination
    (zFact δ (n - x) * rFact δ (n - x) * (zFact δ (n - (j + 1)) * rFact δ (n - (j + 1)))
      * (zFact δ (n - i + 1) * rFact δ (n - i)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e6
    + (zFact δ (n - (j + 1)) * rFact δ (n - (j + 1)) * (zFact δ (n - i + 1) * rFact δ (n - i))
      * (qFact δ (n + 1) * rFact δ (n + 1))) * e1
    + ((zFact δ (n - i + 1) * rFact δ (n - i)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e2
    + (zFact δ (n - i + 1) * rFact δ (n - i)) * e4

/-- Both colours go down along the edge of colour one. -/
theorem tri_mul_tet_down_down {x i j a : ℤ} (hx : x + i + j = 2 * a) (hi : 1 ≤ i)
    (h : Adm x (i - 1) (j - 1)) :
    tri δ x (i - 1) (j - 1) * tet δ x (i - 1) i (j - 1) j 1 = -zInt δ (a + 1) := by
  unfold Adm at h
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a = n + 1 := ⟨(a - 1).toNat, by omega⟩
  subst hn
  rw [tri_eq (s := n) (by omega),
    tet_eq (α := n) (A := n + 1) (B := i) (by omega) (by omega) (by omega),
    rSum_eq_single (s := n + 1) (by push_cast; omega) (by push_cast; omega), rTerm,
    Int.toNat_natCast]
  push_cast
  rw [show (n : ℤ) + 1 - n = 1 by ring, show (n : ℤ) + 1 - (n + 1) = 0 by ring,
    show (n : ℤ) + 1 - i = n - (i - 1) by ring,
    show (n : ℤ) + 1 - (n + (n + 1) + i - x - (i - 1) - i) = n - (j - 1) by omega,
    show (n : ℤ) + (n + 1) - x - (n + 1) = n - x by omega,
    show (n : ℤ) + i - (i - 1) - (n + 1) = 0 by ring,
    show (n : ℤ) + 1 + i - i - (n + 1) = 0 by ring, rFact_zero]
  have e1 := zFact_mul_rFact hu (n := n - x) (by omega)
  have e2 := zFact_mul_rFact hu (n := n - (i - 1)) (by omega)
  have e3 := zFact_mul_rFact hu (n := n - (j - 1)) (by omega)
  have e4 := qFact_mul_rFact hu (n + 1)
  have e5 : rFact δ 1 = 1 := by simpa using qFact_mul_rFact hu 1
  have e6 := neg_one_pow_mul_self (R := R) n
  have e7 : qFact δ (n + 1 + 1) = qFact δ (n + 1) * zInt δ (n + 1 + 1) := by
    rw [qFact_succ]; rfl
  push_cast at e4
  rw [e5, e7, pow_succ]
  linear_combination -zInt δ (n + 1 + 1) * (
    (zFact δ (n - x) * rFact δ (n - x) * (zFact δ (n - (i - 1)) * rFact δ (n - (i - 1)))
      * (zFact δ (n - (j - 1)) * rFact δ (n - (j - 1))) * (qFact δ (n + 1) * rFact δ (n + 1))) * e6
    + (zFact δ (n - (i - 1)) * rFact δ (n - (i - 1))
      * (zFact δ (n - (j - 1)) * rFact δ (n - (j - 1))) * (qFact δ (n + 1) * rFact δ (n + 1))) * e1
    + (zFact δ (n - (j - 1)) * rFact δ (n - (j - 1)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e2
    + (qFact δ (n + 1) * rFact δ (n + 1)) * e3 + e4)

/-- A tetrahedron with an edge of colour zero is the inverse of a face. -/
theorem tri_mul_tet_edge_zero {x i j : ℤ} (h : Adm x i j) :
    tri δ x i j * tet δ x i i j j 0 = 1 := by
  unfold Adm at h
  obtain ⟨a, ha⟩ := h.1
  obtain ⟨n, hn⟩ : ∃ n : ℕ, a = n := ⟨a.toNat, by omega⟩
  subst hn
  rw [tri_eq (s := n) (by omega),
    tet_eq (α := n) (A := n) (B := i) (by omega) (by omega) (by omega),
    rSum_eq_single (s := n) (by omega) (by omega), rTerm, Int.toNat_natCast,
    show (n : ℤ) - n = 0 by ring, show (n : ℤ) - (n + n + i - x - i - i) = n - j by omega,
    show (n : ℤ) + n - x - n = n - x by omega, show (n : ℤ) + i - i - n = 0 by ring, rFact_zero]
  have e1 := zFact_mul_rFact hu (n := n - x) (by omega)
  have e2 := zFact_mul_rFact hu (n := n - i) (by omega)
  have e3 := zFact_mul_rFact hu (n := n - j) (by omega)
  have e4 := qFact_mul_rFact hu (n + 1)
  have e6 := neg_one_pow_mul_self (R := R) n
  push_cast at e4
  linear_combination
    (zFact δ (n - x) * rFact δ (n - x) * (zFact δ (n - i) * rFact δ (n - i))
      * (zFact δ (n - j) * rFact δ (n - j)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e6
    + (zFact δ (n - i) * rFact δ (n - i)
      * (zFact δ (n - j) * rFact δ (n - j)) * (qFact δ (n + 1) * rFact δ (n + 1))) * e1
    + (zFact δ (n - j) * rFact δ (n - j) * (qFact δ (n + 1) * rFact δ (n + 1))) * e2
    + (qFact δ (n + 1) * rFact δ (n + 1)) * e3 + e4

/-! ## The contiguous relations, for the colours of a tetrahedron -/

variable {c01 c02 c04 c12 c14 c24 α A B C : ℤ}

/-- The colours `03` and `23` go up from the colours `04` and `24`. -/
theorem tet_up_up (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hA : 0 ≤ A) :
    zInt δ (c14 + 1) * (-zInt δ (C + 2)) * tet δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c01 + 1) * zInt δ (B - c12 + 1) *
          tet δ c01 c02 (c04 + 1) c12 (c14 + 1) (c24 + 1) -
        zInt δ (A - c14 + 1) * zInt δ (B - c14 + 1) *
          tet δ c01 c02 (c04 + 1) c12 (c14 - 1) (c24 + 1) := by
  have t0 := tet_eq' (δ := δ) h1 h2 h3 h4
  have ec : A + B - (A + B - c14) + 1 = c14 + 1 := by ring
  have r := rSum_up_up hu (α := α) (A := A) (B := B) (C := C) (P := α + A - c01)
    (Q := α + B - c12) (S := A + B - c14) hA (by omega)
  have t1 : tet δ c01 c02 (c04 + 1) c12 (c14 + 1) (c24 + 1) = rSum δ α (A + 1) (B + 1) (C + 1)
      (α + A - c01 + 1) (α + B - c12 + 1) (A + B - c14 + 1) :=
    (tet_eq' (α := α) (A := A + 1) (B := B + 1) (C := C + 1) (by omega) (by omega) (by omega)
      (by omega)).trans (by congr 1 <;> omega)
  have t2 : tet δ c01 c02 (c04 + 1) c12 (c14 - 1) (c24 + 1) = rSum δ α A B (C + 1)
      (α + A - c01) (α + B - c12) (A + B - c14 + 1) :=
    (tet_eq' (α := α) (A := A) (B := B) (C := C + 1) (by omega) (by omega) (by omega)
      (by omega)).trans (by congr 1; omega)
  rw [ec, show A + B - c14 - A + 1 = B - c14 + 1 by ring,
    show A + B - c14 - B + 1 = A - c14 + 1 by ring, show α + A - c01 - α + 1 = A - c01 + 1 by ring,
    show α + B - c12 - α + 1 = B - c12 + 1 by ring] at r
  rw [t0, t1, t2]
  linear_combination -r

/-- The colour `03` goes up and `23` goes down. -/
theorem tet_up_down (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hα : 0 ≤ α) :
    zInt δ (c14 + 1) * zInt δ (C - c04) * tet δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c01 + 1) * zInt δ (B - c24 + 1) *
          tet δ c01 c02 (c04 + 1) c12 (c14 + 1) (c24 - 1) -
        zInt δ (A - c14 + 1) * (-zInt δ (B + 1)) *
          tet δ c01 c02 (c04 + 1) c12 (c14 - 1) (c24 - 1) := by
  have t0 := tet_eq' (δ := δ) h1 h2 h3 h4
  have ec : A + B - (A + B - c14) + 1 = c14 + 1 := by ring
  have r := rSum_up_down hu (α := α) (A := A) (B := B) (C := C) (P := α + A - c01)
    (Q := α + B - c12) (S := A + B - c14) hα (by omega)
  have t1 : tet δ c01 c02 (c04 + 1) c12 (c14 + 1) (c24 - 1) = rSum δ α (A + 1) B C
      (α + A - c01 + 1) (α + B - c12) (A + B - c14) :=
    (tet_eq' (α := α) (A := A + 1) (B := B) (C := C) (by omega) (by omega) (by omega)
      (by omega)).trans (by congr 1 <;> omega)
  have t2 : tet δ c01 c02 (c04 + 1) c12 (c14 - 1) (c24 - 1) = rSum δ α A (B - 1) C
      (α + A - c01) (α + B - c12 - 1) (A + B - c14) :=
    (tet_eq' (α := α) (A := A) (B := B - 1) (C := C) (by omega) (by omega) (by omega)
      (by omega)).trans (by congr 1 <;> omega)
  rw [ec, show α + B - c12 - A = C - c04 by omega,
    show A + B - c14 - B + 1 = A - c14 + 1 by ring, show α + A - c01 - α + 1 = A - c01 + 1 by ring,
    show α + A - c01 - C + 1 = B - c24 + 1 by omega] at r
  rw [t0, t1, t2]
  linear_combination r

/-- The colour `03` goes down and `23` goes up. -/
theorem tet_down_up (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hα : 0 ≤ α) :
    zInt δ (c14 + 1) * zInt δ (C - c24) * tet δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c04 + 1) * zInt δ (B - c12 + 1) *
          tet δ c01 c02 (c04 - 1) c12 (c14 + 1) (c24 + 1) -
        (-zInt δ (A + 1)) * zInt δ (B - c14 + 1) *
          tet δ c01 c02 (c04 - 1) c12 (c14 - 1) (c24 + 1) := by
  have t0 := tet_eq' (δ := δ) h1 h2 h3 h4
  have r := rSum_up_down hu (α := α) (A := B) (B := A) (C := C) (P := α + B - c12)
    (Q := α + A - c01) (S := A + B - c14) hα (by omega)
  have t1 : tet δ c01 c02 (c04 - 1) c12 (c14 + 1) (c24 + 1) = rSum δ α (B + 1) A C
      (α + B - c12 + 1) (α + A - c01) (A + B - c14) :=
    ((tet_eq' (α := α) (A := A) (B := B + 1) (C := C) (by omega) (by omega) (by omega)
      (by omega)).trans (rSum_perm₂ _ _ _ _ _ _ _)).trans (by congr 1 <;> omega)
  have t2 : tet δ c01 c02 (c04 - 1) c12 (c14 - 1) (c24 + 1) = rSum δ α B (A - 1) C
      (α + B - c12) (α + A - c01 - 1) (A + B - c14) :=
    ((tet_eq' (α := α) (A := A - 1) (B := B) (C := C) (by omega) (by omega) (by omega)
      (by omega)).trans (rSum_perm₂ _ _ _ _ _ _ _)).trans (by congr 1 <;> omega)
  rw [show B + A - (A + B - c14) + 1 = c14 + 1 by ring, show α + A - c01 - B = C - c24 by omega,
    show A + B - c14 - A + 1 = B - c14 + 1 by ring, show α + B - c12 - α + 1 = B - c12 + 1 by ring,
    show α + B - c12 - C + 1 = A - c04 + 1 by omega] at r
  rw [t0, t1, t2, rSum_perm₂]
  linear_combination r

/-- The colours `03` and `23` go down. -/
theorem tet_down_down (h1 : c01 + c02 + c12 = 2 * α) (h2 : c01 + c04 + c14 = 2 * A)
    (h3 : c12 + c14 + c24 = 2 * B) (h4 : c02 + c04 + c24 = 2 * C) (hα : 0 ≤ α) :
    zInt δ (c14 + 1) * zInt δ (C - c02) * tet δ c01 c02 c04 c12 c14 c24 =
      zInt δ (A - c04 + 1) * zInt δ (B - c24 + 1) *
          tet δ c01 c02 (c04 - 1) c12 (c14 + 1) (c24 - 1) -
        (-zInt δ (A + 1)) * (-zInt δ (B + 1)) *
          tet δ c01 c02 (c04 - 1) c12 (c14 - 1) (c24 - 1) := by
  have t0 := tet_eq' (δ := δ) h1 h2 h3 h4
  have ec : A + B - (A + B - c14) + 1 = c14 + 1 := by ring
  have r := rSum_down_down hu (α := α) (A := A) (B := B) (C := C) (P := α + A - c01)
    (Q := α + B - c12) (S := A + B - c14) hα (by omega)
  have t1 : tet δ c01 c02 (c04 - 1) c12 (c14 + 1) (c24 - 1) = rSum δ α A B (C - 1)
      (α + A - c01) (α + B - c12) (A + B - c14 - 1) :=
    (tet_eq' (α := α) (A := A) (B := B) (C := C - 1) (by omega) (by omega) (by omega)
      (by omega)).trans (by congr 1; omega)
  have t2 : tet δ c01 c02 (c04 - 1) c12 (c14 - 1) (c24 - 1) = rSum δ α (A - 1) (B - 1) (C - 1)
      (α + A - c01 - 1) (α + B - c12 - 1) (A + B - c14 - 1) :=
    (tet_eq' (α := α) (A := A - 1) (B := B - 1) (C := C - 1) (by omega) (by omega) (by omega)
      (by omega)).trans (by congr 1 <;> omega)
  rw [ec, show A + B - c14 - α = C - c02 by omega,
    show α + B - c12 - C + 1 = A - c04 + 1 by omega,
    show α + A - c01 - C + 1 = B - c24 + 1 by omega] at r
  rw [t0, t1, t2]
  linear_combination r

end

end MathlibExt.QuantumSixJ
