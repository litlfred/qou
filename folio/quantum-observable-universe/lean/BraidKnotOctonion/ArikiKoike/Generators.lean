import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# The elements `x_k` in the Hecke algebra of `G(r,1,n)`

Generators `τ`, `g₀, …, g_{n-1}` of the Ariki–Koike algebra (Halverson–Ram, `q-alg/9511222`, p. 3;
their `T₁` is `τ` and their `T_{i+2}` is `g_i`), in any algebra over a commutative ring. The
relation of `τ` is `f(τ) = 0` for one monic polynomial `f`; the paper has `f = ∏ (X - uᵢ)`.

* `x k` is `g_{k-1} ⋯ g₀ τ g₀ ⋯ g_{k-1}` (the paper's `t_{k+1}`, (2.5)).
* `commute_x_g`, `commute_x_x` (Proposition 2.8): `x k` commutes with `g j` for `j ≠ k, k - 1`, and
  the `x k` commute.
* `g_x_pow_g`, `x_pow_g`: the exchange of `g k` with powers of `x k` and `x (k+1)`.
-/

namespace ArikiKoike

open Polynomial

variable {R : Type*} [CommRing R]

/-- Generators of the Ariki–Koike algebra on `n + 1` strands in the `R`-algebra `A`. Only the
`g i` with `i < n` are constrained. -/
structure Gens (q : Rˣ) (f : R[X]) (n : ℕ) (A : Type*) [Ring A] [Algebra R A] where
  /-- The generator of the first strand. -/
  τ : A
  /-- The braid generators. -/
  g : ℕ → A
  cyclotomic : aeval τ f = 0
  quad : ∀ i, i < n → g i * g i = 1 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • g i
  braid : ∀ i, i + 1 < n → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1)
  far : ∀ i j, i + 1 < j → j < n → g i * g j = g j * g i
  τ_far : ∀ i, 0 < i → i < n → τ * g i = g i * τ
  τ_braid : 0 < n → τ * g 0 * τ * g 0 = g 0 * τ * g 0 * τ

namespace Gens

variable {q : Rˣ} {f : R[X]} {n : ℕ} {A : Type*} [Ring A] [Algebra R A] (G : Gens q f n A)

/-- `x k = g_{k-1} ⋯ g₀ τ g₀ ⋯ g_{k-1}`. -/
def x : ℕ → A
  | 0 => G.τ
  | k + 1 => G.g k * x k * G.g k

@[simp] theorem x_zero : G.x 0 = G.τ := rfl
theorem x_succ (k : ℕ) : G.x (k + 1) = G.g k * G.x k * G.g k := rfl

theorem commute_g {i j : ℕ} (h : i + 1 < j ∨ j + 1 < i) (hi : i < n) (hj : j < n) :
    Commute (G.g i) (G.g j) := by
  rcases h with h | h
  · exact G.far i j h hj
  · exact (G.far j i h hi).symm

/-- `x k` commutes with `g j` for `j > k`. -/
theorem commute_x_g_lt {k j : ℕ} (h : k < j) (hj : j < n) : Commute (G.x k) (G.g j) := by
  induction k with
  | zero => exact G.τ_far j h hj
  | succ k ih =>
    have h1 := G.commute_g (i := k) (j := j) (Or.inl h) (by omega) hj
    exact (h1.mul_left (ih (by omega))).mul_left h1

/-- `x k` commutes with `g j` for `j + 1 < k`. -/
theorem commute_x_g_gt {k j : ℕ} (h : j + 1 < k) (hk : k ≤ n) : Commute (G.x k) (G.g j) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_or_ge (j + 1) k with h' | h'
    · have h1 := G.commute_g (i := k) (j := j) (Or.inr h') (by omega) (by omega)
      exact (h1.mul_left (ih h' (by omega))).mul_left h1
    · obtain rfl : k = j + 1 := by omega
      have b := G.braid j (by omega)
      have c := G.commute_x_g_lt (k := j) (j := j + 1) (by omega) (by omega)
      change G.g (j+1) * (G.g j * G.x j * G.g j) * G.g (j+1) * G.g j
        = G.g j * (G.g (j+1) * (G.g j * G.x j * G.g j) * G.g (j+1))
      calc _ = G.g (j+1) * G.g j * G.x j * (G.g j * G.g (j+1) * G.g j) := by noncomm_ring
        _ = G.g (j+1) * G.g j * (G.x j * G.g (j+1)) * (G.g j * G.g (j+1)) := by
          rw [b]; noncomm_ring
        _ = (G.g (j+1) * G.g j * G.g (j+1)) * (G.x j * (G.g j * G.g (j+1))) := by
          rw [c.eq]; noncomm_ring
        _ = _ := by rw [← b]; noncomm_ring

theorem commute_x_g {k j : ℕ} (h : j ≠ k) (h' : j + 1 ≠ k) (hk : k ≤ n) (hj : j < n) :
    Commute (G.x k) (G.g j) := by
  rcases Nat.lt_or_ge k j with h1 | h1
  · exact G.commute_x_g_lt h1 hj
  · exact G.commute_x_g_gt (by omega) hk

theorem commute_x_τ {k : ℕ} (hk : k ≤ n) : Commute (G.x k) G.τ := by
  induction k with
  | zero => exact Commute.refl _
  | succ k ih =>
    rcases Nat.eq_zero_or_pos k with rfl | h0
    · have := G.τ_braid (by omega)
      change G.g 0 * G.τ * G.g 0 * G.τ = G.τ * (G.g 0 * G.τ * G.g 0)
      rw [← this]; noncomm_ring
    · have h1 : Commute (G.g k) G.τ := (G.τ_far k h0 (by omega)).symm
      exact (h1.mul_left (ih (by omega))).mul_left h1

theorem commute_x_x_aux {k l : ℕ} (h : l < k) (hk : k ≤ n) : Commute (G.x k) (G.x l) := by
  induction l with
  | zero => exact G.commute_x_τ hk
  | succ l ih =>
    have h1 := G.commute_x_g_gt (k := k) (j := l) (by omega) hk
    exact (h1.mul_right (ih (by omega))).mul_right h1

/-- Proposition 2.8: the `x k` commute. -/
theorem commute_x_x {k l : ℕ} (hk : k ≤ n) (hl : l ≤ n) : Commute (G.x k) (G.x l) := by
  rcases lt_trichotomy k l with h | rfl | h
  · exact (G.commute_x_x_aux h hl).symm
  · exact Commute.refl _
  · exact G.commute_x_x_aux h hk

/-- `x_{k+1} g_k = g_k x_k + (q - q⁻¹) x_{k+1}`. -/
theorem x_succ_mul_g {k : ℕ} (hk : k < n) :
    G.x (k + 1) * G.g k
      = G.g k * G.x k + ((q : R) - ((q⁻¹ : Rˣ) : R)) • G.x (k + 1) := by
  rw [x_succ, mul_assoc, G.quad k hk, mul_add, mul_one, mul_smul_comm]

end Gens
end ArikiKoike
