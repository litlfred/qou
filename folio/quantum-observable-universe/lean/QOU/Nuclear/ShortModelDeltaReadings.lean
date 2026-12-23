import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The short three-crossing model against the full neutron-proton difference

Bean `qou-hpwf` asked why the short model reproduces the coordinate sum of the full nucleon words.
In `H₃(q)` write `h = q − q⁻¹ = 2k`, so that the typed crossing shifts `−h/2` and `−h` are `−k`
and `−2k` and no fraction occurs. The two differences are

* `fullDelta k`: neutron minus proton on the 15-crossing words
  `(σ₀(σ₁ − h))³ · (σ₀ + d₀₁)(σ₀ + d₀₂)(σ₁ + d₁₂) · (σ₀σ₁)³`
  (the words of `prop:qbeta-counit-closed-form`);
* `shortDelta k`: neutron minus proton on `(σ₀ + d₀₁)(σ₁ + d₁₂)`.

The question had three readings. Two are settled here.

**The two differences are the same element, or agree to some order.** They do not agree as
elements even at first order: `fullDelta = −k(1 + σ₀σ₁) + O(k²)` while
`shortDelta = −k(σ₀ + σ₁) + O(k²)` (`fullDelta_first_order`, `shortDelta_first_order`,
`fullDelta_ne_shortDelta`). The coordinate sum `ε` sends every basis word to `1`, so it cannot see
the difference between `1 + σ₀σ₁` and `σ₀ + σ₁`: this is why the first-order values agree. The
two sums agree up to `k²` and differ from there on (`eps_fullDelta_sub_eps_shortDelta`).

**The agreement is a value of a Markov trace.** It is not. No Markov parameter `z` makes the
trace of `fullDelta` equal to `ε(shortDelta)`, nor to the trace of `shortDelta` at the same `z`, in
any commutative ring with a homomorphism to `ℚ` sending `k` to `3/4` (that is, `q` to `2`):
`no_markov_parameter_eps`, `no_markov_parameter_trace`. The ring `ℤ[q, q⁻¹, 1/2]` is one.

The third reading, that the agreement is an accident, is not a mathematical statement.

Ref: [leitner2026] `prop:qbeta-counit-closed-form`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ShortModelDeltaReadings

open QOU.Machinery.H3 QOU.Machinery.H3.H3A

variable {R : Type*} [CommRing R] {h k : R}

/-- The element with given normal-form coordinates, on `1, σ₀, σ₁, σ₁σ₀, σ₀σ₁, σ₀σ₁σ₀`. -/
def mk6 (a b c d e f : R) : H3A R h := ⟨![a, b, c, d, e, f]⟩

/-- The generator `σ₀`. -/
def s0 : H3A R h := mk6 0 1 0 0 0 0

/-- The generator `σ₁`. -/
def s1 : H3A R h := mk6 0 0 1 0 0 0

theorem one_mul_s0 (d : R) : (1 : H3A R h) * (s0 + d • (1 : H3A R h)) = mk6 d 1 0 0 0 0 := by
  rw [one_mul]; apply H3A.ext; funext i; fin_cases i <;> simp [mk6, s0, unitNF]

theorem mk6_mul_s0 (d a b c e f g : R) :
    (mk6 a b c e f g : H3A R h) * (s0 + d • (1 : H3A R h))
      = mk6 (b + d * a) (a + h * b + d * b) (e + d * c) (c + h * e + d * e)
          (g + d * f) (f + h * g + d * g) := by
  apply H3A.ext; funext i
  fin_cases i <;> simp [mk6, s0, mulNF, unitNF, mulσ₀, mulσ₁] <;> ring

theorem mk6_mul_s1 (d a b c e f g : R) :
    (mk6 a b c e f g : H3A R h) * (s1 + d • (1 : H3A R h))
      = mk6 (c + d * a) (f + d * b) (a + h * c + d * c) (g + d * e)
          (b + h * f + d * f) (e + h * g + d * g) := by
  apply H3A.ext; funext i
  fin_cases i <;> simp [mk6, s1, mulNF, unitNF, mulσ₀, mulσ₁] <;> ring

theorem mk6_sub (a b c d e f a' b' c' d' e' f' : R) :
    (mk6 a b c d e f : H3A R h) - mk6 a' b' c' d' e' f'
      = mk6 (a - a') (b - b') (c - c') (d - d') (e - e') (f - f') := by
  apply H3A.ext; funext i; fin_cases i <;> rfl

theorem mk6_congr {a b c d e f a' b' c' d' e' f' : R} (h1 : a = a') (h2 : b = b')
    (h3 : c = c') (h4 : d = d') (h5 : e = e') (h6 : f = f') :
    (mk6 a b c d e f : H3A R h) = mk6 a' b' c' d' e' f' := by
  subst h1 h2 h3 h4 h5 h6; rfl

/-- The typed crossings `σ₀ + d` and `σ₁ + d`. -/
def x0 (d : R) : H3A R h := s0 + d • 1

/-- See `x0`. -/
def x1 (d : R) : H3A R h := s1 + d • 1

/-- The Borromean core `(σ₀(σ₁ − h))³`. -/
def core (k : R) : H3A R (2 * k) :=
  x0 0 * x1 (-(2 * k)) * x0 0 * x1 (-(2 * k)) * x0 0 * x1 (-(2 * k))

/-- The full twist `(σ₀σ₁)³`. -/
def twist (k : R) : H3A R (2 * k) := x0 0 * x1 0 * x0 0 * x1 0 * x0 0 * x1 0

/-- The nucleon word with quark-pair shifts `d₀₁, d₀₂, d₁₂`. -/
def nucleon (k d₀₁ d₀₂ d₁₂ : R) : H3A R (2 * k) :=
  core k * x0 d₀₁ * x0 d₀₂ * x1 d₁₂ * twist k

/-- Neutron minus proton on the full words. -/
def fullDelta (k : R) : H3A R (2 * k) :=
  nucleon k (-k) (-k) (-(2 * k)) - nucleon k 0 (-k) (-k)

/-- Neutron minus proton on the short words `(σ₀ + d₀₁)(σ₁ + d₁₂)`. -/
def shortDelta (k : R) : H3A R (2 * k) :=
  x0 (-k) * x1 (-(2 * k)) - x0 0 * x1 (-k)

/-- The coordinate sum: every basis word goes to `1`. -/
def eps (x : H3A R h) : R := ∑ i, x.v i

theorem eps_mk6 (a b c d e f : R) :
    eps (mk6 a b c d e f : H3A R h) = a + b + c + d + e + f := by
  simp [eps, mk6, Fin.sum_univ_six]

theorem trace_mk6 (z a b c d e f : R) :
    H3A.trace z (mk6 a b c d e f : H3A R h)
      = a + z * b + z * c + z ^ 2 * d + z ^ 2 * e + (h * z ^ 2 + z) * f := by
  simp [H3A.trace, trM, TRM, Fin.sum_univ_six, mk6]; ring

theorem core_eq (k : R) : core k = mk6 (1 - 16*k^4) (-32*k^5 - 8*k^3) (8*k^3) (-4*k^2) (16*k^4 + 4*k^2) (0) := by
  rw [← one_mul (core k)]
  simp only [core, x0, x1, ← mul_assoc, one_mul_s0, mk6_mul_s0, mk6_mul_s1]
  apply mk6_congr <;> ring

theorem shortDelta_eq (k : R) : shortDelta k = mk6 (2 * k ^ 2) (-k) (-k) 0 0 0 := by
  have e : shortDelta k = 1 * x0 (-k) * x1 (-(2 * k)) - 1 * x0 0 * x1 (-k) := by
    simp only [shortDelta, one_mul]
  rw [e]
  simp only [x0, x1, one_mul_s0, mk6_mul_s1, mk6_sub]
  apply mk6_congr <;> ring

private theorem middle (k : R) :
    core k * x0 (-k) * x0 (-k) * x1 (-(2 * k)) - core k * x0 0 * x0 (-k) * x1 (-k)
      = mk6 (16*k^5 + 2*k^3 - k) (32*k^6 + 12*k^4 + k^2) (16*k^6 + 4*k^4 + k^2) (-8*k^5) (32*k^7 + 8*k^5 - 4*k^3 - k) (-16*k^6 - 8*k^4) := by
  simp only [core_eq, x0, x1, mk6_mul_s0, mk6_mul_s1, mk6_sub]
  apply mk6_congr <;> ring

private theorem twist1 (k : R) :
    (mk6 (16*k^5 + 2*k^3 - k) (32*k^6 + 12*k^4 + k^2) (16*k^6 + 4*k^4 + k^2) (-8*k^5) (32*k^7 + 8*k^5 - 4*k^3 - k) (-16*k^6 - 8*k^4) : H3A R (2 * k)) * x0 0 * x1 0 = mk6 (-8*k^5) (-16*k^6 - 8*k^4) (16*k^6 + 12*k^4 + k^2) (-8*k^5 - 4*k^3 - k) (32*k^7 + 24*k^5 + 4*k^3 - k) (-16*k^6 - 4*k^4 - k^2) := by
  simp only [x0, x1, mk6_mul_s0, mk6_mul_s1]
  apply mk6_congr <;> ring

private theorem twist2 (k : R) :
    (mk6 (-8*k^5) (-16*k^6 - 8*k^4) (16*k^6 + 12*k^4 + k^2) (-8*k^5 - 4*k^3 - k) (32*k^7 + 24*k^5 + 4*k^3 - k) (-16*k^6 - 4*k^4 - k^2) : H3A R (2 * k)) * x0 0 * x1 0 = mk6 (-8*k^5 - 4*k^3 - k) (-16*k^6 - 4*k^4 - k^2) (-32*k^6 - 16*k^4 - 2*k^2) (16*k^5 + 2*k^3 - k) (-64*k^7 - 32*k^5 - 2*k^3) (32*k^6 + 8*k^4 - 3*k^2) := by
  simp only [x0, x1, mk6_mul_s0, mk6_mul_s1]
  apply mk6_congr <;> ring

private theorem twist3 (k : R) :
    (mk6 (-8*k^5 - 4*k^3 - k) (-16*k^6 - 4*k^4 - k^2) (-32*k^6 - 16*k^4 - 2*k^2) (16*k^5 + 2*k^3 - k) (-64*k^7 - 32*k^5 - 2*k^3) (32*k^6 + 8*k^4 - 3*k^2) : H3A R (2 * k)) * x0 0 * x1 0 = mk6 (16*k^5 + 2*k^3 - k) (32*k^6 + 8*k^4 - 3*k^2) (16*k^6 - 3*k^2) (-16*k^5 - 8*k^3) (32*k^7 - 12*k^3 - k) (-32*k^6 - 28*k^4 - 4*k^2) := by
  simp only [x0, x1, mk6_mul_s0, mk6_mul_s1]
  apply mk6_congr <;> ring

/-- **The full difference in coordinates.** -/
theorem fullDelta_eq (k : R) : fullDelta k = mk6 (16*k^5 + 2*k^3 - k) (32*k^6 + 8*k^4 - 3*k^2) (16*k^6 - 3*k^2) (-16*k^5 - 8*k^3) (32*k^7 - 12*k^3 - k) (-32*k^6 - 28*k^4 - 4*k^2) := by
  rw [fullDelta, nucleon, nucleon, ← sub_mul, middle, twist]
  simp only [← mul_assoc]
  rw [twist1, twist2, twist3]

/-! ## The first reading: equality, exactly or to some order -/

/-- To first order in `k` the full difference is `−k(1 + σ₀σ₁)`. -/
theorem fullDelta_first_order (k : R) :
    ∃ y : H3A R (2 * k), fullDelta k = (-k) • (1 + s0 * s1) + k ^ 2 • y := by
  refine ⟨mk6 (16*k^3 + 2*k) (32*k^4 + 8*k^2 - 3) (16*k^4 - 3) (-16*k^3 - 8*k) (32*k^5 - 12*k) (-32*k^4 - 28*k^2 - 4), ?_⟩
  rw [fullDelta_eq]
  apply H3A.ext; funext i
  fin_cases i <;> simp [mk6, s0, s1, mulNF, unitNF, mulσ₀, mulσ₁] <;> ring

/-- To first order in `k` the short difference is `−k(σ₀ + σ₁)`. -/
theorem shortDelta_first_order (k : R) :
    shortDelta k = (-k) • (s0 + s1) + (2 * k ^ 2) • (1 : H3A R (2 * k)) := by
  rw [shortDelta_eq]
  apply H3A.ext; funext i
  fin_cases i <;> simp [mk6, s0, s1, unitNF] <;> ring

/-- The two differences are different elements: their coordinates on `σ₀σ₁` are
`k(32k⁶ − 12k² − 1)` and `0`. -/
theorem fullDelta_ne_shortDelta {k : R} (hk : k * (32 * k ^ 6 - 12 * k ^ 2 - 1) ≠ 0) :
    fullDelta k ≠ shortDelta k := by
  intro e
  rw [fullDelta_eq, shortDelta_eq] at e
  have e4 : 32 * k ^ 7 - 12 * k ^ 3 - k = 0 := congrFun (congrArg H3A.v e) 4
  exact hk (by linear_combination e4)

/-- **The coordinate sums agree up to order `k²` and no further**: the difference is
`2k²(16k⁵ + 8k⁴ − 10k² − 9k − 6)`, with leading term `−12k²`. -/
theorem eps_fullDelta_sub_eps_shortDelta (k : R) :
    eps (fullDelta k) - eps (shortDelta k)
      = 2 * k ^ 2 * (16 * k ^ 5 + 8 * k ^ 4 - 10 * k ^ 2 - 9 * k - 6) := by
  rw [fullDelta_eq, shortDelta_eq, eps_mk6, eps_mk6]; ring

/-! ## The second reading: a Markov trace -/

/-- The Markov trace of the full difference, quadratic in the parameter `z`. -/
theorem trace_fullDelta (k z : R) :
    H3A.trace z (fullDelta k)
      = 16 * k ^ 5 + 2 * k ^ 3 - k + (16 * k ^ 6 - 20 * k ^ 4 - 10 * k ^ 2) * z
        - (32 * k ^ 7 + 72 * k ^ 5 + 28 * k ^ 3 + k) * z ^ 2 := by
  rw [fullDelta_eq, trace_mk6]; ring

private theorem not_sq {n m : ℕ} (h1 : m ^ 2 < n) (h2 : n < (m + 1) ^ 2) (x : ℚ) :
    x ^ 2 ≠ n := by
  intro hx
  obtain ⟨r, hr⟩ := Rat.isSquare_natCast_iff.1 ⟨x, by rw [← hx, sq]⟩
  rw [hr, ← sq] at h1 h2
  have := lt_of_pow_lt_pow_left₀ 2 (Nat.zero_le _) h1
  have := lt_of_pow_lt_pow_left₀ 2 (Nat.zero_le _) h2
  omega

/-- **No Markov trace of the full difference is the short coordinate sum.** -/
theorem no_markov_parameter_eps (φ : R →+* ℚ) (hk : φ k = 3 / 4) (z : R) :
    H3A.trace z (fullDelta k) ≠ eps (shortDelta k) := by
  rw [trace_fullDelta, shortDelta_eq, eps_mk6]
  intro e
  have e' := congrArg φ e
  simp only [map_add, map_sub, map_mul, map_pow, map_neg, map_zero, map_one, map_ofNat, hk] at e'
  refine not_sq (n := 98329) (m := 313) (by norm_num) (by norm_num) (827 * φ z + 111) ?_
  push_cast
  linear_combination (-827 * 512 / 21) * e'

/-- **No Markov trace takes the same value on the full and the short difference.** -/
theorem no_markov_parameter_trace (φ : R →+* ℚ) (hk : φ k = 3 / 4) (z : R) :
    H3A.trace z (fullDelta k) ≠ H3A.trace z (shortDelta k) := by
  rw [trace_fullDelta, shortDelta_eq, trace_mk6]
  intro e
  have e' := congrArg φ e
  simp only [map_add, map_sub, map_mul, map_pow, map_neg, map_zero, map_ofNat, hk] at e'
  refine not_sq (n := 3153609) (m := 1775) (by norm_num) (by norm_num) (5789 * φ z + 649) ?_
  push_cast
  linear_combination (-5789 * 512 / 3) * e'

end QOU.Nuclear.ShortModelDeltaReadings
