/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add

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

/-- Unit form of the elimination: `rmu = (a·F)⁻¹·(rp + c)` whenever `a·F` is a unit `u` of `R`. -/
theorem two_pin_elimination_unit {R : Type*} [CommRing R] {a F X c rp rmu : R} (u : Rˣ)
    (hp : rp = a * X * F - c) (hmu : rmu = X) (hu : (u : R) = a * F) :
    rmu = ↑u⁻¹ * (rp + c) := by
  rw [← two_pin_elimination hp hmu, ← hu, ← mul_assoc, Units.inv_mul, one_mul]

/-- **The additive target.** If the proton pin carries an extra term `w`,
`rp = a·X·F − c + w`, and the muon relation is `rmu = X`, then `w = rp + c − a·F·rmu`: the term
needed to make both relations hold is fixed by the two ratios and `F`, with no volume. -/
theorem two_pin_offset_target {R : Type*} [CommRing R] {a F X c w rp rmu : R}
    (hp : rp = a * X * F - c + w) (hmu : rmu = X) : w = rp + c - a * F * rmu := by
  subst hmu; rw [hp]; ring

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
`n`-dimensional irreducible `U_q(sl₂)`-module), for a unit `q` of a commutative ring, written
with integer powers in the unit group. -/
def balancedInt {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) : R :=
  ∑ k ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R)

/-- `x + x⁻¹ ≥ 2` for a positive unit `x` of `ℝ`. -/
theorem two_le_add_inv (x : ℝˣ) (hx : 0 < (x : ℝ)) :
    2 ≤ (x : ℝ) + ↑x⁻¹ := by
  have h1 : (x : ℝ) * ↑x⁻¹ = 1 := x.mul_inv
  have h2 : 0 < (↑x⁻¹ : ℝ) := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  nlinarith [sq_nonneg ((x : ℝ) - 1), mul_pos hx h2]

/-- For a positive unit `q` of `ℝ`, the balanced quantum integer is at least the classical
count: `n ≤ [n]_q`. -/
theorem le_balancedInt (q : ℝˣ) (hq : 0 < (q : ℝ)) (n : ℕ) :
    (n : ℝ) ≤ balancedInt q n := by
  unfold balancedInt
  have hpos : ∀ m : ℤ, 0 < ((q ^ m : ℝˣ) : ℝ) := fun m => by
    rw [Units.val_zpow_eq_zpow_val]; exact zpow_pos hq _
  have hrefl : ∑ k ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : ℝˣ) : ℝ)
      = ∑ k ∈ range n, (↑(q ^ ((n : ℤ) - 1 - 2 * k))⁻¹ : ℝ) := by
    rw [← sum_range_reflect]
    refine sum_congr rfl fun k hk => ?_
    have hk' : k < n := mem_range.mp hk
    rw [← zpow_neg]
    congr 2
    have e : ((n - 1 - k : ℕ) : ℤ) = (n : ℤ) - 1 - k := by omega
    rw [e]; ring
  have two : 2 * (n : ℝ) ≤ 2 * ∑ k ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : ℝˣ) : ℝ) := by
    calc 2 * (n : ℝ) = ∑ _k ∈ range n, (2 : ℝ) := by simp [mul_comm]
      _ ≤ ∑ k ∈ range n, (((q ^ ((n : ℤ) - 1 - 2 * k) : ℝˣ) : ℝ)
            + (↑(q ^ ((n : ℤ) - 1 - 2 * k))⁻¹ : ℝ)) :=
          sum_le_sum fun k _ => two_le_add_inv _ (hpos _)
      _ = 2 * ∑ k ∈ range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : ℝˣ) : ℝ) := by
          rw [sum_add_distrib, ← hrefl]; ring
  linarith

/-! ## The scale operator behind `Q_J`

`Q_J` is not a fixed number: it is built from the dilation `T_p f(x) = f(p·x)`, `p = q⁻¹`. The
dilation does not commute with multiplication by `x` (`dilate_mul_x`: `T_p ∘ x = p · x ∘ T_p`, a
Weyl pair), and the Jackson derivative `D_p f(x) = (f(x) − f(p·x))/((1 − p)·x)` built from it
sends the truncated Jackson dilogarithm `Σ_{n=1}^{N} xⁿ/(n·[n]_p)` exactly to the truncated
`−log(1 − x) = Σ_{n=1}^{N} xⁿ/n` (`x_mul_jacksonDeriv_jacksonDilogTrunc`). So the `q`-volume is the
Jackson antiderivative of the classical integrand, and moving `q` moves it. -/

/-- The dilation `T_p f (x) = f (p·x)`. -/
def dilate {K : Type*} [Mul K] (p : K) (f : K → K) : K → K := fun x => f (p * x)

/-- Multiplication by the coordinate, `M f (x) = x·f(x)`. -/
def mulX {K : Type*} [Mul K] (f : K → K) : K → K := fun x => x * f x

/-- **Weyl relation.** Dilation and multiplication by `x` `p`-commute: `T_p (M f) = p · M (T_p f)`. -/
theorem dilate_mul_x {K : Type*} [CommRing K] (p : K) (f : K → K) (x : K) :
    dilate p (mulX f) x = p * mulX (dilate p f) x := by
  simp only [dilate, mulX]; ring

/-- The Jackson derivative `D_p f (x) = (f x − f (p·x)) / ((1 − p)·x)`. -/
noncomputable def jacksonDeriv (p : ℝ) (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  (f x - dilate p f x) / ((1 - p) * x)

/-- `1 − pⁿ = (1 − p)·[n]_p`. -/
theorem one_sub_pow_eq (p : ℝ) (n : ℕ) : 1 - p ^ n = (1 - p) * jacksonInt p n := by
  unfold jacksonInt
  have h := geom_sum_mul p n
  linear_combination h

/-- The truncated Jackson dilogarithm `Σ_{n=1}^{N} xⁿ/(n·[n]_p)`. -/
noncomputable def jacksonDilogTrunc (p : ℝ) (N : ℕ) (x : ℝ) : ℝ :=
  ∑ n ∈ Finset.Icc 1 N, x ^ n / (n * jacksonInt p n)

/-- **The Jackson derivative inverts the `q`-volume construction.** For `0 ≤ p < 1` and `x ≠ 0`,
`x · D_p (Σ_{n=1}^{N} xⁿ/(n·[n]_p)) = Σ_{n=1}^{N} xⁿ/n` exactly, at every truncation `N`. -/
theorem x_mul_jacksonDeriv_jacksonDilogTrunc {p : ℝ} (h0 : 0 ≤ p) (h1 : p < 1) (N : ℕ)
    {x : ℝ} (hx : x ≠ 0) :
    x * jacksonDeriv p (jacksonDilogTrunc p N) x = ∑ n ∈ Finset.Icc 1 N, x ^ n / n := by
  have hp : (1 - p) ≠ 0 := by linarith
  unfold jacksonDeriv dilate jacksonDilogTrunc
  rw [← Finset.sum_sub_distrib, mul_div_assoc', mul_comm x, mul_div_mul_right _ _ hx,
    Finset.sum_div]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn1 : 1 ≤ n := (Finset.mem_Icc.mp hn).1
  have hJ : jacksonInt p n ≠ 0 := (lt_of_lt_of_le one_pos (one_le_jacksonInt h0 hn1)).ne'
  have hnr : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have e := one_sub_pow_eq p n
  rw [mul_pow, ← sub_div, ← one_sub_mul, e, div_eq_div_iff (by positivity) hnr]
  rw [div_mul_eq_mul_div, div_eq_iff (mul_ne_zero hnr hJ)]
  ring

/-- Finite `q`-difference equation of the `q`-Pochhammer symbol:
`(x; p)_{N+1} = (1 − x)·(p·x; p)_N`. -/
theorem qPochhammer_succ {K : Type*} [CommRing K] (x p : K) (N : ℕ) :
    ∏ k ∈ range (N + 1), (1 - x * p ^ k) = (1 - x) * ∏ k ∈ range N, (1 - (p * x) * p ^ k) := by
  rw [prod_range_succ']
  simp only [pow_zero, mul_one]
  rw [mul_comm]
  congr 1
  refine prod_congr rfl fun k _ => ?_
  ring

/-! ## The energy readout

`E(ħ) = −ħ²·∂_ħ(Q(ħ)/ħ) = Q(ħ) − ħ·Q'(ħ)` (`energyReadout_eq`). It removes the linear term of
`Q` exactly (`energyReadout_quadratic`): for `Q = V + c₁ħ + c₂ħ²` it is `V − c₂ħ²`. So a
first-order quantum correction to the volume never reaches the energy reading. -/

/-- The energy readout `Q(ħ) − ħ·Q'(ħ)`. -/
noncomputable def energyReadout (Q : ℝ → ℝ) (h : ℝ) : ℝ := Q h - h * deriv Q h

/-- `Q − ħ·Q' = −ħ²·(Q/ħ)'` at `ħ ≠ 0`, for `Q` differentiable at `ħ`. -/
theorem energyReadout_eq {Q : ℝ → ℝ} {h : ℝ} (hQ : DifferentiableAt ℝ Q h) (hh : h ≠ 0) :
    energyReadout Q h = -h ^ 2 * deriv (fun t => Q t / t) h := by
  have hd : HasDerivAt (fun t => Q t / t) ((deriv Q h * h - Q h * 1) / h ^ 2) h :=
    HasDerivAt.div hQ.hasDerivAt (hasDerivAt_id' h) hh
  rw [HasDerivAt.deriv hd, energyReadout, neg_mul, mul_div_cancel₀ _ (pow_ne_zero 2 hh)]
  ring

/-- On a quadratic `Q = V + c₁ħ + c₂ħ²`, the energy readout is `V − c₂ħ²`: the linear term
cancels exactly. -/
theorem energyReadout_quadratic (V c₁ c₂ h : ℝ) :
    energyReadout (fun t => V + c₁ * t + c₂ * t ^ 2) h = V - c₂ * h ^ 2 := by
  have hd : deriv (fun t => V + c₁ * t + c₂ * t ^ 2) h = c₁ + c₂ * (2 * h) := by
    have h1 : HasDerivAt (fun t => V + c₁ * t) (c₁ * 1) h :=
      HasDerivAt.const_add V (HasDerivAt.const_mul c₁ (hasDerivAt_id' h))
    have h2 : HasDerivAt (fun t => c₂ * t ^ 2) (c₂ * ((2 : ℕ) * h ^ (2 - 1))) h :=
      HasDerivAt.const_mul c₂ (hasDerivAt_pow 2 h)
    have h3 : HasDerivAt (fun t => V + c₁ * t + c₂ * t ^ 2) (c₁ * 1 + c₂ * ((2 : ℕ) * h ^ (2 - 1))) h :=
      HasDerivAt.add h1 h2
    rw [HasDerivAt.deriv h3]; push_cast; ring
  simp only [energyReadout, hd]; ring

/-! ## Higher energy readouts

`E_n = Π_{k=1}^{n} (1 − ħ∂_ħ/k)`. One step multiplies `ħᵐ` by `1 − m/k`
(`energyStep_monomial`), so `E_n` multiplies `ħᵐ` by `readoutFactor n m = Π_{k=1}^{n}(1 − m/k)`,
which is `1` at `m = 0` and `0` for `1 ≤ m ≤ n` (`readoutFactor_zero`,
`readoutFactor_eq_zero`): `E_n` keeps the constant term and removes orders `1, …, n` exactly. -/

/-- One step `1 − ħ∂_ħ/k` on `ħᵐ` multiplies it by `1 − m/k`. -/
theorem energyStep_monomial (k : ℝ) (m : ℕ) (h : ℝ) :
    h ^ m - h * deriv (fun t => t ^ m) h / k = (1 - m / k) * h ^ m := by
  rw [HasDerivAt.deriv (hasDerivAt_pow m h)]
  rcases m with _ | m
  · simp
  · simp only [Nat.add_sub_cancel]; push_cast; rw [pow_succ h m]; ring

/-- The multiplier of `ħᵐ` under `E_n`. -/
noncomputable def readoutFactor (n m : ℕ) : ℝ := ∏ k ∈ Finset.Icc 1 n, (1 - (m : ℝ) / k)

/-- `E_n` keeps the constant term. -/
theorem readoutFactor_zero (n : ℕ) : readoutFactor n 0 = 1 := by
  simp [readoutFactor]

/-- `E_n` removes `ħᵐ` for `1 ≤ m ≤ n`. -/
theorem readoutFactor_eq_zero {n m : ℕ} (h1 : 1 ≤ m) (h2 : m ≤ n) : readoutFactor n m = 0 := by
  unfold readoutFactor
  apply Finset.prod_eq_zero (i := m) (Finset.mem_Icc.mpr ⟨h1, h2⟩)
  have : (m : ℝ) ≠ 0 := by exact_mod_cast (by omega : m ≠ 0)
  rw [div_self this, sub_self]

end QOU.MassTheory.MuonQuantumVolume
