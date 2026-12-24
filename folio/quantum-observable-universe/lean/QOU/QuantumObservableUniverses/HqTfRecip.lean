import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.QuantumObservableUniverses.HqTfRecip

Companion to `docs/audits/2026-12-06-hq-tf-recip-attempt.md` (Conditional, never Derived).
Generic over a commutative ring `R` (rule 7c): `q⁻¹ = qi` with `hq : q * qi = 1`, `[2]⁻¹ = ei`
with `he : (q + qi) * ei = 1`.  No `[Field]`, no division, no `field_simp`, no measured value, and no
instance of any conjecture class.

Proved here (sorry-free):
* the Markov axiom forces a **per-level ratio that depends on `n`**: coset decomposition of the
  symmetriser gives `Q_n · y_n = y_{n-1} · (1 + (z/q)(Q_n - 1))` (`rho_relation`), `Q_n = Σ q^{2m}`,
  `z/q = q·ei` (`z_mul_qi`), and `Q_{n+1} = q^n [n+1]` (`Q_eq`);
* that ratio is never constant: `y_{n+2} y_n = y_{n+1}² - ei^{2n+2}` (`y_defect`), so a constant ratio
  would give `1 = 0` (`no_constant_ratio`);
* under convention D `z z̄ = ei²` (`z_mul_zb`), so the per-strand normalisation `(z z̄)^{-1/2}` of
  the Markov link invariant is `[2]`;
* the skein step at `n → n+1`: `z̄ - z = -h` (`zb_sub_z`), and the tower of `δ = σ⁻¹ - σ` insertions is
  geometric with **no** one-row weights (`delta_tower`);
* the Hecke involution `σ ↦ -σ⁻¹` acts on parameters by `q ↦ -q⁻¹`: it preserves `h`, `s = z̄ - z`
  and swaps `p₊ ↔ p₋` (`tau_h`, `tau_pplus`, `tau_pminus`, `tau_z`), and the row weights are
  invariant (`qn_tau`, `y_tau`), so it does **not** turn the Sym series into a Λ series;
* the Koszul pair identity `(1 - p₊ s)(1 - p₋ s) = 1 - s + ei² s²` (`koszul_poly`).
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.HqTfRecip

open Finset

variable {R : Type*} [CommRing R]

/-- Quantum integers by the Pieri recursion `[n+2] = [2][n+1] - [n]`. -/
def qn (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + qi) * qn q qi (n + 1) - qn q qi n

/-- One-row Markov weight (convention D): `y_(n) = [n+1] · ei^n`, `ei = [2]⁻¹`. -/
def y (q qi ei : R) (n : ℕ) : R := qn q qi (n + 1) * ei ^ n

/-- `Q_n = Σ_{m<n} q^{2m}`, the Poincaré sum of the coset representatives. -/
def Q (q : R) (n : ℕ) : R := ∑ m ∈ range n, q ^ (2 * m)

theorem qn_succ_q {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    qn q qi (n + 1) = q * qn q qi n + qi ^ n := by
  induction n with
  | zero => simp [qn]
  | succ n ih =>
    have e : qn q qi (n + 2) = (q + qi) * qn q qi (n + 1) - qn q qi n := rfl
    rw [e, ih]
    have : qi * (q * qn q qi n) = qn q qi n := by
      calc qi * (q * qn q qi n) = (q * qi) * qn q qi n := by ring
        _ = qn q qi n := by rw [hq]; ring
    calc (q + qi) * (q * qn q qi n + qi ^ n) - qn q qi n
        = q * (q * qn q qi n + qi ^ n) + (qi * (q * qn q qi n) - qn q qi n) + qi ^ (n + 1) := by ring
      _ = q * (q * qn q qi n + qi ^ n) + qi ^ (n + 1) := by rw [this]; ring

theorem qn_succ_qi {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    qn q qi (n + 1) = qi * qn q qi n + q ^ n := by
  have hq' : qi * q = 1 := by rw [mul_comm]; exact hq
  have h := qn_succ_q (q := qi) (qi := q) hq' n
  -- `qn` is symmetric in `(q, qi)`
  have sym : ∀ m : ℕ, qn qi q m = qn q qi m := by
    intro m
    induction m using Nat.twoStepInduction with
    | zero => simp [qn]
    | one => simp [qn]
    | more n ih1 ih2 =>
      have e1 : qn qi q (n + 2) = (qi + q) * qn qi q (n + 1) - qn qi q n := rfl
      have e2 : qn q qi (n + 2) = (q + qi) * qn q qi (n + 1) - qn q qi n := rfl
      rw [e1, e2, ih1, ih2]; ring
  rw [← sym (n + 1), h, sym n]

/-- `Q_{n+1} = q^n [n+1]`. -/
theorem Q_eq {q qi : R} (hq : q * qi = 1) (n : ℕ) : Q q (n + 1) = q ^ n * qn q qi (n + 1) := by
  induction n with
  | zero => simp [Q, qn]
  | succ n ih =>
    have e : Q q (n + 2) = Q q (n + 1) + q ^ (2 * (n + 1)) := by simp [Q, sum_range_succ]
    rw [e, ih, qn_succ_qi hq (n + 1)]
    have : q ^ (n + 1) * qi = q ^ n := by
      calc q ^ (n + 1) * qi = q ^ n * (q * qi) := by ring
        _ = q ^ n := by rw [hq]; ring
    calc q ^ n * qn q qi (n + 1) + q ^ (2 * (n + 1))
        = (q ^ (n + 1) * qi) * qn q qi (n + 1) + q ^ (n + 1) * q ^ (n + 1) := by rw [this]; ring
      _ = q ^ (n + 1) * (qi * qn q qi (n + 1) + q ^ (n + 1)) := by ring

/-- With `he : [2]·ei = 1` and convention D (`z [2] = q²`), `z = q² ei` and `z q⁻¹ = q ei = p₊`. -/
theorem z_mul_qi {q qi ei z : R} (hq : q * qi = 1) (he : (q + qi) * ei = 1)
    (hz : z * (q + qi) = q ^ 2) : z * qi = q * ei := by
  have h1 : z = q ^ 2 * ei := by
    calc z = z * ((q + qi) * ei) := by rw [he]; ring
      _ = (z * (q + qi)) * ei := by ring
      _ = q ^ 2 * ei := by rw [hz]
  rw [h1]
  calc q ^ 2 * ei * qi = (q * qi) * (q * ei) := by ring
    _ = q * ei := by rw [hq]; ring

/-- **The per-level relation the Markov axiom forces** (coset decomposition of the symmetriser):
`Q_{n+1} · y_{n+1} = y_n · (1 + (z q⁻¹)(Q_{n+1} - 1))`, with `z q⁻¹ = p₊`. -/
theorem rho_relation {q qi ei : R} (hq : q * qi = 1) (he : (q + qi) * ei = 1) (n : ℕ) :
    Q q (n + 1) * y q qi ei (n + 1)
      = y q qi ei n * (1 + (q * ei) * (Q q (n + 1) - 1)) := by
  rw [Q_eq hq n]
  unfold y
  have e2 : qn q qi (n + 2) = q * qn q qi (n + 1) + qi ^ (n + 1) := qn_succ_q hq (n + 1)
  have hqq : q ^ n * qi ^ (n + 1) = qi := by
    calc q ^ n * qi ^ (n + 1) = (q * qi) ^ n * qi := by ring
      _ = qi := by rw [hq]; ring
  have key : q ^ n * qn q qi (n + 2) * ei = 1 + q * ei * (q ^ n * qn q qi (n + 1) - 1) := by
    rw [e2]
    have : q ^ n * (q * qn q qi (n + 1) + qi ^ (n + 1)) * ei
        = q ^ (n + 1) * qn q qi (n + 1) * ei + (q ^ n * qi ^ (n + 1)) * ei := by ring
    rw [this, hqq]
    linear_combination he
  have step : q ^ n * qn q qi (n + 1) * (qn q qi (n + 2) * ei ^ (n + 1))
      = qn q qi (n + 1) * ei ^ n * (q ^ n * qn q qi (n + 2) * ei) := by ring
  rw [step, key]

/-- A constant per-level ratio is impossible: `y_{n+2} y_n = y_{n+1}² - ei^{2n+2}`. -/
theorem y_defect (q qi ei : R) (n : ℕ) :
    y q qi ei (n + 2) * y q qi ei n = y q qi ei (n + 1) ^ 2 - ei ^ (2 * n + 2) := by
  have a : ∀ m : ℕ, qn q qi (m + 2) * qn q qi m - qn q qi (m + 1) ^ 2 = -1 := by
    intro m
    induction m with
    | zero => simp [qn]
    | succ m ih =>
      have e1 : qn q qi (m + 3) = (q + qi) * qn q qi (m + 2) - qn q qi (m + 1) := rfl
      have e0 : qn q qi (m + 2) = (q + qi) * qn q qi (m + 1) - qn q qi m := rfl
      rw [e1]
      have : qn q qi m = (q + qi) * qn q qi (m + 1) - qn q qi (m + 2) := by rw [e0]; ring
      rw [this] at ih
      linear_combination ih
  unfold y
  have := a (n + 1)
  linear_combination (ei ^ (2 * n + 2)) * this

theorem no_constant_ratio [Nontrivial R] {q qi ei : R} (he : (q + qi) * ei = 1) (n : ℕ) :
    y q qi ei (n + 2) * y q qi ei n ≠ y q qi ei (n + 1) ^ 2 := by
  intro h
  have h0 : ei ^ (2 * n + 2) = 0 := by
    have := y_defect q qi ei n
    rw [h] at this; linear_combination this
  have h1 : ((q + qi) * ei) ^ (2 * n + 2) = 1 := by rw [he]; simp
  rw [mul_pow, h0] at h1
  simp at h1

/-- Skein step at `n → n+1`: `z̄ - z = -(q - q⁻¹)`, with `z = q² ei`, `z̄ = q⁻² ei`. -/
theorem zb_sub_z {q qi ei : R} (he : (q + qi) * ei = 1) :
    qi ^ 2 * ei - q ^ 2 * ei = -(q - qi) := by
  linear_combination (-(q - qi)) * he

/-- Under convention D, `z · z̄ = ei²`: the per-strand normalisation `(z z̄)^{-1/2}` of the
Markov link invariant (de Boer–Goeree, eq. 3.10) is `[2]`, the quantum dimension, and `z̄ / z = q⁻⁴`. -/
theorem z_mul_zb {q qi ei : R} (hq : q * qi = 1) :
    (q ^ 2 * ei) * (qi ^ 2 * ei) = ei ^ 2 := by
  calc (q ^ 2 * ei) * (qi ^ 2 * ei) = (q * qi) ^ 2 * ei ^ 2 := by ring
    _ = ei ^ 2 := by rw [hq]; ring

/-- If the `δ = σ⁻¹ - σ` insertions each multiply the closure by `z̄ - z = -h`, the tower sum is
geometric and braid independent: it carries no one-row weight. -/
theorem delta_tower (h t : R) (a : ℕ → R) (ha : ∀ k, a (k + 1) = (-h) * a k) (M : ℕ) :
    (1 + t * h) * ∑ k ∈ range M, t ^ k * a k = a 0 * (1 - (-(t * h)) ^ M) := by
  have ak : ∀ k, a k = (-h) ^ k * a 0 := by
    intro k; induction k with
    | zero => simp
    | succ k ih => rw [ha, ih]; ring
  induction M with
  | zero => simp
  | succ M ih =>
    rw [sum_range_succ, mul_add, ih, ak M]
    ring

/-- Hecke involution `σ ↦ -σ⁻¹` acts on parameters as `q ↦ -q⁻¹`, `q⁻¹ ↦ -q`, `[2]⁻¹ ↦ -[2]⁻¹`. -/
theorem tau_h (q qi : R) : (-qi) - (-q) = q - qi := by ring

theorem tau_pplus (qi ei : R) : (-qi) * (-ei) = qi * ei := by ring
theorem tau_pminus (q ei : R) : (-q) * (-ei) = q * ei := by ring

/-- `z(q') = -z̄(q)` for `q' = -q⁻¹`. -/
theorem tau_z {q qi ei : R} (he : (q + qi) * ei = 1) :
    (-qi) ^ 2 * (-ei) = -(q ^ 2 * ei - (q - qi)) := by
  linear_combination (q - qi) * he

/-- `[n]_{-q⁻¹} = (-1)^{n+1} [n]_q`. -/
theorem qn_tau (q qi : R) (n : ℕ) :
    qn (-qi) (-q) n = (-1) ^ (n + 1) * qn q qi n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [qn]
  | one => simp [qn]
  | more n ih1 ih2 =>
    have e1 : qn (-qi) (-q) (n + 2) = ((-qi) + (-q)) * qn (-qi) (-q) (n + 1) - qn (-qi) (-q) n := rfl
    have e2 : qn q qi (n + 2) = (q + qi) * qn q qi (n + 1) - qn q qi n := rfl
    rw [e1, e2, ih1, ih2]; ring

/-- The one-row weights are invariant under the Hecke involution: `y_(n)(q') = y_(n)(q)`. -/
theorem y_tau (q qi ei : R) (n : ℕ) : y (-qi) (-q) (-ei) n = y q qi ei n := by
  unfold y
  rw [qn_tau q qi (n + 1)]
  have : ((-1 : R) ^ (n + 1 + 1) * qn q qi (n + 1)) * (-ei) ^ n
      = ((-1) ^ (n + 2) * (-1) ^ n) * qn q qi (n + 1) * ei ^ n := by rw [neg_pow ei n]; ring
  rw [this]
  have h2 : ((-1 : R) ^ (n + 2) * (-1) ^ n) = 1 := by
    rw [← pow_add]; have : n + 2 + n = 2 * (n + 1) := by ring
    rw [this, pow_mul]; simp
  rw [h2]; ring

/-- Koszul pair: `(1 - p₊ s)(1 - p₋ s) = 1 - s + ei² s²`, `p₊ = q ei`, `p₋ = q⁻¹ ei`. -/
theorem koszul_poly {q qi ei : R} (hq : q * qi = 1) (he : (q + qi) * ei = 1) (s : R) :
    (1 - (q * ei) * s) * (1 - (qi * ei) * s) = 1 - s + ei ^ 2 * s ^ 2 := by
  have h1 : q * ei + qi * ei = 1 := by linear_combination he
  have h2 : (q * ei) * (qi * ei) = ei ^ 2 := by
    calc (q * ei) * (qi * ei) = (q * qi) * ei ^ 2 := by ring
      _ = ei ^ 2 := by rw [hq]; ring
  linear_combination (-s) * h1 + s ^ 2 * h2

end QOU.QuantumObservableUniverses.HqTfRecip
