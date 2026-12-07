/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

/-!
# QOU.MassTheory.MuonQuantumVolume — what a quantum volume can change in the muon row

Companion to `QOU.MassTheory.MuonRelation.MuonLeptonRelation`, whose volume `v` is already a
parameter. Replacing `Vol(4₁)` by a `q`-object `V(q)` (probe
`computations/probes/muon_quantum_volume/`) is therefore a choice of `v`, not a new class. This
file proves the two exact facts the probe relies on. No measured value appears.

1. **Two-pin elimination.** If one carrier `X` sits in both the proton pin
   `R_p = a·X·F − c` and the muon relation `R_μ = X`, then `a·F·R_μ = R_p + c`: the muon ratio
   no longer contains `X`, so a consistent replacement of the volume reaches `m_μ` only through
   the `q₀` that the proton pin solves for.
2. **Quantum integers against classical counts.** For `0 ≤ p ≤ 1` the Jackson integer
   `[n]_p = Σ_{k<n} pᵏ` lies between `1` and `n`; for `q > 0` the balanced (quantum-dimension)
   integer `Σ_{k<n} q^{n−1−2k}` is at least `n`. So, term by term, `1/(n·[n]_p) ≥ 1/n²` and
   `1/(n·[n]_q) ≤ 1/n²`: the two `q`-dilogarithms deform `Σ sin(nπ/3)/n²` in opposite
   directions on every term.
-/

namespace QOU.MassTheory.MuonQuantumVolume

open Finset

/-- **Two-pin elimination.** With one carrier `X` in the proton pin `rp = a·X·F − c` and in the
muon relation `rmu = X`, the muon ratio is fixed by the pin without `X`: `a·F·rmu = rp + c`. -/
theorem two_pin_elimination {R : Type*} [CommRing R] {a F X c rp rmu : R}
    (hp : rp = a * X * F - c) (hmu : rmu = X) : a * F * rmu = rp + c := by
  subst hmu; rw [hp]; ring

/-- Field form of the elimination: `rmu = (rp + c)/(a·F)` whenever `a·F ≠ 0`. -/
theorem two_pin_elimination_div {K : Type*} [Field K] {a F X c rp rmu : K}
    (hp : rp = a * X * F - c) (hmu : rmu = X) (h : a * F ≠ 0) : rmu = (rp + c) / (a * F) := by
  rw [eq_div_iff h, mul_comm]; exact two_pin_elimination hp hmu

/-- The Jackson integer `[n]_p = 1 + p + ⋯ + p^{n−1}`. -/
def jacksonInt {K : Type*} [Semiring K] (p : K) (n : ℕ) : K := ∑ k ∈ range n, p ^ k

/-- For `0 ≤ p ≤ 1`, `[n]_p ≤ n`. -/
theorem jacksonInt_le {p : ℝ} (h0 : 0 ≤ p) (h1 : p ≤ 1)
    (n : ℕ) : jacksonInt p n ≤ n := by
  unfold jacksonInt
  calc ∑ k ∈ range n, p ^ k ≤ ∑ _k ∈ range n, (1 : ℝ) :=
        sum_le_sum fun k _ => pow_le_one₀ h0 h1
    _ = n := by simp

/-- For `0 ≤ p` and `n ≥ 1`, `1 ≤ [n]_p`. -/
theorem one_le_jacksonInt {p : ℝ} (h0 : 0 ≤ p) {n : ℕ}
    (hn : 1 ≤ n) : 1 ≤ jacksonInt p n := by
  unfold jacksonInt
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [sum_range_succ']
  simp only [pow_zero]
  exact le_add_of_nonneg_left (sum_nonneg fun k _ => pow_nonneg h0 _)

/-- The balanced quantum integer `[n]_q = Σ_{k<n} q^{n−1−2k}` (the quantum dimension of the
`n`-dimensional irreducible `U_q(sl₂)`-module), written with integer powers. -/
def balancedInt {K : Type*} [DivisionRing K] (q : K) (n : ℕ) : K :=
  ∑ k ∈ range n, q ^ ((n : ℤ) - 1 - 2 * k)

/-- `x + x⁻¹ ≥ 2` for `x > 0`. -/
theorem two_le_add_inv {x : ℝ} (hx : 0 < x) :
    2 ≤ x + x⁻¹ := by
  have h : 0 ≤ (x - 1) ^ 2 / x := div_nonneg (sq_nonneg _) hx.le
  have e : (x - 1) ^ 2 / x = x + x⁻¹ - 2 := by field_simp; ring
  linarith [e ▸ h]

/-- For `q > 0`, the balanced quantum integer is at least the classical count: `n ≤ [n]_q`. -/
theorem le_balancedInt {q : ℝ} (hq : 0 < q) (n : ℕ) :
    (n : ℝ) ≤ balancedInt q n := by
  unfold balancedInt
  have hrefl : ∑ k ∈ range n, q ^ ((n : ℤ) - 1 - 2 * k)
      = ∑ k ∈ range n, (q ^ ((n : ℤ) - 1 - 2 * k))⁻¹ := by
    rw [← sum_range_reflect]
    refine sum_congr rfl fun k hk => ?_
    have hk' : k < n := mem_range.mp hk
    rw [← zpow_neg]
    congr 1
    have e : ((n - 1 - k : ℕ) : ℤ) = (n : ℤ) - 1 - k := by omega
    rw [e]; ring
  have two : 2 * (n : ℝ) ≤ 2 * ∑ k ∈ range n, q ^ ((n : ℤ) - 1 - 2 * k) := by
    calc 2 * (n : ℝ) = ∑ _k ∈ range n, (2 : ℝ) := by simp [mul_comm]
      _ ≤ ∑ k ∈ range n, (q ^ ((n : ℤ) - 1 - 2 * k) + (q ^ ((n : ℤ) - 1 - 2 * k))⁻¹) :=
          sum_le_sum fun k _ => two_le_add_inv (zpow_pos hq _)
      _ = 2 * ∑ k ∈ range n, q ^ ((n : ℤ) - 1 - 2 * k) := by
          rw [sum_add_distrib, ← hrefl]; ring
  linarith

end QOU.MassTheory.MuonQuantumVolume
