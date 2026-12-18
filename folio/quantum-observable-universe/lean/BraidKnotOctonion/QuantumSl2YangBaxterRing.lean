import BraidKnotOctonion.QuantumSl2RepAlgebra
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The q-exponential product formula over a commutative ring

Ring form of `QuantumSl2YangBaxter` (matrix-to-end strangler, Layer C input).  Over a commutative
ring `R`, with `s` a unit with inverse `si` (`q = s²`, `qi = si²`) and the quantum factorials a
unit where they are inverted:

* `qbinom_pow`: the q-binomial theorem `(X + Y)ⁿ = Σ_k [n, k]_p Xᵏ Yⁿ⁻ᵏ` for `Y X = p X Y` in any
  `R`-algebra (`gauss`, the Pascal-rule coefficients);
* `rcoefOf_mul`: `c_a c_b = [a+b, a]_{qi²} c_{a+b}` for the R-matrix coefficients `rcoefOf`;
* `qexp_mul`: if `Y X = qi² X Y` and `X^{M+1} = Y^{M+1} = 0`, then
  `(Σ_{a ≤ M} c_a Xᵃ)(Σ_{b ≤ M} c_b Yᵇ) = Σ_{n ≤ 2M} c_n (X + Y)ⁿ`.

## Base ring (§7c)

`[CommRing R]`, `[Ring A] [Algebra R A]`; the inverses are `Ring.inverse` of the quantum
factorials, under explicit unit hypotheses.  No field.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. IV.2 (q-binomial) and VIII.2
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2

variable {R : Type*} [CommRing R]

/-- The `p`-binomial coefficients, by the Pascal rule for `Y X = p X Y`. -/
def gauss (p : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => gauss p n k + p ^ (k + 1) * gauss p n (k + 1)

theorem gauss_zero_right (p : R) (n : ℕ) : gauss p n 0 = 1 := by
  cases n <;> rfl

theorem gauss_of_lt (p : R) {n k : ℕ} (h : n < k) : gauss p n k = 0 := by
  induction n generalizing k with
  | zero => obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩; rfl
  | succ n ih =>
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp only [gauss, ih (by omega : n < k), ih (by omega : n < k + 1), mul_zero, add_zero]

theorem gauss_self (p : R) (n : ℕ) : gauss p n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [gauss, ih, gauss_of_lt p (Nat.lt_succ_self n), mul_zero, add_zero]

section Algebra

variable {A : Type*} [Ring A] [Algebra R A]

/-- `Y Xᵏ = pᵏ Xᵏ Y`. -/
theorem comm_pow {X Y : A} {p : R} (h : Y * X = p • (X * Y)) (k : ℕ) :
    Y * X ^ k = p ^ k • (X ^ k * Y) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul,
      ← mul_assoc, pow_succ]

/-- **The q-binomial theorem** for `Y X = p X Y`. -/
theorem qbinom_pow {X Y : A} {p : R} (h : Y * X = p • (X * Y)) (n : ℕ) :
    (X + Y) ^ n = ∑ k ∈ Finset.range (n + 1), gauss p n k • (X ^ k * Y ^ (n - k)) := by
  induction n with
  | zero => simp [gauss]
  | succ n ih =>
    rw [pow_succ', ih, add_mul, Finset.mul_sum, Finset.mul_sum]
    simp only [mul_smul_comm, ← mul_assoc, comm_pow h, smul_mul_assoc, smul_smul]
    have e1 : ∀ k ∈ Finset.range (n + 1),
        gauss p n k • (X * X ^ k * Y ^ (n - k)) = gauss p n k • (X ^ (k + 1) * Y ^ (n - k)) := by
      intro k _; rw [← pow_succ']
    have e2 : ∀ k ∈ Finset.range (n + 1),
        (gauss p n k * p ^ k) • (X ^ k * Y * Y ^ (n - k))
          = (gauss p n k * p ^ k) • (X ^ k * Y ^ (n + 1 - k)) := by
      intro k hk; have := Finset.mem_range.mp hk
      rw [mul_assoc, ← pow_succ', show n - k + 1 = n + 1 - k by omega]
    rw [Finset.sum_congr rfl e1, Finset.sum_congr rfl e2,
      Finset.sum_range_succ' (fun k => gauss p (n + 1) k • (X ^ k * Y ^ (n + 1 - k))),
      Finset.sum_range_succ' (fun k => (gauss p n k * p ^ k) • (X ^ k * Y ^ (n + 1 - k)))]
    simp only [gauss, add_smul, Finset.sum_add_distrib, gauss_zero_right, pow_zero, mul_one,
      Nat.sub_zero, Nat.add_sub_add_right]
    rw [Finset.sum_range_succ (fun k => (p ^ (k + 1) * gauss p n (k + 1)) • _),
      gauss_of_lt p (Nat.lt_succ_self n), mul_zero, zero_smul, add_zero]
    have e3 : ∀ k ∈ Finset.range n, (gauss p n (k + 1) * p ^ (k + 1)) • (X ^ (k + 1) * Y ^ (n - k))
        = (p ^ (k + 1) * gauss p n (k + 1)) • (X ^ (k + 1) * Y ^ (n - k)) := by
      intro k _; rw [mul_comm]
    rw [Finset.sum_congr rfl e3]
    abel

end Algebra

/-! ### The coefficients `c_n` multiply by the `qi²`-binomial -/

/-- `qi [a+b+2] = q^b [a+1] + qi^{a+2} [b+1]` when `q qi = 1`. -/
theorem qintOf_split {q qi : R} (hqi : q * qi = 1) (a b : ℕ) :
    qi * qintOf q qi (a + b + 2) = q ^ b * qintOf q qi (a + 1) + qi ^ (a + 2) * qintOf q qi (b + 1) := by
  induction b with
  | zero =>
    rw [qintOf_succ' q qi (a + 1)]
    simp only [pow_zero, one_mul, zero_add, qintOf_one, mul_one]
    linear_combination qintOf q qi (a + 1) * hqi
  | succ b ih =>
    rw [show a + (b + 1) + 2 = (a + b + 2) + 1 by ring, qintOf_succ' q qi (a + b + 2),
      qintOf_succ' q qi (b + 1)]
    linear_combination q * ih

theorem isUnit_qfactOf_of_le {q qi : R} {k n : ℕ} (hk : k ≤ n) (h : IsUnit (qfactOf q qi n)) :
    IsUnit (qfactOf q qi k) := by
  induction n with
  | zero => rwa [Nat.le_zero.mp hk]
  | succ n ih =>
    rcases Nat.lt_or_ge k (n + 1) with hlt | hge
    · rw [qfactOf_succ] at h
      exact ih (by omega) (isUnit_of_mul_isUnit_left h)
    · rwa [show k = n + 1 by omega]

/-- **`c_a c_b = [a+b, a]_{qi²} c_{a+b}`** over a commutative ring, when `[a+b]!` is a unit. -/
theorem rcoefOf_mul {s si : R} (hsi : s * si = 1) :
    ∀ (b a : ℕ), IsUnit (qfactOf (s ^ 2) (si ^ 2) (a + b)) →
      rcoefOf s si a * rcoefOf s si b = gauss ((si ^ 2) ^ 2) (a + b) a * rcoefOf s si (a + b) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  intro b
  induction b with
  | zero => intro a _; simp [rcoefOf_zero, gauss_self]
  | succ b ihb =>
    intro a
    induction a with
    | zero => intro _; simp [rcoefOf_zero, gauss_zero_right]
    | succ a iha =>
      intro hN
      have h1 := iha (isUnit_qfactOf_of_le (by omega) hN)
      have h2 := ihb (a + 1) (isUnit_qfactOf_of_le (by omega) hN)
      rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by ring] at hN ⊢
      rw [show a + (b + 1) = a + b + 1 by ring] at h1
      rw [show a + 1 + b = a + b + 1 by ring] at h2
      rw [show gauss ((si ^ 2) ^ 2) (a + b + 1 + 1) (a + 1)
          = gauss ((si ^ 2) ^ 2) (a + b + 1) a
            + ((si ^ 2) ^ 2) ^ (a + 1) * gauss ((si ^ 2) ^ 2) (a + b + 1) (a + 1) from rfl]
      have ha := rcoefOf_succ s si a (isUnit_qfactOf_of_le (by omega) hN)
      have hb := rcoefOf_succ s si b (isUnit_qfactOf_of_le (by omega) hN)
      have hn := rcoefOf_succ s si (a + b + 1) hN
      have hz : IsUnit (qintOf (s ^ 2) (si ^ 2) (a + b + 1 + 1)) := by
        rw [qfactOf_succ] at hN; exact isUnit_of_mul_isUnit_right hN
      have hsplit := qintOf_split hqi a b
      rw [show a + b + 2 = a + b + 1 + 1 by ring] at hsplit
      -- cancel the unit `z = [a+b+2]`
      refine hz.mul_left_injective ?_
      set G1 := gauss ((si ^ 2) ^ 2) (a + b + 1) a
      set G2 := gauss ((si ^ 2) ^ 2) (a + b + 1) (a + 1)
      set x := qintOf (s ^ 2) (si ^ 2) (a + 1)
      set y := qintOf (s ^ 2) (si ^ 2) (b + 1)
      set z := qintOf (s ^ 2) (si ^ 2) (a + b + 1 + 1)
      set Q := s ^ 2
      set Qi := si ^ 2
      -- `z = Q (Q^b x + Qi^{a+2} y)`
      have hz' : z = Q * (Q ^ b * x + Qi ^ (a + 2) * y) := by
        rw [← hsplit]; linear_combination (-z) * hqi
      set C := rcoefOf s si (a + b + 1)
      have ea : (Q * Qi) ^ a = 1 := by rw [hqi, one_pow]
      linear_combination
        (rcoefOf s si (a + 1) * rcoefOf s si (b + 1)) * hz'
        + (Q ^ (b + 1) * rcoefOf s si (b + 1)) * ha
        + (Q * Qi ^ (a + 2) * rcoefOf s si (a + 1)) * hb
        + (Q ^ (a + b + 1) * (Q - Qi)) * h1
        + (Q ^ (b + 1) * Qi ^ (a + 2) * (Q - Qi)) * h2
        - (G1 + (Qi ^ 2) ^ (a + 1) * G2) * hn
        - (G2 * C * (Q - Qi) * Q ^ (b + 1) * Qi ^ (a + 2)) * ea

/-- A double sum over `a, b ≤ L` of terms vanishing unless `a, b ≤ M` reduces to `a, b ≤ M`. -/
theorem sum_tri_eq_sum_sq {B : Type*} [AddCommMonoid B] (g : ℕ → ℕ → B) (M L : ℕ) (hML : 2 * M ≤ L)
    (hg : ∀ a b, (M < a ∨ M < b) → g a b = 0) :
    ∑ a ∈ Finset.range (L + 1), ∑ b ∈ Finset.range (L + 1 - a), g a b
      = ∑ a ∈ Finset.range (M + 1), ∑ b ∈ Finset.range (M + 1), g a b := by
  have step1 : ∀ a ∈ Finset.range (L + 1),
      ∑ b ∈ Finset.range (L + 1 - a), g a b = ∑ b ∈ Finset.range (M + 1), g a b := by
    intro a ha
    by_cases haM : a ≤ M
    · refine (Finset.sum_subset (Finset.range_mono (by omega)) ?_).symm
      intro b _ hb
      exact hg a b (Or.inr (by simpa using hb))
    · rw [Finset.sum_eq_zero fun b _ => hg a b (Or.inl (by omega)),
        Finset.sum_eq_zero fun b _ => hg a b (Or.inl (by omega))]
  rw [Finset.sum_congr rfl step1]
  refine (Finset.sum_subset (Finset.range_mono (by omega)) ?_).symm
  intro a _ ha
  exact Finset.sum_eq_zero fun b _ => hg a b (Or.inl (by simpa using ha))

/-- **The q-exponential product formula** over a commutative ring. If `Y X = qi² X Y` and
`X^{M+1} = Y^{M+1} = 0`, then `(Σ_{a ≤ M} c_a Xᵃ)(Σ_{b ≤ M} c_b Yᵇ) = Σ_{n ≤ 2M} c_n (X + Y)ⁿ`,
when `[2M]!` is a unit. -/
theorem qexp_mul {A : Type*} [Ring A] [Algebra R A] {s si : R} (hsi : s * si = 1) {X Y : A}
    (h : Y * X = ((si ^ 2) ^ 2) • (X * Y)) (M : ℕ) (hX : X ^ (M + 1) = 0) (hY : Y ^ (M + 1) = 0)
    (hint : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * M))) :
    (∑ a ∈ Finset.range (M + 1), rcoefOf s si a • X ^ a)
        * (∑ b ∈ Finset.range (M + 1), rcoefOf s si b • Y ^ b)
      = ∑ n ∈ Finset.range (2 * M + 1), rcoefOf s si n • (X + Y) ^ n := by
  have hterm : ∀ n ∈ Finset.range (2 * M + 1), rcoefOf s si n • (X + Y) ^ n
      = ∑ k ∈ Finset.range (n + 1),
          (rcoefOf s si k * rcoefOf s si (n - k)) • (X ^ k * Y ^ (n - k)) := by
    intro n hn
    have hn' := Finset.mem_range.mp hn
    rw [qbinom_pow h, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' := Finset.mem_range.mp hk
    rw [smul_smul, rcoefOf_mul hsi (n - k) k
        (isUnit_qfactOf_of_le (by omega) hint),
      show k + (n - k) = n by omega, mul_comm]
  rw [Finset.sum_congr rfl hterm,
    Finset.sum_range_diag_flip (2 * M + 1)
      (fun a b => (rcoefOf s si a * rcoefOf s si b) • (X ^ a * Y ^ b)),
    Finset.sum_mul_sum]
  rw [sum_tri_eq_sum_sq (fun a b => (rcoefOf s si a * rcoefOf s si b) • (X ^ a * Y ^ b)) M (2 * M)
    le_rfl]
  · refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [smul_mul_smul_comm]
  · intro a b hab
    rcases hab with hab | hab
    · rw [pow_eq_zero_of_le (by omega) hX, zero_mul, smul_zero]
    · rw [pow_eq_zero_of_le (by omega) hY, mul_zero, smul_zero]

end QOU.Mass.QuantumSl2.Alg
