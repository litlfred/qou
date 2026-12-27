import Mathlib.Tactic
import Mathlib.Algebra.Ring.GeomSum

/-!
# QOU.Nuclear.QuantumSpectralMeasure — the cubic spectral pole with quantum integers

Audit of `conj:linear-spectral-measure` (thread "Critically audit and narrow the conjectures",
2026-12-07). The production multiplier `ℳ₁(x) = (1 + x)/(1 − x)³` is the generating series
`∑_{k ≥ 1} k² x^{k-1}` of a *linear* mode ladder `λ_k − λ₀ = k Δ`
(`SpectralLoopCurrentBridge.cubic_casimir_generating_series`). The weight `k²` is a classical
count. This file replaces it by quantum integers and records what changes.

* **Base `x` quantum integers** `[k]_x = 1 + x + ⋯ + x^{k-1}` (`qnat`):
  `(1 − x)(1 − x²)(1 − x³) ∑_{k=1}^{N} [k]_x² x^{k-1} = (1 + x²) − tail_N(x)` with an explicit
  tail (`quantum_casimir_generating_series`), so for `|x| < 1` the quantum multiplier is
  `ℳ₁^q(x) = (1 + x²)/((1 − x)(1 − x²)(1 − x³))`: the pole `(1 − x)³` becomes the
  `q`-Pochhammer `(x; x)₃`.
  It is strictly below the classical one on `0 < x < 1`, by the factor
  `(1 + x²)/((1 + x)²(1 + x + x²))` (`quantumM1_mul`, `quantumM1_lt_classical`), which is
  `1/6` at `x = 1`.
* **Symmetric quantum integers** `[k]_q = (q^k − q^{-k})/(q − q^{-1})`: at the linear argument
  `x = q⁻¹` every term `[k]_q² x^{k-1}` is at least `1` once `q ≥ 1` (`one_le_symTerm`), so the
  series diverges: no closed form exists at the production argument.

No measured value enters: everything is a polynomial identity or an inequality over an ordered
commutative ring, stated division-free.
-/

namespace QOU.Nuclear.QuantumSpectralMeasure

open Finset

variable {R : Type*} [CommRing R]

/-- The quantum integer `[k]_x = ∑_{i<k} x^i`. At `x = 1` it is `k`. -/
def qnat (x : R) (k : ℕ) : R := ∑ i ∈ range k, x ^ i

theorem qnat_one (k : ℕ) : qnat (1 : R) k = k := by simp [qnat]

/-- Truncated quantum Casimir series `∑_{k=1}^{N} [k]_x² x^{k-1}`. -/
def qCasimirTrunc (x : R) (N : ℕ) : R := ∑ k ∈ range N, qnat x (k + 1) ^ 2 * x ^ k

/-- Tail of the truncated quantum series, written in `y = x^N`. -/
def qTail (x : R) (N : ℕ) : R :=
  (x ^ N) ^ 3 * x ^ 2 * (1 + x) - 2 * (x ^ N) ^ 2 * x * (1 + x + x ^ 2)
    + x ^ N * (1 + 2 * x + 2 * x ^ 2 + x ^ 3)

/-- **Exact finite identity.** `(1−x)(1−x²)(1−x³) ∑_{k=1}^{N} [k]_x² x^{k−1} = (1+x²) − tail_N`. -/
theorem quantum_casimir_generating_series (x : R) (N : ℕ) :
    (1 - x) * (1 - x ^ 2) * (1 - x ^ 3) * qCasimirTrunc x N = (1 + x ^ 2) - qTail x N := by
  induction N with
  | zero => simp [qCasimirTrunc, qTail]; ring
  | succ n ih =>
    have h : (1 - x) * qnat x (n + 1) = 1 - x ^ (n + 1) := mul_neg_geom_sum x (n + 1)
    rw [qCasimirTrunc, sum_range_succ, ← qCasimirTrunc, mul_add, ih]
    unfold qTail
    linear_combination
      (1 + x) * (1 + x + x ^ 2) * (1 - x) * x ^ n *
        ((1 - x) * qnat x (n + 1) + (1 - x ^ (n + 1))) * h

/-- At `x = 1` the quantum weight is the classical `k²`. -/
theorem qCasimirTrunc_one (N : ℕ) :
    qCasimirTrunc (1 : R) N = ∑ k ∈ range N, ((k : R) + 1) ^ 2 := by
  simp [qCasimirTrunc, qnat_one]

section Cleared

/-! Division-free statements (base ring, §7c): a multiplier is any `M` with its denominator
cleared, `(1 − x)³·M = 1 + x` (classical) or `(1 − x)(1 − x²)(1 − x³)·Q = 1 + x²` (quantum). -/

/-- **The ratio.** If `1 − x` is a unit, the quantum and classical multipliers satisfy
`Q·(1 + x)²(1 + x + x²) = M·(1 + x²)`. -/
theorem quantumM1_mul {x M Q : R} (hu : IsUnit (1 - x)) (hM : (1 - x) ^ 3 * M = 1 + x)
    (hQ : (1 - x) * (1 - x ^ 2) * (1 - x ^ 3) * Q = 1 + x ^ 2) :
    Q * ((1 + x) ^ 2 * (1 + x + x ^ 2)) = M * (1 + x ^ 2) := by
  apply (hu.pow 3).mul_left_cancel
  linear_combination (1 + x) * hQ - (1 + x ^ 2) * hM

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **The quantum multiplier is strictly smaller** than the classical one on `0 < x < 1`. -/
theorem quantumM1_lt_classical {x M Q : R} (h0 : 0 < x) (h1 : x < 1) (hu : IsUnit (1 - x))
    (hM : (1 - x) ^ 3 * M = 1 + x)
    (hQ : (1 - x) * (1 - x ^ 2) * (1 - x ^ 3) * Q = 1 + x ^ 2) : Q < M := by
  have key := quantumM1_mul hu hM hQ
  have hc3 : 0 < (1 - x) ^ 3 := pow_pos (by linarith) 3
  have hMpos : 0 < M := by
    by_contra hneg; push_neg at hneg
    have : (1 - x) ^ 3 * M ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hc3.le hneg
    linarith
  have hD : 1 + x ^ 2 < (1 + x) ^ 2 * (1 + x + x ^ 2) := by
    nlinarith [pow_pos h0 2, pow_pos h0 3, pow_pos h0 4]
  by_contra hle; push_neg at hle
  have hD0 : 0 < (1 + x) ^ 2 * (1 + x + x ^ 2) := by positivity
  nlinarith [mul_le_mul_of_nonneg_right hle hD0.le, mul_lt_mul_of_pos_left hD hMpos]

/-- The top summand bounds a quantum integer with base `≥ 1`. -/
theorem pow_le_qnat {y : R} (hy : 1 ≤ y) (k : ℕ) (hk : 1 ≤ k) : y ^ (k - 1) ≤ qnat y k := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  simp only [qnat, Nat.add_sub_cancel, sum_range_succ]
  have : 0 ≤ ∑ i ∈ range m, y ^ i := sum_nonneg fun i _ => pow_nonneg (by linarith) i
  linarith

/-- **Divergence at the linear argument.** Let `s = [k]_q` be the symmetric quantum integer,
`s·q^{k-1} = ∑_{i<k} q^{2i}`, and `t = [k]_q²·q^{-(k-1)}` the `k`-th term of the series at
`x = q⁻¹`, `t·q^{k-1} = s²`. For `q ≥ 1` every such term is at least `1`. -/
theorem one_le_symTerm {q s t : R} (hq : 1 ≤ q) (k : ℕ) (hk : 1 ≤ k)
    (hs : s * q ^ (k - 1) = qnat (q ^ 2) k) (ht : t * q ^ (k - 1) = s ^ 2) : 1 ≤ t := by
  have hq0 : 0 < q := by linarith
  have hp : 0 < q ^ (k - 1) := pow_pos hq0 _
  have h1 : 1 ≤ q ^ (k - 1) := one_le_pow₀ hq
  have hb : (q ^ 2) ^ (k - 1) ≤ qnat (q ^ 2) k := pow_le_qnat (one_le_pow₀ hq) k hk
  have hsq : q ^ (k - 1) * q ^ (k - 1) = (q ^ 2) ^ (k - 1) := by
    rw [← pow_mul, mul_comm 2, pow_mul]; ring
  have hs' : q ^ (k - 1) ≤ s := by
    by_contra h; push_neg at h
    have : s * q ^ (k - 1) < q ^ (k - 1) * q ^ (k - 1) := mul_lt_mul_of_pos_right h hp
    linarith
  have hss : q ^ (k - 1) * q ^ (k - 1) ≤ s ^ 2 := by nlinarith
  by_contra h; push_neg at h
  have : t * q ^ (k - 1) < 1 * q ^ (k - 1) := mul_lt_mul_of_pos_right h hp
  nlinarith

/-- Hence the partial sums of the symmetric series grow at least linearly. -/
theorem le_sum_symTerm {q : R} (hq : 1 ≤ q) (s t : ℕ → R)
    (hs : ∀ k, s k * q ^ k = qnat (q ^ 2) (k + 1)) (ht : ∀ k, t k * q ^ k = s k ^ 2) (N : ℕ) :
    (N : R) ≤ ∑ k ∈ range N, t k := by
  calc (N : R) = ∑ _k ∈ range N, (1 : R) := by simp
    _ ≤ _ := sum_le_sum fun k _ =>
      one_le_symTerm hq (k + 1) (by omega) (by simpa using hs k) (by simpa using ht k)

end Cleared

end QOU.Nuclear.QuantumSpectralMeasure
