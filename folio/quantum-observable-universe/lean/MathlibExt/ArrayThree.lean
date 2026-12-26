/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Tactic.LinearCombination

/-!
# Three by three arrays over a commutative ring

A `3 × 3` array is a record of nine entries, so that polynomial identities close by `ring`.
The file has the product, the transpose, the determinant and the fact that a one-sided inverse
is two-sided (`Mat3.mul_eq_one_comm`).
-/

namespace ArrayThree

/-- A `3 × 3` array as nine entries, so that identities close by `ring`. -/
@[ext] structure Mat3 (S : Type*) where
  a00 : S
  a01 : S
  a02 : S
  a10 : S
  a11 : S
  a12 : S
  a20 : S
  a21 : S
  a22 : S

namespace Mat3

variable {S : Type*} [CommRing S]

/-- Matrix product. -/
def mul (m n : Mat3 S) : Mat3 S :=
  ⟨m.a00 * n.a00 + m.a01 * n.a10 + m.a02 * n.a20,
   m.a00 * n.a01 + m.a01 * n.a11 + m.a02 * n.a21,
   m.a00 * n.a02 + m.a01 * n.a12 + m.a02 * n.a22,
   m.a10 * n.a00 + m.a11 * n.a10 + m.a12 * n.a20,
   m.a10 * n.a01 + m.a11 * n.a11 + m.a12 * n.a21,
   m.a10 * n.a02 + m.a11 * n.a12 + m.a12 * n.a22,
   m.a20 * n.a00 + m.a21 * n.a10 + m.a22 * n.a20,
   m.a20 * n.a01 + m.a21 * n.a11 + m.a22 * n.a21,
   m.a20 * n.a02 + m.a21 * n.a12 + m.a22 * n.a22⟩

/-- The identity. -/
def one : Mat3 S := ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

/-- Transpose. -/
def tr (m : Mat3 S) : Mat3 S :=
  ⟨m.a00, m.a10, m.a20, m.a01, m.a11, m.a21, m.a02, m.a12, m.a22⟩

/-- Determinant. -/
def det (m : Mat3 S) : S :=
  m.a00 * (m.a11 * m.a22 - m.a12 * m.a21) - m.a01 * (m.a10 * m.a22 - m.a12 * m.a20) +
    m.a02 * (m.a10 * m.a21 - m.a11 * m.a20)

/-- Multiplication by a scalar. -/
def smul (c : S) (m : Mat3 S) : Mat3 S :=
  ⟨c * m.a00, c * m.a01, c * m.a02, c * m.a10, c * m.a11, c * m.a12, c * m.a20, c * m.a21,
    c * m.a22⟩

/-- Apply a map to every entry. -/
def map {S' : Type*} (f : S → S') (m : Mat3 S) : Mat3 S' :=
  ⟨f m.a00, f m.a01, f m.a02, f m.a10, f m.a11, f m.a12, f m.a20, f m.a21, f m.a22⟩

lemma mul_assoc (a b c : Mat3 S) : mul (mul a b) c = mul a (mul b c) := by
  ext <;> simp only [mul] <;> ring

lemma mul_one (a : Mat3 S) : mul a one = a := by ext <;> simp [mul, one]

lemma one_mul (a : Mat3 S) : mul one a = a := by ext <;> simp [mul, one]

lemma smul_mul (c : S) (a b : Mat3 S) : mul (smul c a) b = smul c (mul a b) := by
  ext <;> simp only [mul, smul] <;> ring

lemma mul_smul (c : S) (a b : Mat3 S) : mul a (smul c b) = smul c (mul a b) := by
  ext <;> simp only [mul, smul] <;> ring

lemma tr_mul (a b : Mat3 S) : tr (mul a b) = mul (tr b) (tr a) := by
  ext <;> simp only [mul, tr] <;> ring

omit [CommRing S] in
lemma tr_tr (a : Mat3 S) : tr (tr a) = a := rfl

lemma det_mul (a b : Mat3 S) : det (mul a b) = det a * det b := by
  simp only [mul, det]; ring

lemma det_tr (a : Mat3 S) : det (tr a) = det a := by simp only [tr, det]; ring

lemma det_map {S' : Type*} [CommRing S'] (f : S →+* S') (m : Mat3 S) :
    det (map f m) = f (det m) := by simp only [det, map, map_add, map_sub, map_mul]

/-- Two arrays that agree modulo `c` have determinants that agree modulo `c`. -/
lemma dvd_det_sub {c : S} {m n : Mat3 S} (h : ∀ I : Ideal S, c ∈ I →
    map (Ideal.Quotient.mk I) m = map (Ideal.Quotient.mk I) n) : c ∣ det m - det n := by
  have h1 := h _ (Ideal.mem_span_singleton_self c)
  rw [← Ideal.mem_span_singleton, ← Ideal.Quotient.eq, ← det_map, ← det_map, h1]

/-- A one-sided inverse is two-sided. -/
lemma mul_eq_one_comm {a b : Mat3 S} (h : mul a b = one) : mul b a = one := by
  have hd : det a * det b = 1 := by rw [← det_mul, h]; simp [det, one]
  let adj : Mat3 S :=
    ⟨a.a11 * a.a22 - a.a12 * a.a21, a.a02 * a.a21 - a.a01 * a.a22, a.a01 * a.a12 - a.a02 * a.a11,
     a.a12 * a.a20 - a.a10 * a.a22, a.a00 * a.a22 - a.a02 * a.a20, a.a02 * a.a10 - a.a00 * a.a12,
     a.a10 * a.a21 - a.a11 * a.a20, a.a01 * a.a20 - a.a00 * a.a21, a.a00 * a.a11 - a.a01 * a.a10⟩
  have h1 : mul (smul (det b) adj) a = one := by
    generalize det b = d at hd ⊢
    simp only [det] at hd
    ext <;> simp only [adj, mul, smul, one] <;> first | ring1 | linear_combination hd
  have h2 : smul (det b) adj = b := by
    rw [← mul_one (smul (det b) adj), ← h, ← mul_assoc, h1, one_mul]
  rw [← h2]; exact h1

end Mat3

end ArrayThree
