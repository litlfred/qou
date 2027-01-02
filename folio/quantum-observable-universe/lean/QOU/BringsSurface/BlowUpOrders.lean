import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Orders on the divisors of `x^p = y^m`, and the two planes that carry a closed braid

Algebra for `docs/audits/2027-01-02-blow-up-from-the-sphere-to-the-strand-surface.md`. No division.
On the divisor with weights `(a, b)` the power `x^p` has order `p a` and `y^m` has order `m b`.

* `neighbour_orders`: if the last divisor `(m, p)` is the sum of two vectors of determinant `1`, the
  two orders differ by `1` on each of them, with opposite signs.
* `euclid_step`, `strand_orders`, `strand_gap_iff_fib`: for `x^d = y^(d+e)` the vectors `(d, e)` and
  `(e, d - e)` add to the last divisor. The orders on `(d, e)` are `d²` and `e (d + e)`. They differ
  by `1` exactly when `d` and `e` are consecutive Fibonacci numbers.
* `double_root`, `double_root_curve`, `tower_neighbour`: a double root of `x^N + a x + b` forces
  `N^N b^(N-1) = (-1)^N (N-1)^(N-1) a^N`, written here with `N = n + 1`; the orders beside its last
  divisor are `n²` and `n² - 1`.
* `klein_relation`, `klein_scale`: Klein's forms on the page `klein-icosahedral-quotient` satisfy
  `T² + H³ = 1728 f⁵`, and a dilation by `l` multiplies `H³` and `f⁵` by the same `l^60`.
* `vertex_weights`: over a zero of `f` the divisor with weights `(3, 2)` has radius and angle
  weights in the ratio `3 : 4`.
-/

namespace QOU.BringsSurface.BlowUpOrders

section Neighbours

variable {R : Type*} [CommRing R]

/-- The two orders on the neighbours of the last divisor differ by one, with opposite signs. -/
theorem neighbour_orders {p m a b a' b' : R} (hm : m = a + a') (hp : p = b + b')
    (hdet : a * b' - a' * b = 1) : p * a - m * b = 1 ∧ p * a' - m * b' = -1 := by
  subst hm hp
  exact ⟨by linear_combination hdet, by linear_combination -hdet⟩

/-- `(d + e, d) = (d, e) + (e, d - e)`. -/
theorem euclid_step (d e : R) : ((d + e, d) : R × R) = (d, e) + (e, d - e) := by
  ext <;> simp

/-- The gap of the orders `d²` and `(d + e) e` is the determinant of `(d, e)` and `(e, d - e)`. -/
theorem strand_orders (d e : R) :
    d * d - (d + e) * e = d ^ 2 - d * e - e ^ 2 ∧
      d * (d - e) - e * e = d ^ 2 - d * e - e ^ 2 := ⟨by ring, by ring⟩

end Neighbours

/-- One step down: `(d, e) ↦ (e, d - e)` changes the sign of the form. -/
theorem gap_step (d e : ℤ) :
    (e + d) ^ 2 - (e + d) * e - e ^ 2 = -(e ^ 2 - e * d - d ^ 2) := by ring

/-- Consecutive Fibonacci numbers `(F (n+1), F n)`: start at `(1, 0)` and repeat
`(d, e) ↦ (d + e, d)`. -/
def fibPair : ℕ → ℕ × ℕ
  | 0 => (1, 0)
  | n + 1 => ((fibPair n).1 + (fibPair n).2, (fibPair n).1)

theorem fib_gap (n : ℕ) :
    ((fibPair n).1 : ℤ) ^ 2 - (fibPair n).1 * (fibPair n).2 - ((fibPair n).2 : ℤ) ^ 2
      = (-1) ^ n := by
  induction n with
  | zero => simp [fibPair]
  | succ n ih =>
    simp only [fibPair, Nat.cast_add, pow_succ] at ih ⊢
    linear_combination -ih

theorem fib_of_gap (e : ℕ) : ∀ d : ℕ, 1 ≤ d →
    |(d : ℤ) ^ 2 - d * e - (e : ℤ) ^ 2| = 1 → ∃ n, (d, e) = fibPair n := by
  induction e using Nat.strong_induction_on with
  | _ e ih =>
    intro d hd h
    rcases Nat.eq_zero_or_pos e with rfl | he
    · refine ⟨0, ?_⟩
      have h2 : (d : ℤ) ^ 2 = 1 := by
        have h3 : |(d : ℤ) ^ 2| = 1 := by simpa using h
        rwa [abs_of_nonneg (by positivity)] at h3
      have h4 : (1 : ℤ) ≤ d := by exact_mod_cast hd
      have h5 : (d : ℤ) = 1 := by nlinarith
      have h6 : d = 1 := by exact_mod_cast h5
      rw [h6]; rfl
    · have h2 : (1 : ℤ) ≤ e := by exact_mod_cast he
      have hde : e ≤ d := by
        by_contra hlt
        have h1 : (d : ℤ) + 1 ≤ e := by exact_mod_cast not_le.mp hlt
        have h3 := (abs_le.mp h.le).1
        have h4 : (1 : ℤ) ≤ d := by exact_mod_cast hd
        nlinarith
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hde
      have hk' : |(e : ℤ) ^ 2 - e * k - (k : ℤ) ^ 2| = 1 := by
        rw [← abs_neg, ← h]; congr 1; push_cast; ring
      have hke : k ≤ e := by
        by_contra hcon
        have h1 : (e : ℤ) + 1 ≤ k := by exact_mod_cast not_le.mp hcon
        have h3 := (abs_le.mp hk'.le).1
        nlinarith
      rcases hke.lt_or_eq with hlt | rfl
      · obtain ⟨n, hn⟩ := ih k hlt e he hk'
        refine ⟨n + 1, ?_⟩
        rw [fibPair, ← hn]
      · have h4 : (k : ℤ) ^ 2 = 1 := by
          have h5 : |(k : ℤ) ^ 2| = 1 := by
            rw [← abs_neg, ← hk']; congr 1; ring
          rwa [abs_of_nonneg (by positivity)] at h5
        have h5 : (k : ℤ) = 1 := by nlinarith
        have h6 : k = 1 := by exact_mod_cast h5
        subst h6
        exact ⟨2, rfl⟩

/-- The orders `d²` and `e (d + e)` differ by one exactly at consecutive Fibonacci numbers. -/
theorem strand_gap_iff_fib (d e : ℕ) (hd : 1 ≤ d) :
    |(d : ℤ) * d - (d + e) * e| = 1 ↔ ∃ n, (d, e) = fibPair n := by
  rw [(strand_orders (d : ℤ) e).1]
  constructor
  · exact fib_of_gap e d hd
  · rintro ⟨n, hn⟩
    have h := fib_gap n
    rw [← hn] at h
    rw [h]
    simp

section Tower

variable {R : Type*} [CommRing R]

/-- A double root `r` of `x^(n+1) + a x + b`: both coefficients are powers of `r`. -/
theorem double_root {n : ℕ} {a b r : R} (h : r ^ (n + 1) + a * r + b = 0)
    (h' : (n + 1 : R) * r ^ n + a = 0) : a = -((n + 1 : R) * r ^ n) ∧ b = n * r ^ (n + 1) := by
  have ha : a = -((n + 1 : R) * r ^ n) := by linear_combination h'
  refine ⟨ha, ?_⟩
  subst ha
  linear_combination h

/-- So `(a, b)` lies on a curve `b^n ~ a^(n+1)`, the closed braid `T(n, n+1)`. -/
theorem double_root_curve {n : ℕ} {a b r : R} (h : r ^ (n + 1) + a * r + b = 0)
    (h' : (n + 1 : R) * r ^ n + a = 0) :
    (n + 1 : R) ^ (n + 1) * b ^ n = (-1) ^ (n + 1) * (n : R) ^ n * a ^ (n + 1) := by
  obtain ⟨ha, hb⟩ := double_root h h'
  have h1 : ((-1 : R) ^ (n + 1)) * (-1) ^ (n + 1) = 1 := by rw [← mul_pow]; simp
  rw [ha, hb, neg_pow ((n + 1 : R) * r ^ n) (n + 1), mul_pow, mul_pow, ← pow_mul, ← pow_mul,
    Nat.mul_comm n (n + 1)]
  linear_combination (-((n + 1 : R) ^ (n + 1) * (n : R) ^ n * r ^ ((n + 1) * n))) * h1

/-- On `x^n = y^(n+1)` the neighbour `(n, n - 1)` has orders `n²` and `n² - 1`. -/
theorem tower_neighbour (n : R) : n * n - (n + 1) * (n - 1) = 1 := by ring

end Tower

section Klein

variable {R : Type*} [CommRing R]

/-- Klein's form of degree 12. -/
def kf (x y : R) : R := x * y * (x ^ 10 + 11 * x ^ 5 * y ^ 5 - y ^ 10)

/-- Klein's form of degree 20, with the signs of the page. -/
def kH (x y : R) : R :=
  -(x ^ 20 + y ^ 20) + 228 * (x ^ 15 * y ^ 5 - x ^ 5 * y ^ 15) - 494 * x ^ 10 * y ^ 10

/-- Klein's form of degree 30. -/
def kT (x y : R) : R :=
  x ^ 30 + y ^ 30 + 522 * (x ^ 25 * y ^ 5 - x ^ 5 * y ^ 25)
    - 10005 * (x ^ 20 * y ^ 10 + x ^ 10 * y ^ 20)

theorem klein_relation (x y : R) : kT x y ^ 2 + kH x y ^ 3 = 1728 * kf x y ^ 5 := by
  unfold kT kH kf; ring

theorem klein_scale (l x y : R) :
    kf (l * x) (l * y) = l ^ 12 * kf x y ∧ kH (l * x) (l * y) = l ^ 20 * kH x y ∧
      kH (l * x) (l * y) ^ 3 = l ^ 60 * kH x y ^ 3 ∧
      kf (l * x) (l * y) ^ 5 = l ^ 60 * kf x y ^ 5 := by
  unfold kf kH
  exact ⟨by ring, by ring, by ring, by ring⟩

end Klein

/-- Over a zero of `f`, with radius weight `s` and angle weight `t`, `H` has order `20 s` and `f` has
order `12 s + t`. They are as `3 : 2` exactly when `4 s = 3 t`. -/
theorem vertex_weights (s t : ℤ) : 2 * (20 * s) = 3 * (12 * s + t) ↔ 4 * s = 3 * t := by
  constructor <;> intro h <;> linarith

end QOU.BringsSurface.BlowUpOrders
