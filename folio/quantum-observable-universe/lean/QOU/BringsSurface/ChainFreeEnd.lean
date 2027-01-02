/-
Copyright (c) 2027 Quantum Observable Universe. All rights reserved.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The response of a chain of curves

A chain of `n` curves with a form that has `a + b` on the diagonal and, for neighbours `k`, `k + 1`, two
entries with product `a * b`, and zero elsewhere. Push at the last curve with strength one and read the
answer at the same curve. Everything holds over a commutative ring, and nothing is divided.

* `hsum a b n` is `a ^ (n-1) + a ^ (n-2) * b + ... + b ^ (n-1)`.
* `response`: the answer `x` at the free end satisfies `hsum (n+1) * x = hsum n`.
* `hsum_sq`: `hsum (n+1) ^ 2 - hsum n * hsum (n+2) = (a * b) ^ n`.
* `chain_response_statement`: the statement of the page: the general form, `t = q ^ 2` and `t = q⁻²` with
  `a = t`, `b = 1`, and the balanced form `a = q`, `b = q⁻¹`.
-/

namespace QOU.BringsSurface.ChainFreeEnd

variable {R : Type*} [CommRing R]

/-- `a ^ (n-1) + a ^ (n-2) * b + ... + b ^ (n-1)`, by adding one curve at a time. -/
def hsum (a b : R) : ℕ → R
  | 0 => 0
  | n + 1 => a * hsum a b n + b ^ n

theorem hsum_symm_step (a b : R) : ∀ n, hsum a b (n + 1) = b * hsum a b n + a ^ n
  | 0 => by simp [hsum]
  | n + 1 => by
    have h := hsum_symm_step a b n
    have e : hsum a b (n + 1) = a * hsum a b n + b ^ n := rfl
    show a * hsum a b (n + 1) + b ^ (n + 1) = b * hsum a b (n + 1) + a ^ (n + 1)
    rw [pow_succ, pow_succ]
    linear_combination a * h - b * e

/-- The rule of the determinants when one curve is added. -/
theorem hsum_rec (a b : R) (n : ℕ) :
    hsum a b (n + 2) = (a + b) * hsum a b (n + 1) - a * b * hsum a b n := by
  have h1 : hsum a b (n + 2) = a * hsum a b (n + 1) + b ^ (n + 1) := rfl
  have h2 : hsum a b (n + 1) = a * hsum a b n + b ^ n := rfl
  rw [h1, pow_succ]
  linear_combination (-b) * h2

theorem hsum_sq (a b : R) : ∀ n,
    hsum a b (n + 1) ^ 2 - hsum a b n * hsum a b (n + 2) = (a * b) ^ n
  | 0 => by simp [hsum]
  | n + 1 => by
    have h := hsum_sq a b n
    rw [pow_succ]
    linear_combination (-hsum a b (n + 1)) * hsum_rec a b (n + 1)
      + hsum a b (n + 2) * hsum_rec a b n + (a * b) * h

/-- `x 1, …, x n` is the answer of a chain of `n` curves to a push of strength one at curve `n`
(`x 0 = 0` stands for "no curve"). `u k` and `v k` are the two entries between curves `k`, `k + 1`. -/
structure Answers (a b : R) (u v : ℕ → R) (n : ℕ) (x : ℕ → R) : Prop where
  start : x 0 = 0
  inside : ∀ k, k + 1 < n → (a + b) * x (k + 1) = u (k + 1) * x (k + 2) + v k * x k
  last : ∀ k, k + 1 = n → (a + b) * x (k + 1) = 1 + v k * x k

theorem step {a b : R} {u v x : ℕ → R} {n : ℕ} (huv : ∀ k, u k * v k = a * b)
    (h : Answers a b u v n x) : ∀ k, k < n → hsum a b (k + 1) * x k = hsum a b k * (u k * x (k + 1))
  | 0, _ => by simp [hsum, h.start]
  | k + 1, hk => by
    have ih := step huv h k (by omega)
    have e := h.inside k hk
    rw [hsum_rec]
    linear_combination hsum a b (k + 1) * e + v k * ih + hsum a b k * x (k + 1) * huv k

/-- The answer at the free end. -/
theorem response {a b : R} {u v x : ℕ → R} {n : ℕ} (huv : ∀ k, u k * v k = a * b)
    (h : Answers a b u v (n + 1) x) : hsum a b (n + 2) * x (n + 1) = hsum a b (n + 1) := by
  have ih := step huv h n (by omega)
  have e := h.last n rfl
  rw [hsum_rec]
  linear_combination hsum a b (n + 1) * e + v n * ih + hsum a b n * x (n + 1) * huv n

/-- The change when one curve is added at the free end. -/
theorem change {a b : R} {u v u' v' x y : ℕ → R} {n : ℕ} (huv : ∀ k, u k * v k = a * b)
    (huv' : ∀ k, u' k * v' k = a * b) (hx : Answers a b u v (n + 1) x)
    (hy : Answers a b u' v' (n + 2) y) :
    hsum a b (n + 2) * hsum a b (n + 3) * (y (n + 2) - x (n + 1)) = (a * b) ^ (n + 1) := by
  linear_combination hsum a b (n + 2) * response huv' hy - hsum a b (n + 3) * response huv hx
    + hsum_sq a b (n + 1)

/-- The balanced quantum number `[n] = q ^ (n-1) + q ^ (n-3) + ... + q ^ (1-n)`. -/
def bracket (q : Rˣ) (n : ℕ) : R := hsum (q : R) ((q⁻¹ : Rˣ) : R) n

/-- `1 + q² + ... + q ^ (2n)` is `q ^ n * [n + 1]`. -/
theorem hsum_one (q : Rˣ) : ∀ n, hsum ((q : R) ^ 2) 1 (n + 1) = (q : R) ^ n * bracket q (n + 1)
  | 0 => by simp [bracket, hsum]
  | n + 1 => by
    have ih := hsum_one q n
    have e : hsum ((q : R) ^ 2) 1 (n + 2) = (q : R) ^ 2 * hsum ((q : R) ^ 2) 1 (n + 1) + 1 ^ (n + 1) := rfl
    have e' : bracket q (n + 2) = (q : R) * bracket q (n + 1) + ((q⁻¹ : Rˣ) : R) ^ (n + 1) := rfl
    have c : (q : R) ^ (n + 1) * ((q⁻¹ : Rˣ) : R) ^ (n + 1) = 1 := by
      rw [← mul_pow, Units.mul_inv, one_pow]
    rw [e, e', ih, one_pow]
    linear_combination (-1 : R) * c

theorem bracket_inv (q : Rˣ) : ∀ n, bracket q⁻¹ n = bracket q n
  | 0 => rfl
  | n + 1 => by
    have h := hsum_symm_step (q : R) ((q⁻¹ : Rˣ) : R) n
    have e : bracket q⁻¹ (n + 1) = ((q⁻¹ : Rˣ) : R) * bracket q⁻¹ n + (((q⁻¹)⁻¹ : Rˣ) : R) ^ n := rfl
    rw [e, bracket_inv q n, inv_inv]
    exact h.symm

/-- With `t = q²` the answer at the free end is `q⁻¹ [n+1] / [n+2]` for `n + 1` curves. -/
theorem response_square (q : Rˣ) {u v x : ℕ → R} {n : ℕ} (huv : ∀ k, u k * v k = (q : R) ^ 2)
    (hx : Answers ((q : R) ^ 2) 1 u v (n + 1) x) :
    (q : R) * bracket q (n + 2) * x (n + 1) = bracket q (n + 1) := by
  have h := response (by simpa using huv) hx
  rw [hsum_one q (n + 1), hsum_one q n] at h
  refine ((q.isUnit).pow n).mul_left_cancel ?_
  linear_combination h

/-- With `t = q²` the change is `1 / (q [n+2] [n+3])` for a chain that grows from `n+1` to `n+2`. -/
theorem change_square (q : Rˣ) {u v u' v' x y : ℕ → R} {n : ℕ}
    (huv : ∀ k, u k * v k = (q : R) ^ 2) (huv' : ∀ k, u' k * v' k = (q : R) ^ 2)
    (hx : Answers ((q : R) ^ 2) 1 u v (n + 1) x) (hy : Answers ((q : R) ^ 2) 1 u' v' (n + 2) y) :
    (q : R) * bracket q (n + 2) * bracket q (n + 3) * (y (n + 2) - x (n + 1)) = 1 := by
  have h := change (by simpa using huv) (by simpa using huv') hx hy
  rw [hsum_one q (n + 1), hsum_one q (n + 2), mul_one] at h
  have c : IsUnit ((q : R) ^ (2 * (n + 1))) := (q.isUnit).pow _
  refine c.mul_left_cancel ?_
  rw [mul_one]
  linear_combination h

/-- The balanced form has no factor: the change is `1 / ([n+2] [n+3])`. -/
theorem change_balanced (q : Rˣ) {u v u' v' x y : ℕ → R} {n : ℕ}
    (huv : ∀ k, u k * v k = 1) (huv' : ∀ k, u' k * v' k = 1)
    (hx : Answers (q : R) ((q⁻¹ : Rˣ) : R) u v (n + 1) x)
    (hy : Answers (q : R) ((q⁻¹ : Rˣ) : R) u' v' (n + 2) y) :
    bracket q (n + 2) * bracket q (n + 3) * (y (n + 2) - x (n + 1)) = 1 := by
  have h := change (by simpa using huv) (by simpa using huv') hx hy
  simpa [bracket] using h

/-- The statement of the page. `n + 1` is the number of curves before one is added. First the general
form with entries `a + b` and `a * b`; then `t = q²` with diagonal `1 + t`; then `t = q⁻²`; then the
balanced form with diagonal `q + q⁻¹`. -/
theorem chain_response_statement (n : ℕ) :
    (∀ (a b : R) (u v u' v' x y : ℕ → R), (∀ k, u k * v k = a * b) → (∀ k, u' k * v' k = a * b) →
      Answers a b u v (n + 1) x → Answers a b u' v' (n + 2) y →
      hsum a b (n + 2) * x (n + 1) = hsum a b (n + 1) ∧
      hsum a b (n + 2) * hsum a b (n + 3) * (y (n + 2) - x (n + 1)) = (a * b) ^ (n + 1)) ∧
    (∀ (q : Rˣ) (u v u' v' x y : ℕ → R), (∀ k, u k * v k = (q : R) ^ 2) →
      (∀ k, u' k * v' k = (q : R) ^ 2) → Answers ((q : R) ^ 2) 1 u v (n + 1) x →
      Answers ((q : R) ^ 2) 1 u' v' (n + 2) y →
      (q : R) * bracket q (n + 2) * x (n + 1) = bracket q (n + 1) ∧
      (q : R) * bracket q (n + 2) * bracket q (n + 3) * (y (n + 2) - x (n + 1)) = 1) ∧
    (∀ (q : Rˣ) (u v u' v' x y : ℕ → R), (∀ k, u k * v k = ((q⁻¹ : Rˣ) : R) ^ 2) →
      (∀ k, u' k * v' k = ((q⁻¹ : Rˣ) : R) ^ 2) →
      Answers (((q⁻¹ : Rˣ) : R) ^ 2) 1 u v (n + 1) x →
      Answers (((q⁻¹ : Rˣ) : R) ^ 2) 1 u' v' (n + 2) y →
      bracket q (n + 2) * bracket q (n + 3) * (y (n + 2) - x (n + 1)) = q) ∧
    (∀ (q : Rˣ) (u v u' v' x y : ℕ → R), (∀ k, u k * v k = 1) → (∀ k, u' k * v' k = 1) →
      Answers (q : R) ((q⁻¹ : Rˣ) : R) u v (n + 1) x →
      Answers (q : R) ((q⁻¹ : Rˣ) : R) u' v' (n + 2) y →
      bracket q (n + 2) * bracket q (n + 3) * (y (n + 2) - x (n + 1)) = 1) := by
  refine ⟨fun a b u v u' v' x y h h' hx hy => ⟨response h hx, change h h' hx hy⟩,
    fun q u v u' v' x y h h' hx hy => ⟨response_square q h hx, change_square q h h' hx hy⟩,
    fun q u v u' v' x y h h' hx hy => ?_,
    fun q u v u' v' x y h h' hx hy => change_balanced q h h' hx hy⟩
  have c := change_square q⁻¹ h h' hx hy
  rw [bracket_inv, bracket_inv] at c
  have e : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  linear_combination (q : R) * c - bracket q (n + 2) * bracket q (n + 3) * (y (n + 2) - x (n + 1)) * e

end QOU.BringsSurface.ChainFreeEnd
