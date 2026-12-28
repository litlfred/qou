import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The word-independent sum of pair terms on three strands

`a`, `b` are the two Temperley--Lieb generators on three strands, `d` the loop value, and
`x • (a + b) - u • (a * b) - v • (b * a)` is any sum of pair terms (the pair of strands 1 and 3
contributes to all four coefficients).

* `commutes_iff`: such a sum commutes with both generators exactly when `u = v` and `x = d * u`.
* `side_weight`: for a mixture of the two sides with weight `s`, `1 - s`, and total weight `t` of the
  far pair, the first condition is `t (2 s - 1) (q - p) = 0` and the second
  `2 + 2 t = t d ^ 2` once the first holds.
* `pairSum_lift`, `pairSum_lift_inv`: the sum that is left is, up to a constant and a unit, the sum
  over all pairs of the positive lifts of the transpositions, and also the sum of the negative lifts.
* `value_step`: the value of the main term rises with the isospin label by
  `p ^ (m + 1) (q - 1) (q ^ (2 m + 1) - 1)`, which is positive for every real `q > 0`, `q ≠ 1`.

The sum of the Jucys--Murphy elements is central in the Hecke algebra (Dipper--James, Morton,
`arXiv:math/0102098`); the statements here are its three-strand case in the Temperley--Lieb quotient
and the converse, that nothing else made of pair terms is central.

The lift `σ₁σ₂σ₁` is not a conjugate of a crossing, so reading it as the term of the pair 13 is a
definition. A crossing carried to that pair by conjugation is `far`, and `side_weight` covers it.

The weights of the pairs are constants of the ring. Weights that depend on the distance between two
strands are not covered.
-/

set_option autoImplicit false
namespace QOU.QuantumGroup.PairSumWordIndependent
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The word-independent sum of pair terms. -/
def K (d : R) (a b : A) : A := d • (a + b) - (a * b + b * a)

/-- A general sum of pair terms on three strands. -/
def S (a b : A) (x u v : R) : A := x • (a + b) - u • (a * b) - v • (b * a)

/-- The pair term of strands 1 and 3 carried past strand 2 on the side `q`. -/
def far (q p : R) (a b : A) : A := (q • (1 : A) - b) * a * (p • (1 : A) - b)

theorem far_eq {q p : R} (h : q * p = 1) {a b : A} (hbab : b * a * b = b) :
    far q p a b = S a b (1 : R) q p := by
  unfold far S
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hbab, smul_smul,
    smul_sub, mul_comm p q, h]
  module

theorem S_comm_a {d : R} {a b : A} (haba : a * b * a = a) (ha : a * a = d • a) (x u v : R) :
    S a b x u v * a - a * S a b x u v
      = (x - d * v) • (b * a) - (x - d * u) • (a * b) - (u - v) • a := by
  have h1 : a * (b * a) = a := by rw [← mul_assoc, haba]
  have h2 : a * (a * b) = d • (a * b) := by rw [← mul_assoc, ha, smul_mul_assoc]
  have h3 : b * a * a = d • (b * a) := by rw [mul_assoc, ha, mul_smul_comm]
  unfold S
  simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, haba, ha, h1, h2, h3]
  module

theorem S_comm_b {d : R} {a b : A} (hbab : b * a * b = b) (hb : b * b = d • b) (x u v : R) :
    S a b x u v * b - b * S a b x u v
      = (x - d * u) • (a * b) - (x - d * v) • (b * a) + (u - v) • b := by
  have h1 : b * (a * b) = b := by rw [← mul_assoc, hbab]
  have h2 : b * (b * a) = d • (b * a) := by rw [← mul_assoc, hb, smul_mul_assoc]
  have h3 : a * b * b = d • (a * b) := by rw [mul_assoc, hb, mul_smul_comm]
  unfold S
  simp only [sub_mul, mul_sub, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, hbab, hb, h1, h2, h3]
  module

/-- A sum of pair terms is the same for every word of a braid class exactly when it is a multiple of
`K`. `indep` says that `a`, `a * b`, `b * a` are independent over `R`. -/
theorem commutes_iff {d : R} {a b : A} (haba : a * b * a = a) (hbab : b * a * b = b)
    (ha : a * a = d • a) (hb : b * b = d • b)
    (indep : ∀ r s t : R, r • a + s • (a * b) + t • (b * a) = 0 → r = 0 ∧ s = 0 ∧ t = 0)
    (x u v : R) :
    (S a b x u v * a = a * S a b x u v ∧ S a b x u v * b = b * S a b x u v) ↔
      u = v ∧ x = d * u := by
  constructor
  · rintro ⟨h, -⟩
    have h' := S_comm_a haba ha x u v
    rw [h, sub_self] at h'
    obtain ⟨h1, h2, -⟩ := indep (-(u - v)) (-(x - d * u)) (x - d * v) (by rw [h']; module)
    exact ⟨by linear_combination -h1, by linear_combination -h2⟩
  · rintro ⟨rfl, rfl⟩
    refine ⟨sub_eq_zero.1 ?_, sub_eq_zero.1 ?_⟩
    · rw [S_comm_a haba ha]; module
    · rw [S_comm_b hbab hb]; module

theorem S_eq_K (d u : R) (a b : A) : S a b (d * u) u u = u • K d a b := by
  unfold S K; module

/-- The two neighbouring pairs with weight one and the far pair with weight `t`, of which the part
`s` passes on one side and `1 - s` on the other. -/
theorem mixture_eq {q p : R} (h : q * p = 1) {a b : A} (hbab : b * a * b = b) (s t : R) :
    a + b + t • (s • far q p a b + (1 - s) • far p q a b) =
      S a b (1 + t) (t * (s * q + (1 - s) * p)) (t * (s * p + (1 - s) * q)) := by
  rw [far_eq h hbab, far_eq (by rw [mul_comm, h]) hbab]
  unfold S; module

/-- Word independence of the mixture: both sides with equal weight, and a fixed weight `t`. -/
theorem side_weight {q p s t : R} :
    (t * (s * q + (1 - s) * p) = t * (s * p + (1 - s) * q) ∧
      1 + t = (q + p) * (t * (s * q + (1 - s) * p))) →
    t * (2 * s - 1) * (q - p) = 0 ∧ 2 + 2 * t = t * (q + p) ^ 2 := by
  rintro ⟨h1, h2⟩
  exact ⟨by linear_combination h1, by linear_combination 2 * h2 + (q + p) * h1⟩

/-- With `far` as the term of the pair 13 and equal weights for all three pairs, no side works unless `(q - p) ^ 2 = 0`. -/
theorem no_side_with_equal_weights {q p s : R} (h : q * p = 1)
    (hw : (1 : R) * (s * q + (1 - s) * p) = 1 * (s * p + (1 - s) * q) ∧
      1 + 1 = (q + p) * (1 * (s * q + (1 - s) * p))) : (q - p) ^ 2 = 0 := by
  have := (side_weight hw).2
  linear_combination -this - 4 * h

/-- The sum of the positive lifts of the three transpositions is a constant minus `q • K`. -/
theorem pairSum_lift {q p : R} (h : q * p = 1) {a b : A} (haba : a * b * a = a)
    (ha : a * a = (q + p) • a) :
    (q • (1 : A) - a) + (q • (1 : A) - b)
        + (q • (1 : A) - a) * (q • (1 : A) - b) * (q • (1 : A) - a) =
      (q ^ 3 + 2 * q) • (1 : A) - q • K (q + p) a b := by
  unfold K
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, haba, ha, smul_smul,
    smul_sub, smul_add]
  match_scalars <;> first | ring1 | linear_combination h | linear_combination -h |
    linear_combination 2 * h

/-- The same operator from the negative lifts: exchange `q` and `p`. -/
theorem pairSum_lift_inv {q p : R} (h : q * p = 1) {a b : A} (haba : a * b * a = a)
    (ha : a * a = (q + p) • a) :
    (p • (1 : A) - a) + (p • (1 : A) - b)
        + (p • (1 : A) - a) * (p • (1 : A) - b) * (p • (1 : A) - a) =
      (p ^ 3 + 2 * p) • (1 : A) - p • K (q + p) a b := by
  have := pairSum_lift (q := p) (p := q) (by rw [mul_comm, h]) haba (by rw [add_comm p q, ha])
  rwa [add_comm p q] at this

/-- `K` has the two values `0` and `d ^ 2 - 1`. -/
theorem K_sq {d : R} {a b : A} (haba : a * b * a = a) (hbab : b * a * b = b)
    (ha : a * a = d • a) (hb : b * b = d • b) :
    K d a b * K d a b = (d ^ 2 - 1) • K d a b := by
  have h1 : a * (b * a) = a := by rw [← mul_assoc, haba]
  have h2 : a * (a * b) = d • (a * b) := by rw [← mul_assoc, ha, smul_mul_assoc]
  have h4 : b * (a * b) = b := by rw [← mul_assoc, hbab]
  have h5 : b * (b * a) = d • (b * a) := by rw [← mul_assoc, hb, smul_mul_assoc]
  have Ka : a * K d a b = (d ^ 2 - 1) • a := by
    unfold K; simp only [mul_sub, mul_add, mul_smul_comm, ha, h1, h2]; module
  have Kb : b * K d a b = (d ^ 2 - 1) • b := by
    unfold K; simp only [mul_sub, mul_add, mul_smul_comm, hb, h4, h5]; module
  have e : K d a b * K d a b =
      d • (a * K d a b + b * K d a b) - (a * (b * K d a b) + b * (a * K d a b)) := by
    conv_lhs => arg 1; unfold K
    simp only [sub_mul, add_mul, smul_mul_assoc, mul_assoc]
  rw [e, Ka, Kb, mul_smul_comm, mul_smul_comm]
  unfold K; module

/-- The values `f 3` and `f 1` of the main term on isospin 3/2 and 1/2 differ by
`(q - p) ^ 2 (d ^ 2 - 1)`, so the main term on three strands is `f 3 - (q - p) ^ 2 • K`. -/
theorem value_gap {q p : R} (h : q * p = 1) :
    (q ^ 4 + p ^ 4 - (q + p)) - (q ^ 2 + p ^ 2 - (q + p)) =
      (q - p) ^ 2 * ((q + p) ^ 2 - 1) := by
  linear_combination 2 * q * p * h

/-- One step up in the isospin label raises the value of the main term by a product of factors that
are positive for every real `q > 0` other than `1`. -/
theorem value_step {q p : R} (h : q * p = 1) (m : ℕ) :
    (q ^ (m + 1) + p ^ (m + 1)) - (q ^ m + p ^ m) = p ^ (m + 1) * (q - 1) * (q ^ (2 * m + 1) - 1) := by
  have e : p ^ m * q ^ m = 1 := by rw [← mul_pow, mul_comm p q, h, one_pow]
  have h2 : q ^ (2 * m + 1) = q ^ m * q ^ m * q := by ring
  have c1 : p ^ (m + 1) * q ^ (2 * m + 1) = q ^ m := by
    rw [h2]; linear_combination (q * p * q ^ m) * e + q ^ m * h
  have c2 : p ^ (m + 1) * q = p ^ m := by linear_combination p ^ m * h
  linear_combination (1 - q) * c1 + c2

end QOU.QuantumGroup.PairSumWordIndependent
