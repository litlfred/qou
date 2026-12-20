import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.QuantumObservableUniverses.HqMarkovTowerPremises

Companion to `docs/audits/2026-12-06-hq-grand-canonical-attempt.md` (Conditional, never Derived).
Generic over a commutative ring `R` (rule 7c): `q⁻¹ = qi` with `hq : q * qi = 1`,
`[2]⁻¹ = ei` with `he : (q + qi) * ei = 1`, and `(q²+1)⁻¹ = ui` where used.  No `[Field]`, no
division, no measured value, no instance of any conjecture class.

Proved here (all sorry-free):
* quantum integers by the Pieri recursion, `qn_mul_sub` (`[n](q - q⁻¹) = qⁿ - q⁻ⁿ`);
* **Markov branching** (`branching`): the convention-D one-row weights `y_(n) = [n+1]/[2]ⁿ`
  satisfy `y_(n) = y_(n+1)(box right) + y_(n+1)(box below)` (restriction `tr_{n+1}|H_n = tr_n`);
* **Gibbs form** (`yRow_succ`): `y_(n+1) = p₊ y_(n) + p₋ⁿ⁺¹`, `p₊ = q/[2]`, `p₋ = q⁻¹/[2]`,
  `p₊ + p₋ = 1`, `p₊p₋ = [2]⁻²` (so `y_(n) = hₙ(p₊,p₋)` and `y_(1^k) = e_k(p₊,p₋)`);
* **Koszul reciprocity with Markov weights** (`markov_reciprocity`): the truncated row series times
  the *finite* column polynomial `1 - s + y_(1,1) s²` is `1` up to an explicit remainder;
* **the sign and the size of the fugacity** (`zb_eq`, `h_eq_two_mul`): `z̄ := z(1/q) = z - h`
  and `h = [2]·o`, so `-o·[2] = z̄ - z`;
* `Hecke` relation gives `σ⁻¹ = σ - h` and `tr(x σ⁻¹) = (z - h) tr(x)` (`trace_inv`);
* the Markov *stabilisation* sum is geometric (`stab_partial`), braid independent, not `H_q`;
* `HqTowerVertexWeight`: a content-bearing `Prop` class bundling the surviving premises
  (no instance), and `amp_mul_den`: it forces `amp * (1 + h + o²) = 1`.
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.HqMarkovTower

open Finset

variable {R : Type*} [CommRing R]

/-- Quantum integers by the Pieri / fusion recursion `[n+2] = [2][n+1] - [n]`. -/
def qn (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + qi) * qn q qi (n + 1) - qn q qi n

theorem pieri (q qi : R) (j : ℕ) :
    (q + qi) * qn q qi (j + 1) = qn q qi (j + 2) + qn q qi j := by
  simp only [qn]; ring

theorem qn_mul_sub {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    qn q qi n * (q - qi) = q ^ n - qi ^ n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [qn]
  | one => simp [qn]
  | more n ih1 ih2 =>
    simp only [qn] at *
    linear_combination (q + qi) * ih2 - ih1 + (q ^ n - qi ^ n) * hq

/-- Markov one-row weight at convention D (the `N = 2` quantum trace): `y_(n) = [n+1] · [2]⁻ⁿ`. -/
def yRow (q qi ei : R) (n : ℕ) : R := qn q qi (n + 1) * ei ^ n

/-- Markov restriction `tr_{n+1}|H_n = tr_n` on a two-row shape of spin `j`: the weight of the
parent is the sum of the weights of its two children (the second child has weight `[0] = 0` when
`j = 0`; the third-row child has weight `0` under convention D). -/
theorem branching {q qi ei : R} (he : (q + qi) * ei = 1) (n j : ℕ) :
    qn q qi (j + 1) * ei ^ n
      = qn q qi (j + 2) * ei ^ (n + 1) + qn q qi j * ei ^ (n + 1) := by
  have hp := pieri q qi j
  linear_combination (-(qn q qi (j + 1) * ei ^ n)) * he + ei ^ (n + 1) * hp

theorem qn_succ_succ {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    qn q qi (n + 2) = q * qn q qi (n + 1) + qi ^ (n + 1) := by
  induction n with
  | zero => simp [qn]
  | succ n ih =>
    have h3 : qn q qi (n + 3) = (q + qi) * qn q qi (n + 2) - qn q qi (n + 1) := rfl
    rw [show n + 1 + 2 = n + 3 from rfl, h3]
    linear_combination qi * ih + qn q qi (n + 1) * hq

/-- Gibbs form: `y_(n+1) = p₊ y_(n) + p₋ⁿ⁺¹`, `p₊ = q [2]⁻¹`, `p₋ = q⁻¹ [2]⁻¹`. -/
theorem yRow_succ {q qi ei : R} (hq : q * qi = 1) (n : ℕ) :
    yRow q qi ei (n + 1) = (q * ei) * yRow q qi ei n + (qi * ei) ^ (n + 1) := by
  unfold yRow
  rw [qn_succ_succ hq n]
  ring

theorem pp_add_pm {q qi ei : R} (he : (q + qi) * ei = 1) : q * ei + qi * ei = 1 := by
  linear_combination he

theorem pp_mul_pm {q qi ei : R} (hq : q * qi = 1) : (q * ei) * (qi * ei) = ei ^ 2 := by
  linear_combination ei ^ 2 * hq

/-- Truncated Koszul reciprocity for the fusion coefficients (formal, any commutative ring). -/
theorem partial_fusion (q qi t : R) (M : ℕ) :
    (∑ n ∈ range (M + 1), t ^ n * qn q qi (n + 1)) * (1 - (q + qi) * t + t ^ 2)
      = 1 - qn q qi (M + 2) * t ^ (M + 1) + qn q qi (M + 1) * t ^ (M + 2) := by
  induction M with
  | zero => simp [qn]
  | succ M ih =>
    have h3 : qn q qi (M + 3) = (q + qi) * qn q qi (M + 2) - qn q qi (M + 1) := rfl
    rw [sum_range_succ, add_mul, ih, show M + 1 + 2 = M + 3 from rfl,
      show M + 1 + 1 = M + 2 from rfl, h3]
    ring

/-- **Markov-weight form.** With `s` the per-level fugacity and `y_(n)` the convention-D row
weights, the truncated row series times the finite column polynomial `1 - s + y_(1,1) s²`
(`y_(1) = 1`, `y_(1,1) = [2]⁻²`, `y_(1^k) = 0` for `k ≥ 3`) is `1` up to an explicit remainder. -/
theorem markov_reciprocity {q qi ei : R} (he : (q + qi) * ei = 1) (s : R) (M : ℕ) :
    (∑ n ∈ range (M + 1), s ^ n * yRow q qi ei n) * (1 - s + ei ^ 2 * s ^ 2)
      = 1 - yRow q qi ei (M + 1) * s ^ (M + 1) + yRow q qi ei M * ei ^ 2 * s ^ (M + 2) := by
  have h := partial_fusion q qi (ei * s) M
  have e1 : (∑ n ∈ range (M + 1), s ^ n * yRow q qi ei n)
      = ∑ n ∈ range (M + 1), (ei * s) ^ n * qn q qi (n + 1) := by
    refine sum_congr rfl fun n _ => ?_
    unfold yRow; ring
  have e2 : (1 - s + ei ^ 2 * s ^ 2) = 1 - (q + qi) * (ei * s) + (ei * s) ^ 2 := by
    linear_combination s * he
  rw [e1, e2, h]
  unfold yRow
  ring

/-- `z̄ := z(1/q)` equals `z - h` (negative-stabilisation parameter), from the convention-D
equations `z [2] = q²` and `z̄ [2] = q⁻²`. -/
theorem zb_eq {q qi ei z zb : R} (he : (q + qi) * ei = 1) (hz : z * (q + qi) = q ^ 2)
    (hzb : zb * (q + qi) = qi ^ 2) : zb = z - (q - qi) := by
  have h1 : (z - zb) * (q + qi) = (q - qi) * (q + qi) := by linear_combination hz - hzb
  linear_combination (-ei) * h1 + (z - zb - (q - qi)) * he

theorem h_eq_two_mul {q qi ei : R} (he : (q + qi) * ei = 1) :
    (q - qi) = (q + qi) * ((q - qi) * ei) := by
  linear_combination (-(q - qi)) * he

/-- `-o = (z̄ - z)/[2]`, i.e. `ei * (z̄ - z) = -((q - qi) * ei)`. -/
theorem neg_o_eq {q qi ei z zb : R} (he : (q + qi) * ei = 1) (hz : z * (q + qi) = q ^ 2)
    (hzb : zb * (q + qi) = qi ^ 2) : ei * (zb - z) = -((q - qi) * ei) := by
  rw [zb_eq he hz hzb]; ring

/-- `[2]⁻¹ = q (q²+1)⁻¹`, so `o = (q-qi) ei = (q²-1)(q²+1)⁻¹`. -/
theorem ei_eq {q qi ei ui : R} (hq : q * qi = 1) (he : (q + qi) * ei = 1)
    (hu : (q ^ 2 + 1) * ui = 1) : ei = q * ui := by
  linear_combination (-ei) * hu + (ui * q) * he - (ui * ei) * hq

theorem o_eq {q qi ei ui : R} (hq : q * qi = 1) (he : (q + qi) * ei = 1)
    (hu : (q ^ 2 + 1) * ui = 1) : (q - qi) * ei = (q ^ 2 - 1) * ui := by
  rw [ei_eq hq he hu]
  linear_combination (-ui) * hq

/-- Two modes: `(1 - s p₊)(1 - s p₋) = 1 - s + [2]⁻² s²`.  The exponent `2` counts the
K-modes (rows of the two-row truncation), not vertices. -/
theorem euler_two_factor {q qi ei : R} (hq : q * qi = 1) (he : (q + qi) * ei = 1) (s : R) :
    (1 - s * (q * ei)) * (1 - s * (qi * ei)) = 1 - s + ei ^ 2 * s ^ 2 := by
  linear_combination (-s) * he + (ei ^ 2 * s ^ 2) * hq

/-- Hecke relation `σ² = hσ + 1` and invertibility give `σ⁻¹ = σ - h`; hence the Markov
parameter of the negative stabilisation is `z - h`. -/
theorem trace_inv {A : Type*} [Ring A] [Algebra R A] (τ : A →+ R)
    (hτ_smul : ∀ (r : R) (y : A), τ (r • y) = r * τ y) (σ σ' : A) (h z : R)
    (hinv' : σ' * σ = 1) (hecke : σ * σ = algebraMap R A h * σ + 1)
    (hz : ∀ x : A, τ (x * σ) = z * τ x) (x : A) :
    τ (x * σ') = (z - h) * τ x := by
  have e : σ' = σ - algebraMap R A h := by
    have h1 : σ' * (σ * σ) = σ' * (algebraMap R A h * σ + 1) := by rw [hecke]
    have h2 : σ' * (algebraMap R A h * σ + 1) = algebraMap R A h + σ' := by
      rw [mul_add, mul_one, ← mul_assoc, ← Algebra.commutes h σ', mul_assoc, hinv', mul_one]
    have h3 : σ' * (σ * σ) = σ := by rw [← mul_assoc, hinv', one_mul]
    rw [h3, h2] at h1
    rw [h1, add_sub_cancel_left]
  rw [e, mul_sub, map_sub, hz, ← Algebra.commutes h x, ← Algebra.smul_def, hτ_smul]
  ring

theorem stab_term {z : R} (a : ℕ → R) (ha : ∀ k, a (k + 1) = z * a k) (k : ℕ) :
    a k = z ^ k * a 0 := by
  induction k with
  | zero => simp
  | succ k ih => rw [ha, ih]; ring

theorem geom_trunc (x : R) (M : ℕ) :
    (∑ k ∈ range (M + 1), x ^ k) * (1 - x) = 1 - x ^ (M + 1) := by
  induction M with
  | zero => simp
  | succ M ih => rw [sum_range_succ, add_mul, ih]; ring

/-- Markov *stabilisation* sum: geometric, braid independent, `a 0 / (1 - t z)`.  This is a
different series from `H_q` (it has no `[n+1]` and no `o²`). -/
theorem stab_partial {z : R} (a : ℕ → R) (ha : ∀ k, a (k + 1) = z * a k) (t : R) (M : ℕ) :
    (∑ k ∈ range (M + 1), t ^ k * a k) * (1 - t * z) = a 0 * (1 - (t * z) ^ (M + 1)) := by
  have : ∀ k, a k = z ^ k * a 0 := stab_term a ha
  have e : (∑ k ∈ range (M + 1), t ^ k * a k) = ∑ k ∈ range (M + 1), (t * z) ^ k * a 0 :=
    sum_congr rfl fun k _ => by rw [this k]; ring
  rw [e, ← sum_mul, mul_assoc, mul_comm (a 0), ← mul_assoc]
  have g : (∑ k ∈ range (M + 1), (t * z) ^ k) * (1 - t * z) = 1 - (t * z) ^ (M + 1) :=
    geom_trunc (t * z) M
  rw [g]; ring

/-- The **conditional class** bundling the surviving premises, with content and no instance.
`z`, `z̄` are the convention-D Markov parameters of `σ` and `σ⁻¹`; `amp` is the one-sided
weak-vertex weight.  Premises (documented in the audit):
(P1) the vertex amplitude is the sum over the tower `n ≥ 0` of the one-row Markov weight times
a per-level factor (field `tower`), (P2) the *row* family, not the column family or its
reciprocal, (P4) the per-level factor is `s = z̄ - z`.  `[2]⁻¹`-exponent counting modes (P5) and
K-weights (P3) are not premises: they follow from the convention-D weights. -/
class HqTowerVertexWeight (q qi ei z zb amp : R) : Prop where
  hq : q * qi = 1
  he : (q + qi) * ei = 1
  markovD : z * (q + qi) = q ^ 2
  markovD_bar : zb * (q + qi) = qi ^ 2
  tower : ∀ M : ℕ,
    amp - ∑ n ∈ range (M + 1), (zb - z) ^ n * yRow q qi ei n
      = amp * (yRow q qi ei (M + 1) * (zb - z) ^ (M + 1)
          - yRow q qi ei M * ei ^ 2 * (zb - z) ^ (M + 2))

/-- Consequence (the `Y(-h) = 1/(1 + h + o²)` identification): `amp · (1 + h + o²) = 1`. -/
theorem amp_mul_den {q qi ei z zb amp : R} (c : HqTowerVertexWeight q qi ei z zb amp) :
    amp * (1 + (q - qi) + ((q - qi) * ei) ^ 2) = 1 := by
  have h0 := c.tower 0
  have hs : zb - z = -(q - qi) := by rw [zb_eq c.he c.markovD c.markovD_bar]; ring
  have y0 : yRow q qi ei 0 = 1 := by simp [yRow, qn]
  have y1 : yRow q qi ei 1 = 1 := by
    simp only [yRow, qn]; linear_combination c.he
  simp only [zero_add, sum_range_one, pow_zero, one_mul, pow_one, y0, y1, hs] at h0
  linear_combination h0

end QOU.QuantumObservableUniverses.HqMarkovTower
