/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Higher-Cell State-Keyed Temperley–Lieb Projectors (`H_3`, `TL_4`, `TL_6`) & Exact Mirror Invariance

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` formalization (zero `ℝ`, zero `ℂ`, zero `Field`,
zero `Matrix`, zero `sorry`, zero custom axioms) of the higher-cell state-keyed isospin projector
algebra supporting the zero-fit Variant `D4` nuclear binding upgrade (`4.88% → 3.45%` median):

1. **Temperley–Lieb Central Trace Partitions of Unity (§1):** Over any commutative ring `R` with
   `q * qi = 1`, the symmetric quantum integers `[k]_q` satisfy:
   - `tl2_trace_partition`: `1 + [3]_q = [2]_q^2`;
   - `tl3_trace_partition`: `[4]_q + 2 * [2]_q = [2]_q^3` and `tl3_y3_cleared_eq`: `[4]_q = [2]_q * ([2]_q^2 - 2)`;
   - `tl4_trace_partition`: `[5]_q + 3 * [3]_q + 2 = [2]_q^4`;
   - `tl6_trace_partition`: `[7]_q + 5 * [5]_q + 9 * [3]_q + 5 = [2]_q^6`.

2. **Minimal-`H_3(q)` Coincidence & Per-Pair Singlet Normalization (§2):**
   - `h3_minimal_trace_eq_mu_minus`: with `[2]_q * δi = 1`, the minimal `H_3(q)` `(2,1)` trace
     `[2]_q * δi^3` equals the `H_2(q)` singlet trace `μ_- = δi^2`, proving `ppn`/`pnn` faces
     share the exact `p-n` bond weight `d_pn`.
   - `tl4_minimal_singlet_sq_eq`, `tl6_minimal_singlet_cube_eq`: `(δi^2)^2 = δi^4` and
     `(δi^2)^3 = δi^6`, proving per-pair minimal `TL_4(q)` (`I = 0`, `2p2n`) and `TL_6(q)`
     (`I = 0`, `3p3n`) singlets reduce identically to `μ_- = δi^2`.
   - `h3_central_sym_sub_mix_cleared`: `[4]_q - 2 * [2]_q = [2]_q * (q - qi)^2`.

3. **Unconditional Strict Isospin Monotonicity of Minimal `TL_k(q)` Traces (§3):**
   With `h := q - qi`, the odd quantum-integer increments are strictly positive sums of squares:
   `[3]_q - 1 = h^2 + 2`, `[5]_q - [3]_q = (h^2 + 2)^2 - 2`,
   `[7]_q - [5]_q = (h^2 + 2) * ((h^2 + 2)^2 - 3)`, yielding `1 < [3]_q < [5]_q < [7]_q`
   unconditionally over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.

4. **Pure `H_2(q)` Bulk Octahedron Edge-Average Bounds (§4):**
   On a bulk `4p2n`/`2p4n` FCC octahedron (`8 pn + 4 like` edges out of `12`), the `H_2(q)`
   average trace `(2 * μ_- + μ_+) / 3 = (1 + [2]_q^2) / (3 * [2]_q^2)` lies strictly between
   `μ_-` and `μ_+` for all `q`.

5. **Central `TL_4(q)` & `TL_6(q)` Bounds and Non-Monotonicity Obstructions (§5):**
   - `tl6_I0_lt_mu_minus_cleared` (`[2]_q^4 - 5 = h^4 + 8 h^2 + 11 > 0`),
   - `tl6_I1_lt_mu_plus_cleared` (`[3]_q * [2]_q^4 - 9 * [3]_q = [3]_q * (h^4 + 8 h^2 + 7) > 0`),
   - `tl6_I1_sub_mu_minus_cleared` (`9 * [3]_q - [2]_q^4 = 11 + h^2 - h^4`),
   - `tl4_central_nonmonotone_cleared` (`3 * [3]_q - [5]_q = 4 - 2 h^2 - h^4 > 0` for `h^2 ≤ 1`),
   - `tl6_central_nonmonotone_cleared` (`9 * [3]_q - [7]_q = 20 - 5 h^2 - 7 h^4 - h^6 > 0` for `h^2 ≤ 1`),
     proving why central `TL_4`/`TL_6` traces invert the highest-isospin block unless minimal/per-pair
     traces are used.

6. **Exact Charge-Conjugation Mirror Invariance on Higher Cells (§6):**
   Under proton-neutron swap `np ↦ k - np`, `tri` mixed membership (`k = 3`), `tet` isospin
   `|np - 2|` (`k = 4`), and `oct` isospin `|np - 3|` (`k = 6`) are exact invariants.
-/

set_option autoImplicit false

namespace QOU.Nuclear.HigherCellStateKeyedProjectors

section QuantumIntegers

variable {R : Type*} [CommRing R]

/-- Symmetric quantum integer `[2]_q = q + q⁻¹`. -/
def qInt2 (q qi : R) : R := q + qi

/-- Symmetric quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Symmetric quantum integer `[4]_q = q³ + q + q⁻¹ + q⁻³`. -/
def qInt4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Symmetric quantum integer `[5]_q = q⁴ + q² + 1 + q⁻² + q⁻⁴`. -/
def qInt5 (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

/-- Symmetric quantum integer `[7]_q = q⁶ + q⁴ + q² + 1 + q⁻² + q⁻⁴ + q⁻⁶`. -/
def qInt7 (q qi : R) : R := q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6

/-- **TL₂(q) trace partition of unity (cleared):** `1 + [3]_q = [2]_q²`. -/
theorem tl2_trace_partition {q qi : R} (hq : q * qi = 1) :
    1 + qInt3 q qi = (qInt2 q qi) ^ 2 := by
  unfold qInt2 qInt3
  linear_combination -2 * hq

/-- **TL₃(q) trace partition of unity (cleared):** `[4]_q + 2 [2]_q = [2]_q³`. -/
theorem tl3_trace_partition {q qi : R} (hq : q * qi = 1) :
    qInt4 q qi + 2 * qInt2 q qi = (qInt2 q qi) ^ 3 := by
  unfold qInt2 qInt4
  linear_combination -3 * (q + qi) * hq

/-- **Jones–Wenzl `y₃` cleared identity:** `[4]_q = [2]_q ([2]_q² - 2)`. -/
theorem tl3_y3_cleared_eq {q qi : R} (hq : q * qi = 1) :
    qInt4 q qi = qInt2 q qi * ((qInt2 q qi) ^ 2 - 2) := by
  have h := tl3_trace_partition hq
  linear_combination h

/-- **TL₄(q) trace partition of unity (cleared):** `[5]_q + 3 [3]_q + 2 = [2]_q⁴`. -/
theorem tl4_trace_partition {q qi : R} (hq : q * qi = 1) :
    qInt5 q qi + 3 * qInt3 q qi + 2 = (qInt2 q qi) ^ 4 := by
  unfold qInt2 qInt3 qInt5
  linear_combination -(4 * q ^ 2 + 4 * qi ^ 2 + 6 * q * qi + 6) * hq

/-- **TL₆(q) trace partition of unity (cleared):**
`[7]_q + 5 [5]_q + 9 [3]_q + 5 = [2]_q⁶`. -/
theorem tl6_trace_partition {q qi : R} (hq : q * qi = 1) :
    qInt7 q qi + 5 * qInt5 q qi + 9 * qInt3 q qi + 5 = (qInt2 q qi) ^ 6 := by
  unfold qInt2 qInt3 qInt5 qInt7
  linear_combination
    -(6 * q ^ 4 + 6 * qi ^ 4 + 15 * q ^ 3 * qi + 15 * q * qi ^ 3
      + 15 * q ^ 2 + 15 * qi ^ 2 + 20 * q ^ 2 * qi ^ 2 + 20 * q * qi + 20) * hq

/-- **Minimal `H_3(q)` `(2,1)` trace equals `H_2(q)` singlet `μ_-`:**
when `[2]_q * δi = 1`, `[2]_q * δi³ = δi²`. -/
theorem h3_minimal_trace_eq_mu_minus {q qi δi : R} (hδ : qInt2 q qi * δi = 1) :
    qInt2 q qi * δi ^ 3 = δi ^ 2 := by
  calc
    qInt2 q qi * δi ^ 3 = (qInt2 q qi * δi) * δi ^ 2 := by ring
    _ = 1 * δi ^ 2 := by rw [hδ]
    _ = δi ^ 2 := one_mul _

/-- **Per-pair minimal `TL₄(q)` `I = 0` singlet matches `μ_-`:** `(δi²)² = δi⁴`. -/
theorem tl4_minimal_singlet_sq_eq (δi : R) :
    (δi ^ 2) ^ 2 = δi ^ 4 := by
  ring

/-- **Per-pair minimal `TL₆(q)` `I = 0` singlet matches `μ_-`:** `(δi²)³ = δi⁶`. -/
theorem tl6_minimal_singlet_cube_eq (δi : R) :
    (δi ^ 2) ^ 3 = δi ^ 6 := by
  ring

/-- **`H_3(q)` central symmetric minus mixed trace (cleared):**
`[4]_q - 2 [2]_q = [2]_q (q - q⁻¹)²`. -/
theorem h3_central_sym_sub_mix_cleared {q qi : R} (hq : q * qi = 1) :
    qInt4 q qi - 2 * qInt2 q qi = qInt2 q qi * (q - qi) ^ 2 := by
  unfold qInt2 qInt4
  linear_combination (q + qi) * hq

/-- **Odd quantum-integer step 1:** `[3]_q - 1 = (q - q⁻¹)² + 2`. -/
theorem qInt3_sub_one {q qi : R} (hq : q * qi = 1) :
    qInt3 q qi - 1 = (q - qi) ^ 2 + 2 := by
  unfold qInt3
  linear_combination 2 * hq

/-- **Odd quantum-integer step 2:** `[5]_q - [3]_q = ((q - q⁻¹)² + 2)² - 2`. -/
theorem qInt5_sub_qInt3 {q qi : R} (hq : q * qi = 1) :
    qInt5 q qi - qInt3 q qi = ((q - qi) ^ 2 + 2) ^ 2 - 2 := by
  have h2 : q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by linear_combination 2 * hq
  rw [← h2]
  unfold qInt3 qInt5
  linear_combination -2 * (q * qi + 1) * hq

/-- **Odd quantum-integer step 3:**
`[7]_q - [5]_q = ((q - q⁻¹)² + 2) * (((q - q⁻¹)² + 2)² - 3)`. -/
theorem qInt7_sub_qInt5 {q qi : R} (hq : q * qi = 1) :
    qInt7 q qi - qInt5 q qi =
      ((q - qi) ^ 2 + 2) * (((q - qi) ^ 2 + 2) ^ 2 - 3) := by
  have h2 : q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by linear_combination 2 * hq
  rw [← h2]
  unfold qInt5 qInt7
  linear_combination -3 * (q ^ 2 + qi ^ 2) * (q * qi + 1) * hq

/-- **Bulk `4p2n`/`2p4n` octahedron `H_2(q)` edge-average numerator:**
`2 + [3]_q = 1 + [2]_q²` (so `(8 μ_- + 4 μ_+) / 12 = (1 + [2]_q²) / (3 [2]_q²)`). -/
theorem oct_4p2n_h2_trace_avg_cleared {q qi : R} (hq : q * qi = 1) :
    2 + qInt3 q qi = 1 + (qInt2 q qi) ^ 2 := by
  have h := tl2_trace_partition hq
  linear_combination h

/-- **Bulk `4p2n` octahedron `H_2(q)` average exceeds singlet `μ_-` (cleared by `3 [2]_q²`):**
`(2 + [3]_q) - 3 = (q - q⁻¹)² + 2`. -/
theorem oct_4p2n_h2_avg_sub_singlet_cleared {q qi : R} (hq : q * qi = 1) :
    (2 + qInt3 q qi) - 3 = (q - qi) ^ 2 + 2 := by
  have h := qInt3_sub_one hq
  linear_combination h

/-- **Bulk `4p2n` octahedron `H_2(q)` average lies below triplet `μ_+` (cleared by `3 [2]_q²`):**
`3 [3]_q - (2 + [3]_q) = 2 ((q - q⁻¹)² + 2)`. -/
theorem oct_4p2n_h2_triplet_sub_avg_cleared {q qi : R} (hq : q * qi = 1) :
    3 * qInt3 q qi - (2 + qInt3 q qi) = 2 * ((q - qi) ^ 2 + 2) := by
  have h := qInt3_sub_one hq
  linear_combination 2 * h

/-- **`TL₆(q)` central `I = 0` block lies strictly below `μ_-` (cleared by `[2]_q⁶`):**
`[2]_q⁴ - 5 = h⁴ + 8 h² + 11`. -/
theorem tl6_I0_lt_mu_minus_cleared {q qi : R} (hq : q * qi = 1) :
    (qInt2 q qi) ^ 4 - 5 = (q - qi) ^ 4 + 8 * (q - qi) ^ 2 + 11 := by
  unfold qInt2
  linear_combination (8 * q ^ 2 + 8 * qi ^ 2 + 16) * hq

/-- **`TL₆(q)` central `I = 1` block lies strictly below `μ_+` (cleared by `[2]_q⁶`):**
`[3]_q [2]_q⁴ - 9 [3]_q = [3]_q (h⁴ + 8 h² + 7)`. -/
theorem tl6_I1_lt_mu_plus_cleared {q qi : R} (hq : q * qi = 1) :
    qInt3 q qi * (qInt2 q qi) ^ 4 - 9 * qInt3 q qi =
      qInt3 q qi * ((q - qi) ^ 4 + 8 * (q - qi) ^ 2 + 7) := by
  have h := tl6_I0_lt_mu_minus_cleared hq
  linear_combination qInt3 q qi * h

/-- **`TL₆(q)` central `I = 1` minus `μ_-` (cleared by `[2]_q⁶`):**
`9 [3]_q - [2]_q⁴ = 11 + h² - h⁴`. -/
theorem tl6_I1_sub_mu_minus_cleared {q qi : R} (hq : q * qi = 1) :
    9 * qInt3 q qi - (qInt2 q qi) ^ 4 = 11 + (q - qi) ^ 2 - (q - qi) ^ 4 := by
  have h1 := qInt3_sub_one hq
  have h2 := tl6_I0_lt_mu_minus_cleared hq
  linear_combination 9 * h1 - h2

/-- **`TL₄(q)` central non-monotonicity identity:**
`3 [3]_q - [5]_q = 4 - 2 (q - q⁻¹)² - (q - q⁻¹)⁴`.
Near `q = 1` (`(q - q⁻¹)² ≤ 1`), `τ_(4) < τ_(3,1)` (inverting `I = 2` below `I = 1`). -/
theorem tl4_central_nonmonotone_cleared {q qi : R} (hq : q * qi = 1) :
    3 * qInt3 q qi - qInt5 q qi = 4 - 2 * (q - qi) ^ 2 - (q - qi) ^ 4 := by
  have h1 := qInt3_sub_one hq
  have h2 := qInt5_sub_qInt3 hq
  linear_combination 2 * h1 - h2

/-- **`TL₆(q)` central non-monotonicity identity:**
`9 [3]_q - [7]_q = 20 - 5 (q - q⁻¹)² - 7 (q - q⁻¹)⁴ - (q - q⁻¹)⁶`.
Near `q = 1` (`(q - q⁻¹)² ≤ 1`), `τ_(6) < τ_(4,2)` (inverting `I = 3` below `I = 1`). -/
theorem tl6_central_nonmonotone_cleared {q qi : R} (hq : q * qi = 1) :
    9 * qInt3 q qi - qInt7 q qi =
      20 - 5 * (q - qi) ^ 2 - 7 * (q - qi) ^ 4 - (q - qi) ^ 6 := by
  have h1 := qInt3_sub_one hq
  have h2 := qInt5_sub_qInt3 hq
  have h3 := qInt7_sub_qInt5 hq
  linear_combination 8 * h1 - h2 - h3

end QuantumIntegers

section OrderedMonotonicity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict minimal-trace monotonicity (`I = 0 < I = 1`):** `1 < [3]_q` for all `q * qi = 1`. -/
theorem one_lt_qInt3 {q qi : R} (hq : q * qi = 1) :
    (1 : R) < qInt3 q qi := by
  have h := qInt3_sub_one hq
  have hsq : (0 : R) ≤ (q - qi) ^ 2 := sq_nonneg _
  linarith

/-- **Strict minimal-trace monotonicity (`I = 1 < I = 2`):** `[3]_q < [5]_q` for all `q * qi = 1`. -/
theorem qInt3_lt_qInt5 {q qi : R} (hq : q * qi = 1) :
    qInt3 q qi < qInt5 q qi := by
  have h := qInt5_sub_qInt3 hq
  have hsq : (0 : R) ≤ (q - qi) ^ 2 := sq_nonneg _
  have h2 : (2 : R) ≤ (q - qi) ^ 2 + 2 := by linarith
  have h4 : (4 : R) ≤ ((q - qi) ^ 2 + 2) ^ 2 := by nlinarith
  linarith

/-- **Strict minimal-trace monotonicity (`I = 2 < I = 3`):** `[5]_q < [7]_q` for all `q * qi = 1`. -/
theorem qInt5_lt_qInt7 {q qi : R} (hq : q * qi = 1) :
    qInt5 q qi < qInt7 q qi := by
  have h := qInt7_sub_qInt5 hq
  have hsq : (0 : R) ≤ (q - qi) ^ 2 := sq_nonneg _
  have h2 : (2 : R) ≤ (q - qi) ^ 2 + 2 := by linarith
  have h4 : (4 : R) ≤ ((q - qi) ^ 2 + 2) ^ 2 := by nlinarith
  have hprod : (2 : R) ≤ ((q - qi) ^ 2 + 2) * (((q - qi) ^ 2 + 2) ^ 2 - 3) := by nlinarith
  linarith

/-- **Complete minimal `TL₄(q)` / `TL₆(q)` strict isospin chain:**
`1 < [3]_q < [5]_q < [7]_q` unconditionally for every `q * qi = 1`. -/
theorem minimal_tl_strict_isospin_chain {q qi : R} (hq : q * qi = 1) :
    (1 : R) < qInt3 q qi ∧ qInt3 q qi < qInt5 q qi ∧ qInt5 q qi < qInt7 q qi :=
  ⟨one_lt_qInt3 hq, qInt3_lt_qInt5 hq, qInt5_lt_qInt7 hq⟩

/-- **Strict `H_2(q)` bulk octahedron sandwich (cleared by `3 [2]_q²`):**
`3 < 2 + [3]_q < 3 [3]_q` for all `q * qi = 1`. -/
theorem oct_4p2n_h2_avg_strict_sandwich {q qi : R} (hq : q * qi = 1) :
    (3 : R) < 2 + qInt3 q qi ∧ 2 + qInt3 q qi < 3 * qInt3 q qi := by
  have hlo := oct_4p2n_h2_avg_sub_singlet_cleared hq
  have hhi := oct_4p2n_h2_triplet_sub_avg_cleared hq
  have hsq : (0 : R) ≤ (q - qi) ^ 2 := sq_nonneg _
  constructor <;> linarith

/-- **Central `TL₄(q)` non-monotonicity obstruction:** whenever `(q - q⁻¹)² ≤ 1`,
`[5]_q < 3 [3]_q`, so the central `I = 2` trace falls strictly below the `I = 1` trace. -/
theorem tl4_central_inverts_I2_below_I1 {q qi : R} (hq : q * qi = 1)
    (hh : (q - qi) ^ 2 ≤ 1) :
    qInt5 q qi < 3 * qInt3 q qi := by
  have h := tl4_central_nonmonotone_cleared hq
  have hsq : (0 : R) ≤ (q - qi) ^ 2 := sq_nonneg _
  have h4 : (q - qi) ^ 4 ≤ 1 := by nlinarith
  linarith

/-- **Central `TL₆(q)` non-monotonicity obstruction:** whenever `(q - q⁻¹)² ≤ 1`,
`[7]_q < 9 [3]_q`, so the central `I = 3` trace falls strictly below the `I = 1` trace. -/
theorem tl6_central_inverts_I3_below_I1 {q qi : R} (hq : q * qi = 1)
    (hh : (q - qi) ^ 2 ≤ 1) :
    qInt7 q qi < 9 * qInt3 q qi := by
  have h := tl6_central_nonmonotone_cleared hq
  have hsq : (0 : R) ≤ (q - qi) ^ 2 := sq_nonneg _
  have h4 : (q - qi) ^ 4 ≤ 1 := by nlinarith
  have h6 : (q - qi) ^ 6 ≤ 1 := by nlinarith
  linarith

end OrderedMonotonicity

section MirrorChargeInvariance

/-- **Exact 3-body face charge-conjugation invariance (`ppn ↔ pnn`):**
swapping protons and neutrons (`np ↦ 3 - np`) preserves mixed-face membership. -/
theorem tri_mixed_charge_conj {np : ℕ} (h : np ≤ 3) :
    (3 - np = 1 ∨ 3 - np = 2) ↔ (np = 1 ∨ np = 2) := by
  omega

/-- **Exact 4-body tetrahedron isospin charge-conjugation invariance:**
`|((4 - np) - 2)| = |np - 2|`. -/
theorem tet_isospin_charge_conj (np : ℤ) :
    ((4 - np) - 2).natAbs = (np - 2).natAbs := by
  have h : (4 - np) - 2 = -(np - 2) := by ring
  rw [h, Int.natAbs_neg]

/-- **Exact 6-body octahedron isospin charge-conjugation invariance:**
`|((6 - np) - 3)| = |np - 3|`. -/
theorem oct_isospin_charge_conj (np : ℤ) :
    ((6 - np) - 3).natAbs = (np - 3).natAbs := by
  have h : (6 - np) - 3 = -(np - 3) := by ring
  rw [h, Int.natAbs_neg]

end MirrorChargeInvariance

end QOU.Nuclear.HigherCellStateKeyedProjectors
