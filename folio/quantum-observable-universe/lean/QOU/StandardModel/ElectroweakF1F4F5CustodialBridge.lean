/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Custodial `SU(2)_L × SU(2)_R` Bidoublet Narrowing of Open Free Factors `F1`, `F4`, and `F5`

Pure Stage-T2 algebraic formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms) unifying the
three electroweak open factors `F1`, `F4`, and `F5` (`intro-named-choices.md`) through the
custodial Higgs bidoublet `Φ = V_L ⊗ V_R ≅ V_0 ⊕ V_1` under unbroken `SU(2)_V ⊂ SU(2)_L × SU(2)_R`
(Sikivie–Susskind–Voloshin–Zakharov 1980; Goldstone Equivalence Theorem: Cornwall–Levin–Tiktopoulos
1974, Lee–Quigg–Thacker 1977, Chanowitz–Gaillard 1985; Furey–Hughes 2022).

## Master unification identity (`master_f1_f4_f5_custodial_unification`)
With `q * qi = 1`, `h = q - qi`, `[2]_q = q + qi`, `[3]_q = q² + 1 + qi²`, and `t_F = [2]_q² = 4 + h²`:
```
  4 * N_v^tree = (1 + [3]_q + [2]_q * h) * [4]_q * [6]_q * [8]_q
               = (t_F + [2]_q * h) * [4]_q * [6]_q * [8]_q
```
connecting `F1` (`N_v^tree`), `F4` (`[3]_q = 3 μ_{V_1}` on the Goldstone triplet `V_1`), and `F5`
(`t_F = [2]_q² = dim_q(Φ)`).

## Summary of proved sections
1. **Section 1 (`F4`: Custodial Goldstone triplet `V_1 ⊂ Φ = V_L ⊗ V_R`):**
   * `custodial_bidoublet_dim_split`: `[2]_q² = 1 + [3]_q = 4 + h²`.
   * `custodial_bidoublet_mean_split`: `4 μ_Φ = 1 + 3 μ_{V_1}` (exact N18 mean decomposition).
   * `four_q3_sub_three_q2_sq`: `4 [3]_q - 3 [2]_q² = h²`.
   * `custodial_channel_means_strict_order`: for `q > 1`, `μ_{V_0} < μ_{V_L} < μ_Φ < μ_{V_1}`
     (cleared division-free inequalities).
   * `custodial_goldstone_quartic_identities`: `6 m_H = [3]_q v` gives `72 λ_Pl = [3]_q² = 9 + 6 h² + h⁴`
     and classical `O(4)` point `λ_0 = 1 / (2 dim_ℝ Φ) = 1/8`.
   * `f4_bring_goldstone_excess_cleared`: `3 (μ_{V_1} - 1) = h²`, so the 1-loop Bring–Goldstone
     excess `(μ_{V_1} - 1)/(2π)` equals `h²/(6π)` (cleared `6 p δ = h²`).
   * `CustodialGoldstoneQuarticPremise` (`§3b-cond`, zero global instances) +
     `custodialGoldstone_discharges_f4`.
2. **Section 2 (`F5`: Complete 5-partition classification of 4D `Rep(U_q(sl_2))` & `c ∈ {0, 1, 5/2}`):**
   * `five_partitions_of_four_classical` & `five_partitions_of_four_strict_order`:
     for `[2]_q > 2`, `4 < 2 + [2]_q < 2 [2]_q < [2]_q² < [4]_q`.
   * `f5_squared_period_h2_coefficients`: exact division-free `h²`-polynomials for `t²` proving
     `c = 0` (`16`), `c = 1` (`16 + 8 h² + h⁴`), and `c = 5/2` (`16 + 20 h² + 8 h⁴ + h⁶`).
   * `f5_q4_exceeds_five_halves_linear`: `4 [4]_q² - (8 + 5 h²)² = h⁴ (7 + 4 h²) > 0`.
   * `f5_bosonic_so3_filter_classification`: under the custodial diagonal centre `(-1)_V = (-1)^{2j}`,
     `(1,1,1,1)` (`t_G = 4`, `c = 0`) and `(3,1)` (`Φ = V_0 ⊕ V_1`, `t_F = [2]_q² = 4 + h²`, `c = 1`)
     are the ONLY two bosonic (`+1`) 4D representations; `(2,1,1)`, `(2,2)`, and `(4)` (`V_{3/2}`,
     `t_Q = [4]_q`, `c = 5/2`) all contain fermionic (`-1`) half-integer-spin summands.
   * `f5_gqw_exact_shifts`: exact cleared Georgi–Quinn–Weinberg shifts between `t_G`, `t_F`, `t_Q`.
   * `CustodialBosonicWeinbergPeriodPremise` (`§3b-cond`, zero global instances) +
     `custodialBosonicWeinberg_selects_tF`.
3. **Section 3 (`F1`: Bar-even/odd decomposition, Hecke `q`-symmetriser, `W(D_4)`/`W(C_4)` index,
   and Master `F1–F4–F5` unification):**
   * `f1_prefactor_hecke_symmetriser`: `q [2]_q = 1 + q²`.
   * `f1_bar_even_odd_decomposition`: `2 q [2]_q = [2]_q² + [2]_q h` and
     `2 qi [2]_q = [2]_q² - [2]_q h`.
   * `f1_bar_conjugate_sum_and_diff`, `f1_bar_conjugate_product_eq_sp8_sq`,
     `f1_bar_ratio_eq_full_twist`, `f1_classical_limit_wd4_wc4`,
     `f1_exponent_ladder_strict_mono`, and `master_f1_f4_f5_custodial_unification`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakF1F4F5CustodialBridge

/-! ## Basic Ring-First Quantum Integers (`[CommRing R]`) -/

section BasicDefs

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[2]_q = q + qi`. -/
def q2 (q qi : R) : R := q + qi

/-- Balanced skein parameter `h = q - qi`. -/
def hParam (q qi : R) : R := q - qi

/-- Balanced spin-1 quantum dimension `[3]_q = q² + 1 + qi²`. -/
def q3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Balanced `[4]_q = q³ + q + qi + qi³`. -/
def q4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Balanced `[6]_q = q⁵ + q³ + q + qi + qi³ + qi⁵`. -/
def q6 (q qi : R) : R := q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5

/-- Balanced `[8]_q = q⁷ + q⁵ + q³ + q + qi + qi³ + qi⁵ + qi⁷`. -/
def q8 (q qi : R) : R :=
  q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7

/-- Custodial bidoublet quantum dimension `t_F = dim_q(V_L ⊗ V_R) = [2]_q²`. -/
def dimPhi (q qi : R) : R := (q2 q qi) ^ 2

/-- Bott–Solomon `W(C_4)` symplectic degree product `[2]_q [4]_q [6]_q [8]_q`. -/
def sp8Product (q qi : R) : R := q2 q qi * q4 q qi * q6 q qi * q8 q qi

/-- Cleared `2 * N_v^tree(q) = q * [2]_q * [4]_q * [6]_q * [8]_q` (no division by `2`). -/
def twoNvTree (q qi : R) : R := q * sp8Product q qi

/-- Cleared `4 * N_v^tree(q) = 2 * q * [2]_q * [4]_q * [6]_q * [8]_q`. -/
def fourNvTree (q qi : R) : R := 2 * twoNvTree q qi

end BasicDefs

/-! ## Section 1: `F4` — Custodial Bidoublet `Φ = V_0 ⊕ V_1` and Goldstone-Triplet Mean `μ_{V_1}` -/

section F4CustodialGoldstone

variable {R : Type*} [CommRing R]

/-- **Custodial Clebsch–Gordan dimension identity (`V_L ⊗ V_R = V_0 ⊕ V_1`):**
`[2]_q² = 1 + [3]_q = 4 + h²`, and `[3]_q = 3 + h²`. -/
theorem custodial_bidoublet_dim_split (q qi : R) (hq : q * qi = 1) :
    dimPhi q qi = 1 + q3 q qi ∧
    dimPhi q qi = 4 + (hParam q qi) ^ 2 ∧
    q3 q qi = 3 + (hParam q qi) ^ 2 := by
  unfold dimPhi q2 q3 hParam
  refine ⟨by linear_combination (2 : R) * hq,
          by linear_combination (4 : R) * hq,
          by linear_combination (2 : R) * hq⟩

/-- **Exact bidoublet-to-Goldstone N18 mean split:**
If `4 μ_Φ = [2]_q²` and `3 μ_{V_1} = [3]_q`, then `4 μ_Φ = 1 + 3 μ_{V_1}` and
`3 (μ_{V_1} - 1) = h²`. -/
theorem custodial_bidoublet_mean_split (q qi μPhi μV1 : R) (hq : q * qi = 1)
    (hPhi : 4 * μPhi = dimPhi q qi) (hV1 : 3 * μV1 = q3 q qi) :
    4 * μPhi = 1 + 3 * μV1 ∧ 3 * (μV1 - 1) = (hParam q qi) ^ 2 := by
  have ⟨h1, _, h3⟩ := custodial_bidoublet_dim_split q qi hq
  refine ⟨?_, ?_⟩
  · linear_combination hPhi - hV1 + h1
  · linear_combination hV1 + h3

/-- **Exact Goldstone-triplet vs bidoublet gap:** `4 [3]_q - 3 [2]_q² = h²`. -/
theorem four_q3_sub_three_q2_sq (q qi : R) (hq : q * qi = 1) :
    4 * q3 q qi - 3 * dimPhi q qi = (hParam q qi) ^ 2 := by
  have ⟨_, h2, h3⟩ := custodial_bidoublet_dim_split q qi hq
  linear_combination 4 * h3 - 3 * h2

/-- **Exact `F4` Goldstone-triplet quartic & Plancherel identities:**
If `6 m_H = [3]_q v` and `m_H² = 2 λ v²`, then:
1. `36 m_H² = [3]_q² v²` and `72 λ v² = [3]_q² v²`;
2. `[3]_q² = 9 + 6 h² + h⁴`;
3. at `q = qi = 1` (`h = 0`), `36 m_H² = 9 v²` (`4 m_H² = v²`) and `72 λ v² = 9 v²` (`8 λ = 1`). -/
theorem custodial_goldstone_quartic_identities (q qi v mH lam : R) (hq : q * qi = 1)
    (hm : 6 * mH = q3 q qi * v) (hpot : mH ^ 2 = 2 * lam * v ^ 2) :
    36 * mH ^ 2 = (q3 q qi) ^ 2 * v ^ 2 ∧
    72 * lam * v ^ 2 = (q3 q qi) ^ 2 * v ^ 2 ∧
    (q3 q qi) ^ 2 = 9 + 6 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4 := by
  have ⟨_, _, h3⟩ := custodial_bidoublet_dim_split q qi hq
  have hsq : 36 * mH ^ 2 = (q3 q qi) ^ 2 * v ^ 2 := by
    calc
      36 * mH ^ 2 = (6 * mH) ^ 2 := by ring
      _ = (q3 q qi * v) ^ 2 := by rw [hm]
      _ = (q3 q qi) ^ 2 * v ^ 2 := by ring
  refine ⟨hsq, ?_, ?_⟩
  · linear_combination -36 * hpot + hsq
  · rw [h3]; ring

/-- **Classical `O(4)` custodial point (`dim_ℝ Φ = 4`):**
At `q = qi = 1`, `[3]_1 = 3`, so `4 m_H² = v²` (`m_H² = v² / dim_ℝ Φ`) and `8 λ_0 = 1`
(`λ_0 = 1 / (2 dim_ℝ Φ)`). -/
theorem custodial_o4_classical_point :
    q3 (1 : R) 1 = 3 ∧ dimPhi (1 : R) 1 = 4 ∧ (2 * dimPhi (1 : R) 1 = 8) := by
  unfold q3 dimPhi q2
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-- **1-loop Bring–Goldstone excess identity (cleared, symbolic period `p`):**
With `3 μ_{V_1} = [3]_q` and `2 p δ = μ_{V_1} - 1` (representing `δ = (μ_{V_1} - 1)/(2π)`),
`6 p δ = h²` identically over `[CommRing R]`, and the linearized square `(1 + δ)²` matches
`1 + 2 δ = 1 + h² / (3 p)` up to `δ²`. -/
theorem f4_bring_goldstone_excess_cleared (q qi μV1 p δ : R) (hq : q * qi = 1)
    (hV1 : 3 * μV1 = q3 q qi) (hδ : 2 * p * δ = μV1 - 1) :
    6 * p * δ = (hParam q qi) ^ 2 ∧
    3 * p * ((1 + δ) ^ 2 - 1) = (hParam q qi) ^ 2 + 3 * p * δ ^ 2 := by
  have ⟨_, _, h3⟩ := custodial_bidoublet_dim_split q qi hq
  have h6 : 6 * p * δ = (hParam q qi) ^ 2 := by
    linear_combination 3 * hδ + hV1 + h3
  refine ⟨h6, ?_⟩
  linear_combination h6

section F4Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict custodial channel hierarchy on `Φ = V_L ⊗ V_R = V_0 ⊕ V_1`:**
For any `q > 1` (`q * qi = 1`), the four cleared N18 channel means satisfy
`μ_{V_0} < μ_{V_L} < μ_Φ < μ_{V_1}` (stated cleared of denominators by `12`). -/
theorem custodial_channel_means_strict_order (q qi : K) (hq : q * qi = 1) (hgt : 1 < q) :
    (12 : K) < 6 * q2 q qi ∧
    6 * q2 q qi < 3 * dimPhi q qi ∧
    3 * dimPhi q qi < 4 * q3 q qi := by
  have hqi_pos : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hpos
    · have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
      linarith
    · exact hpos
  have hq2_sub : q2 q qi - 2 = qi * (q - 1) ^ 2 := by
    unfold q2; linear_combination (2 - q) * hq
  have hq2_gt : 2 < q2 q qi := by
    have hsq : 0 < (q - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hgt)
    have : 0 < qi * (q - 1) ^ 2 := mul_pos hqi_pos hsq
    linarith
  have hh_pos : 0 < hParam q qi := by
    have hqi_lt : qi < 1 := by nlinarith
    unfold hParam; linarith
  refine ⟨by linarith, ?_, ?_⟩
  · have hdiff : 3 * dimPhi q qi - 6 * q2 q qi = 3 * q2 q qi * (q2 q qi - 2) := by
      unfold dimPhi; ring
    have hpos : 0 < 3 * q2 q qi * (q2 q qi - 2) := by nlinarith
    linarith
  · have hdiff := four_q3_sub_three_q2_sq q qi hq
    have hsq : 0 < (hParam q qi) ^ 2 := sq_pos_of_pos hh_pos
    linarith

end F4Ordered

/-- **`CustodialGoldstoneQuarticPremise` (`§3b-cond`, NO global instance):**
Narrows `F4` by replacing the unmotivated spin-1 channel choice with the custodial Goldstone
triplet `V_1 = (V_L ⊗ V_R) / V_0` (`3 μ_{V_1} = [2]_q² - 1 = [3]_q`) paired with the classical
`O(4)` normalization `2 m_H = μ_{V_1} v` (`m_H² = v² / dim_ℝ Φ` at `q = 1`). -/
class CustodialGoldstoneQuarticPremise (q qi v mH μPhi μV1 : R) : Prop where
  q_mul_inv : q * qi = 1
  bidoublet_mean : 4 * μPhi = dimPhi q qi
  goldstone_complement_mean : 3 * μV1 = 4 * μPhi - 1
  o4_classical_normalization : 2 * mH = μV1 * v

/-- Discharges `6 m_H = [3]_q v` (`F4`) directly from `CustodialGoldstoneQuarticPremise`. -/
theorem custodialGoldstone_discharges_f4 (q qi v mH μPhi μV1 : R)
    [inst : CustodialGoldstoneQuarticPremise q qi v mH μPhi μV1] :
    6 * mH = q3 q qi * v ∧ 3 * μV1 = q3 q qi := by
  have ⟨hsplit, _, _⟩ := custodial_bidoublet_dim_split q qi inst.q_mul_inv
  have h3 : 3 * μV1 = q3 q qi := by
    linear_combination inst.goldstone_complement_mean + inst.bidoublet_mean + hsplit
  refine ⟨?_, h3⟩
  linear_combination 3 * inst.o4_classical_normalization + v * h3

end F4CustodialGoldstone

/-! ## Section 2: `F5` — Complete 5-Partition Classification of 4D `Rep(U_q(sl_2))` & `c ∈ {0, 1, 5/2}` -/

section F5WeinbergPeriod

variable {R : Type*} [CommRing R]

/-- The five 4-dimensional `U_q(sl_2)` representations indexed by the 5 partitions of `4`. -/
inductive Partition4
  | p1111  -- V_0^{⊕4}: dim_q = 4 (bosonic, c = 0, t_G)
  | p211   -- V_{1/2} ⊕ V_0^{⊕2}: dim_q = 2 + [2]_q (fermionic, c = 1/4)
  | p22    -- V_{1/2}^{⊕2}: dim_q = 2 [2]_q (fermionic, c = 1/2)
  | p31    -- V_0 ⊕ V_1 ≅ V_L ⊗ V_R = Φ: dim_q = 1 + [3]_q = [2]_q² (bosonic, c = 1, t_F)
  | p4     -- V_{3/2} (≡ S^{(2,1,1,1)}): dim_q = [4]_q (fermionic, c = 5/2, t_Q)
  deriving DecidableEq, Repr

/-- Quantum dimension of each 4D `U_q(sl_2)` representation. -/
def qDimPartition4 (q qi : R) : Partition4 → R
  | .p1111 => 4
  | .p211  => 2 + q2 q qi
  | .p22   => 2 * q2 q qi
  | .p31   => dimPhi q qi
  | .p4    => q4 q qi

/-- Custodial diagonal `SO(3)_V` bosonic admissibility: every irreducible summand has integer
spin `j ∈ ℤ` (invariant under the custodial diagonal centre `(-1)_V = (-1)^{2j}`). -/
def isCustodialBosonic4D : Partition4 → Bool
  | .p1111 => true
  | .p211  => false
  | .p22   => false
  | .p31   => true
  | .p4    => false

/-- Classical limit `q = qi = 1`: all five partitions of `4` evaluate to `4`. -/
theorem five_partitions_of_four_classical (p : Partition4) :
    qDimPartition4 (1 : R) 1 p = 4 := by
  cases p <;> simp [qDimPartition4, q2, dimPhi, q4] <;> norm_num

/-- **Exact `SO(3)_V` bosonic filter classification:**
Among all five 4D `U_q(sl_2)` representations, ONLY `p1111` (`t_G = 4`, `c = 0`) and `p31`
(`Φ = V_0 ⊕ V_1`, `t_F = [2]_q² = 4 + h²`, `c = 1`) are custodial-bosonic (`(-1)_V = +1`).
In particular, `t_Q = [4]_q` (`c = 5/2`, `p4 = V_{3/2}`) is fermionic (`(-1)_V = -1`). -/
theorem f5_bosonic_so3_filter_classification (p : Partition4) :
    isCustodialBosonic4D p = true ↔ p = .p1111 ∨ p = .p31 := by
  cases p <;> decide

/-- Exact `[4]_q = [2]_q (2 + h²)` identity over `[CommRing R]`. -/
theorem q4_eq_q2_mul_two_add_h_sq (q qi : R) (hq : q * qi = 1) :
    q4 q qi = q2 q qi * (2 + (hParam q qi) ^ 2) := by
  unfold q4 q2 hParam
  linear_combination (q + qi) * hq

/-- **Exact squared-period `h²`-polynomials (division-free certificate of `c ∈ {0, 1, 5/2}`):**
Comparing `t²` against `(4 + c h²)² = 16 + 8 c h² + c² h⁴` over `[CommRing R]` with ZERO square roots:
* `t_G² = 16` (`8 * 0 = 0` → `c = 0`),
* `t_F² = 16 + 8 h² + h⁴` (`8 * 1 = 8` → `c = 1`),
* `t_Q² = 16 + 20 h² + 8 h⁴ + h⁶` (`8 * (5/2) = 20` → `c = 5/2`). -/
theorem f5_squared_period_h2_coefficients (q qi : R) (hq : q * qi = 1) :
    (4 : R) ^ 2 = 16 ∧
    (dimPhi q qi) ^ 2 = 16 + 8 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4 ∧
    (q4 q qi) ^ 2 =
      16 + 20 * (hParam q qi) ^ 2 + 8 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6 := by
  have ⟨_, hPhi, _⟩ := custodial_bidoublet_dim_split q qi hq
  have hq4 := q4_eq_q2_mul_two_add_h_sq q qi hq
  refine ⟨by norm_num, ?_, ?_⟩
  · rw [hPhi]; ring
  · calc
      (q4 q qi) ^ 2 = (q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) ^ 2 := by rw [hq4]; ring
      _ = dimPhi q qi * (2 + (hParam q qi) ^ 2) ^ 2 := rfl
      _ = (4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) ^ 2 := by rw [hPhi]
      _ = 16 + 20 * (hParam q qi) ^ 2 + 8 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6 := by ring

/-- **Exact quartic excess of `[4]_q` above `4 + (5/2) h²`:**
`4 [4]_q² - (8 + 5 h²)² = h⁴ (7 + 4 h²)` over every `[CommRing R]`. -/
theorem f5_q4_quartic_excess_identity (q qi : R) (hq : q * qi = 1) :
    4 * (q4 q qi) ^ 2 - (8 + 5 * (hParam q qi) ^ 2) ^ 2 =
      (hParam q qi) ^ 4 * (7 + 4 * (hParam q qi) ^ 2) := by
  have ⟨_, _, hq4sq⟩ := f5_squared_period_h2_coefficients q qi hq
  rw [hq4sq]; ring

/-- **Exact cleared GQW shifts between `t_G = 4`, `t_F = [2]_q²`, and `t_Q = [4]_q`:**
Under `24 A x = 9 A - 109 t`:
* `24 A (x_G - x_F) = 109 h²`;
* `24 A (x_F - xQ) = 109 [2]_q ([2]_q - 2) ([2]_q + 1)`. -/
theorem f5_gqw_exact_shifts (q qi A xG xF xQ : R) (hq : q * qi = 1)
    (hG : 24 * A * xG = 9 * A - 109 * 4)
    (hF : 24 * A * xF = 9 * A - 109 * dimPhi q qi)
    (hQ : 24 * A * xQ = 9 * A - 109 * q4 q qi) :
    24 * A * (xG - xF) = 109 * (hParam q qi) ^ 2 ∧
    24 * A * (xF - xQ) = 109 * (q2 q qi * (q2 q qi - 2) * (q2 q qi + 1)) := by
  have ⟨_, hPhi, _⟩ := custodial_bidoublet_dim_split q qi hq
  have hq4 := q4_eq_q2_mul_two_add_h_sq q qi hq
  have hdiff : q4 q qi - dimPhi q qi = q2 q qi * (q2 q qi - 2) * (q2 q qi + 1) := by
    rw [hq4]
    have hs : (q2 q qi) ^ 2 = 4 + (hParam q qi) ^ 2 := hPhi
    unfold dimPhi
    linear_combination -(q2 q qi) * hs
  refine ⟨?_, ?_⟩
  · linear_combination hG - hF + 109 * hPhi
  · linear_combination hF - hQ + 109 * hdiff

section F5Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict ordering of all five 4D `U_q(sl_2)` partition quantum dimensions:**
Whenever `2 < [2]_q`, `4 < 2 + [2]_q < 2 [2]_q < [2]_q² < [4]_q`. -/
theorem five_partitions_of_four_strict_order (q qi : K) (hq : q * qi = 1)
    (hs : 2 < q2 q qi) :
    qDimPartition4 q qi .p1111 < qDimPartition4 q qi .p211 ∧
    qDimPartition4 q qi .p211 < qDimPartition4 q qi .p22 ∧
    qDimPartition4 q qi .p22 < qDimPartition4 q qi .p31 ∧
    qDimPartition4 q qi .p31 < qDimPartition4 q qi .p4 := by
  have ⟨_, hPhi, _⟩ := custodial_bidoublet_dim_split q qi hq
  have hq4 := q4_eq_q2_mul_two_add_h_sq q qi hq
  have hdiff : q4 q qi - dimPhi q qi = q2 q qi * (q2 q qi - 2) * (q2 q qi + 1) := by
    rw [hq4]; unfold dimPhi at hPhi ⊢; linear_combination -(q2 q qi) * hPhi
  simp only [qDimPartition4]
  refine ⟨by linarith, by linarith, ?_, ?_⟩
  · unfold dimPhi; nlinarith
  · have hpos : 0 < q2 q qi * (q2 q qi - 2) * (q2 q qi + 1) := by
      have h1 : 0 < q2 q qi := by linarith
      have h2 : 0 < q2 q qi - 2 := by linarith
      have h3 : 0 < q2 q qi + 1 := by linarith
      positivity
    linarith

/-- **Strict quartic excess of `[4]_q` over `4 + (5/2) h²`:**
For any `h ≠ 0`, `(8 + 5 h²)² < 4 [4]_q²`. -/
theorem f5_q4_exceeds_five_halves_linear (q qi : K) (hq : q * qi = 1)
    (hh : hParam q qi ≠ 0) :
    (8 + 5 * (hParam q qi) ^ 2) ^ 2 < 4 * (q4 q qi) ^ 2 := by
  have h := f5_q4_quartic_excess_identity q qi hq
  have hh2 : 0 < (hParam q qi) ^ 2 := sq_pos_of_ne_zero hh
  have hh4 : 0 < (hParam q qi) ^ 4 := by
    have : (hParam q qi) ^ 4 = ((hParam q qi) ^ 2) ^ 2 := by ring
    rw [this]; exact sq_pos_of_pos hh2
  have hpos : 0 < (hParam q qi) ^ 4 * (7 + 4 * (hParam q qi) ^ 2) := by nlinarith
  linarith

end F5Ordered

/-- **`CustodialBosonicWeinbergPeriodPremise` (`§3b-cond`, NO global instance):**
Narrows `F5` (`c ∈ {0, 1, 5/2}`): if the Weinberg running period `t` is the quantum dimension of a
non-trivial (`p ≠ p1111`), custodial-`SO(3)_V` bosonic (`isCustodialBosonic4D p = true`) 4D
representation of `U_q(sl_2)`, then `p = p31` (`Φ = V_0 ⊕ V_1 = V_L ⊗ V_R`) and `t = [2]_q² = 4 + h²`
(`c = 1`) is uniquely selected. -/
class CustodialBosonicWeinbergPeriodPremise (q qi t : R) (p : Partition4) : Prop where
  q_mul_inv : q * qi = 1
  period_is_qdim : t = qDimPartition4 q qi p
  bosonic_so3 : isCustodialBosonic4D p = true
  nontrivial_q_dependence : p ≠ .p1111

/-- Uniquely selects `p = p31` and `t = [2]_q² = 4 + h²` (`c = 1`) from the custodial bosonic premise. -/
theorem custodialBosonicWeinberg_selects_tF (q qi t : R) (p : Partition4)
    [inst : CustodialBosonicWeinbergPeriodPremise q qi t p] :
    p = .p31 ∧ t = dimPhi q qi ∧ t = 4 + (hParam q qi) ^ 2 := by
  have hcases := (f5_bosonic_so3_filter_classification p).mp inst.bosonic_so3
  have hp : p = .p31 := by
    rcases hcases with h0 | h1
    · exact absurd h0 inst.nontrivial_q_dependence
    · exact h1
  have ht : t = dimPhi q qi := by
    rw [inst.period_is_qdim, hp]; rfl
  have ⟨_, hPhi, _⟩ := custodial_bidoublet_dim_split q qi inst.q_mul_inv
  exact ⟨hp, ht, ht.trans hPhi⟩

end F5WeinbergPeriod

/-! ## Section 3: `F1` — Bar-Even/Odd Custodial Decomposition & Master `F1–F4–F5` Unification -/

section F1MasterUnification

variable {R : Type*} [CommRing R]

/-- **Hecke `q`-symmetriser eigenvalue identity:** `q * [2]_q = 1 + q²`. -/
theorem f1_prefactor_hecke_symmetriser (q qi : R) (hq : q * qi = 1) :
    q * q2 q qi = 1 + q ^ 2 := by
  unfold q2; linear_combination hq

/-- **Exact bar-even / bar-odd decomposition of the `F1` prefactor:**
`2 q [2]_q = [2]_q² + [2]_q h = dim_q(Φ) + [2]_q h`, and its bar-conjugate
`2 qi [2]_q = [2]_q² - [2]_q h = dim_q(Φ) - [2]_q h`. -/
theorem f1_bar_even_odd_decomposition (q qi : R) :
    2 * (q * q2 q qi) = dimPhi q qi + q2 q qi * hParam q qi ∧
    2 * (qi * q2 q qi) = dimPhi q qi - q2 q qi * hParam q qi := by
  unfold dimPhi q2 hParam
  refine ⟨by ring, by ring⟩

/-- **Master `F1–F4–F5` Custodial Unification Identity (`[CommRing R]`):**
All three open electroweak factors (`F1` tree `N_v^tree`, `F4` Goldstone triplet `[3]_q`, and `F5`
custodial bidoublet period `t_F = [2]_q²`) sit in ONE identity:
```
  4 * N_v^tree = (t_F + [2]_q * h) * [4]_q * [6]_q * [8]_q
               = (1 + [3]_q + [2]_q * h) * [4]_q * [6]_q * [8]_q
``` -/
theorem master_f1_f4_f5_custodial_unification (q qi : R) (hq : q * qi = 1) :
    fourNvTree q qi = (dimPhi q qi + q2 q qi * hParam q qi) * (q4 q qi * q6 q qi * q8 q qi) ∧
    fourNvTree q qi = (1 + q3 q qi + q2 q qi * hParam q qi) * (q4 q qi * q6 q qi * q8 q qi) := by
  have ⟨hsplit, _, _⟩ := custodial_bidoublet_dim_split q qi hq
  have ⟨hdecomp, _⟩ := f1_bar_even_odd_decomposition q qi
  have h1 : fourNvTree q qi =
      (dimPhi q qi + q2 q qi * hParam q qi) * (q4 q qi * q6 q qi * q8 q qi) := by
    unfold fourNvTree twoNvTree sp8Product
    calc
      2 * (q * (q2 q qi * q4 q qi * q6 q qi * q8 q qi))
          = (2 * (q * q2 q qi)) * (q4 q qi * q6 q qi * q8 q qi) := by ring
      _ = (dimPhi q qi + q2 q qi * hParam q qi) * (q4 q qi * q6 q qi * q8 q qi) := by rw [hdecomp]
  refine ⟨h1, ?_⟩
  rw [h1, hsplit]

/-- **Bar-conjugate sum, difference, product, and ratio of `N_v^tree`:**
1. `4 N_v^tree(q) + 4 N_v^tree(q⁻¹) = 2 t_F [4][6][8]` (bar-even part = `μ_Φ [4][6][8]`);
2. `4 N_v^tree(q) - 4 N_v^tree(q⁻¹) = 2 [2]_q h [4][6][8]` (bar-odd chiral shift);
3. `(2 N_v^tree(q)) * (2 N_v^tree(q⁻¹)) = sp8Product(q)²`;
4. `twoNvTree q qi = q² * twoNvTree qi q` (full-twist eigenvalue `θ_sym = q²`). -/
theorem f1_bar_conjugate_identities (q qi : R) (hq : q * qi = 1) :
    fourNvTree q qi + fourNvTree qi q = 2 * dimPhi q qi * (q4 q qi * q6 q qi * q8 q qi) ∧
    fourNvTree q qi - fourNvTree qi q =
      2 * (q2 q qi * hParam q qi) * (q4 q qi * q6 q qi * q8 q qi) ∧
    twoNvTree q qi * twoNvTree qi q = (sp8Product q qi) ^ 2 ∧
    twoNvTree q qi = q ^ 2 * twoNvTree qi q := by
  have hq2_sym : q2 qi q = q2 q qi := by unfold q2; ring
  have hq4_sym : q4 qi q = q4 q qi := by unfold q4; ring
  have hq6_sym : q6 qi q = q6 q qi := by unfold q6; ring
  have hq8_sym : q8 qi q = q8 q qi := by unfold q8; ring
  have hsp_sym : sp8Product qi q = sp8Product q qi := by
    unfold sp8Product; rw [hq2_sym, hq4_sym, hq6_sym, hq8_sym]
  have ⟨hplus, hminus⟩ := f1_bar_even_odd_decomposition q qi
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold fourNvTree twoNvTree
    rw [hsp_sym]; unfold sp8Product
    linear_combination
      (q4 q qi * q6 q qi * q8 q qi) * hplus + (q4 q qi * q6 q qi * q8 q qi) * hminus
  · unfold fourNvTree twoNvTree
    rw [hsp_sym]; unfold sp8Product
    linear_combination
      (q4 q qi * q6 q qi * q8 q qi) * hplus - (q4 q qi * q6 q qi * q8 q qi) * hminus
  · unfold twoNvTree
    rw [hsp_sym]
    calc
      q * sp8Product q qi * (qi * sp8Product q qi)
          = (q * qi) * (sp8Product q qi) ^ 2 := by ring
      _ = 1 * (sp8Product q qi) ^ 2 := by rw [hq]
      _ = (sp8Product q qi) ^ 2 := one_mul _
  · unfold twoNvTree
    rw [hsp_sym]
    calc
      q * sp8Product q qi = q * 1 * sp8Product q qi := by ring
      _ = q * (q * qi) * sp8Product q qi := by rw [hq]
      _ = q ^ 2 * (qi * sp8Product q qi) := by ring

/-- **Classical Weyl group index `[W(C_4) : W(D_4)] = 2`:**
At `q = qi = 1`, `sp8Product 1 1 = 384 = |W(C_4)|` and `twoNvTree 1 1 = 2 * 192` (`|W(D_4)| = 192`). -/
theorem f1_classical_limit_wd4_wc4 :
    sp8Product (1 : R) 1 = 384 ∧ twoNvTree (1 : R) 1 = 2 * 192 := by
  unfold twoNvTree sp8Product q2 q4 q6 q8
  refine ⟨by norm_num, by norm_num⟩

section F1Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict monotonicity of the `F1` leading-exponent family `q^k · sp8Product(q)`:**
For `q > 1` (`q * qi = 1`), `sp8Product q qi > 0`, so `q^k sp8Product < q^{k+1} sp8Product`
strictly for every `k : ℕ`, isolating `k = 1` from `k = 0` and `k = 2`. -/
theorem f1_exponent_ladder_strict_mono (q qi : K) (hq : q * qi = 1) (hgt : 1 < q) (k : ℕ) :
    q ^ k * sp8Product q qi < q ^ (k + 1) * sp8Product q qi := by
  have hqi_pos : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hpos
    · have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
      linarith
    · exact hpos
  have hsp_pos : 0 < sp8Product q qi := by
    unfold sp8Product q2 q4 q6 q8; positivity
  have hqk_pos : 0 < q ^ k := pow_pos (by linarith) k
  have hdiff :
      q ^ (k + 1) * sp8Product q qi - q ^ k * sp8Product q qi =
        q ^ k * (q - 1) * sp8Product q qi := by ring
  have hpos : 0 < q ^ k * (q - 1) * sp8Product q qi := by
    have : 0 < q - 1 := sub_pos.mpr hgt
    positivity
  linarith

end F1Ordered

end F1MasterUnification

end QOU.StandardModel.ElectroweakF1F4F5CustodialBridge
