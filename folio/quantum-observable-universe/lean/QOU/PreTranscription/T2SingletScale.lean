import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-! # The colour singlet on three strands: one line, three normalisations

`R` is a commutative ring, `q p = 1`, and `a`, `b` are the two crossings of the Hecke algebra on
three strands. `alt (-p) a b` is the antisymmetriser with coefficient `1` on the identity, for the
positive lifts. The one for the negative lifts is `q ^ 6` times it, and the bar-invariant one is
`q ^ 3` times it. So a linear closure takes the values `c`, `q ^ 3 c` and `q ^ 6 c` on them, with
`c = (1 + p ^ 2) (1 + p ^ 2 + p ^ 4)`. -/

namespace QOU.PreTranscription.T2SingletScale

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `∑_w x^ℓ(w) T_w` over `S₃`. -/
def alt (x : R) (a b : A) : A :=
  1 + x • (a + b) + x ^ 2 • (a * b + b * a) + x ^ 3 • (a * b * a)

variable {q p : R} {a b : A}

theorem mul_alt (h : q * p = 1) (ha : a * a = (q - p) • a + 1) :
    a * alt (-p) a b = (-p) • alt (-p) a b := by
  have e1 : a * (a * b) = (q - p) • (a * b) + b := by rw [← mul_assoc, ha]; simp [add_mul]
  have e2 : a * (b * a) = a * b * a := (mul_assoc _ _ _).symm
  have e3 : a * (a * b * a) = (q - p) • (a * b * a) + b * a := by
    rw [mul_assoc a b a, ← mul_assoc a a, ha]; simp [add_mul]
  simp only [alt, mul_add, mul_one, mul_smul_comm, ha, e1, e2, e3]
  match_scalars <;>
    first
    | ring1
    | linear_combination (-1 : R) * h
    | linear_combination p * h
    | linear_combination (-p ^ 2) * h

theorem alt_comm (x : R) (hab : a * b * a = b * a * b) : alt x a b = alt x b a := by
  simp only [alt, hab, add_comm a b, add_comm (a * b)]

/-- The line of singlets is quasi-idempotent. -/
theorem alt_sq (h : q * p = 1) (ha : a * a = (q - p) • a + 1) (hb : b * b = (q - p) • b + 1)
    (hab : a * b * a = b * a * b) :
    alt (-p) a b * alt (-p) a b = ((1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) • alt (-p) a b := by
  have h1 := mul_alt (b := b) h ha
  have h2 : b * alt (-p) a b = (-p) • alt (-p) a b := by
    rw [alt_comm _ hab]; exact mul_alt h hb
  generalize hS : alt (-p) a b = S at h1 h2 ⊢
  have e : S * S = alt (-p) a b * S := by rw [hS]
  rw [e]
  simp only [alt, add_mul, one_mul, smul_mul_assoc, mul_assoc, h1, h2, mul_smul_comm, smul_smul,
    smul_add]
  module

/-- The antisymmetriser of the negative lifts is `q ^ 6` times that of the positive lifts. -/
theorem alt_neg_lift (h : q * p = 1) (ha : a * a = (q - p) • a + 1) :
    alt (-q) (a - algebraMap R A (q - p)) (b - algebraMap R A (q - p)) = q ^ 6 • alt (-p) a b := by
  have e : (q - p) • (1 : A) = algebraMap R A (q - p) := (Algebra.algebraMap_eq_smul_one _).symm
  simp only [← e, alt, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, ha]
  match_scalars <;>
    first
    | ring1
    | linear_combination (-p^2*q^2 + 3*p*q^3 + p*q - 3*q^4 - 2*q^2 - 1) * h
    | linear_combination (-p*q^2 + q^5 + 2*q^3 + q) * h
    | linear_combination (-p*q^5 - q^4 - q^2) * h
    | linear_combination (p^2*q^5 + p*q^4 + q^3) * h

/-- `q ^ 3` times the singlet is the same for the positive and the negative lifts. -/
theorem balanced (h : q * p = 1) (ha : a * a = (q - p) • a + 1) :
    p ^ 3 • alt (-q) (a - algebraMap R A (q - p)) (b - algebraMap R A (q - p))
      = q ^ 3 • alt (-p) a b := by
  rw [alt_neg_lift h ha, smul_smul]
  congr 1
  linear_combination q ^ 3 * (q ^ 2 * p ^ 2 + q * p + 1) * h

/-- The three scalings of the singlet. `t` is any linear closure that takes on the singlet the value
of its self-scalar, and `e` is an inverse of that value. -/
theorem singlet_scales (h : q * p = 1) (ha : a * a = (q - p) • a + 1)
    (hb : b * b = (q - p) • b + 1) (hab : a * b * a = b * a * b) :
    (a * alt (-p) a b = (-p) • alt (-p) a b ∧ b * alt (-p) a b = (-p) • alt (-p) a b ∧
      alt (-p) a b * alt (-p) a b = ((1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) • alt (-p) a b) ∧
    alt (-q) (a - algebraMap R A (q - p)) (b - algebraMap R A (q - p)) = q ^ 6 • alt (-p) a b ∧
    p ^ 3 • alt (-q) (a - algebraMap R A (q - p)) (b - algebraMap R A (q - p))
      = q ^ 3 • alt (-p) a b ∧
    ∀ t : A →+ R, (∀ (r : R) x, t (r • x) = r * t x) →
      t (alt (-p) a b) = (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4) →
      t (q ^ 3 • alt (-p) a b) = (q + p) * (q ^ 2 + 1 + p ^ 2) ∧
      t (alt (-q) (a - algebraMap R A (q - p)) (b - algebraMap R A (q - p)))
        = (1 + q ^ 2) * (1 + q ^ 2 + q ^ 4) ∧
      ∀ e : R, (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4) * e = 1 →
        t (e • alt (-p) a b) = 1 ∧
          (e • alt (-p) a b) * (e • alt (-p) a b) = e • alt (-p) a b := by
  have hs := alt_sq h ha hb hab
  refine ⟨⟨mul_alt h ha, ?_, hs⟩, alt_neg_lift h ha, balanced h ha, fun t ht hc => ⟨?_, ?_, ?_⟩⟩
  · rw [alt_comm _ hab]; exact mul_alt h hb
  · rw [ht, hc]
    linear_combination (p^5*q^2 + p^4*q + 2*p^3*q^2 + p^3 + 2*p^2*q + 2*p*q^2 + p + q) * h
  · rw [alt_neg_lift h ha, ht, hc]
    linear_combination (p^5*q^5 + p^4*q^4 + 2*p^3*q^5 + p^3*q^3 + 2*p^2*q^4 + p^2*q^2 + 2*p*q^5 + 2*p*q^3 + p*q + 2*q^4 + 2*q^2 + 1) * h
  · intro e he
    constructor
    · rw [ht, hc]; linear_combination he
    · rw [smul_mul_smul_comm, hs, smul_smul]
      congr 1
      linear_combination e * he

/-- The hypotheses hold in every ring with `q p = 1`: the sign character, on which both crossings
are `-p`. -/
theorem sign_model (h : q * p = 1) :
    (-p) * (-p) = (q - p) • (-p) + 1 ∧ (-p) * (-p) * (-p) = (-p) * (-p) * (-p) := by
  refine ⟨?_, rfl⟩
  rw [smul_eq_mul]
  linear_combination h

end QOU.PreTranscription.T2SingletScale
