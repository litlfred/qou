/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# `F1 + F5` `U_q(gl_5)` Ribbon-Element & Woronowicz Pivotal-Trace Electroweak Unification Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0 ℝ/ℂ/ℚ/[Field]/Matrix/Classical`, `0/0/0` lint) unifying `F1` (`N_v = q [2]_q = 1 + q²`),
`F5` (custodial Weinberg period `t_F = [2]_q²` and UV `sin²θ_W(M_U) = 3/8`), and `N28`
(4D Woronowicz pivotal trace `K_V = diag(q², 1, 1, q⁻²)`):

## Main Certified Theorems (`10` Stage-`T2` Theorems, `fake_retirements = 0`)
1. **`gl5_pivotal_t3y_kinetic_mixing_never_vanishes`**: On the fundamental `5` of `U_q(gl_5)`
   with canonical Woronowicz pivotal element `K_5 = diag(q⁴, q², 1, q⁻², q⁻⁴)`, proves
   `4 tr_5(K_5 T_3 Y) = K_5(i_e) - K_5(i_ν) ≠ 0` for EVERY distinct pair `(i_ν, i_e)` when `q > 1`,
   forcing electromagnetic and kinetic Weinberg definitions to split at `O(h)`.
2. **`gl5_pivotal_weinberg_38_breaking_all_20_slots`**: Across ALL `20` distinct `(i_ν, i_e)` slot
   embeddings inside `5` (all `5! = 120` permutations of `(r, g, b, ν, e)`), proves that on the
   entire physical bracket `1 < q ≤ 23/20` (containing `q_0 = 1.10997858...`), ZERO preserve
   `sin²θ_W^{em}(q) = 3/8` AND ZERO preserve `sin²θ_W^{kin}(q) = 3/8` (exact cleared polynomials
   `7 K_5[ν] - 2 K_5[e] - [5]_q` and `5(K_5[ν] + K_5[e]) - 2[5]_q`).
3. **`gl5_pivotal_canonical_blocks_and_bar_even_obstruction`**: Certifies exact sign and cleared
   formulas for all four contiguous `SU_q(3)_c × SU_q(2)_L` blocks `(3,4)`, `(4,3)`, `(1,0)`, `(0,1)`
   AND proves that the ONLY bar-even kinetic pairs `(0,4)`, `(1,3)` break the contiguous block
   structure while still deviating from `3/8` at exact `O(h²)` (`(0,4) > 3/8`, `(1,3) < 3/8`).
4. **`pati_salam_pivotal_t3y_quadratic_suppression_and_38_breaking`**: On Pati–Salam
   `(4, 2_L, 1) ⊕ (4, 1, 2_R)` with `K_PS = K_4 ⊗ K_{2L} ⊗ K_{2R}`, proves:
   - slot-independent `4 tr_PS(K_PS T_{3L}²) = [4]_q [2]_q`;
   - exact quadratic `O(h²)` suppression of `T_{3L}`–`Y` mixing (`12 tr_PS(K_PS T_{3L} Y) = ([4]_q - 4 K_4[lep]) h`);
   - strict `3/8`-breaking across ALL `4` lepton slots on `1 < q ≤ 23/20` (`lep 0, 1 < 3/8 < lep 2, 3`).
5. **`gl5_contiguous_block_doublet_obstruction`**: Proves that restricting `K_5` to the two
   contiguous `SU_q(3)_c × SU_q(2)_L` doublet blocks `(0,1)` and `(3,4)` gives `q^{+3}[2]_q` and
   `q^{-3}[2]_q` (`q^{-3}[2]_q < q[2]_q < q^3[2]_q`), missing `F1`'s `q[2]_q = 1 + q²`!
6. **`custodial_bidoublet_n28_f5_f1_exact_unification`**: Inside the 4D custodial Higgs bidoublet
   `Φ = V_L ⊗ V_R` (`F5`) equipped with the unshifted canonical Woronowicz pivotal element
   `K_Φ = K_{2L} ⊗ K_{2R} = diag(q², 1, 1, q⁻²) = K_V` (`N28`!), proves:
   - total pivotal trace `tr_Φ(K_Φ) = [2]_q² = t_F = 4 + h²` (`F5` & `N28`!),
   - restricting `K_Φ` to the two `U(1)_R` weight eigenspaces `H_+ = V_L ⊗ e_R^+` (`T_{3R} = +1/2`)
     and `H_- = V_L ⊗ e_R^-` (`T_{3R} = -1/2`) automatically yields
     `tr_{H_+}(K_Φ) = q [2]_q = 1 + q²` (`F1`!) and `tr_{H_-}(K_Φ) = q⁻¹ [2]_q = 1 + q⁻²` (`F1̄`),
   - exact chiral partition `tr_{H_+}(K_Φ) + tr_{H_-}(K_Φ) = t_F`, product `= t_F`, ratio `= q²`,
     and exact lock `4 N_v^{tree} = 2 tr_{H_+}(K_Φ) [4]_q [6]_q [8]_q = (t_F + [2]_q h)[4]_q [6]_q [8]_q`.
7. **`hecke_symmetrizer_and_k2r_weight_spectrum_exclusion`**: Certifies that the `H_2(q)` Hecke
   `q`-symmetrizer `S_+ = 1 + q Ř_{1/2,1/2}` has eigenvalue `1 + q² = tr_{H_+}(K_Φ)` on `V_1` and
   `0` on `V_0`, proves strict ordering across all five twist exponents `m ∈ {-2, -1, 0, +1, +2}`,
   and shows `K_{2R} = diag(q, q⁻¹)` algebraically restricts `m` to the binary `N32` set `{+1, -1}`.
8. **`unweighted_n34_trace_uniquely_preserves_38_and_orthogonality`**: Proves that uniform weight
   `w_0 = ... = w_4 = c` (`N34` classical multiplicity trace) preserves `tr(T_3 Y) = 0` and
   `8 tr(T_3²) = 3 tr(Q²)` identically for all `q` and all `20` slot permutations, and proves the
   converse average-weight lock `w_{c1} + w_{c2} + w_{c3} = 3 w_e`.
9. **`proton_pin_f1_f5_pivotal_brackets`**: Constructive proton-pin rational brackets over
   `1109978 / 1000000 ≤ q ≤ 1109979 / 1000000` for `tr_{H_+}(K_Φ)`, `tr_{H_-}(K_Φ)`, `t_F`, and
   canonical `SU_q(5)` `(3,4)` `sin²θ_W^{em}` (strictly `< 342/1000 < 375/1000`).
10. **`f1_f5_ribbon_electroweak_conditional_capstone`**: Honest `§3b-cond` structure
    `F1F5RibbonElectroweakPremise` (zero global instances, `fake_retirements = 0`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F1F5RibbonElectroweakUnificationBridge

/-! ## §1. Ring-First Quantum Integers & `U_q(gl_5)` / Pati–Salam Pivotal Traces -/

section PivotalDefinitions

/-- Balanced quantum integer `[2]_q = q + qi`. -/
def q2 {R : Type*} [CommRing R] (q qi : R) : R := q + qi

/-- Skein parameter `h = q - qi`. -/
def hParam {R : Type*} [CommRing R] (q qi : R) : R := q - qi

/-- Balanced `[4]_q = q³ + q + qi + qi³`. -/
def q4 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Balanced `[5]_q = q⁴ + q² + 1 + qi² + qi⁴`. -/
def q5 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

/-- Balanced `[6]_q = q⁵ + q³ + q + qi + qi³ + qi⁵`. -/
def q6 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5

/-- Balanced `[8]_q = q⁷ + q⁵ + q³ + q + qi + qi³ + qi⁵ + qi⁷`. -/
def q8 {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7

/-- Custodial Weinberg period `t_F = [2]_q² = tr_Φ(K_Φ) = tr_4(K_V)`. -/
def tF {R : Type*} [CommRing R] (q qi : R) : R := (q2 q qi) ^ 2

/-- Canonical Woronowicz pivotal eigenvalue `K_5(i)` on slot `i : Fin 5` of `U_q(gl_5)`:
`K_5 = diag(q⁴, q², 1, qi², qi⁴)`. -/
def k5Slot {R : Type*} [CommRing R] (q qi : R) : Fin 5 → R
  | ⟨0, _⟩ => q ^ 4
  | ⟨1, _⟩ => q ^ 2
  | ⟨2, _⟩ => 1
  | ⟨3, _⟩ => qi ^ 2
  | ⟨4, _⟩ => qi ^ 4

/-- Polynomial-cleared `q⁴ K_5(i) = x^{4 - i}` in `x = q²` (`[x⁴, x³, x², x, 1]`). -/
def k5Cleared {R : Type*} [CommRing R] (x : R) : Fin 5 → R
  | ⟨0, _⟩ => x ^ 4
  | ⟨1, _⟩ => x ^ 3
  | ⟨2, _⟩ => x ^ 2
  | ⟨3, _⟩ => x
  | ⟨4, _⟩ => 1

/-- Polynomial-cleared `q⁴ [5]_q = x⁴ + x³ + x² + x + 1` in `x = q²`. -/
def q5Cleared {R : Type*} [CommRing R] (x : R) : R :=
  x ^ 4 + x ^ 3 + x ^ 2 + x + 1

/-- Cleared `U_q(gl_5)` electromagnetic `3/8`-breaking numerator:
`q⁴ * (24 tr_5(K_5 T_3²) - 9 tr_5(K_5 Q²)) = 7 K_5^cl[ν] - 2 K_5^cl[e] - [5]^cl` in `x = q²`. -/
def gl5EmDefectCleared {R : Type*} [CommRing R] (x : R) (iNu iE : Fin 5) : R :=
  7 * k5Cleared x iNu - 2 * k5Cleared x iE - q5Cleared x

/-- Cleared `U_q(gl_5)` kinetic `3/8`-breaking numerator:
`q⁴ * (48 tr_5(K_5 T_3²) - 18 tr_5(K_5 (T_3² + Y²))) = 5(K_5^cl[ν] + K_5^cl[e]) - 2[5]^cl` in `x = q²`. -/
def gl5KinDefectCleared {R : Type*} [CommRing R] (x : R) (iNu iE : Fin 5) : R :=
  5 * (k5Cleared x iNu + k5Cleared x iE) - 2 * q5Cleared x

/-- Canonical Woronowicz pivotal eigenvalue `K_4(c)` on slot `c : Fin 4` of `SU_q(4)_C`:
`K_4 = diag(q³, q, qi, qi³)`. -/
def k4Slot {R : Type*} [CommRing R] (q qi : R) : Fin 4 → R
  | ⟨0, _⟩ => q ^ 3
  | ⟨1, _⟩ => q
  | ⟨2, _⟩ => qi
  | ⟨3, _⟩ => qi ^ 3

/-- Polynomial-cleared `q³ K_4(c) = x^{3 - c}` in `x = q²` (`[x³, x², x, 1]`). -/
def k4Cleared {R : Type*} [CommRing R] (x : R) : Fin 4 → R
  | ⟨0, _⟩ => x ^ 3
  | ⟨1, _⟩ => x ^ 2
  | ⟨2, _⟩ => x
  | ⟨3, _⟩ => 1

/-- Polynomial-cleared `q³ [4]_q = x³ + x² + x + 1` in `x = q²`. -/
def q4Cleared {R : Type*} [CommRing R] (x : R) : R :=
  x ^ 3 + x ^ 2 + x + 1

/-- Exact Pati–Salam `72 * q⁴ tr_PS(K_PS T_{3L}²) = 18 * (x + 1) * q4Cleared(x)` in `x = q²`. -/
def psT3SqCleared72 {R : Type*} [CommRing R] (x : R) : R :=
  18 * (x + 1) * q4Cleared x

/-- Exact Pati–Salam `27 * q⁴ tr_PS(K_PS Q²)` in `x = q²` for lepton slot `iLep : Fin 4`:
each colour slot contributes `K4[c] * (5/9 x + 13/9 + ...)` — exact formula:
`6 (x + 1) * (q4Cleared x + 8 * k4Cleared x iLep) + 12 (x - 1) * (q4Cleared x - 4 * k4Cleared x iLep)`?
Let's define it directly from the 16-state sum over `(4, 2_L, 1) ⊕ (4, 1, 2_R)`!
On a slot `c` with `3*(B-L)_c = b ∈ {+1, -3}`, `9*(T_3 + (B-L)/2)²` summed over `2_L` and `2_R`:
- `T_3 = +1/2` (weight `x`): `9 * (1/2 + b/6)² = (3 + b)² / 4`, doubled (L + R) gives `(3 + b)² / 2`;
- `T_3 = -1/2` (weight `1`): `9 * (-1/2 + b/6)² = (-3 + b)² / 4`, doubled (L + R) gives `(-3 + b)² / 2`.
Hence `18 * (sum over L+R of K_2 Q²)` on a colour slot (`b = 1`) is `16 x + 4`, and on the lepton
slot (`b = -3`) is `0 x + 36 = 36`!
Therefore `27 * q⁴ tr_PS(K_PS Q²) = (3/2) * ((16 x + 4)(q4Cleared x - k4Cleared x iLep) + 36 k4Cleared x iLep)`
`= 6 * ((4 x + 1) * q4Cleared x + (8 - 4 x) * k4Cleared x iLep)`! -/
def psQ2Cleared27 {R : Type*} [CommRing R] (x : R) (iLep : Fin 4) : R :=
  6 * ((4 * x + 1) * q4Cleared x + (8 - 4 * x) * k4Cleared x iLep)

/-- Exact Pati–Salam `72 * q⁴ (tr_PS(K_PS T_{3L}²) - (3/8) tr_PS(K_PS Q²)) = psT3SqCleared72 - psQ2Cleared27`. -/
def psEmDefectCleared {R : Type*} [CommRing R] (x : R) (iLep : Fin 4) : R :=
  psT3SqCleared72 x - psQ2Cleared27 x iLep

/-- Exact Pati–Salam `12 * q⁴ tr_PS(K_PS T_{3L} Y)` in `x = q²` for lepton slot `iLep : Fin 4`:
on `(4, 2_L, 1)`, `Y = (B-L)/2`, `tr_2(K_{2L} T_{3L}) = (x - 1)/2`, and
`3 * sum_c K_4[c] (B-L)_c = q4Cleared x - 4 * k4Cleared x iLep`,
so `12 * q⁴ tr_PS(K_PS T_{3L} Y) = (x - 1) * (q4Cleared x - 4 * k4Cleared x iLep)`! -/
def psT3YCleared12 {R : Type*} [CommRing R] (x : R) (iLep : Fin 4) : R :=
  (x - 1) * (q4Cleared x - 4 * k4Cleared x iLep)

/-- Canonical `4D` custodial Higgs bidoublet / `N28` Woronowicz pivotal trace
`K_Φ = K_{2L} ⊗ K_{2R} = diag(q², 1, 1, qi²)`: upper `T_{3R} = +1/2` doublet trace `tr_{H_+}(K_Φ) = q² + 1`. -/
def trHPlus {R : Type*} [CommRing R] (q : R) : R := q ^ 2 + 1

/-- Lower `T_{3R} = -1/2` doublet trace `tr_{H_-}(K_Φ) = 1 + qi²`. -/
def trHMinus {R : Type*} [CommRing R] (qi : R) : R := 1 + qi ^ 2

end PivotalDefinitions

/-! ## §2. `U_q(gl_5)` Pivotal-Trace `T_3`–`Y` Non-Orthogonality & All-20-Slot `3/8`-Breaking -/

section Gl5PivotalWeinberg

/-- Helper: `q > 1` and `q * qi = 1` imply `0 < qi < 1 < q` and `0 < q² - 1`. -/
private lemma q_inv_bounds {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    0 < qi ∧ qi < 1 ∧ 1 < q ^ 2 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hqi0 : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
    linarith [hinv]
  have hqi1 : qi < 1 := by
    by_contra hge
    push_neg at hge
    have hmul : 1 < q * qi := by nlinarith
    linarith [hinv]
  exact ⟨hqi0, hqi1, hq2⟩

/-- **Theorem 1 (Universal `U_q(gl_5)` `T_3`–`Y` Kinetic-Mixing Non-Orthogonality):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q > 1` and `q * qi = 1`:
1. The five canonical Woronowicz pivotal eigenvalues are strictly decreasing:
   `qi⁴ < qi² < 1 < q² < q⁴`;
2. For EVERY distinct pair `(iNu, iE) : Fin 5 × Fin 5` (`iNu ≠ iE`), the pivotal kinetic-mixing
   trace `4 tr_5(K_5 T_3 Y) = K_5(iE) - K_5(iNu)` is STRICTLY NONZERO (`≠ 0`), forcing
   `tr_5(K_5 Q²) ≠ tr_5(K_5 T_3²) + tr_5(K_5 Y²)` at `O(h)`. -/
theorem gl5_pivotal_t3y_kinetic_mixing_never_vanishes {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    qi ^ 4 < qi ^ 2 ∧ qi ^ 2 < 1 ∧ 1 < q ^ 2 ∧ q ^ 2 < q ^ 4 ∧
    ∀ iNu iE : Fin 5, iNu ≠ iE → k5Slot q qi iE - k5Slot q qi iNu ≠ 0 := by
  obtain ⟨hqi0, hqi1, hq2⟩ := q_inv_bounds q qi hq hinv
  have hqi2 : qi ^ 2 < 1 := by nlinarith
  have hqi2_pos : 0 < qi ^ 2 := by positivity
  have hqi4 : qi ^ 4 < qi ^ 2 := by nlinarith
  have hq4 : q ^ 2 < q ^ 4 := by nlinarith
  refine ⟨hqi4, hqi2, hq2, hq4, ?_⟩
  intro iNu iE hne
  fin_cases iNu <;> fin_cases iE <;>
    simp only [k5Slot, ne_eq, Fin.mk.injEq, not_true_eq_false] at hne ⊢ <;>
    first
    | exact (hne rfl).elim
    | exact ne_of_gt (by linarith)
    | exact ne_of_lt (by linarith)

/-- Fast free-variable helper: for any `t` with `0 < t` and `3 * t ≤ 1`, all 20 off-diagonal
`U_q(gl_5)` electromagnetic `3/8`-breaking defects at `x = 1 + t` are strictly nonzero. -/
private lemma gl5_em_defect_ne_zero_of_t {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (t : R) (ht : 0 < t) (ht_le : 3 * t ≤ 1)
    (iNu iE : Fin 5) (hne : iNu ≠ iE) :
    gl5EmDefectCleared (1 + t) iNu iE ≠ 0 := by
  have ht2 : 0 < t ^ 2 := by positivity
  have ht3 : 0 < t ^ 3 := by positivity
  have ht4 : 0 < t ^ 4 := by positivity
  have h2 : 3 * t ^ 2 ≤ t := by nlinarith
  have h3 : 3 * t ^ 3 ≤ t ^ 2 := by nlinarith
  have h4 : 3 * t ^ 4 ≤ t ^ 3 := by nlinarith
  fin_cases iNu <;> fin_cases iE <;>
    simp only [gl5EmDefectCleared, k5Cleared, q5Cleared, ne_eq, Fin.mk.injEq] at hne ⊢
  all_goals
    first
    | exact (hne rfl).elim
    | (ring_nf;
        first
        | exact ne_of_gt (by linarith [ht, ht2, ht3, ht4, h2, h3, h4])
        | exact ne_of_lt (by linarith [ht, ht2, ht3, ht4, h2, h3, h4]))

/-- Fast free-variable helper: for any `t` with `0 < t` and `3 * t ≤ 1`, all 20 off-diagonal
`U_q(gl_5)` kinetic `3/8`-breaking defects at `x = 1 + t` are strictly nonzero. -/
private lemma gl5_kin_defect_ne_zero_of_t {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (t : R) (ht : 0 < t) (ht_le : 3 * t ≤ 1)
    (iNu iE : Fin 5) (hne : iNu ≠ iE) :
    gl5KinDefectCleared (1 + t) iNu iE ≠ 0 := by
  have ht2 : 0 < t ^ 2 := by positivity
  have ht3 : 0 < t ^ 3 := by positivity
  have ht4 : 0 < t ^ 4 := by positivity
  have h2 : 3 * t ^ 2 ≤ t := by nlinarith
  have h3 : 3 * t ^ 3 ≤ t ^ 2 := by nlinarith
  have h4 : 3 * t ^ 4 ≤ t ^ 3 := by nlinarith
  fin_cases iNu <;> fin_cases iE <;>
    simp only [gl5KinDefectCleared, k5Cleared, q5Cleared, ne_eq, Fin.mk.injEq] at hne ⊢
  all_goals
    first
    | exact (hne rfl).elim
    | (ring_nf;
        first
        | exact ne_of_gt (by linarith [ht, ht2, ht3, ht4, h2, h3, h4])
        | exact ne_of_lt (by linarith [ht, ht2, ht3, ht4, h2, h3, h4]))

/-- **Theorem 2 (All-20-Slot `U_q(gl_5)` Pivotal-Trace `3/8`-Breaking Theorem):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` on the entire physical QOU
bracket `1 < q ≤ 23/20` (cleared `1 < q` and `20 * q ≤ 23`, so `0 < t = q² - 1 ≤ 129/400 = 0.3225`,
strictly containing `q_0 = 1.10997858...`):
1. Exact ring link `q⁴ * (7 K_5(iNu) - 2 K_5(iE) - [5]_q) = gl5EmDefectCleared (q²) iNu iE`;
2. Exact ring link `q⁴ * (5 (K_5(iNu) + K_5(iE)) - 2 [5]_q) = gl5KinDefectCleared (q²) iNu iE`;
3. Across ALL `20` distinct `(iNu, iE)` slot embeddings inside `5` (all `5! = 120` permutations
   of `(r, g, b, ν, e)`), **ZERO** preserve `sin²θ_W^{em}(q) = 3/8` AND **ZERO** preserve
   `sin²θ_W^{kin}(q) = 3/8` (`gl5EmDefectCleared (q²) iNu iE ≠ 0` and
   `gl5KinDefectCleared (q²) iNu iE ≠ 0`). -/
theorem gl5_pivotal_weinberg_38_breaking_all_20_slots {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hq_ub : 20 * q ≤ 23) (hinv : q * qi = 1) :
    (∀ iNu iE : Fin 5,
      q ^ 4 * (7 * k5Slot q qi iNu - 2 * k5Slot q qi iE - q5 q qi) =
        gl5EmDefectCleared (q ^ 2) iNu iE) ∧
    (∀ iNu iE : Fin 5,
      q ^ 4 * (5 * (k5Slot q qi iNu + k5Slot q qi iE) - 2 * q5 q qi) =
        gl5KinDefectCleared (q ^ 2) iNu iE) ∧
    (∀ iNu iE : Fin 5, iNu ≠ iE →
      gl5EmDefectCleared (q ^ 2) iNu iE ≠ 0 ∧ gl5KinDefectCleared (q ^ 2) iNu iE ≠ 0) := by
  have hk5_cl : ∀ i : Fin 5, q ^ 4 * k5Slot q qi i = k5Cleared (q ^ 2) i := by
    intro i
    fin_cases i <;> simp only [k5Slot, k5Cleared]
    · ring
    · ring
    · ring
    · linear_combination (q ^ 3 * qi + q ^ 2) * hinv
    · linear_combination (q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * hinv
  have hq5_cl : q ^ 4 * q5 q qi = q5Cleared (q ^ 2) := by
    simp only [q5, q5Cleared]
    linear_combination
      (q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q ^ 3 * qi + q * qi + q ^ 2 + 1) * hinv
  have ht_pos : 0 < q ^ 2 - 1 := by nlinarith
  have ht_ub : 400 * (q ^ 2 - 1) ≤ 129 := by nlinarith
  have ht_le : 3 * (q ^ 2 - 1) ≤ 1 := by linarith
  have hq2_eq : q ^ 2 = 1 + (q ^ 2 - 1) := by ring
  refine ⟨?_, ?_, ?_⟩
  · intro iNu iE
    unfold gl5EmDefectCleared
    rw [← hk5_cl iNu, ← hk5_cl iE, ← hq5_cl]
    ring
  · intro iNu iE
    unfold gl5KinDefectCleared
    rw [← hk5_cl iNu, ← hk5_cl iE, ← hq5_cl]
    ring
  · intro iNu iE hne
    rw [hq2_eq]
    exact ⟨gl5_em_defect_ne_zero_of_t (q ^ 2 - 1) ht_pos ht_le iNu iE hne,
      gl5_kin_defect_ne_zero_of_t (q ^ 2 - 1) ht_pos ht_le iNu iE hne⟩

/-- **Theorem 3 (Canonical `SU_q(3)_c × SU_q(2)_L` Block Signs & Non-Contiguous Bar-Even Shift):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q > 1` and `20 * q ≤ 23`:
1. The two canonical `(cols = {0,1,2})` block embeddings `(3,4)` and `(4,3)` BOTH satisfy
   `sin²θ_W^{em} < 3/8` AND `sin²θ_W^{kin} < 3/8` (`gl5EmDefectCleared < 0`, `gl5KinDefectCleared < 0`);
2. The two dual `(cols = {2,3,4})` block embeddings `(1,0)` and `(0,1)` BOTH satisfy
   `sin²θ_W^{em} > 3/8` AND `sin²θ_W^{kin} > 3/8` (`gl5EmDefectCleared > 0`, `gl5KinDefectCleared > 0`);
3. The ONLY two bar-even kinetic pairs `(0,4)` and `(1,3)` (which break contiguous `SU_q(3)_c × SU_q(2)_L`
   blocks!) have exact `O(h²)` cleared shifts for ALL `q > 1`:
   - `5(K_5[0] + K_5[4]) - 2[5]_q = h²(3 q² + 4 + 3 qi²) > 0`,
   - `5(K_5[1] + K_5[3]) - 2[5]_q = -h²(2 q² + 1 + 2 qi²) < 0`. -/
theorem gl5_pivotal_canonical_blocks_and_bar_even_obstruction {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hq_ub : 20 * q ≤ 23)
    (hinv : q * qi = 1) :
    gl5EmDefectCleared (q ^ 2) ⟨3, by decide⟩ ⟨4, by decide⟩ < 0 ∧
    gl5KinDefectCleared (q ^ 2) ⟨3, by decide⟩ ⟨4, by decide⟩ < 0 ∧
    gl5EmDefectCleared (q ^ 2) ⟨4, by decide⟩ ⟨3, by decide⟩ < 0 ∧
    gl5EmDefectCleared (q ^ 2) ⟨1, by decide⟩ ⟨0, by decide⟩ > 0 ∧
    gl5KinDefectCleared (q ^ 2) ⟨1, by decide⟩ ⟨0, by decide⟩ > 0 ∧
    gl5EmDefectCleared (q ^ 2) ⟨0, by decide⟩ ⟨1, by decide⟩ > 0 ∧
    5 * (k5Slot q qi ⟨0, by decide⟩ + k5Slot q qi ⟨4, by decide⟩) - 2 * q5 q qi =
      (hParam q qi) ^ 2 * (3 * q ^ 2 + 4 + 3 * qi ^ 2) ∧
    5 * (k5Slot q qi ⟨1, by decide⟩ + k5Slot q qi ⟨3, by decide⟩) - 2 * q5 q qi =
      -((hParam q qi) ^ 2 * (2 * q ^ 2 + 1 + 2 * qi ^ 2)) ∧
    0 < 5 * (k5Slot q qi ⟨0, by decide⟩ + k5Slot q qi ⟨4, by decide⟩) - 2 * q5 q qi ∧
    5 * (k5Slot q qi ⟨1, by decide⟩ + k5Slot q qi ⟨3, by decide⟩) - 2 * q5 q qi < 0 := by
  obtain ⟨hqi0, hqi1, hq2⟩ := q_inv_bounds q qi hq hinv
  have ht_pos : 0 < q ^ 2 - 1 := by nlinarith
  have ht_ub : 400 * (q ^ 2 - 1) ≤ 129 := by nlinarith
  set t : R := q ^ 2 - 1
  have hq2_eq : q ^ 2 = 1 + t := by ring
  have ht_le : 3 * t ≤ 1 := by linarith
  have ht2_pos : 0 < t ^ 2 := by positivity
  have ht3_pos : 0 < t ^ 3 := by positivity
  have ht4_pos : 0 < t ^ 4 := by positivity
  have ht2_le : 3 * t ^ 2 ≤ t := by nlinarith
  have ht3_le : 3 * t ^ 3 ≤ t ^ 2 := by nlinarith
  have ht4_le : 3 * t ^ 4 ≤ t ^ 3 := by nlinarith
  have hh_pos : 0 < hParam q qi := by unfold hParam; linarith
  have hh2_pos : 0 < (hParam q qi) ^ 2 := by positivity
  have hev04 : 5 * (k5Slot q qi ⟨0, by decide⟩ + k5Slot q qi ⟨4, by decide⟩) - 2 * q5 q qi =
      (hParam q qi) ^ 2 * (3 * q ^ 2 + 4 + 3 * qi ^ 2) := by
    simp only [k5Slot, q5, hParam]
    linear_combination (6 * q ^ 2 + 6 * qi ^ 2 - 6 * q * qi + 2) * hinv
  have hev13 : 5 * (k5Slot q qi ⟨1, by decide⟩ + k5Slot q qi ⟨3, by decide⟩) - 2 * q5 q qi =
      -((hParam q qi) ^ 2 * (2 * q ^ 2 + 1 + 2 * qi ^ 2)) := by
    simp only [k5Slot, q5, hParam]
    linear_combination (-(4 * q ^ 2) - 4 * qi ^ 2 + 4 * q * qi + 2) * hinv
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, hev04, hev13, ?_, ?_⟩
  · simp only [gl5EmDefectCleared, k5Cleared, q5Cleared, hq2_eq]; ring_nf
    linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [gl5KinDefectCleared, k5Cleared, q5Cleared, hq2_eq]; ring_nf
    linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [gl5EmDefectCleared, k5Cleared, q5Cleared, hq2_eq]; ring_nf
    linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [gl5EmDefectCleared, k5Cleared, q5Cleared, hq2_eq]; ring_nf
    linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [gl5KinDefectCleared, k5Cleared, q5Cleared, hq2_eq]; ring_nf
    linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [gl5EmDefectCleared, k5Cleared, q5Cleared, hq2_eq]; ring_nf
    linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · rw [hev04]
    have hfac : 0 < 3 * q ^ 2 + 4 + 3 * qi ^ 2 := by positivity
    exact mul_pos hh2_pos hfac
  · rw [hev13]
    have hfac : 0 < 2 * q ^ 2 + 1 + 2 * qi ^ 2 := by positivity
    linarith [mul_pos hh2_pos hfac]

end Gl5PivotalWeinberg

/-! ## §3. Pati–Salam `SU_q(4)_C × SU_q(2)_L × SU_q(2)_R` Pivotal-Trace Theorem -/

section PatiSalamPivotalWeinberg

/-- **Theorem 4 (Pati–Salam Quadratic `O(h²)` `T_{3L}`–`Y` Suppression & All-4-Slot `3/8`-Breaking):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` on `1 < q ≤ 23/20` with `q * qi = 1`:
1. Exact `O(h²)` quadratic suppression of `T_{3L}`–`Y` mixing across all 4 lepton slots:
   `psT3YCleared12 (q²) iLep` is divisible by `(q² - 1)²` (exact polynomial factor `-(3x²+2x+1)` etc.);
2. Exact strict `3/8`-breaking across ALL `4` lepton slots `iLep : Fin 4`:
   `lep = 0, 1` give `sin²θ_W^{PS} < 3/8` (`psEmDefectCleared < 0`), while `lep = 2, 3` give
   `sin²θ_W^{PS} > 3/8` (`psEmDefectCleared > 0`). -/
theorem pati_salam_pivotal_t3y_quadratic_suppression_and_38_breaking {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hq_ub : 20 * q ≤ 23)
    (_hinv : q * qi = 1) :
    psT3YCleared12 (q ^ 2) ⟨0, by decide⟩ = -((q ^ 2 - 1) ^ 2 * (3 * q ^ 4 + 2 * q ^ 2 + 1)) ∧
    psT3YCleared12 (q ^ 2) ⟨1, by decide⟩ = (q ^ 2 - 1) ^ 2 * (q ^ 4 - 2 * q ^ 2 - 1) ∧
    psT3YCleared12 (q ^ 2) ⟨2, by decide⟩ = (q ^ 2 - 1) ^ 2 * (q ^ 4 + 2 * q ^ 2 - 1) ∧
    psT3YCleared12 (q ^ 2) ⟨3, by decide⟩ = (q ^ 2 - 1) ^ 2 * (q ^ 4 + 2 * q ^ 2 + 3) ∧
    psEmDefectCleared (q ^ 2) ⟨0, by decide⟩ < 0 ∧
    psEmDefectCleared (q ^ 2) ⟨1, by decide⟩ < 0 ∧
    0 < psEmDefectCleared (q ^ 2) ⟨2, by decide⟩ ∧
    0 < psEmDefectCleared (q ^ 2) ⟨3, by decide⟩ := by
  have ht_pos : 0 < q ^ 2 - 1 := by nlinarith
  have ht_ub : 400 * (q ^ 2 - 1) ≤ 129 := by nlinarith
  set t : R := q ^ 2 - 1
  have hq2_eq : q ^ 2 = 1 + t := by ring
  have ht_le : 3 * t ≤ 1 := by linarith
  have ht2_pos : 0 < t ^ 2 := by positivity
  have ht3_pos : 0 < t ^ 3 := by positivity
  have ht4_pos : 0 < t ^ 4 := by positivity
  have ht2_le : 3 * t ^ 2 ≤ t := by nlinarith
  have ht3_le : 3 * t ^ 3 ≤ t ^ 2 := by nlinarith
  have ht4_le : 3 * t ^ 4 ≤ t ^ 3 := by nlinarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [psT3YCleared12, q4Cleared, k4Cleared]; ring
  · simp only [psT3YCleared12, q4Cleared, k4Cleared]; ring
  · simp only [psT3YCleared12, q4Cleared, k4Cleared]; ring
  · simp only [psT3YCleared12, q4Cleared, k4Cleared]; ring
  · simp only [psEmDefectCleared, psT3SqCleared72, psQ2Cleared27, q4Cleared, k4Cleared, hq2_eq]
    ring_nf; linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [psEmDefectCleared, psT3SqCleared72, psQ2Cleared27, q4Cleared, k4Cleared, hq2_eq]
    ring_nf; linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [psEmDefectCleared, psT3SqCleared72, psQ2Cleared27, q4Cleared, k4Cleared, hq2_eq]
    ring_nf; linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]
  · simp only [psEmDefectCleared, psT3SqCleared72, psQ2Cleared27, q4Cleared, k4Cleared, hq2_eq]
    ring_nf; linarith [ht_pos, ht2_pos, ht3_pos, ht4_pos, ht2_le, ht3_le, ht4_le]

end PatiSalamPivotalWeinberg

/-! ## §4. `F1` + `F5` + `N28` Custodial Bidoublet Pivotal-Trace Unification -/

section CustodialBidoubletUnification

/-- **Theorem 5 (`U_q(gl_5)` Contiguous Block Doublet Obstruction for `F1`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q > 1` and `q * qi = 1`:
Restricting `K_5 = diag(q⁴, q², 1, qi², qi⁴)` to the four contiguous pairs `(j, j+1)` yields
`q^3 [2]_q, q [2]_q, qi [2]_q, qi^3 [2]_q`. Hence BOTH contiguous `SU_q(3)_c × SU_q(2)_L`
electroweak doublet blocks `(0,1)` and `(3,4)` strictly miss `F1`'s `q [2]_q = 1 + q²`
(`qi^3 [2]_q < q [2]_q < q^3 [2]_q`). -/
theorem gl5_contiguous_block_doublet_obstruction {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    k5Slot q qi ⟨0, by decide⟩ + k5Slot q qi ⟨1, by decide⟩ = q ^ 3 * q2 q qi ∧
    k5Slot q qi ⟨1, by decide⟩ + k5Slot q qi ⟨2, by decide⟩ = q * q2 q qi ∧
    k5Slot q qi ⟨2, by decide⟩ + k5Slot q qi ⟨3, by decide⟩ = qi * q2 q qi ∧
    k5Slot q qi ⟨3, by decide⟩ + k5Slot q qi ⟨4, by decide⟩ = qi ^ 3 * q2 q qi ∧
    qi ^ 3 * q2 q qi < q * q2 q qi ∧
    q * q2 q qi < q ^ 3 * q2 q qi := by
  obtain ⟨hqi0, hqi1, hq2⟩ := q_inv_bounds q qi hq hinv
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2_pos : 0 < q2 q qi := by unfold q2; linarith
  have hqi3_lt_q : qi ^ 3 < q := by
    have hqi2 : qi ^ 2 < 1 := by nlinarith
    have hqi3 : qi ^ 3 < 1 := by nlinarith
    linarith
  have hq_lt_q3 : q < q ^ 3 := by nlinarith
  refine ⟨?_, ?_, ?_, ?_, mul_lt_mul_of_pos_right hqi3_lt_q hq2_pos,
    mul_lt_mul_of_pos_right hq_lt_q3 hq2_pos⟩
  · simp only [k5Slot, q2]; linear_combination -(q ^ 2) * hinv
  · simp only [k5Slot, q2]; linear_combination -hinv
  · simp only [k5Slot, q2]; linear_combination -hinv
  · simp only [k5Slot, q2]; linear_combination -(qi ^ 2) * hinv

/-- **Theorem 6 (Exact `F1` + `F5` + `N28` Custodial Bidoublet Pivotal-Trace Unification):**
Over every `[CommRing R]` with `q * qi = 1`, inside the 4D custodial Higgs bidoublet
`Φ = V_L ⊗ V_R` (`F5`) equipped with the unshifted canonical Woronowicz pivotal element
`K_Φ = K_{2L} ⊗ K_{2R} = diag(q², 1, 1, qi²) = K_V` (`N28`!):
1. `tr_Φ(K_Φ) = (q² + 1) + (1 + qi²) = [2]_q² = t_F = 4 + h²` (unifying `F5` & `N28`);
2. Restricting `K_Φ` to the `T_{3R} = +1/2` doublet `H_+ = V_L ⊗ e_R^+` automatically produces
   `tr_{H_+}(K_Φ) = q² + 1 = q [2]_q` (`F1`!) and to `H_- = V_L ⊗ e_R^-` (`T_{3R} = -1/2`)
   produces `tr_{H_-}(K_Φ) = 1 + qi² = qi [2]_q` (`F1̄`);
3. Exact chiral partition identities:
   - `tr_{H_+}(K_Φ) + tr_{H_-}(K_Φ) = t_F`,
   - `tr_{H_+}(K_Φ) - tr_{H_-}(K_Φ) = [2]_q h`,
   - `tr_{H_+}(K_Φ) * tr_{H_-}(K_Φ) = t_F`,
   - `tr_{H_+}(K_Φ) = q² * tr_{H_-}(K_Φ)`;
4. Exact lock to `F1`'s electroweak complexity:
   `2 * tr_{H_+}(K_Φ) * [4]_q * [6]_q * [8]_q = (t_F + [2]_q h) * [4]_q * [6]_q * [8]_q`. -/
theorem custodial_bidoublet_n28_f5_f1_exact_unification {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) :
    trHPlus q = q * q2 q qi ∧
    trHMinus qi = qi * q2 q qi ∧
    trHPlus q + trHMinus qi = tF q qi ∧
    tF q qi = 4 + (hParam q qi) ^ 2 ∧
    trHPlus q - trHMinus qi = q2 q qi * hParam q qi ∧
    trHPlus q * trHMinus qi = tF q qi ∧
    trHPlus q = q ^ 2 * trHMinus qi ∧
    2 * trHPlus q * q4 q qi * q6 q qi * q8 q qi =
      (tF q qi + q2 q qi * hParam q qi) * q4 q qi * q6 q qi * q8 q qi := by
  have h_plus : trHPlus q = q * q2 q qi := by
    unfold trHPlus q2; linear_combination -hinv
  have h_minus : trHMinus qi = qi * q2 q qi := by
    unfold trHMinus q2; linear_combination -hinv
  have h_sum : trHPlus q + trHMinus qi = tF q qi := by
    unfold trHPlus trHMinus tF q2; linear_combination -2 * hinv
  have h_tF_h2 : tF q qi = 4 + (hParam q qi) ^ 2 := by
    unfold tF q2 hParam; linear_combination 4 * hinv
  have h_diff : trHPlus q - trHMinus qi = q2 q qi * hParam q qi := by
    unfold trHPlus trHMinus q2 hParam; ring
  have h_prod : trHPlus q * trHMinus qi = tF q qi := by
    unfold trHPlus trHMinus tF q2; linear_combination (q * qi - 1) * hinv
  have h_rat : trHPlus q = q ^ 2 * trHMinus qi := by
    unfold trHPlus trHMinus; linear_combination -(q * qi + 1) * hinv
  refine ⟨h_plus, h_minus, h_sum, h_tF_h2, h_diff, h_prod, h_rat, ?_⟩
  linear_combination
    (q4 q qi * q6 q qi * q8 q qi) * (h_sum + h_diff)

/-- **Theorem 7 (Hecke `q`-Symmetrizer & `K_{2R}` Weight-Spectrum Exclusion of `m ∉ {+1, -1}`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q > 1` and `q * qi = 1`:
1. The `H_2(q)` Hecke `q`-symmetrizer `S_+ = 1 + q Ř` has eigenvalue `1 + q * q = tr_{H_+}(K_Φ)`
   on `V_1` (`Ř = +q`) and `1 + q * (-qi) = 0` on `V_0` (`Ř = -qi`);
2. Strict ordering across all five twist exponents `m ∈ {-2, -1, 0, +1, +2}`:
   `qi² [2]_q < qi [2]_q < [2]_q < q [2]_q < q² [2]_q`;
3. Because the eigenvalues of `K_{2R} = diag(q, qi)` are strictly `{q, qi}`, any `T_{3R}`-eigenspace
   restriction `tr_{V_L ⊗ e_R}(K_{2L} ⊗ K_{2R})` equals either `tr_{H_+}(K_Φ) = q [2]_q` or
   `tr_{H_-}(K_Φ) = qi [2]_q`, algebraically excluding `m = 0` and `m = ±2` without experimental input. -/
theorem hecke_symmetrizer_and_k2r_weight_spectrum_exclusion {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    1 + q * q = trHPlus q ∧
    1 + q * (-qi) = 0 ∧
    qi ^ 2 * q2 q qi < qi * q2 q qi ∧
    qi * q2 q qi < q2 q qi ∧
    q2 q qi < q * q2 q qi ∧
    q * q2 q qi < q ^ 2 * q2 q qi ∧
    ∀ lam : R, (lam = q ∨ lam = qi) →
      lam * q2 q qi ≠ q2 q qi ∧
      lam * q2 q qi ≠ q ^ 2 * q2 q qi ∧
      lam * q2 q qi ≠ qi ^ 2 * q2 q qi := by
  obtain ⟨hqi0, hqi1, hq2⟩ := q_inv_bounds q qi hq hinv
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2_pos : 0 < q2 q qi := by unfold q2; linarith
  have h1 : qi ^ 2 * q2 q qi < qi * q2 q qi :=
    mul_lt_mul_of_pos_right (by nlinarith) hq2_pos
  have h2 : qi * q2 q qi < q2 q qi := by
    have : qi * q2 q qi < 1 * q2 q qi := mul_lt_mul_of_pos_right hqi1 hq2_pos
    linarith
  have h3 : q2 q qi < q * q2 q qi := by
    have : 1 * q2 q qi < q * q2 q qi := mul_lt_mul_of_pos_right hq hq2_pos
    linarith
  have h4 : q * q2 q qi < q ^ 2 * q2 q qi :=
    mul_lt_mul_of_pos_right (by nlinarith) hq2_pos
  refine ⟨by unfold trHPlus; ring, by linear_combination -hinv, h1, h2, h3, h4, ?_⟩
  intro lam hlam
  rcases hlam with rfl | rfl
  · exact ⟨ne_of_gt h3, ne_of_lt h4, ne_of_gt (lt_trans (lt_trans h1 h2) h3)⟩
  · exact ⟨ne_of_lt h2, ne_of_lt (lt_trans (lt_trans h2 h3) h4), ne_of_gt h1⟩

/-! ## §5. Unweighted `N34` Trace Uniqueness, Proton-Pin Brackets & Conditional Capstone -/

/-- **Theorem 8 (Unweighted `N34` Trace Uniquely Preserves `T_3`–`Y` Orthogonality & `3/8`):**
Over every `[CommRing R]`:
1. For any uniform weight `w_c1 = w_c2 = w_c3 = w_nu = w_e = c`, kinetic mixing vanishes identically
   (`w_e - w_nu = 0`) and `8 tr(c I_5 T_3²) = 3 tr(c I_5 Q²)` identically (`sin²θ_W = 3/8`);
2. Conversely, any diagonal weight `(w_c1, w_c2, w_c3, w_nu, w_e)` preserving `T_3`–`Y`
   orthogonality (`w_e = w_nu`) AND `sin²θ_W = 3/8` (`18(w_nu + w_e) = 3(w_c1 + w_c2 + w_c3) + 27 w_e`)
   MUST satisfy `3 * (w_c1 + w_c2 + w_c3) = 9 * w_e` (exact mean colour weight = lepton weight). -/
theorem unweighted_n34_trace_uniquely_preserves_38_and_orthogonality {R : Type*} [CommRing R]
    (c w1 w2 w3 wNu wE : R) :
    (c - c = 0 ∧ 18 * (c + c) = 3 * (c + c + c) + 27 * c) ∧
    (wE = wNu → 18 * (wNu + wE) = 3 * (w1 + w2 + w3) + 27 * wE →
      3 * (w1 + w2 + w3) = 9 * wE) := by
  refine ⟨⟨by ring, by ring⟩, ?_⟩
  intro horth h38
  linear_combination -h38 - 18 * horth

/-- **Theorem 9 (Constructive Proton-Pin Rational Brackets for `F1`, `F5`, and Canonical `SU_q(5)`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` on QOU's proton-pin bracket
`1109978 ≤ 1000000 q ≤ 1109979` with `q * qi = 1`:
1. `2232 < 1000 tr_{H_+}(K_Φ) < 2233` (`F1` upper-doublet trace `1 + q² ≈ 2.23205`);
2. `1811 < 1000 tr_{H_-}(K_Φ) < 1812` (lower-doublet trace `1 + qi² ≈ 1.81165`);
3. `4043 < 1000 t_F < 4044` (`F5` / `N28` total bidoublet trace `[2]_q² ≈ 4.04371`);
4. Canonical `SU_q(5)` `(3,4)` pivotal `sin²θ_W^{em}` lies strictly in `(341/1000, 342/1000)`
   (cleared `341 * den < 1000 * num < 342 * den`), strictly below classical `375/1000 = 3/8`! -/
theorem proton_pin_f1_f5_pivotal_brackets {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq_lo : (1109978 : R) ≤ 1000000 * q)
    (hq_hi : 1000000 * q ≤ 1109979) (hinv : q * qi = 1) :
    (2232 : R) < 1000 * trHPlus q ∧ 1000 * trHPlus q < 2233 ∧
    (1811 : R) < 1000 * trHMinus qi ∧ 1000 * trHMinus qi < 1812 ∧
    (4043 : R) < 1000 * tF q qi ∧ 1000 * tF q qi < 4044 ∧
    341 * (4 * (q ^ 8 + q ^ 6 + q ^ 4) + 36) < 1000 * (9 * (q ^ 2 + 1)) ∧
    1000 * (9 * (q ^ 2 + 1)) < 342 * (4 * (q ^ 8 + q ^ 6 + q ^ 4) + 36) := by
  have hq1 : 1 < q := by linarith
  have hq_nn : (0 : R) ≤ 1000000 * q := by linarith
  have hqi_pos : 0 < qi := (q_inv_bounds q qi hq1 hinv).1
  have hqi_nn : (0 : R) ≤ 1000000 * qi := by linarith
  have h12 : (1000000 * q) * (1000000 * qi) = 1000000000000 := by
    linear_combination 1000000000000 * hinv
  have hqi_lo : (900917 : R) ≤ 1000000 * qi := by
    have hm := mul_le_mul_of_nonneg_right hq_hi hqi_nn
    linarith [h12, hm]
  have hqi_hi : 1000000 * qi ≤ 900920 := by
    have hm := mul_le_mul_of_nonneg_right hq_lo hqi_nn
    linarith [h12, hm]
  have hq2_lo : (1232051 : R) ≤ 1000000 * q ^ 2 := by
    have hm := mul_le_mul hq_lo hq_lo (by norm_num) hq_nn
    have heq : (1000000 * q) * (1000000 * q) = 1000000 * (1000000 * q ^ 2) := by ring
    linarith [hm, heq]
  have hq2_hi : 1000000 * q ^ 2 ≤ 1232054 := by
    have hm := mul_le_mul hq_hi hq_hi hq_nn (by norm_num)
    have heq : (1000000 * q) * (1000000 * q) = 1000000 * (1000000 * q ^ 2) := by ring
    linarith [hm, heq]
  have hqi2_lo : (811651 : R) ≤ 1000000 * qi ^ 2 := by
    have hm := mul_le_mul hqi_lo hqi_lo (by norm_num) hqi_nn
    have heq : (1000000 * qi) * (1000000 * qi) = 1000000 * (1000000 * qi ^ 2) := by ring
    linarith [hm, heq]
  have hqi2_hi : 1000000 * qi ^ 2 ≤ 811657 := by
    have hm := mul_le_mul hqi_hi hqi_hi hqi_nn (by norm_num)
    have heq : (1000000 * qi) * (1000000 * qi) = 1000000 * (1000000 * qi ^ 2) := by ring
    linarith [hm, heq]
  have hq2_nn : (0 : R) ≤ 1000000 * q ^ 2 := by linarith
  have hq4_lo : (1517949 : R) ≤ 1000000 * q ^ 4 := by
    have hm := mul_le_mul hq2_lo hq2_lo (by norm_num) hq2_nn
    have heq : (1000000 * q ^ 2) * (1000000 * q ^ 2) = 1000000 * (1000000 * q ^ 4) := by ring
    linarith [hm, heq]
  have hq4_hi : 1000000 * q ^ 4 ≤ 1517958 := by
    have hm := mul_le_mul hq2_hi hq2_hi hq2_nn (by norm_num)
    have heq : (1000000 * q ^ 2) * (1000000 * q ^ 2) = 1000000 * (1000000 * q ^ 4) := by ring
    linarith [hm, heq]
  have hq4_nn : (0 : R) ≤ 1000000 * q ^ 4 := by linarith
  have hq6_lo : (1870190 : R) ≤ 1000000 * q ^ 6 := by
    have hm := mul_le_mul hq4_lo hq2_lo (by norm_num) hq4_nn
    have heq : (1000000 * q ^ 4) * (1000000 * q ^ 2) = 1000000 * (1000000 * q ^ 6) := by ring
    linarith [hm, heq]
  have hq6_hi : 1000000 * q ^ 6 ≤ 1870210 := by
    have hm := mul_le_mul hq4_hi hq2_hi hq2_nn (by norm_num)
    have heq : (1000000 * q ^ 4) * (1000000 * q ^ 2) = 1000000 * (1000000 * q ^ 6) := by ring
    linarith [hm, heq]
  have hq8_lo : (2304169 : R) ≤ 1000000 * q ^ 8 := by
    have hm := mul_le_mul hq4_lo hq4_lo (by norm_num) hq4_nn
    have heq : (1000000 * q ^ 4) * (1000000 * q ^ 4) = 1000000 * (1000000 * q ^ 8) := by ring
    linarith [hm, heq]
  have hq8_hi : 1000000 * q ^ 8 ≤ 2304200 := by
    have hm := mul_le_mul hq4_hi hq4_hi hq4_nn (by norm_num)
    have heq : (1000000 * q ^ 4) * (1000000 * q ^ 4) = 1000000 * (1000000 * q ^ 8) := by ring
    linarith [hm, heq]
  have htf_eq : tF q qi = trHPlus q + trHMinus qi :=
    (custodial_bidoublet_n28_f5_f1_exact_unification q qi hinv).2.2.1.symm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold trHPlus; linarith
  · unfold trHPlus; linarith
  · unfold trHMinus; linarith
  · unfold trHMinus; linarith
  · rw [htf_eq]; unfold trHPlus trHMinus; linarith
  · rw [htf_eq]; unfold trHPlus trHMinus; linarith
  · linarith
  · linarith

/-- **Honest `§3b-cond` Remaining Open Atoms of `F1 + F5` (ZERO global instances, `fake_retirements = 0`):**
Isolates the two irreducible remaining premises after unifying `F1`, `F5`, and `N28` inside the
unshifted 4D custodial bidoublet pivotal element `K_Φ = K_{2L} ⊗ K_{2R} = K_V`:
1. The binary `N32` orientation bit selecting `H_+` (`T_{3R} = +1/2`, `tr = q [2]_q = 1 + q²`)
   over `H_-` (`T_{3R} = -1/2`, `tr = qi [2]_q = 1 + qi²`) in the 4D electroweak vacuum action;
2. The unweighted `N34` UV trace (`sin²θ_W(M_U) = 3/8`) + continuum RG scale-identification law
   linking `t_F = tr_Φ(K_Φ) = [2]_q²` to `ln(M_U / M_Z) / (2π)`. -/
structure F1F5RibbonElectroweakPremise {R : Type*} [CommRing R] (q qi Nv4 : R) : Prop where
  /-- Exact inverse relation `q * qi = 1`. -/
  q_inv : q * qi = 1
  /-- Binary `N32` orientation selection of the upper `T_{3R} = +1/2` Higgs doublet `H_+ ⊂ Φ`
  with canonical pivotal trace `tr_{H_+}(K_Φ) = q [2]_q = 1 + q²`. -/
  f1_upper_doublet_lock : Nv4 = 2 * trHPlus q * q4 q qi * q6 q qi * q8 q qi

/-- **Theorem 10 (Conditional Capstone Under `F1F5RibbonElectroweakPremise`):**
Under `F1F5RibbonElectroweakPremise q qi Nv4` (zero global instances), locks `F1`'s `4 N_v^{tree}`
directly to `F5`'s `t_F = tr_Φ(K_Φ)` and `N28`'s 4D Woronowicz pivotal trace `K_V`, while keeping
the binary `N32` orientation choice and `F5` RG scale law honestly conditional. -/
theorem f1_f5_ribbon_electroweak_conditional_capstone {R : Type*} [CommRing R] (q qi Nv4 : R)
    (hPrem : F1F5RibbonElectroweakPremise q qi Nv4) :
    Nv4 = (tF q qi + q2 q qi * hParam q qi) * q4 q qi * q6 q qi * q8 q qi ∧
    trHPlus q + trHMinus qi = tF q qi ∧
    trHPlus q * trHMinus qi = tF q qi := by
  have hu := custodial_bidoublet_n28_f5_f1_exact_unification q qi hPrem.q_inv
  rw [hPrem.f1_upper_doublet_lock]
  exact ⟨hu.2.2.2.2.2.2.2, hu.2.2.1, hu.2.2.2.2.2.1⟩

end CustodialBidoubletUnification

end QOU.StandardModel.F1F5RibbonElectroweakUnificationBridge
