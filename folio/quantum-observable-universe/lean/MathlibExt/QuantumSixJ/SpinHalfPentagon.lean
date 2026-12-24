/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.RacahContiguous

/-!
# Tetrahedra, faces, and the pentagon identity with one edge of colour one

A tetrahedron has vertices `0, 1, 2, 3` and an integer colour on each of its six edges.  Its value
`tet` is the Racah sum of the colours, and zero if a face has odd perimeter; it is then also zero
if a face violates the triangle inequality (`tet_eq_zero`).  A face has the weight `tri`, the
inverse of its theta network.

## Main results

* `pentagon_edge_one`: the pentagon identity for five vertices, when the edge between the last two
  has colour `1`.  Only two terms of the sum survive, and the identity is one of the three
  contiguous relations of the Racah sum.
* `pentagon_edge_zero`: the same when that edge has colour `0`; only one term survives.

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

/-! ## Tetrahedra with an edge of colour one -/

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

/-- The face with an edge of colour one, times its loop: the colour goes up. -/
theorem loopZ_mul_tri_up {j : ℤ} (hj : 0 ≤ j) :
    zInt δ (j + 1) * (loopZ δ (j + 1) * tri δ (j + 1) j 1) = 1 := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
  rw [tri_eq (s := n + 1) (by ring), loopZ, show ((n : ℤ) + 1).toNat = n + 1 by omega,
    show (n : ℤ) + 1 - 1 = n by ring, show (n : ℤ) + 1 - (n + 1) = 0 by ring,
    show (n : ℤ) + 1 - n = 1 by ring]
  have e1 := zFact_mul_rFact hu (n := (n : ℤ) + 1 + 1) (by omega)
  have e6 := neg_one_pow_mul_self (R := R) (n + 1)
  have e7 : zFact δ ((n : ℤ) + 1 + 1) = zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1) := by
    simp only [zFact, show ((n : ℤ) + 1 + 1).toNat = n + 1 + 1 by omega, Int.toNat_natCast,
      qFact_succ]
    rfl
  have z0 : zFact δ 0 = 1 := by simp [zFact]
  have z1 : zFact δ 1 = 1 := by simp [zFact]
  rw [e7] at e1
  rw [z0, z1]
  linear_combination e1 + (zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1)
    * rFact δ (n + 1 + 1)) * e6

/-- The face with an edge of colour one, times its loop: the colour goes down. -/
theorem loopZ_mul_tri_down {j : ℤ} (hj : 1 ≤ j) :
    zInt δ (j + 1) * (loopZ δ (j - 1) * tri δ (j - 1) j 1) = -1 := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, j = n + 1 := ⟨(j - 1).toNat, by omega⟩
  rw [tri_eq (s := n + 1) (by ring), loopZ, show ((n : ℤ) + 1 - 1).toNat = n by omega,
    show ((n : ℤ) + 1).toNat = n + 1 by omega,
    show (n : ℤ) + 1 - 1 = n by ring, show (n : ℤ) + 1 - (n + 1) = 0 by ring,
    show (n : ℤ) + 1 - n = 1 by ring]
  have e1 := zFact_mul_rFact hu (n := (n : ℤ) + 1 + 1) (by omega)
  have e6 := neg_one_pow_mul_self (R := R) n
  have e7 : zFact δ ((n : ℤ) + 1 + 1) = zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1) := by
    simp only [zFact, show ((n : ℤ) + 1 + 1).toNat = n + 1 + 1 by omega, Int.toNat_natCast,
      qFact_succ]
    rfl
  have z0 : zFact δ 0 = 1 := by simp [zFact]
  have z1 : zFact δ 1 = 1 := by simp [zFact]
  rw [e7] at e1
  rw [z0, z1, pow_succ]
  linear_combination -e1 - (zFact δ n * zInt δ (n + 1) * zInt δ (n + 1 + 1)
    * rFact δ (n + 1 + 1)) * e6

end

/-! ## The pentagon identity: the sum and the two sides -/

/-- One term of the pentagon sum for five vertices `0, …, 4`: the three tetrahedra that contain
the edge `13`, with the weights of the three faces and of the loop that contain it.  The colour of
the edge `13` is `x`. -/
noncomputable def pentTerm (δ : R) (c01 c02 c03 c04 c12 c14 c23 c24 c34 x : ℤ) : R :=
  loopZ δ x * (tri δ c01 c03 x * tri δ c12 x c23 * tri δ x c14 c34) *
    (tet δ c01 c02 c03 c12 x c23 * tet δ c01 c03 c04 x c14 c34 * tet δ c12 x c14 c23 c24 c34)

/-- The other side of the pentagon: the two tetrahedra that share the face `024`. -/
noncomputable def pentPair (δ : R) (c01 c02 c03 c04 c12 c14 c23 c24 c34 : ℤ) : R :=
  tri δ c02 c04 c24 * (tet δ c01 c02 c04 c12 c14 c24 * tet δ c02 c03 c04 c23 c24 c34)

/-- A term vanishes when one of the faces with the summation edge is bad. -/
theorem pentTerm_eq_zero {c01 c02 c03 c04 c12 c14 c23 c24 c34 x : ℤ}
    (h : ¬(Adm c01 c03 x ∧ Adm c12 x c23 ∧ Adm x c14 c34)) :
    pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 c34 x = 0 := by
  unfold pentTerm
  by_cases h1 : Adm c01 c03 x
  · by_cases h2 : Adm c12 x c23
    · rw [tet_eq_zero (e01 := c01) (e02 := c03) (e03 := c04) (by tauto)]; ring
    · rw [tet_eq_zero (e01 := c01) (e02 := c02) (e03 := c03) (by tauto)]; ring
  · rw [tet_eq_zero (e01 := c01) (e02 := c02) (e03 := c03) (by tauto)]; ring

/-- A sum over the naturals with at most two nonzero terms, at `j + 1` and `j - 1`. -/
theorem sum_range_eq_two (f : ℤ → R) {j : ℤ} (hj : 0 ≤ j) (N : ℕ)
    (h : ∀ x : ℤ, 0 ≤ x → x ≠ j + 1 → x ≠ j - 1 → f x = 0) (hN : ∀ x : ℤ, N ≤ x → f x = 0)
    (hneg : f (-1) = 0) : ∑ x ∈ range N, f x = f (j + 1) + f (j - 1) := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
  cases n with
  | zero =>
    rw [show ((0 : ℕ) : ℤ) - 1 = -1 by norm_num, hneg, add_zero,
      sum_eq_single (f := fun x : ℕ => f x) 1
        (fun x _ hx => h x (by omega) (by push_cast; omega) (by push_cast; omega))
        (fun hx => hN _ (by rw [mem_range, not_lt] at hx; exact_mod_cast hx))]
    norm_num
  | succ n =>
    rw [sum_eq_add (f := fun x : ℕ => f x) (n + 2) n (by omega)
      (fun x _ hx => h x (by omega) (by push_cast; omega) (by push_cast; omega))
      (fun hx => hN _ (by rw [mem_range, not_lt] at hx; exact_mod_cast hx))
      (fun hx => hN _ (by rw [mem_range, not_lt] at hx; exact_mod_cast hx))]
    push_cast; congr 2; ring

/-- **The pentagon identity when the last edge has colour one.** -/
theorem pentagon_edge_one (hu : ∀ n : ℕ, IsUnit (qInt δ (n + 1)))
    {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ} (h01 : 0 ≤ c01) (h02 : 0 ≤ c02) (h03 : 0 ≤ c03)
    (h04 : 0 ≤ c04) (h12 : 0 ≤ c12) (h14 : 0 ≤ c14) (h23 : 0 ≤ c23)
    {N : ℕ} (hN : c01 + c03 < N) :
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x
      = pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 1 := by
  rw [sum_range_eq_two (pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1) h14 N
    (fun x hx h1 h2 => pentTerm_eq_zero (by unfold Adm; omega))
    (fun x hx => pentTerm_eq_zero (by unfold Adm; omega))
    (pentTerm_eq_zero (by unfold Adm; omega))]
  -- bad parity: both sides are zero
  by_cases hp : 2 ∣ c01 + c02 + c12 ∧ 2 ∣ c01 + c04 + c14 ∧ 2 ∣ c12 + c14 + c24
  swap
  · have hL : ∀ x, x = c14 + 1 ∨ x = c14 - 1 →
        pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 := by
      intro x hx
      unfold pentTerm
      by_cases h1 : Adm c01 c02 c12 ∧ Adm c01 c04 c14
      · rw [tet_eq_zero (e01 := c12) (e02 := x) (e03 := c14) (by unfold Adm at h1 ⊢; omega)]; ring
      · by_cases h2 : Adm c01 c02 c12
        · rw [tet_eq_zero (e01 := c01) (e02 := c03) (e03 := c04) (by tauto)]; ring
        · rw [tet_eq_zero (e01 := c01) (e02 := c02) (e03 := c03) (by tauto)]; ring
    rw [hL _ (Or.inl rfl), hL _ (Or.inr rfl), pentPair,
      tet_eq_zero (e01 := c01) (e02 := c02) (e03 := c04) (by unfold Adm; omega)]
    ring
  obtain ⟨⟨α, hα⟩, ⟨A, hA⟩, ⟨B, hB⟩⟩ := hp
  obtain ⟨C, hC⟩ : ∃ C, c02 + c04 + c24 = 2 * C := ⟨α + A + B - c01 - c12 - c14, by omega⟩
  -- the colours at the end of the short edge differ by one
  by_cases h3 : (c03 = c04 + 1 ∨ c03 = c04 - 1) ∧ (c23 = c24 + 1 ∨ c23 = c24 - 1)
  swap
  · have hL : ∀ x, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 := by
      intro x
      unfold pentTerm
      by_cases h1 : c03 = c04 + 1 ∨ c03 = c04 - 1
      · rw [tet_eq_zero (e01 := c12) (e02 := x) (e03 := c14) (by unfold Adm; omega)]; ring
      · rw [tet_eq_zero (e01 := c01) (e02 := c03) (e03 := c04) (by unfold Adm; omega)]; ring
    rw [hL, hL, pentPair, tet_eq_zero (e01 := c02) (e02 := c03) (e03 := c04) (by unfold Adm; omega)]
    ring
  have hunit : IsUnit (zInt δ (c14 + 1)) := by
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h14
    exact hu n
  refine hunit.mul_left_cancel ?_
  -- the values of the four short tetrahedra, where the long one is not zero
  have val : ∀ {a i b : ℤ} {t T v : R}, (Adm a i b → tri δ a i b * t = v) →
      (¬Adm a i b → T = 0) → tri δ a i b * t * T = v * T := by
    intro a i b t T v h1 h2
    by_cases h : Adm a i b
    · rw [h1 h]
    · rw [h2 h, mul_zero, mul_zero]
  have up := loopZ_mul_tri_up hu h14
  have key : ∀ {vu vu' vd vd' w : R},
      tri δ c01 c03 (c14 + 1) * tet δ c01 c03 c04 (c14 + 1) c14 1
          * tet δ c01 c02 c03 c12 (c14 + 1) c23 = vu * tet δ c01 c02 c03 c12 (c14 + 1) c23 →
      tri δ c12 (c14 + 1) c23 * tet δ c12 (c14 + 1) c14 c23 c24 1
          * tet δ c01 c02 c03 c12 (c14 + 1) c23 = vu' * tet δ c01 c02 c03 c12 (c14 + 1) c23 →
      (1 ≤ c14 → tri δ c01 c03 (c14 - 1) * tet δ c01 c03 c04 (c14 - 1) c14 1
          * tet δ c01 c02 c03 c12 (c14 - 1) c23 = vd * tet δ c01 c02 c03 c12 (c14 - 1) c23) →
      (1 ≤ c14 → tri δ c12 (c14 - 1) c23 * tet δ c12 (c14 - 1) c14 c23 c24 1
          * tet δ c01 c02 c03 c12 (c14 - 1) c23 = vd' * tet δ c01 c02 c03 c12 (c14 - 1) c23) →
      tri δ c02 c04 c24 * tet δ c02 c03 c04 c23 c24 1 * tet δ c01 c02 c04 c12 c14 c24
        = w * tet δ c01 c02 c04 c12 c14 c24 →
      zInt δ (c14 + 1) * w * tet δ c01 c02 c04 c12 c14 c24
        = vu * vu' * tet δ c01 c02 c03 c12 (c14 + 1) c23
          - vd * vd' * tet δ c01 c02 c03 c12 (c14 - 1) c23 →
      zInt δ (c14 + 1) * (pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 + 1)
          + pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 - 1))
        = zInt δ (c14 + 1) * pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 1 := by
    intro vu vu' vd vd' w e1 e2 e3 e4 e5 e6
    have d : zInt δ (c14 + 1) * pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 - 1)
        = -(vd * vd' * tet δ c01 c02 c03 c12 (c14 - 1) c23) := by
      rcases (show 1 ≤ c14 ∨ c14 = 0 by omega) with h | h
      · have down := loopZ_mul_tri_down hu h
        unfold pentTerm
        linear_combination (tri δ c01 c03 (c14 - 1) * tet δ c01 c03 c04 (c14 - 1) c14 1
          * (tri δ c12 (c14 - 1) c23 * tet δ c12 (c14 - 1) c14 c23 c24 1)
          * tet δ c01 c02 c03 c12 (c14 - 1) c23) * down
          - (tri δ c12 (c14 - 1) c23 * tet δ c12 (c14 - 1) c14 c23 c24 1) * e3 h - vd * e4 h
      · have z : tet δ c01 c02 c03 c12 (c14 - 1) c23 = 0 := tet_eq_zero (by unfold Adm; omega)
        rw [pentTerm, z]; ring
    rw [mul_add, d]
    unfold pentTerm pentPair
    linear_combination (tri δ c01 c03 (c14 + 1) * tet δ c01 c03 c04 (c14 + 1) c14 1
          * (tri δ c12 (c14 + 1) c23 * tet δ c12 (c14 + 1) c14 c23 c24 1)
          * tet δ c01 c02 c03 c12 (c14 + 1) c23) * up
      + (tri δ c12 (c14 + 1) c23 * tet δ c12 (c14 + 1) c14 c23 c24 1) * e1 + vu * e2
      - zInt δ (c14 + 1) * e5 - e6
  have hA0 : 0 ≤ A := by omega
  have hα0 : 0 ≤ α := by omega
  have t0 := tet_eq' (δ := δ) hα hA hB hC
  have ec : A + B - (A + B - c14) + 1 = c14 + 1 := by ring
  obtain ⟨rfl | rfl, rfl | rfl⟩ := h3
  · -- both up
    refine key (vu := zInt δ (A - c01 + 1)) (vu' := zInt δ (B - c12 + 1))
      (vd := zInt δ (A - c14 + 1)) (vd' := zInt δ (B - c14 + 1)) (w := -zInt δ (C + 2))
      (val (tri_mul_tet_up_up hu hA h04) fun h => tet_eq_zero (by tauto))
      (val (tri_mul_tet_up_up hu hB h14) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_up_down hu hA h04) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_down_up hu hB h1) fun h => tet_eq_zero (by tauto))
      (val (fun h => ?_) fun h => tet_eq_zero (by tauto)) ?_
    · have e := tri_mul_tet_down_down hu (x := c02) (i := c04 + 1) (j := c24 + 1) (a := C + 1)
        (by omega) (by omega) (by simpa using h)
      rw [add_sub_cancel_right, add_sub_cancel_right] at e
      rw [tet_swap, e]; ring_nf
    · have r := rSum_up_up hu (α := α) (A := A) (B := B) (C := C) (P := α + A - c01)
        (Q := α + B - c12) (S := A + B - c14) hA0 (by omega)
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
  · -- up along `03`, down along `23`
    refine key (vu := zInt δ (A - c01 + 1)) (vu' := zInt δ (B - c24 + 1))
      (vd := zInt δ (A - c14 + 1)) (vd' := -zInt δ (B + 1)) (w := zInt δ (C - c04))
      (val (tri_mul_tet_up_up hu hA h04) fun h => tet_eq_zero (by tauto))
      (val (tri_mul_tet_up_down hu hB h14) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_up_down hu hA h04) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_down_down hu hB h1) fun h => tet_eq_zero (by tauto))
      (val (fun h => ?_) fun h => tet_eq_zero (by tauto)) ?_
    · have e := tri_mul_tet_down_up hu (x := c02) (i := c04 + 1) (j := c24 - 1) (a := C)
        (by omega) (by omega) (by simpa using h)
      rw [add_sub_cancel_right, sub_add_cancel] at e
      rw [tet_swap, e]; ring_nf
    · have r := rSum_up_down hu (α := α) (A := A) (B := B) (C := C) (P := α + A - c01)
        (Q := α + B - c12) (S := A + B - c14) hα0 (by omega)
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
  · -- down along `03`, up along `23`
    refine key (vu := zInt δ (A - c04 + 1)) (vu' := zInt δ (B - c12 + 1))
      (vd := -zInt δ (A + 1)) (vd' := zInt δ (B - c14 + 1)) (w := zInt δ (C - c24))
      (val (tri_mul_tet_down_up hu hA (by omega)) fun h => tet_eq_zero (by tauto))
      (val (tri_mul_tet_up_up hu hB h14) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_down_down hu hA (by omega)) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_down_up hu hB h1) fun h => tet_eq_zero (by tauto))
      (val (fun h => ?_) fun h => tet_eq_zero (by tauto)) ?_
    · have e := tri_mul_tet_up_down hu (x := c02) (i := c04 - 1) (j := c24 + 1) (a := C)
        (by omega) (by omega) (by simpa using h)
      rw [add_sub_cancel_right, sub_add_cancel] at e
      rw [tet_swap, e]; ring_nf
    · have r := rSum_up_down hu (α := α) (A := B) (B := A) (C := C) (P := α + B - c12)
        (Q := α + A - c01) (S := A + B - c14) hα0 (by omega)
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
  · -- both down
    refine key (vu := zInt δ (A - c04 + 1)) (vu' := zInt δ (B - c24 + 1))
      (vd := -zInt δ (A + 1)) (vd' := -zInt δ (B + 1)) (w := zInt δ (C - c02))
      (val (tri_mul_tet_down_up hu hA (by omega)) fun h => tet_eq_zero (by tauto))
      (val (tri_mul_tet_up_down hu hB h14) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_down_down hu hA (by omega)) fun h => tet_eq_zero (by tauto))
      (fun h1 => val (tri_mul_tet_down_down hu hB h1) fun h => tet_eq_zero (by tauto))
      (val (fun h => ?_) fun h => tet_eq_zero (by tauto)) ?_
    · have e := tri_mul_tet_up_up hu (x := c02) (i := c04 - 1) (j := c24 - 1) (a := C - 1)
        (by omega) (by omega) (by simpa using h)
      rw [sub_add_cancel, sub_add_cancel] at e
      rw [tet_swap, e]; ring_nf
    · have r := rSum_down_down hu (α := α) (A := A) (B := B) (C := C) (P := α + A - c01)
        (Q := α + B - c12) (S := A + B - c14) hα0 (by omega)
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

end MathlibExt.QuantumSixJ
