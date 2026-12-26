/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Structural Obstructions to Second-Order Closures of the R2 Neutron–Proton Cell (Gap #9)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` formalization (zero `ℝ`, zero `ℂ`, zero `Field`,
zero `Matrix`, zero `sorry`, zero custom axioms) extending `QOU.Nuclear.NPSecondOrderClassification`
and `QOU.Nuclear.NPSecondOrderBudget` to prove exact algebraic obstructions blocking every natural
bar-even $O((q-1)^2)$ mechanism inside the single-scale R2 $T^3$ cell (`1.276089 MeV` vs CODATA
`1.29333251 MeV`, `-1.333%`, `-45,376.5σ`):

1. **Borromean Fourth-Order Flatness for ALL Powers $V^{3k}$ (§1):**
   On the 2D $(2,1)$ Burau representation of $H_3(q)$, $V = \sigma_1 \sigma_2^{-1}$ has
   $\det(V) = 1$ and $\operatorname{tr}_{(2,1)}(V) = -(1 + h^2)$ ($h := q - q^{-1}$).
   - `borromean_V1_trWn_eq`, `borromean_V2_trWn_eq`: $V^1$ and $V^2$ vanish at $q = 1$ on
     $W_{\mathfrak{n}} = (3) \oplus (2,1)$.
   - `borromean_V3_tr21_eq`, `borromean_V3_trWn_eq`:
     $\operatorname{tr}_{(2,1)}(V^3) = 2 - h^4 [3]_q$ and
     $\operatorname{tr}_{W_{\mathfrak{n}}}(V^3) = 3 - h^4 [3]_q$.
   - `chebyshevTrace_mod_c`, `borromean_V3_pow_tr21_fourth_order_flat`,
     `borromean_V3_pow_trWn_fourth_order_flat`: via the unimodular Chebyshev trace recurrence
     $T_0 = 2,\; T_1 = 2 - c,\; T_{k+2} = T_1 T_{k+1} - T_k$, we prove $c \mid (T_k - 2)$ for ALL
     $k : \mathbb{N}$, hence $h^4 \mid (\operatorname{tr}_{(2,1)}(V^{3k}) - 2)$ and
     $h^4 \mid (\operatorname{tr}_{W_{\mathfrak{n}}}(V^{3k}) - 3)$ for EVERY $k \in \mathbb{N}$.
     No Borromean power $V^{3k}$ on either $W_{\mathfrak{n}}$ or pure $I = 1/2$ $(2,1)$ can supply
     an $O((q-1)^2)$ shift.

2. **Quantum-Dimension Denominator Sign-Inversion & $\Delta$-Leakage Obstruction (§2):**
   - `qInt3_eq_three_add_h_sq`, `three_lt_qInt3`: $[3]_q = 3 + h^2 > 3$ whenever $q \ne q^{-1}$.
   - `qdim3_denom_decreases_cell`: replacing the classical weight-space dimension $3$ in the R2
     denominator `[2]_q^3 / 3` by $[3]_q$ strictly *decreases* the cell (`3 * x < [3]_q * x` for
     `x > 0`, moving `1.27609 → 1.25777 MeV`, `-2.75%`, wrong sign).
   - `delta_odd_carries_qInt3`: `q^3 - qi^3 = h * [3]_q`, showing `[3]_q` enters the numerator only
     in the $I = 3/2$ $\Delta$-resonance odd channel (excluded from $I = 1/2$ by
     `Option4WeakVertex.option4_Lp_T35_no_isospin_leakage`).

3. **$U_q(\mathfrak{sl}_2)$ Quadratic Casimir Spin-$1/2$ Upper Bound (`≤ u^2 / 12`) & Spin-$1$ Identity (§3):**
   - `casimir_spin_half_exact`:
     `4 * (q^2 + qi^2 - q - qi) - 3 * h^2 = ([2]_q - 2)^2`.
   - `casimir_spin_half_bound_identity`, `casimir_spin_half_le_one_twelfth`:
     `3 * h^2 * (q - 1)^2 - 12 * ([2]_q - 2)^2 = 3 * (q - 1)^5 * (q + 3) * qi^2 ≥ 0` for all `q ≥ 1`
     with `q * qi = 1`. Thus the $I = 1/2$ Casimir relative shift is bounded above by $(q-1)^2 / 12$
     (`14.8×` below the required `1.233 ℓ²`).
   - `casimir_spin_one_exact`: `q^3 + qi^3 - q - qi = h^2 * [2]_q` (reproducing `[2]_q / 2`, `2.5×` too small).

4. **Option-4 Gram Trace (`m = 2`) & Full-Twist $T_{3,3}$ First-Order / `m = 6` Obstructions (§4):**
   - `option4_gram_trace_m2_identity`: `(q^2 + qi^2) - 2 = 4 * ([2]_q - 2) + ([2]_q - 2)^2`, placing
     the Option-4 Gram ratio `(q^2 + qi^2) / 2` at `m = 2` (`1.30398 MeV`, `+0.823%`).
   - `torus_T33_first_order_shift`: `q^6 + 2 = 3 + 6 u + 15 u^2 + u^3 (...)`, shifting first-order
     handedness `+2 → +4` (`+27.5%`).
   - `sym_T33_m6_identity`: `(q^6 + qi^6) - 2 = (q^3 - qi^3)^2 = h^2 * [3]_q^2` (`m = 6`, `+5.53%`).

5. **Integer-`m` Forbidden-Gap Theorem (§5):**
   - `integer_m_forbidden_open_interval`, `integer_m_odd_parity`: for every `m : ℤ`, `5 + 2 * m` is
     odd and satisfies `5 + 2 * m ≤ 7 ∨ 9 ≤ 5 + 2 * m`, excluding the entire open interval `(7, 9)`
     where CODATA (`5 + 2 m_eff ≈ 7.790`) sits.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NPSecondOrderObstructions

section CommRingObstructions

variable {R : Type*} [CommRing R]

/-- Symmetric quantum integer `[2]_q = q + q⁻¹`. -/
def qInt2 (q qi : R) : R := q + qi

/-- Symmetric quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Unimodular Chebyshev trace recurrence `T_k = tr(M^k)` for a `2 × 2` matrix `M` with
`det M = 1` and `tr M = 2 - c`: `T_0 = 2`, `T_1 = 2 - c`, `T_{k+2} = (2 - c) * T_{k+1} - T_k`. -/
def chebyshevTrace (c : R) : ℕ → R
  | 0 => 2
  | 1 => 2 - c
  | k + 2 => (2 - c) * chebyshevTrace c (k + 1) - chebyshevTrace c k

/-- **Universal unimodular trace congruence:** `c ∣ (T_k - 2)` for every `k : ℕ`. -/
theorem chebyshevTrace_sub_two_dvd (c : R) (k : ℕ) :
    c ∣ chebyshevTrace c k - 2 := by
  have hpair : ∀ n : ℕ, c ∣ chebyshevTrace c n - 2 ∧ c ∣ chebyshevTrace c (n + 1) - 2 := by
    intro n
    induction n with
    | zero =>
      constructor
      · refine ⟨0, ?_⟩; simp [chebyshevTrace]
      · refine ⟨-1, ?_⟩; simp [chebyshevTrace]
    | succ n ih =>
      rcases ih with ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
      refine ⟨⟨b, hb⟩, ?_⟩
      refine ⟨(2 - c) * b - a - 2, ?_⟩
      simp only [chebyshevTrace]
      linear_combination (2 - c) * hb - ha
  exact (hpair k).1

/-- **Borromean `V^1` trace on `W_n = (3) ⊕ (2,1)`:** `1 - (1 + h²) = -h²` (vanishes at `q = 1`). -/
theorem borromean_V1_trWn_eq (q qi : R) :
    1 + (-(1 + (q - qi) ^ 2)) = -((q - qi) ^ 2) := by
  ring

/-- **Borromean `V^2` trace on `W_n = (3) ⊕ (2,1)`:**
`1 + ((1 + h²)² - 2) = h² * (2 + h²)` (vanishes at `q = 1`). -/
theorem borromean_V2_trWn_eq (q qi : R) :
    1 + ((1 + (q - qi) ^ 2) ^ 2 - 2) = (q - qi) ^ 2 * (2 + (q - qi) ^ 2) := by
  ring

/-- **`[3]_q` exceeds `3` by `h²`:** `[3]_q = 3 + (q - q⁻¹)²`. -/
theorem qInt3_eq_three_add_h_sq {q qi : R} (hq : q * qi = 1) :
    qInt3 q qi = 3 + (q - qi) ^ 2 := by
  unfold qInt3
  linear_combination 2 * hq

/-- **Borromean `V^3` trace on `(2,1)` (Newton cubic identity):**
`tr_{(2,1)}(V^3) = -(1 + h²)³ + 3 (1 + h²) = 2 - h⁴ [3]_q`. -/
theorem borromean_V3_tr21_eq {q qi : R} (hq : q * qi = 1) :
    -(1 + (q - qi) ^ 2) ^ 3 + 3 * (1 + (q - qi) ^ 2) =
      2 - (q - qi) ^ 4 * qInt3 q qi := by
  rw [qInt3_eq_three_add_h_sq hq]
  ring

/-- **Borromean `V^3` trace on `W_n = (3) ⊕ (2,1)`:** `3 - h⁴ [3]_q`. -/
theorem borromean_V3_trWn_eq {q qi : R} (hq : q * qi = 1) :
    1 + (-(1 + (q - qi) ^ 2) ^ 3 + 3 * (1 + (q - qi) ^ 2)) =
      3 - (q - qi) ^ 4 * qInt3 q qi := by
  rw [borromean_V3_tr21_eq hq]
  ring

/-- **All Borromean cube powers `V^{3k}` are fourth-order flat on `(2,1)`:**
`(q - q⁻¹)⁴ ∣ (tr_{(2,1)}(V^{3k}) - 2)` for every `k : ℕ`. -/
theorem borromean_V3_pow_tr21_fourth_order_flat (q qi : R) (k : ℕ) :
    (q - qi) ^ 4 ∣ chebyshevTrace ((q - qi) ^ 4 * qInt3 q qi) k - 2 := by
  exact dvd_trans (dvd_mul_right _ _) (chebyshevTrace_sub_two_dvd _ k)

/-- **All Borromean cube powers `V^{3k}` are fourth-order flat on `W_n = (3) ⊕ (2,1)`:**
`(q - q⁻¹)⁴ ∣ ((1 + tr_{(2,1)}(V^{3k})) - 3)` for every `k : ℕ`. -/
theorem borromean_V3_pow_trWn_fourth_order_flat (q qi : R) (k : ℕ) :
    (q - qi) ^ 4 ∣ (1 + chebyshevTrace ((q - qi) ^ 4 * qInt3 q qi) k) - 3 := by
  have h := borromean_V3_pow_tr21_fourth_order_flat q qi k
  convert h using 1
  ring

/-- **`Δ`-sector odd channel carries `[3]_q`:** `q³ - q⁻³ = (q - q⁻¹) * [3]_q`. -/
theorem delta_odd_carries_qInt3 {q qi : R} (hq : q * qi = 1) :
    q ^ 3 - qi ^ 3 = (q - qi) * qInt3 q qi := by
  unfold qInt3
  linear_combination (q - qi) * hq

/-- **Exact `U_q(sl_2)` spin-`1/2` Casimir excess identity:**
`4 (q² + q⁻² - q - q⁻¹) - 3 (q - q⁻¹)² = ([2]_q - 2)²`. -/
theorem casimir_spin_half_exact {q qi : R} (hq : q * qi = 1) :
    4 * (q ^ 2 + qi ^ 2 - q - qi) - 3 * (q - qi) ^ 2 = (qInt2 q qi - 2) ^ 2 := by
  unfold qInt2
  linear_combination 4 * hq

/-- **Cleared `1/12` upper-bound identity for the spin-`1/2` Casimir deformation:**
`3 h² (q - 1)² - 12 ([2]_q - 2)² = 3 (q - 1)⁵ (q + 3) q⁻²`. -/
theorem casimir_spin_half_bound_identity {q qi : R} (hq : q * qi = 1) :
    3 * (q - qi) ^ 2 * (q - 1) ^ 2 - 12 * (qInt2 q qi - 2) ^ 2 =
      3 * (q - 1) ^ 5 * (q + 3) * qi ^ 2 := by
  have h_sub : q - qi = (q - 1) * (q + 1) * qi := by
    linear_combination -q * hq
  have h_n2 : qInt2 q qi - 2 = (q - 1) ^ 2 * qi := by
    unfold qInt2
    linear_combination -(q - 2) * hq
  rw [h_sub, h_n2]
  ring

/-- **Exact `U_q(sl_2)` spin-`1` Casimir identity:**
`q³ + q⁻³ - (q + q⁻¹) = (q - q⁻¹)² [2]_q` (so `cas_R(1) = [2]_q / 2`). -/
theorem casimir_spin_one_exact {q qi : R} (hq : q * qi = 1) :
    q ^ 3 + qi ^ 3 - (q + qi) = (q - qi) ^ 2 * qInt2 q qi := by
  unfold qInt2
  linear_combination (q + qi) * hq

/-- **Option-4 Gram trace ratio lands at `m = 2`:**
`(q² + q⁻²) - 2 = 4 ([2]_q - 2) + ([2]_q - 2)²`. -/
theorem option4_gram_trace_m2_identity {q qi : R} (hq : q * qi = 1) :
    (q ^ 2 + qi ^ 2) - 2 = 4 * (qInt2 q qi - 2) + (qInt2 q qi - 2) ^ 2 := by
  unfold qInt2
  linear_combination -2 * hq

/-- **Full-twist torus braid `T_{3,3} = (σ₁ σ₂)³` breaks first-order handedness:**
`tr_{W_n}(T_{3,3}) = q⁶ + 2 = 3 + 6 (q - 1) + 15 (q - 1)² + O((q - 1)³)` (giving `+2u` per state). -/
theorem torus_T33_first_order_shift (q : R) :
    q ^ 6 + 2 =
      3 + 6 * (q - 1) + 15 * (q - 1) ^ 2
        + (q - 1) ^ 3 * (20 + 15 * (q - 1) + 6 * (q - 1) ^ 2 + (q - 1) ^ 3) := by
  ring

/-- **Bar-symmetrized full-twist `T_{3,3}` lands at `m = 6`:**
`(q⁶ + q⁻⁶) - 2 = (q - q⁻¹)² [3]_q²`. -/
theorem sym_T33_m6_identity {q qi : R} (hq : q * qi = 1) :
    (q ^ 6 + qi ^ 6) - 2 = (q - qi) ^ 2 * (qInt3 q qi) ^ 2 := by
  have h1 : (q ^ 6 + qi ^ 6) - 2 = (q ^ 3 - qi ^ 3) ^ 2 := by
    linear_combination 2 * (q ^ 2 * qi ^ 2 + q * qi + 1) * hq
  rw [h1, delta_odd_carries_qInt3 hq]
  ring

end CommRingObstructions

section OrderedObstructions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict quantum-dimension excess:** `3 < [3]_q` whenever `q ≠ q⁻¹`. -/
theorem three_lt_qInt3 {q qi : R} (hq : q * qi = 1) (hne : q ≠ qi) :
    (3 : R) < qInt3 q qi := by
  rw [qInt3_eq_three_add_h_sq hq]
  have hpos : (0 : R) < (q - qi) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
  linarith

/-- **Sign-inversion obstruction for replacing `3` by `[3]_q` in the R2 denominator:**
for any positive `x`, `3 * x < [3]_q * x`, so dividing by `[3]_q` strictly *lowers* the R2 cell. -/
theorem qdim3_denom_decreases_cell {q qi x : R} (hq : q * qi = 1) (hne : q ≠ qi) (hx : 0 < x) :
    3 * x < qInt3 q qi * x := by
  exact mul_lt_mul_of_pos_right (three_lt_qInt3 hq hne) hx

/-- **Spin-`1/2` Casimir `1/12` upper bound:** for all `q ≥ 1` with `q * q⁻¹ = 1`,
`12 ([2]_q - 2)² ≤ 3 (q - q⁻¹)² (q - 1)²` (at most `1/12` of `(q - 1)²`). -/
theorem casimir_spin_half_le_one_twelfth {q qi : R} (hq : q * qi = 1) (h1 : 1 ≤ q) :
    12 * (qInt2 q qi - 2) ^ 2 ≤ 3 * (q - qi) ^ 2 * (q - 1) ^ 2 := by
  have hid := casimir_spin_half_bound_identity hq
  have hu : (0 : R) ≤ q - 1 := sub_nonneg.mpr h1
  have hu5 : (0 : R) ≤ (q - 1) ^ 5 := pow_nonneg hu 5
  have hq3 : (0 : R) ≤ q + 3 := by linarith
  have hqi2 : (0 : R) ≤ qi ^ 2 := sq_nonneg qi
  have hrhs : (0 : R) ≤ 3 * (q - 1) ^ 5 * (q + 3) * qi ^ 2 := by
    exact mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hu5) hq3) hqi2
  linarith

end OrderedObstructions

section IntegerGapObstruction

/-- **Integer-`m` forbidden-gap theorem (`NPSecondOrderClassification`):**
for every integer `m : ℤ`, the second-order coefficient `5 + 2 * m` avoids the open window `(7, 9)`
required by CODATA (`5 + 2 m_eff ≈ 7.790`). -/
theorem integer_m_forbidden_open_interval (m : ℤ) :
    5 + 2 * m ≤ 7 ∨ 9 ≤ 5 + 2 * m := by
  omega

/-- Every integer-`m` second-order coefficient `5 + 2 * m` is odd. -/
theorem integer_m_odd_parity (m : ℤ) :
    (5 + 2 * m) % 2 = 1 := by
  omega

end IntegerGapObstruction

end QOU.Nuclear.NPSecondOrderObstructions
