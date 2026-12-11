import QOU.BraidsAndKnots.RationalAssociator.ExplicitLevelFive

/-!
# The level-`6` associator identities in an abstract `ℚ`-algebra

Companion of `KZLevelSix.lean`. `Φ₅ = 1 + u₂ + q₄` has only even-degree terms, so in degree `5`
the inversion relation and the pentagon hold for it with nothing to check: every product of
its homogeneous parts has even degree. The hexagon is different, since `exp(x/2)` has odd terms;
`hexagon6` checks it modulo degree `6` by expansion, truncation, rewriting with the two
three-strand Drinfeld–Kohno rules, and `module`. `inversion6` is the inversion relation modulo
degree `6`. The pentagon needs no new identity: `pentagon5_lin` holds in any `ℚ`-algebra.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

section Abstract

variable {R : Type*} [Ring R] [Algebra ℚ R]

/-- Every word of length six in elements of `S` vanishes (right-associated form). -/
def Trunc6 (S : Set R) : Prop :=
  ∀ {x y z w v u : R}, x ∈ S → y ∈ S → z ∈ S → w ∈ S → v ∈ S → u ∈ S →
    x * (y * (z * (w * (v * u)))) = 0

/-- `exp(x/2)` truncated at degree `6`. -/
def expHalf6 (x : R) : R :=
  1 + (1 / 2 : ℚ) • x + (1 / 8 : ℚ) • (x * x) + (1 / 48 : ℚ) • (x * (x * x)) +
    (1 / 384 : ℚ) • (x * (x * (x * x))) + (1 / 3840 : ℚ) • (x * (x * (x * (x * x))))

/-- **Inversion modulo degree `6`.** -/
theorem inversion6 {a b : R} (h : Trunc6 ({a, b} : Set R)) : phi5 a b * phi5 b a = 1 := by
  unfold Trunc6 at h
  simp (config := { maxSteps := 50000000 }) only [phi5, u2, q4, brk, mul_add, add_mul, mul_sub,
    sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, mul_assoc, smul_zero, sub_zero,
    add_zero, mul_zero, smul_add, smul_sub, h, Set.mem_insert_iff, Set.mem_singleton_iff,
    true_or, or_true]
  module

set_option maxHeartbeats 0 in
/-- **The hexagon modulo degree `6`**, from the two three-strand rewriting rules. -/
theorem hexagon6 {p q r : R} (h : Trunc6 ({p, q, r} : Set R))
    (rp : ∀ w : R, r * (p * w) = p * (r * w) + p * (q * w) - q * (p * w))
    (rq : ∀ w : R, r * (q * w) = q * (r * w) + q * (p * w) - p * (q * w))
    (rp' : r * p = p * r + p * q - q * p) (rq' : r * q = q * r + q * p - p * q) :
    expHalf6 (q + r) =
      phi5 q p * expHalf6 q * phi5 r q * expHalf6 r * phi5 p r := by
  unfold Trunc6 at h
  simp (config := { maxSteps := 100000000 }) only [phi5, u2, q4, brk, expHalf6, mul_add,
    add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, mul_assoc,
    smul_zero, sub_zero, add_zero, mul_zero, smul_add, smul_sub, h, Set.mem_insert_iff,
    Set.mem_singleton_iff, true_or, or_true]
  simp (config := { maxSteps := 100000000 }) only [rp, rq, rp', rq', mul_add, mul_sub, smul_add,
    smul_sub]
  module

end Abstract

end QOU.BraidsAndKnots.RationalAssociator
