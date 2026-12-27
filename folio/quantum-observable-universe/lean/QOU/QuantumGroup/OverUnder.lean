import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# A strand pair that is not adjacent: the two sides

Audit: `docs/audits/2026-12-27-frame-coaction-many-strands.md`.

Let `a`, `b` be the two Temperley-Lieb generators on three strands and `q - b` the crossing of
strands 2 and 3. An operator on strands 1 and 2 can be carried to strands 1 and 3 past either side
of strand 2. `over_sub_under` gives the difference of the two results, in any algebra over a
commutative ring. For the word `(s0 s1⁻¹)³`, `proton_mul_comm` expands the difference in the four
non-identity words, and `proton_closed` is the value of that expansion when each word is replaced
by its number of loops. No measured value.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.OverUnder

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `p - b` inverts the crossing `q - b`. -/
theorem crossing_inv {q p : R} (h : q * p = 1) {b : A} (hb : b * b = (q + p) • b) :
    (q • (1 : A) - b) * (p • (1 : A) - b) = 1 := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hb, add_smul,
    smul_sub]
  rw [smul_smul, mul_comm p q, h, one_smul]
  abel

/-- Carrying `a` past the middle strand on the two sides. -/
theorem over_sub_under (q p : R) (a b : A) :
    (q • (1 : A) - b) * a * (p • (1 : A) - b) - (p • (1 : A) - b) * a * (q • (1 : A) - b) =
      (q - p) • (b * a - a * b) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, sub_smul,
    smul_sub, smul_smul, mul_comm p q]
  abel

/-- The product that gives the closed difference for the word `a * b`. -/
theorem pair_mul_comm {d : R} {a b : A} (haba : a * b * a = a) (hb : b * b = d • b) :
    a * b * (a * b - b * a) = a * b - d • a := by
  have h1 : a * b * (a * b) = a * b := by rw [← mul_assoc, haba]
  have h2 : a * b * (b * a) = d • a := by
    have : a * b * (b * a) = a * (b * b) * a := by simp only [mul_assoc]
    rw [this, hb, mul_smul_comm, smul_mul_assoc, haba]
  rw [mul_sub, h1, h2]

/-- A combination of the four non-identity words on three strands. -/
def M (a b : A) (x y u v : R) : A := x • a + y • b + u • (a * b) + v • (b * a)

/-- Left multiplication by `r - b`. -/
theorem sub_b_mul {d : R} {a b : A} (hbab : b * a * b = b) (hb : b * b = d • b)
    (r x y u v : R) : (r • (1 : A) - b) * M a b x y u v =
      M a b (r * x) (r * y - d * y - u) (r * u) (r * v - x - d * v) := by
  have h1 : b * (a * b) = b := by rw [← mul_assoc, hbab]
  have h2 : b * (b * a) = d • (b * a) := by rw [← mul_assoc, hb, smul_mul_assoc]
  unfold M
  simp only [sub_mul, mul_add, smul_mul_assoc, one_mul, mul_smul_comm, h1, h2, hb]
  module

/-- Left multiplication by `r - a`. -/
theorem sub_a_mul {d : R} {a b : A} (haba : a * b * a = a) (ha : a * a = d • a)
    (r x y u v : R) : (r • (1 : A) - a) * M a b x y u v =
      M a b (r * x - d * x - v) (r * y) (r * u - y - d * u) (r * v) := by
  have h1 : a * (b * a) = a := by rw [← mul_assoc, haba]
  have h2 : a * (a * b) = d • (a * b) := by rw [← mul_assoc, ha, smul_mul_assoc]
  unfold M
  simp only [sub_mul, mul_add, smul_mul_assoc, one_mul, mul_smul_comm, h1, h2, ha]
  module

/-- The closed value of `M a b x y u v` on three strands of loop value `d`: `a` and `b` close to
two loops, `a * b` and `b * a` to one. -/
def closed (d x y u v : R) : R := d ^ 2 * (x + y) + d * (u + v)

/-- The proton word `(s0 s1⁻¹)³` times `a * b - b * a`, in the four words. -/
theorem proton_mul_comm {q p : R} (h : q * p = 1) {a b : A}
    (haba : a * b * a = a) (hbab : b * a * b = b)
    (ha : a * a = (q + p) • a) (hb : b * b = (q + p) • b) :
    ((q • (1 : A) - a) * (p • (1 : A) - b)) ^ 3 * (a * b - b * a) =
      M a b (-q ^ 5 + 2 * q ^ 3 - 2 * q + 2 * p - p ^ 3)
        (-q ^ 5 + 2 * q ^ 3 - 2 * q + 2 * p - p ^ 3)
        (q ^ 4 - 2 * q ^ 2 + 3 - 3 * p ^ 2 + 3 * p ^ 4 - p ^ 6)
        (q ^ 6 - 2 * q ^ 4 + q ^ 2 - 1) := by
  have hc : a * b - b * a = M a b (0 : R) 0 1 (-1) := by unfold M; module
  have g (x y u v : R) : (q • (1 : A) - a) * (p • (1 : A) - b) * M a b x y u v =
      M a b (x * (1 - p ^ 2) + q * v) (-q ^ 2 * y - q * u)
        (q * y + u * (1 - p ^ 2)) (-q * x - q ^ 2 * v) := by
    rw [mul_assoc, sub_b_mul hbab hb, sub_a_mul haba ha]
    congr 1 <;> grind
  have e3 (z w : A) : z ^ 3 * w = z * (z * (z * w)) := by
    simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  rw [hc, e3, g, g, g]
  congr 1 <;> grind

/-- The closed value of the element in `proton_mul_comm`. -/
theorem proton_closed {q p : R} (h : q * p = 1) :
    closed (q + p) (-q ^ 5 + 2 * q ^ 3 - 2 * q + 2 * p - p ^ 3)
        (-q ^ 5 + 2 * q ^ 3 - 2 * q + 2 * p - p ^ 3)
        (q ^ 4 - 2 * q ^ 2 + 3 - 3 * p ^ 2 + 3 * p ^ 4 - p ^ 6)
        (q ^ 6 - 2 * q ^ 4 + q ^ 2 - 1) =
      -((q + p) * ((q + p) ^ 2 - 1) * ((q + p) ^ 2 - 2) * ((q + p) ^ 2 - 4)) := by
  unfold closed
  grind

end QOU.QuantumGroup.OverUnder
