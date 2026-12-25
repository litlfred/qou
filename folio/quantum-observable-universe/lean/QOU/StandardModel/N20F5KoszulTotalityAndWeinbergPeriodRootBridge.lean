/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Root `N20` (Koszul Exterior Totality & `N70`/`N32` Deck-Dual Lock) & `F5` (Custodial Weinberg Period, Single-Desert $\alpha_s$ Obstruction, Hoefsmit No-Go & Exact `571`-Cleared Two-Stage LR Inversion)

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (prebuilt Mathlib imports only:
`Defs`/`Linarith`/`LinearCombination`/`NormNum`/`Ring`; `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`,
`0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms) attacking two deeply linked pillars
of the QOU architecture with strict scientific honesty (`fake_retirements = 0`):

## Pillar I — `N20` Continuous Statistics Dichotomy, Unique Koszul $\varepsilon = +1$ Lock & `N70`/`N32` Deck-Dual Unification
1. **`n20_statistics_dichotomy_and_unique_koszul_lock`:**
   For the general deformed statistics slot factor `u_m(ε, x, qi) = 1 + ε * x * qi^(2m + 1)`
   (`K_m = qi^(2m + 1)`):
   - `ε ≥ 0` implies unconditional global totality `u_m(ε, x, qi) ≥ 1 > 0` for all `x ≥ 0, m : ℕ`;
   - EVERY negative statistics parameter `ε < 0` (not merely bosonic `ε = -1`, but also every
     negative fractional/anyonic parameter) hits an exact cleared pole wall `(-ε) * x = q^(2m + 1)`
     where `u_m(ε, x, qi) = 0` and turns strictly negative beyond `(-ε) * x > q^(2m + 1)`;
   - `ε = 0` collapses identically to the trivial vacuum `u_m = 1`;
   - Combining global totality (`ε ≥ 0`) with either single-mode Koszul/Pauli dimension
     `dim Λ(ψ) = 1 + ε = 2` (`N36`) OR `N18`'s unit linear Verma slope `c_1 = ε = 1` uniquely
     locks `ε = +1`.
2. **`n20_koszul_symmetric_product_duality`:**
   Defines recursive finite products `P_M^ext(x, qi) = ∏_{m < M} (1 + x qi^(2m+1))`,
   `P_M^bos(x, qi) = ∏_{m < M} (1 - x qi^(2m+1))`, and `P_M^sq(x, qi) = ∏_{m < M} (1 - x² qi^(4m+2))`
   without `Finset`, proving:
   - Exact finite-level Koszul–Symmetric dual cancellation `P_M^ext * P_M^bos = P_M^sq` for all `M`;
   - On `0 < x < q` (`M ≥ 1`): `0 < P_M^bos < 1 < P_M^ext` and `P_M^ext * P_M^bos ≤ 1 - x² qi² < 1`;
   - At the `m = 0` bosonic pole wall `x = q`: `P_M^bos(q, qi) = 0` while `P_M^ext(q, qi) ≥ 2`.
3. **`n20_n70_n32_deck_dual_lock` & `n20_totality_vs_n70_proton_pin_ceiling`:**
   Unifies `N20` directly with `N70` (Bring resolvent `D_n = 1 - h q^n`), `N32` (deck involution
   `q ↔ qi`), `N5` (Frohman–Gelca winding `W_FG(k) = q^k - qi^k`), and `N64` (bulk gap `|Q|`):
   - `Dbar_{2m+1}(q, qi) = 1 + h qi^(2m+1) = u_m(+1, h, qi)` (`N70` deck dual IS `N20` exterior slot!);
   - `D_{2m+1}(q, qi) = 1 - h q^(2m+1) = u_m(-1, h, q)` (primal `N70` is bosonic on the mirror side!);
   - `D_{2m+1} * Dbar_{2m+1} = 1 - h * W_FG(2m+1) - |Q| * (|Q| + 4)` identically for all `m : ℕ`;
   - While `Dbar_{2m+1} > 1` holds globally for all `m : ℕ` (`N20` totality), on the proton-pin
     bracket `1109978 ≤ 1000000 q ≤ 1109979`, primal `N70` satisfies `D_15 > 0` and `D_17 < 0`
     (exact bosonic pole wall at `m = 8, 2m + 1 = 17`!).

## Pillar II — `F5` Custodial Weinberg Period, Single-Desert `α_s` Obstruction, Hoefsmit No-Go & Exact `571`-Cleared Two-Stage LR Inversion
4. **`f5_n34_single_desert_exact_gqw_and_strong_obstruction`:**
   From `N34`'s exact 5D fundamental trace ratio (`8 Tr(T₃²) = 3 Tr(Q²)`) and 1-loop SM running
   (`30`-cleared `(123, -95, -210)` with `L = 30 τ`), proves BOTH exact single-desert laws:
   - Weinberg law: `24 u₂ = 9 u_EM - 109 L` (`3 u_EM = 5 u₁ + 3 u₂`);
   - Strong-coupling law (exact factor-of-`109` cancellation!): `8 u₃ = 3 u_EM - 67 L`;
   - Exact desert compatibility constraint identical to `F18`'s coupling triangle:
     `67 (9 u_EM - 24 u₂) = 109 (3 u_EM - 8 u₃) ↔ 69 u_EM - 402 u₂ + 218 u₃ = 0 ↔ 115 u₁ - 333 u₂ + 218 u₃ = 0`.
5. **`f5_five_4d_candidates_weinberg_and_strong_order`:**
   Proves exact `N64` bulk-gap factorizations `t_F - t_G = |Q|(|Q| + 4)` and
   `t_Q - t_F = [2]_q |Q|(|Q| + 3)`, complete 5-candidate Weinberg & strong-coupling ordering
   across all five 4D `Rep(U_q(sl₂))` candidates, and exact cleared `F5`–`N64` Weinberg shifts.
6. **`f5_hoefsmit_single_generator_collapse_no_go`:**
   Proves the exact algebraic no-go for `conj:weinberg-angle-categorical`: the collapsed
   single-generator Hoefsmit ratio `cot θ_W = q⁻⁴` (cleared `(q⁸ + 1) s_Hecke = q⁸`) strictly
   enforces `s_Hecke > 1/2 > 3/8` for EVERY `q > 1` (opposite direction of RG flow from `3/8`!),
   with proton-pin bracket `696 < 1000 s_Hecke < 698` (`> 3×` PDG 2024!).
7. **`f5_two_stage_lr_exact_period_inversion`:**
   On two-stage minimal SM (`N_H = 1`, period `L_IR = 30 τ_IR`) + Left–Right doublet `(1, 1, 0)`
   (period `L_UV = 30 τ_UV`), proves the exact `2 × 2` system
   `24 u₂ = 9 u_EM - 109 L_IR - 44 L_UV` and `8 u₃ = 3 u_EM - 67 L_IR - 48 L_UV`, its exact
   `571`-cleared unique inversion (`det = 109·48 - 44·67 = 2284 = 4·571 ≠ 0`):
   - `571 L_UV = 402 u₂ - 69 u_EM - 218 u₃ = -sm1Triangle(u₁, u₂, u₃)`,
   - `571 L_IR = 75 u_EM - 288 u₂ + 88 u₃`,
   - `571 (L_IR + L_UV) = 6 u_EM + 114 u₂ - 130 u₃`,
   and the exact effective-period separation `109(3 u_EM - 8 u₃) - 67(9 u_EM - 24 u₂) = 2284 L_UV`,
   proving that EVERY active LR threshold `L_UV > 0` resolves the single-desert `α_s` obstruction!
8. **`proton_pin_f5_periods_and_hoefsmit_brackets` & `n20_f5_conditional_capstone`:**
   Constructive proton-pin rational brackets (`4043 < 1000 t_F < 4044`, `4109 < 1000 t_Q < 4110`,
   `230 < 100 q⁸ < 231`, `696 < 1000 s_Hecke < 698`) and an honest `§3b-cond` capstone
   (`N20F5PeriodAndKoszulReadingPremise`, zero global instances, `fake_retirements = 0`).

-- Ref: [georgi-quinn-weinberg1974] Phys. Rev. Lett. 33 (1974) 451–454.
-- Ref: [mohapatra-senjanovic1975] Phys. Rev. Lett. 34 (1975) 962–965.
-- Ref: [giveon-hall-sarid1991] Phys. Lett. B 271 (1991) 138–144.
-- Ref: [leitner2026] intro-named-choices.md (N20, F5, N70, N32, N34, F18).
-/

set_option autoImplicit false

namespace QOU.StandardModel.N20F5KoszulTotalityAndWeinbergPeriodRootBridge

/-! ## §0. Division-Free Ring Definitions (`[CommRing R]`) -/

section RingDefs

variable {R : Type*} [CommRing R]

/-- `N20` deformed-statistics slot mode factor `u_m(ε, x, qi) = 1 + ε * x * qi^(2m + 1)`.
`ε = +1` is the Koszul exterior factor `Λ(ψ)`, `ε = -1` is the symmetric bosonic factor,
`ε = 0` is the trivial vacuum collapse. -/
def slotFactor (ε x qi : R) (m : ℕ) : R :=
  1 + ε * x * qi ^ (2 * m + 1)

/-- Finite-level `N20` exterior Koszul product `∏_{m = 0}^{M - 1} (1 + x qi^(2m + 1))`. -/
def slotExtProd (x qi : R) : ℕ → R
  | 0 => 1
  | M + 1 => slotExtProd x qi M * slotFactor (1 : R) x qi M

/-- Finite-level symmetric bosonic product `∏_{m = 0}^{M - 1} (1 - x qi^(2m + 1))`. -/
def slotBosProd (x qi : R) : ℕ → R
  | 0 => 1
  | M + 1 => slotBosProd x qi M * slotFactor (-1 : R) x qi M

/-- Finite-level squared-fugacity product `∏_{m = 0}^{M - 1} (1 - x² qi^(4m + 2))`. -/
def slotSqProd (x qi : R) : ℕ → R
  | 0 => 1
  | M + 1 => slotSqProd x qi M * (1 - x ^ 2 * qi ^ (4 * M + 2))

/-- Balanced skein parameter `h = q - qi`. -/
def hParam (q qi : R) : R := q - qi

/-- `N64` bulk quantum-pressure gap `|Q| = q + qi - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- Balanced quantum integers `[2]_q = q + qi` and `[4]_q = q³ + q + qi + qi³`. -/
def qDim2 (q qi : R) : R := q + qi
def qDim4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- `N5` Frohman–Gelca torus-knot winding `W_FG(k) = q^k - qi^k`. -/
def fgWinding (q qi : R) (k : ℕ) : R := q ^ k - qi ^ k

/-- `N70` Bring resolvent denominator `D_n(q, qi) = 1 - (q - qi) * q^n`. -/
def bringDen (q qi : R) (n : ℕ) : R := 1 - hParam q qi * q ^ n

/-- `N32` deck dual of `N70` Bring resolvent denominator `Dbar_n(q, qi) = 1 + (q - qi) * qi^n`. -/
def bringDenBar (q qi : R) (n : ℕ) : R := 1 + hParam q qi * qi ^ n

/-- Five 4D `Rep(U_q(sl₂))` Weinberg period candidates (`F5`). -/
def periodG : R := 4
def period211 (q qi : R) : R := 2 + qDim2 q qi
def period22 (q qi : R) : R := 2 * qDim2 q qi
def periodF (q qi : R) : R := qDim2 q qi ^ 2
def periodQ (q qi : R) : R := qDim4 q qi

/-- Minimal-SM (`N_H = 1`) coupling-triangle invariant `115 u₁ - 333 u₂ + 218 u₃`. -/
def sm1Triangle (u1 u2 u3 : R) : R := 115 * u1 - 333 * u2 + 218 * u3

private lemma slotExtProd_succ (x qi : R) (M : ℕ) :
    slotExtProd x qi (M + 1) = slotExtProd x qi M * slotFactor (1 : R) x qi M := rfl

private lemma slotBosProd_succ (x qi : R) (M : ℕ) :
    slotBosProd x qi (M + 1) = slotBosProd x qi M * slotFactor (-1 : R) x qi M := rfl

private lemma slotSqProd_succ (x qi : R) (M : ℕ) :
    slotSqProd x qi (M + 1) = slotSqProd x qi M * (1 - x ^ 2 * qi ^ (4 * M + 2)) := rfl

private lemma q_qi_pow_mul {q qi : R} (hinv : q * qi = 1) (n : ℕ) : q ^ n * qi ^ n = 1 := by
  rw [← mul_pow, hinv, one_pow]

/-- **Theorem 3 (`n20_n70_n32_deck_dual_lock`):**
Exact ring-level unification of `N20` (Koszul slot factor), `N70` (Bring resolvent denominator `D_n`),
`N32` (deck dual `Dbar_n`), `N5` (Frohman–Gelca winding `W_FG`), and `N64` (bulk gap `|Q|`):
1. `Dbar_{2m+1}(q, qi) = slotFactor (+1) (hParam q qi) qi m` (`N70` deck dual IS `N20` exterior slot!);
2. `D_{2m+1}(q, qi) = slotFactor (-1) (hParam q qi) q m` (primal `N70` IS bosonic on the mirror side!);
3. `D_{2m+1}(q, qi) = 1 - q^(2m) * (q² - 1)` (monotone power form);
4. `D_{2m+1} * Dbar_{2m+1} = 1 - h * W_FG(2m+1) - |Q| * (|Q| + 4)` identically for ALL `m : ℕ`. -/
theorem n20_n70_n32_deck_dual_lock
    {q qi : R} (hinv : q * qi = 1) (m : ℕ) :
    bringDenBar q qi (2 * m + 1) = slotFactor (1 : R) (hParam q qi) qi m ∧
    bringDen q qi (2 * m + 1) = slotFactor (-1 : R) (hParam q qi) q m ∧
    bringDen q qi (2 * m + 1) = 1 - q ^ (2 * m) * (q ^ 2 - 1) ∧
    bringDen q qi (2 * m + 1) * bringDenBar q qi (2 * m + 1) =
      1 - hParam q qi * fgWinding q qi (2 * m + 1) - bulkGap q qi * (bulkGap q qi + 4) := by
  have h1 : bringDenBar q qi (2 * m + 1) = slotFactor (1 : R) (hParam q qi) qi m := by
    unfold bringDenBar slotFactor
    ring
  have h2 : bringDen q qi (2 * m + 1) = slotFactor (-1 : R) (hParam q qi) q m := by
    unfold bringDen slotFactor
    ring
  have h3 : bringDen q qi (2 * m + 1) = 1 - q ^ (2 * m) * (q ^ 2 - 1) := by
    unfold bringDen hParam
    rw [pow_succ]
    linear_combination q ^ (2 * m) * hinv
  have h4 :
      bringDen q qi (2 * m + 1) * bringDenBar q qi (2 * m + 1) =
        1 - hParam q qi * fgWinding q qi (2 * m + 1) - bulkGap q qi * (bulkGap q qi + 4) := by
    unfold bringDen bringDenBar hParam fgWinding bulkGap
    have hmul : q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 1 := q_qi_pow_mul hinv (2 * m + 1)
    calc
      (1 - (q - qi) * q ^ (2 * m + 1)) * (1 + (q - qi) * qi ^ (2 * m + 1))
          = 1 - (q - qi) * (q ^ (2 * m + 1) - qi ^ (2 * m + 1)) -
              (q - qi) ^ 2 * (q ^ (2 * m + 1) * qi ^ (2 * m + 1)) := by ring
      _ = 1 - (q - qi) * (q ^ (2 * m + 1) - qi ^ (2 * m + 1)) - (q - qi) ^ 2 * 1 := by rw [hmul]
      _ = 1 - (q - qi) * (q ^ (2 * m + 1) - qi ^ (2 * m + 1)) - (q + qi - 2) * (q + qi - 2 + 4) := by
            linear_combination 4 * hinv
  exact ⟨h1, h2, h3, h4⟩

end RingDefs

/-! ## §1. Ordered-Ring Helpers & Pillar I (`N20` Statistics Dichotomy, Koszul Lock & `N70`/`N32` Bridge) -/

section PillarOneN20

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hpos
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
    rw [hinv] at h1
    linarith [zero_lt_one (α := R)]
  · exact hpos

private lemma inv_lt_one_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have h1 : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq1 hqipos
  rw [one_mul, hinv] at h1
  exact h1

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by
    rw [pow_succ]
    exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_nonneg_of_nonneg {a : R} (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    exact mul_nonneg (pow_nonneg_of_nonneg ha n) ha

private lemma pow_gt_one_of_gt_one {a : R} (ha : 1 < a) : ∀ n : ℕ, 1 < a ^ (n + 1)
  | 0 => by simpa using ha
  | n + 1 => by
    have ih := pow_gt_one_of_gt_one ha n
    have hapos : 0 < a := lt_trans zero_lt_one ha
    rw [pow_succ]
    have h1 : 1 * a < a ^ (n + 1) * a := mul_lt_mul_of_pos_right ih hapos
    linarith

private lemma pow_le_pow_of_le_nonneg {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_le_pow_of_le_nonneg ha hab n
    have han : 0 ≤ a ^ n := pow_nonneg_of_nonneg ha n
    rw [pow_succ, pow_succ]
    exact le_trans (mul_le_mul_of_nonneg_right ih ha) (mul_le_mul_of_nonneg_left hab (le_trans han ih))

private lemma pow_lt_one_of_lt_one_pos {a : R} (ha0 : 0 < a) (ha1 : a < 1) :
    ∀ n : ℕ, a ^ (n + 1) < 1
  | 0 => by simpa using ha1
  | n + 1 => by
    have ih := pow_lt_one_of_lt_one_pos ha0 ha1 n
    rw [pow_succ]
    have h1 : a ^ (n + 1) * a < 1 * a := mul_lt_mul_of_pos_right ih ha0
    linarith

/-- **Theorem 1 (`n20_statistics_dichotomy_and_unique_koszul_lock`):**
Complete statistics-parameter dichotomy for `N20` slot mode factors `u_m(ε, x, qi) = 1 + ε x qi^(2m+1)`:
1. Non-negative statistics `ε ≥ 0` enforces global pole-free totality `u_m ≥ 1 > 0` for all `x ≥ 0, m`;
2. Every negative statistics parameter `ε < 0` hits an exact cleared pole wall `(-ε) x = q^(2m+1)`
   where `u_m = 0` and turns strictly negative beyond `(-ε) x > q^(2m+1)`;
3. Zero statistics `ε = 0` collapses identically to the trivial vacuum `u_m = 1`;
4. Global totality (`ε ≥ 0`) + single-mode Koszul/Pauli dimension `1 + ε = 2` (or `N18` unit linear
   slope `ε = 1`) uniquely locks `ε = +1`. -/
theorem n20_statistics_dichotomy_and_unique_koszul_lock
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) :
    -- (1) Non-negative statistics => global totality u_m >= 1 > 0
    (∀ ε x : R, 0 ≤ ε → 0 ≤ x → ∀ m : ℕ, 1 ≤ slotFactor ε x qi m ∧ 0 < slotFactor ε x qi m) ∧
    -- (2a) Negative statistics cleared pole-wall zero: (-ε) x = q^(2m+1) => u_m = 0
    (∀ ε x : R, ∀ m : ℕ, (-ε) * x = q ^ (2 * m + 1) → slotFactor ε x qi m = 0) ∧
    -- (2b) Beyond cleared pole wall: (-ε) x > q^(2m+1) => u_m < 0 (totality destroyed!)
    (∀ ε x : R, ∀ m : ℕ, q ^ (2 * m + 1) < (-ε) * x → slotFactor ε x qi m < 0) ∧
    -- (3) Trivial collapse at ε = 0
    (∀ x : R, ∀ m : ℕ, slotFactor (0 : R) x qi m = 1) ∧
    -- (4) Unique Koszul-fermionic lock: ε >= 0 ∧ 1 + ε = 2 ↔ ε = 1
    (∀ ε : R, (0 ≤ ε ∧ 1 + ε = 2) ↔ ε = 1) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro ε x hε hx m
    unfold slotFactor
    have hkm : 0 < qi ^ (2 * m + 1) := pow_pos_of_pos hqipos (2 * m + 1)
    have hprod : 0 ≤ ε * x * qi ^ (2 * m + 1) :=
      mul_nonneg (mul_nonneg hε hx) (le_of_lt hkm)
    exact ⟨by linarith, by linarith⟩
  · intro ε x m hwall
    unfold slotFactor
    have hmul : q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 1 := q_qi_pow_mul hinv (2 * m + 1)
    calc
      1 + ε * x * qi ^ (2 * m + 1)
          = 1 - ((-ε) * x) * qi ^ (2 * m + 1) := by ring
      _ = 1 - q ^ (2 * m + 1) * qi ^ (2 * m + 1) := by rw [hwall]
      _ = 1 - 1 := by rw [hmul]
      _ = 0 := by ring
  · intro ε x m hgt
    unfold slotFactor
    have hkm : 0 < qi ^ (2 * m + 1) := pow_pos_of_pos hqipos (2 * m + 1)
    have hmul : q ^ (2 * m + 1) * qi ^ (2 * m + 1) = 1 := q_qi_pow_mul hinv (2 * m + 1)
    have h1 : q ^ (2 * m + 1) * qi ^ (2 * m + 1) < ((-ε) * x) * qi ^ (2 * m + 1) :=
      mul_lt_mul_of_pos_right hgt hkm
    rw [hmul] at h1
    linarith
  · intro x m
    unfold slotFactor
    ring
  · intro ε
    constructor
    · rintro ⟨_, hdim⟩; linarith
    · intro h1; subst h1; exact ⟨le_of_lt zero_lt_one, by ring⟩

/-- **Theorem 2 (`n20_koszul_symmetric_product_duality`):**
Exact finite-level Koszul–Symmetric product duality and strict bosonic pole-wall collapse:
1. Over any `[CommRing R]`, `P_M^ext(x, qi) * P_M^bos(x, qi) = P_M^sq(x, qi)` identically for all `M`;
2. For `q > 1`, `M ≥ 1`, and `0 < x < q`: `0 < P_M^bos < 1 < P_M^ext` and
   `P_M^ext * P_M^bos ≤ 1 - x² qi² < 1`;
3. At the `m = 0` pole wall `x = q`: `P_M^bos(q, qi) = 0` identically while `P_M^ext(q, qi) ≥ 2`. -/
theorem n20_koszul_symmetric_product_duality
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) (x : R) :
    -- (1) Exact finite-level Koszul-Symmetric cancellation for ALL M
    (∀ M : ℕ, slotExtProd x qi M * slotBosProd x qi M = slotSqProd x qi M) ∧
    -- (2) Interior separation on 0 < x < q for all M >= 1
    (0 < x → x < q → ∀ M : ℕ,
      0 < slotBosProd x qi (M + 1) ∧
      slotBosProd x qi (M + 1) < 1 ∧
      1 < slotExtProd x qi (M + 1) ∧
      slotExtProd x qi (M + 1) * slotBosProd x qi (M + 1) ≤ 1 - x ^ 2 * qi ^ 2 ∧
      1 - x ^ 2 * qi ^ 2 < 1) ∧
    -- (3) Bosonic pole wall at x = q vs Koszul survival >= 2 for all M >= 1
    (∀ M : ℕ, slotBosProd q qi (M + 1) = 0 ∧ 2 ≤ slotExtProd q qi (M + 1)) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqilt1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hprod_eq : ∀ M : ℕ, slotExtProd x qi M * slotBosProd x qi M = slotSqProd x qi M := by
    intro M
    induction M with
    | zero => simp [slotExtProd, slotBosProd, slotSqProd]
    | succ k ih =>
      rw [slotExtProd_succ, slotBosProd_succ, slotSqProd_succ]
      unfold slotFactor
      have hpow : qi ^ (2 * k + 1) * qi ^ (2 * k + 1) = qi ^ (4 * k + 2) := by
        rw [← pow_add]
        congr 1
        omega
      calc
        slotExtProd x qi k * (1 + 1 * x * qi ^ (2 * k + 1)) *
            (slotBosProd x qi k * (1 + -1 * x * qi ^ (2 * k + 1)))
            = (slotExtProd x qi k * slotBosProd x qi k) *
                (1 - x ^ 2 * (qi ^ (2 * k + 1) * qi ^ (2 * k + 1))) := by ring
        _ = slotSqProd x qi k * (1 - x ^ 2 * qi ^ (4 * k + 2)) := by rw [ih, hpow]
  refine ⟨hprod_eq, ?_, ?_⟩
  · intro hx0 hxq M
    have hxqi_lt1 : x * qi < 1 := by
      have h1 : x * qi < q * qi := mul_lt_mul_of_pos_right hxq hqipos
      rw [hinv] at h1
      exact h1
    have hxqi_pos : 0 < x * qi := mul_pos hx0 hqipos
    have hstep_bos : ∀ k : ℕ, 0 < slotFactor (-1 : R) x qi k ∧ slotFactor (-1 : R) x qi k < 1 := by
      intro k
      unfold slotFactor
      have hpow_pos : 0 < qi ^ (2 * k + 1) := pow_pos_of_pos hqipos (2 * k + 1)
      have hpow_le : qi ^ (2 * k + 1) ≤ qi := by
        cases k with
        | zero => simp
        | succ j =>
          have hlt : qi ^ (2 * (j + 1)) < 1 := by
            have h2 : 2 * (j + 1) = (2 * j + 1) + 1 := by omega
            rw [h2]
            exact pow_lt_one_of_lt_one_pos hqipos hqilt1 (2 * j + 1)
          have hsplit : qi ^ (2 * (j + 1) + 1) = qi ^ (2 * (j + 1)) * qi := by
            rw [pow_succ]
          rw [hsplit]
          have hmul : qi ^ (2 * (j + 1)) * qi < 1 * qi := mul_lt_mul_of_pos_right hlt hqipos
          linarith
      have hxk_pos : 0 < x * qi ^ (2 * k + 1) := mul_pos hx0 hpow_pos
      have hxk_lt1 : x * qi ^ (2 * k + 1) < 1 := by
        have h1 : x * qi ^ (2 * k + 1) ≤ x * qi := mul_le_mul_of_nonneg_left hpow_le (le_of_lt hx0)
        linarith
      exact ⟨by linarith, by linarith⟩
    have hstep_ext : ∀ k : ℕ, 1 < slotFactor (1 : R) x qi k := by
      intro k
      unfold slotFactor
      have hpow_pos : 0 < qi ^ (2 * k + 1) := pow_pos_of_pos hqipos (2 * k + 1)
      have hxk_pos : 0 < x * qi ^ (2 * k + 1) := mul_pos hx0 hpow_pos
      linarith
    have hbos_bounds : ∀ k : ℕ, 0 < slotBosProd x qi (k + 1) ∧ slotBosProd x qi (k + 1) < 1 := by
      intro k
      induction k with
      | zero =>
        rw [slotBosProd_succ]
        simp only [slotBosProd, one_mul]
        exact hstep_bos 0
      | succ j ih =>
        rw [slotBosProd_succ]
        have hs := hstep_bos (j + 1)
        refine ⟨mul_pos ih.1 hs.1, ?_⟩
        have h1 : slotBosProd x qi (j + 1) * slotFactor (-1 : R) x qi (j + 1) <
            1 * slotFactor (-1 : R) x qi (j + 1) :=
          mul_lt_mul_of_pos_right ih.2 hs.1
        linarith
    have hext_gt1 : ∀ k : ℕ, 1 < slotExtProd x qi (k + 1) := by
      intro k
      induction k with
      | zero =>
        rw [slotExtProd_succ]
        simp only [slotExtProd, one_mul]
        exact hstep_ext 0
      | succ j ih =>
        rw [slotExtProd_succ]
        have hs := hstep_ext (j + 1)
        have h1 : 1 * slotFactor (1 : R) x qi (j + 1) <
            slotExtProd x qi (j + 1) * slotFactor (1 : R) x qi (j + 1) :=
          mul_lt_mul_of_pos_right ih (lt_trans zero_lt_one hs)
        linarith
    have hsq_le : ∀ k : ℕ, 0 < slotSqProd x qi (k + 1) ∧ slotSqProd x qi (k + 1) ≤ 1 - x ^ 2 * qi ^ 2 := by
      intro k
      induction k with
      | zero =>
        rw [slotSqProd_succ]
        simp only [slotSqProd, one_mul, mul_zero, zero_add]
        have hpos : 0 < 1 - x ^ 2 * qi ^ 2 := by
          have h1 : x ^ 2 * qi ^ 2 = (x * qi) ^ 2 := by ring
          rw [h1]
          have h2 : (x * qi) ^ 2 < 1 := by
            have hmul : (x * qi) * (x * qi) < 1 * (x * qi) := mul_lt_mul_of_pos_right hxqi_lt1 hxqi_pos
            nlinarith
          linarith
        exact ⟨hpos, le_refl _⟩
      | succ j ih =>
        have hpos_j := (hbos_bounds (j + 1)).1
        have hpos_ext := lt_trans zero_lt_one (hext_gt1 (j + 1))
        have hsq_pos : 0 < slotSqProd x qi (j + 2) := by
          rw [← hprod_eq (j + 2)]
          exact mul_pos hpos_ext hpos_j
        rw [slotSqProd_succ] at hsq_pos ⊢
        have hpow_pos : 0 < qi ^ (4 * (j + 1) + 2) := pow_pos_of_pos hqipos (4 * (j + 1) + 2)
        have hterm_le1 : 1 - x ^ 2 * qi ^ (4 * (j + 1) + 2) ≤ 1 := by
          have hx2 : 0 ≤ x ^ 2 := by rw [sq]; exact mul_self_nonneg x
          have hm : 0 ≤ x ^ 2 * qi ^ (4 * (j + 1) + 2) := mul_nonneg hx2 (le_of_lt hpow_pos)
          linarith
        have hmul_le : slotSqProd x qi (j + 1) * (1 - x ^ 2 * qi ^ (4 * (j + 1) + 2)) ≤
            slotSqProd x qi (j + 1) * 1 :=
          mul_le_mul_of_nonneg_left hterm_le1 (le_of_lt ih.1)
        exact ⟨hsq_pos, by linarith⟩
    have hx2qi2_pos : 0 < x ^ 2 * qi ^ 2 := by
      have h1 : x ^ 2 * qi ^ 2 = (x * qi) * (x * qi) := by ring
      rw [h1]
      exact mul_pos hxqi_pos hxqi_pos
    refine ⟨(hbos_bounds M).1, (hbos_bounds M).2, hext_gt1 M, ?_, by linarith⟩
    rw [hprod_eq (M + 1)]
    exact (hsq_le M).2
  · intro M
    have hbos0 : slotFactor (-1 : R) q qi 0 = 0 := by
      unfold slotFactor
      simp only [mul_zero, zero_add, pow_one]
      linear_combination -hinv
    have hext0 : slotFactor (1 : R) q qi 0 = 2 := by
      unfold slotFactor
      simp only [mul_zero, zero_add, pow_one]
      linear_combination hinv
    induction M with
    | zero =>
      rw [slotBosProd_succ, slotExtProd_succ]
      simp only [slotBosProd, slotExtProd, one_mul, hbos0, hext0]
      exact ⟨trivial, le_refl 2⟩
    | succ j ih =>
      rw [slotBosProd_succ, slotExtProd_succ, ih.1, zero_mul]
      refine ⟨rfl, ?_⟩
      have hpow_pos : 0 < qi ^ (2 * (j + 1) + 1) := pow_pos_of_pos hqipos (2 * (j + 1) + 1)
      have hqpos : 0 < q := lt_trans zero_lt_one hq1
      have hfac_ge1 : 1 ≤ slotFactor (1 : R) q qi (j + 1) := by
        unfold slotFactor
        have hm : 0 ≤ 1 * q * qi ^ (2 * (j + 1) + 1) := by
          rw [one_mul]
          exact mul_nonneg (le_of_lt hqpos) (le_of_lt hpow_pos)
        linarith
      have h1 : 2 * 1 ≤ slotExtProd q qi (j + 1) * slotFactor (1 : R) q qi (j + 1) :=
        le_trans (mul_le_mul_of_nonneg_right ih.2 (le_of_lt zero_lt_one))
          (mul_le_mul_of_nonneg_left hfac_ge1 (le_trans (by norm_num) ih.2))
      linarith

/-- **Theorem 4 (`n20_totality_vs_n70_proton_pin_ceiling`):**
Global pole-free `N20` exterior totality versus the exact `N70` bosonic pole wall at `n_max(q₀) = 15`:
1. For EVERY `q > 1` and EVERY `m : ℕ`, `Dbar_{2m+1}(q, qi) > 1` (never vanishes or flips sign);
2. On the proton-pin bracket `1109978 ≤ 1000000 q ≤ 1109979`:
   `0 < D_15(q, qi)` (`m = 7`, inside the contraction disk) AND `D_17(q, qi) < 0` (`m = 8`, bosonic
   pole wall crossed!) while `1 < Dbar_17(q, qi)` remains strictly pole-free. -/
theorem n20_totality_vs_n70_proton_pin_ceiling
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) :
    (∀ m : ℕ, 1 < bringDenBar q qi (2 * m + 1)) ∧
    (1109978 ≤ 1000000 * q → 1000000 * q ≤ 1109979 →
      0 < bringDen q qi 15 ∧ bringDen q qi 17 < 0 ∧ 1 < bringDenBar q qi 17) := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqilt1 : qi < 1 := inv_lt_one_of_gt_one hinv hq1
  have hhpos : 0 < hParam q qi := by
    unfold hParam; linarith
  have hall : ∀ m : ℕ, 1 < bringDenBar q qi (2 * m + 1) := by
    intro m
    unfold bringDenBar
    have hpow : 0 < qi ^ (2 * m + 1) := pow_pos_of_pos hqipos (2 * m + 1)
    have hmul : 0 < hParam q qi * qi ^ (2 * m + 1) := mul_pos hhpos hpow
    linarith
  refine ⟨hall, ?_⟩
  intro hlo hhi
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hq2pos : 0 ≤ q ^ 2 - 1 := by
    have : 1 < q ^ 2 := by nlinarith
    linarith
  -- Upper bound on q^14 * (q^2 - 1) from 1000000 * q <= 1109979
  have hD15_eq : bringDen q qi 15 = 1 - q ^ 14 * (q ^ 2 - 1) := by
    simpa using (n20_n70_n32_deck_dual_lock hinv 7).2.2.1
  have hD17_eq : bringDen q qi 17 = 1 - q ^ 16 * (q ^ 2 - 1) := by
    simpa using (n20_n70_n32_deck_dual_lock hinv 8).2.2.1
  have h15_pos : 0 < bringDen q qi 15 := by
    rw [hD15_eq]
    have h1m_nonneg : (0 : R) ≤ 1000000 * q := by linarith
    have hpow14 : (1000000 * q) ^ 14 ≤ (1109979 : R) ^ 14 :=
      pow_le_pow_of_le_nonneg h1m_nonneg hhi 14
    have hpow2 : (1000000 * q) ^ 2 - (1000000 : R) ^ 2 ≤ (1109979 : R) ^ 2 - (1000000 : R) ^ 2 := by
      have hsq : (1000000 * q) ^ 2 ≤ (1109979 : R) ^ 2 :=
        pow_le_pow_of_le_nonneg h1m_nonneg hhi 2
      linarith
    have hnonneg2 : (0 : R) ≤ (1000000 * q) ^ 2 - (1000000 : R) ^ 2 := by
      have h1 : (1000000 * q) ^ 2 - (1000000 : R) ^ 2 = (1000000 : R) ^ 2 * (q ^ 2 - 1) := by ring
      rw [h1]
      exact mul_nonneg (by norm_num) hq2pos
    have hnonneg14 : (0 : R) ≤ (1109979 : R) ^ 14 := by norm_num
    have hprod_le :
        (1000000 * q) ^ 14 * ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) ≤
          (1109979 : R) ^ 14 * ((1109979 : R) ^ 2 - (1000000 : R) ^ 2) :=
      le_trans (mul_le_mul_of_nonneg_right hpow14 hnonneg2)
        (mul_le_mul_of_nonneg_left hpow2 hnonneg14)
    have hnum : ((1109979 : R) ^ 14 * ((1109979 : R) ^ 2 - (1000000 : R) ^ 2)) < (1000000 : R) ^ 16 := by
      norm_num
    have hscale :
        (1000000 : R) ^ 16 * (q ^ 14 * (q ^ 2 - 1)) =
          (1000000 * q) ^ 14 * ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) := by ring
    have hlt : (1000000 : R) ^ 16 * (q ^ 14 * (q ^ 2 - 1)) < (1000000 : R) ^ 16 * 1 := by
      linarith
    rcases lt_or_ge (q ^ 14 * (q ^ 2 - 1)) 1 with hok | hge
    · linarith
    · have hbad : (1000000 : R) ^ 16 * 1 ≤ (1000000 : R) ^ 16 * (q ^ 14 * (q ^ 2 - 1)) :=
        mul_le_mul_of_nonneg_left hge (by norm_num)
      linarith
  have h17_neg : bringDen q qi 17 < 0 := by
    rw [hD17_eq]
    have hpow16 : (1109978 : R) ^ 16 ≤ (1000000 * q) ^ 16 :=
      pow_le_pow_of_le_nonneg (by norm_num) hlo 16
    have hpow2 : (1109978 : R) ^ 2 - (1000000 : R) ^ 2 ≤ (1000000 * q) ^ 2 - (1000000 : R) ^ 2 := by
      have hsq : (1109978 : R) ^ 2 ≤ (1000000 * q) ^ 2 :=
        pow_le_pow_of_le_nonneg (by norm_num) hlo 2
      linarith
    have hnonneg16 : (0 : R) ≤ (1000000 * q) ^ 16 :=
      le_of_lt (pow_pos_of_pos (by linarith) 16)
    have hprod_ge :
        (1109978 : R) ^ 16 * ((1109978 : R) ^ 2 - (1000000 : R) ^ 2) ≤
          (1000000 * q) ^ 16 * ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) :=
      le_trans (mul_le_mul_of_nonneg_right hpow16 (by norm_num))
        (mul_le_mul_of_nonneg_left hpow2 hnonneg16)
    have hnum : (1000000 : R) ^ 18 < (1109978 : R) ^ 16 * ((1109978 : R) ^ 2 - (1000000 : R) ^ 2) := by
      norm_num
    have hscale :
        (1000000 : R) ^ 18 * (q ^ 16 * (q ^ 2 - 1)) =
          (1000000 * q) ^ 16 * ((1000000 * q) ^ 2 - (1000000 : R) ^ 2) := by ring
    have hgt : (1000000 : R) ^ 18 * 1 < (1000000 : R) ^ 18 * (q ^ 16 * (q ^ 2 - 1)) := by
      linarith
    rcases lt_or_ge 1 (q ^ 16 * (q ^ 2 - 1)) with hok | hle
    · linarith
    · have hbad : (1000000 : R) ^ 18 * (q ^ 16 * (q ^ 2 - 1)) ≤ (1000000 : R) ^ 18 * 1 :=
        mul_le_mul_of_nonneg_left hle (by norm_num)
      linarith
  exact ⟨h15_pos, h17_neg, hall 8⟩

end PillarOneN20

/-! ## §2. Pillar II — `F5` Custodial Weinberg Period, Single-Desert `α_s` Obstruction, Hoefsmit No-Go & Exact `571`-Cleared Two-Stage LR Inversion -/

section PillarTwoF5Algebraic

variable {R : Type*} [CommRing R]

/-- **Theorem 5 (`f5_n34_single_desert_exact_gqw_and_strong_obstruction`):**
Pure ring-level unification of `N34` (`Tr_5(T₃²)/Tr_5(Q²) = 3/8`), `F5` (Weinberg running period
`L = 30 τ`), and `F18` (`sm1Triangle = 115 u₁ - 333 u₂ + 218 u₃`):
On a minimal single-desert 1-loop SM (`N_g = 3, N_H = 1`) trajectory
`u₁ = u_U + 123 τ`, `u₂ = u_U - 95 τ`, `u₃ = u_U - 210 τ` (`L = 30 τ`, `3 u_EM = 5 u₁ + 3 u₂`):
1. Exact Weinberg running law: `24 u₂ = 9 u_EM - 109 L` (`24 u_EM s_W² = 9 u_EM - 109 L`);
2. Exact strong-coupling law (exact factor-of-`109` cancellation!): `8 u₃ = 3 u_EM - 67 L`;
3. Exact single-desert compatibility lock (identical to `F18`'s coupling triangle):
   `67 * (9 u_EM - 24 u₂) = 109 * (3 u_EM - 8 u₃)` AND `69 u_EM - 402 u₂ + 218 u₃ = 0` AND
   `sm1Triangle u₁ u₂ u₃ = 0`. -/
theorem f5_n34_single_desert_exact_gqw_and_strong_obstruction
    (uU τ u1 u2 u3 uEM L : R)
    (hL : L = 30 * τ)
    (h1 : u1 = uU + 123 * τ)
    (h2 : u2 = uU - 95 * τ)
    (h3 : u3 = uU - 210 * τ)
    (hEM : 3 * uEM = 5 * u1 + 3 * u2) :
    24 * u2 = 9 * uEM - 109 * L ∧
    8 * u3 = 3 * uEM - 67 * L ∧
    67 * (9 * uEM - 24 * u2) = 109 * (3 * uEM - 8 * u3) ∧
    69 * uEM - 402 * u2 + 218 * u3 = 0 ∧
    sm1Triangle u1 u2 u3 = 0 := by
  have hw : 24 * u2 = 9 * uEM - 109 * L := by
    linear_combination -3 * hEM - 15 * h1 + 15 * h2 + 109 * hL
  have hs : 8 * u3 = 3 * uEM - 67 * L := by
    linear_combination -hEM - 5 * h1 - 3 * h2 + 8 * h3 + 67 * hL
  have hcomp : 67 * (9 * uEM - 24 * u2) = 109 * (3 * uEM - 8 * u3) := by
    linear_combination -67 * hw + 109 * hs
  have htri_em : 69 * uEM - 402 * u2 + 218 * u3 = 0 := by
    linear_combination 23 * hEM + 115 * h1 - 333 * h2 + 218 * h3
  have htri : sm1Triangle u1 u2 u3 = 0 := by
    unfold sm1Triangle
    linear_combination 115 * h1 - 333 * h2 + 218 * h3
  exact ⟨hw, hs, hcomp, htri_em, htri⟩

/-- **Theorem 6 (`f5_two_stage_lr_exact_period_inversion`):**
Exact `571`-cleared two-stage Left–Right doublet `(N_Φ, N_χ, N_Δ) = (1, 1, 0)` + minimal-SM
(`N_H = 1`) period inversion (`L_IR = 30 τ_IR`, `L_UV = 30 τ_UV`):
1. Exact two-stage Weinberg law: `24 u₂ = 9 u_EM - 109 L_IR - 44 L_UV`;
2. Exact two-stage strong-coupling law: `8 u₃ = 3 u_EM - 67 L_IR - 48 L_UV`;
3. Exact `571`-cleared unique inversion (`det = 109·48 - 44·67 = 2284 = 4·571`):
   - `571 L_UV = 402 u₂ - 69 u_EM - 218 u₃ = -sm1Triangle u₁ u₂ u₃`,
   - `571 L_IR = 75 u_EM - 288 u₂ + 88 u₃`,
   - `571 (L_IR + L_UV) = 6 u_EM + 114 u₂ - 130 u₃`;
4. Exact effective-period separation resolving the single-desert `α_s` obstruction:
   `109 * (3 u_EM - 8 u₃) - 67 * (9 u_EM - 24 u₂) = 2284 * L_UV`. -/
theorem f5_two_stage_lr_exact_period_inversion
    (uU τIR τUV u1 u2 u3 uEM LIR LUV : R)
    (hLIR : LIR = 30 * τIR)
    (hLUV : LUV = 30 * τUV)
    (h1 : u1 = uU + 3 * τUV + 123 * τIR)
    (h2 : u2 = uU - 85 * τUV - 95 * τIR)
    (h3 : u3 = uU - 210 * τUV - 210 * τIR)
    (hEM : 3 * uEM = 5 * u1 + 3 * u2) :
    24 * u2 = 9 * uEM - 109 * LIR - 44 * LUV ∧
    8 * u3 = 3 * uEM - 67 * LIR - 48 * LUV ∧
    571 * LUV = 402 * u2 - 69 * uEM - 218 * u3 ∧
    571 * LUV = -sm1Triangle u1 u2 u3 ∧
    571 * LIR = 75 * uEM - 288 * u2 + 88 * u3 ∧
    571 * (LIR + LUV) = 6 * uEM + 114 * u2 - 130 * u3 ∧
    109 * (3 * uEM - 8 * u3) - 67 * (9 * uEM - 24 * u2) = 2284 * LUV := by
  have hw : 24 * u2 = 9 * uEM - 109 * LIR - 44 * LUV := by
    linear_combination -3 * hEM - 15 * h1 + 15 * h2 + 109 * hLIR + 44 * hLUV
  have hs : 8 * u3 = 3 * uEM - 67 * LIR - 48 * LUV := by
    linear_combination -hEM - 5 * h1 - 3 * h2 + 8 * h3 + 67 * hLIR + 48 * hLUV
  have hsep : 109 * (3 * uEM - 8 * u3) - 67 * (9 * uEM - 24 * u2) = 2284 * LUV := by
    linear_combination 67 * hw - 109 * hs
  have huv : 571 * LUV = 402 * u2 - 69 * uEM - 218 * u3 := by
    linear_combination 23 * hEM + 115 * h1 - 333 * h2 + 218 * h3 + 571 * hLUV
  have huv_tri : 571 * LUV = -sm1Triangle u1 u2 u3 := by
    unfold sm1Triangle
    linear_combination 115 * h1 - 333 * h2 + 218 * h3 + 571 * hLUV
  have hir : 571 * LIR = 75 * uEM - 288 * u2 + 88 * u3 := by
    linear_combination -25 * hEM - 125 * h1 + 213 * h2 - 88 * h3 + 571 * hLIR
  have htot : 571 * (LIR + LUV) = 6 * uEM + 114 * u2 - 130 * u3 := by
    linear_combination hir + huv
  exact ⟨hw, hs, huv, huv_tri, hir, htot, hsep⟩

end PillarTwoF5Algebraic

section PillarTwoF5Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 7 (`f5_five_4d_candidates_weinberg_and_strong_order`):**
Complete 5-candidate `F5` Weinberg & strong-coupling ordering locked to `N64`'s bulk gap `|Q|`:
1. Exact `N64` bulk-gap factorizations: `t_F - t_G = |Q|(|Q| + 4)` and `t_Q - t_F = [2]_q |Q|(|Q| + 3)`;
2. Strict ordering of all five 4D `Rep(U_q(sl₂))` period candidates for every `q > 1`:
   `4 = t_G < t_{(2,1,1)} < t_{(2,2)} < t_F < t_Q`;
3. Exact cleared `F5`–`N64` Weinberg-angle shifts & reversed strict order `s_Q < s_F < s_G`
   (and strong-coupling order `u₃(t_Q) < u₃(t_F) < u₃(t_G)`). -/
theorem f5_five_4d_candidates_weinberg_and_strong_order
    {q qi uEM sG s211 s22 sF sQ u3G u3F u3Q : R}
    (hinv : q * qi = 1) (hq1 : 1 < q) (hEM : 0 < uEM)
    (hsG : 24 * uEM * sG = 9 * uEM - 109 * periodG)
    (hs211 : 24 * uEM * s211 = 9 * uEM - 109 * period211 q qi)
    (hs22 : 24 * uEM * s22 = 9 * uEM - 109 * period22 q qi)
    (hsF : 24 * uEM * sF = 9 * uEM - 109 * periodF q qi)
    (hsQ : 24 * uEM * sQ = 9 * uEM - 109 * periodQ q qi)
    (hu3G : 8 * u3G = 3 * uEM - 67 * periodG)
    (hu3F : 8 * u3F = 3 * uEM - 67 * periodF q qi)
    (hu3Q : 8 * u3Q = 3 * uEM - 67 * periodQ q qi) :
    -- (1) Exact N64 bulk-gap factorizations
    periodF q qi - periodG = bulkGap q qi * (bulkGap q qi + 4) ∧
    periodQ q qi - periodF q qi = qDim2 q qi * bulkGap q qi * (bulkGap q qi + 3) ∧
    -- (2) Strict 5-candidate period order
    periodG < period211 q qi ∧ period211 q qi < period22 q qi ∧
      period22 q qi < periodF q qi ∧ periodF q qi < periodQ q qi ∧
    -- (3) Exact cleared F5-N64 Weinberg shifts
    24 * uEM * (sG - sF) = 109 * bulkGap q qi * (bulkGap q qi + 4) ∧
    24 * uEM * (sF - sQ) = 109 * qDim2 q qi * bulkGap q qi * (bulkGap q qi + 3) ∧
    -- (4) Strict reversed Weinberg-angle & strong-coupling order
    sQ < sF ∧ sF < s22 ∧ s22 < s211 ∧ s211 < sG ∧ u3Q < u3F ∧ u3F < u3G := by
  have hgap_pos : 0 < bulkGap q qi := by
    unfold bulkGap
    have hqpos : 0 < q := lt_trans zero_lt_one hq1
    have hsq : 0 < (q - 1) ^ 2 := by rw [sq]; exact mul_pos (by linarith) (by linarith)
    have hid : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hinv
    rcases lt_or_ge 0 (q + qi - 2) with hok | hle
    · exact hok
    · have hbad : q * (q + qi - 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) hle
      linarith
  have hq2_gt2 : 2 < qDim2 q qi := by
    unfold qDim2 bulkGap at *
    linarith
  have hFG : periodF q qi - periodG = bulkGap q qi * (bulkGap q qi + 4) := by
    unfold periodF periodG qDim2 bulkGap
    ring
  have hQF : periodQ q qi - periodF q qi = qDim2 q qi * bulkGap q qi * (bulkGap q qi + 3) := by
    unfold periodQ periodF qDim4 qDim2 bulkGap
    linear_combination -3 * (q + qi) * hinv
  have hp1 : periodG < period211 q qi := by unfold periodG period211; linarith
  have hp2 : period211 q qi < period22 q qi := by unfold period211 period22; linarith
  have hp3 : period22 q qi < periodF q qi := by
    unfold period22 periodF
    nlinarith
  have hp4 : periodF q qi < periodQ q qi := by
    have hpos : 0 < qDim2 q qi * bulkGap q qi * (bulkGap q qi + 3) :=
      mul_pos (mul_pos (lt_trans (by norm_num) hq2_gt2) hgap_pos) (by linarith)
    linarith
  have hshGF : 24 * uEM * (sG - sF) = 109 * bulkGap q qi * (bulkGap q qi + 4) := by
    linear_combination hsG - hsF + 109 * hFG
  have hshFQ : 24 * uEM * (sF - sQ) = 109 * qDim2 q qi * bulkGap q qi * (bulkGap q qi + 3) := by
    linear_combination hsF - hsQ + 109 * hQF
  have h24 : 0 < 24 * uEM := by linarith
  have lt_of_24 {a b : R} (h : 24 * uEM * a < 24 * uEM * b) : a < b := by
    rcases lt_or_ge a b with hok | hge
    · exact hok
    · have := mul_le_mul_of_nonneg_left hge (le_of_lt h24)
      linarith
  have h_sQF : sQ < sF := lt_of_24 (by linarith)
  have h_sF22 : sF < s22 := lt_of_24 (by linarith)
  have h_s22211 : s22 < s211 := lt_of_24 (by linarith)
  have h_s211G : s211 < sG := lt_of_24 (by linarith)
  have h_u3QF : u3Q < u3F := by linarith
  have h_u3FG : u3F < u3G := by linarith
  exact ⟨hFG, hQF, hp1, hp2, hp3, hp4, hshGF, hshFQ, h_sQF, h_sF22, h_s22211, h_s211G, h_u3QF, h_u3FG⟩

/-- **Theorem 8 (`f5_hoefsmit_single_generator_collapse_no_go`):**
Algebraic no-go theorem for `conj:weinberg-angle-categorical`:
For ANY `q > 1`, the collapsed single-generator symmetric Hoefsmit ratio `cot θ_W = q⁻⁴`
(cleared `(q⁸ + 1) * s_Hecke = q⁸`) forces `s_Hecke > 1/2 > 3/8` STRICTLY (opposite sign of
deviation from `3/8` relative to physical electroweak RG running!), with exact cleared defects
`2 (q⁸ + 1) (s_Hecke - 1/2) = q⁸ - 1 > 0` and `8 (q⁸ + 1) (s_Hecke - 3/8) = 5 q⁸ - 3 > 2 > 0`. -/
theorem f5_hoefsmit_single_generator_collapse_no_go
    {q sHecke : R} (hq1 : 1 < q) (hcoll : (q ^ 8 + 1) * sHecke = q ^ 8) :
    2 * (q ^ 8 + 1) * sHecke - (q ^ 8 + 1) = q ^ 8 - 1 ∧
    8 * (q ^ 8 + 1) * sHecke - 3 * (q ^ 8 + 1) = 5 * q ^ 8 - 3 ∧
    1 < 2 * sHecke ∧
    3 < 8 * sHecke ∧
    sHecke < 1 := by
  have hq8_gt1 : 1 < q ^ 8 := by
    have : 1 < q ^ (7 + 1) := pow_gt_one_of_gt_one hq1 7
    simpa using this
  have hden_pos : 0 < q ^ 8 + 1 := by linarith
  have hd1 : 2 * (q ^ 8 + 1) * sHecke - (q ^ 8 + 1) = q ^ 8 - 1 := by
    linear_combination 2 * hcoll
  have hd2 : 8 * (q ^ 8 + 1) * sHecke - 3 * (q ^ 8 + 1) = 5 * q ^ 8 - 3 := by
    linear_combination 8 * hcoll
  have hhalf : 1 < 2 * sHecke := by
    rcases lt_or_ge 1 (2 * sHecke) with hok | hle
    · exact hok
    · have hm : (q ^ 8 + 1) * (2 * sHecke) ≤ (q ^ 8 + 1) * 1 :=
        mul_le_mul_of_nonneg_left hle (le_of_lt hden_pos)
      linarith
  have h38 : 3 < 8 * sHecke := by linarith
  have hlt1 : sHecke < 1 := by
    rcases lt_or_ge sHecke 1 with hok | hge
    · exact hok
    · have hm : (q ^ 8 + 1) * 1 ≤ (q ^ 8 + 1) * sHecke :=
        mul_le_mul_of_nonneg_left hge (le_of_lt hden_pos)
      linarith
  exact ⟨hd1, hd2, hhalf, h38, hlt1⟩

/-- **Theorem 9 (`proton_pin_f5_periods_and_hoefsmit_brackets`):**
Constructive rational brackets at the proton pin `1109978 ≤ 1000000 q ≤ 1109979`:
1. `4043 < 1000 * t_F < 4044` (`t_F = [2]_q² = 4 + h² ∈ (4.043, 4.044)`);
2. `4109 < 1000 * t_Q < 4110` (`t_Q = [4]_q ∈ (4.109, 4.110)`);
3. `230 < 100 * q⁸ < 231`;
4. `696 < 1000 * s_Hecke < 698` (`> 3×` PDG 2024 `sin²θ_W(M_Z) = 0.23122(4)`!). -/
theorem proton_pin_f5_periods_and_hoefsmit_brackets
    {q qi sHecke : R} (hinv : q * qi = 1) (hq1 : 1 < q)
    (hlo : 1109978 ≤ 1000000 * q) (hhi : 1000000 * q ≤ 1109979)
    (hcoll : (q ^ 8 + 1) * sHecke = q ^ 8) :
    4043 < 1000 * periodF q qi ∧ 1000 * periodF q qi < 4044 ∧
    4109 < 1000 * periodQ q qi ∧ 1000 * periodQ q qi < 4110 ∧
    230 < 100 * q ^ 8 ∧ 100 * q ^ 8 < 231 ∧
    696 < 1000 * sHecke ∧ 1000 * sHecke < 698 := by
  have hqipos : 0 < qi := inv_pos_of_gt_one hinv hq1
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  -- Tight rational bracket for qi: 900917 <= 1000000 * qi <= 900920
  have hqi_lo : 900917 ≤ 1000000 * qi := by
    have h2 : (1000000 * q) * qi ≤ 1109979 * qi := mul_le_mul_of_nonneg_right hhi (le_of_lt hqipos)
    rw [mul_assoc, hinv, mul_one] at h2
    linarith
  have hqi_hi : 1000000 * qi ≤ 900920 := by
    have h2 : 1109978 * qi ≤ (1000000 * q) * qi := mul_le_mul_of_nonneg_right hlo (le_of_lt hqipos)
    rw [mul_assoc, hinv, mul_one] at h2
    linarith
  -- s = q + qi bracket: 2010895 <= 1000000 * s <= 2010899
  have hs_lo : 2010895 ≤ 1000000 * qDim2 q qi := by unfold qDim2; linarith
  have hs_hi : 1000000 * qDim2 q qi ≤ 2010899 := by unfold qDim2; linarith
  have hs_nonneg : 0 ≤ 1000000 * qDim2 q qi := by linarith
  -- t_F = s^2 bracket
  have htF_lo : 4043 < 1000 * periodF q qi := by
    unfold periodF
    have hsq : (2010895 : R) ^ 2 ≤ (1000000 * qDim2 q qi) ^ 2 :=
      pow_le_pow_of_le_nonneg (by norm_num) hs_lo 2
    nlinarith
  have htF_hi : 1000 * periodF q qi < 4044 := by
    unfold periodF
    have hsq : (1000000 * qDim2 q qi) ^ 2 ≤ (2010899 : R) ^ 2 :=
      pow_le_pow_of_le_nonneg hs_nonneg hs_hi 2
    nlinarith
  -- t_Q = q^3 + q + qi + qi^3 = s^3 - 2 s bracket
  have htQ_eq : periodQ q qi = qDim2 q qi ^ 3 - 2 * qDim2 q qi := by
    unfold periodQ qDim4 qDim2
    linear_combination -3 * (q + qi) * hinv
  have htQ_lo : 4109 < 1000 * periodQ q qi := by
    rw [htQ_eq]
    have hcb : (2010895 : R) ^ 3 ≤ (1000000 * qDim2 q qi) ^ 3 :=
      pow_le_pow_of_le_nonneg (by norm_num) hs_lo 3
    have h1 : (1000000 : R) ^ 3 * (qDim2 q qi ^ 3 - 2 * qDim2 q qi) =
        (1000000 * qDim2 q qi) ^ 3 - 2 * (1000000 : R) ^ 2 * (1000000 * qDim2 q qi) := by ring
    nlinarith
  have htQ_hi : 1000 * periodQ q qi < 4110 := by
    rw [htQ_eq]
    have hcb : (1000000 * qDim2 q qi) ^ 3 ≤ (2010899 : R) ^ 3 :=
      pow_le_pow_of_le_nonneg hs_nonneg hs_hi 3
    have h1 : (1000000 : R) ^ 3 * (qDim2 q qi ^ 3 - 2 * qDim2 q qi) =
        (1000000 * qDim2 q qi) ^ 3 - 2 * (1000000 : R) ^ 2 * (1000000 * qDim2 q qi) := by ring
    nlinarith
  -- q^8 bracket
  have hq8_lo : 230 < 100 * q ^ 8 := by
    have hp8 : (1109978 : R) ^ 8 ≤ (1000000 * q) ^ 8 :=
      pow_le_pow_of_le_nonneg (by norm_num) hlo 8
    have hnum : (230 : R) * (1000000 : R) ^ 8 < 100 * (1109978 : R) ^ 8 := by norm_num
    have hsc : (1000000 : R) ^ 8 * (100 * q ^ 8) = 100 * (1000000 * q) ^ 8 := by ring
    rcases lt_or_ge 230 (100 * q ^ 8) with hok | hle
    · exact hok
    · have hbad : (1000000 : R) ^ 8 * (100 * q ^ 8) ≤ (1000000 : R) ^ 8 * 230 :=
        mul_le_mul_of_nonneg_left hle (by norm_num)
      linarith
  have hq8_hi : 100 * q ^ 8 < 231 := by
    have hp8 : (1000000 * q) ^ 8 ≤ (1109979 : R) ^ 8 :=
      pow_le_pow_of_le_nonneg (by linarith) hhi 8
    have hnum : 100 * (1109979 : R) ^ 8 < (231 : R) * (1000000 : R) ^ 8 := by norm_num
    have hsc : (1000000 : R) ^ 8 * (100 * q ^ 8) = 100 * (1000000 * q) ^ 8 := by ring
    rcases lt_or_ge (100 * q ^ 8) 231 with hok | hge
    · exact hok
    · have hbad : (1000000 : R) ^ 8 * 231 ≤ (1000000 : R) ^ 8 * (100 * q ^ 8) :=
        mul_le_mul_of_nonneg_left hge (by norm_num)
      linarith
  -- Hoefsmit collapsed s_Hecke = q^8 / (q^8 + 1) bracket: 696 < 1000 * sHecke < 698
  have hden_pos : 0 < q ^ 8 + 1 := by
    have : 0 < q ^ 8 := pow_pos_of_pos hqpos 8
    linarith
  have hsH_lo : 696 < 1000 * sHecke := by
    -- (q^8 + 1) * (1000 * sHecke - 696) = 304 * q^8 - 696 > 0 since 100 q^8 > 230
    have hpos : 0 < (q ^ 8 + 1) * (1000 * sHecke - 696) := by
      have hid : (q ^ 8 + 1) * (1000 * sHecke - 696) = 304 * q ^ 8 - 696 := by
        linear_combination 1000 * hcoll
      rw [hid]
      linarith
    rcases lt_or_ge 696 (1000 * sHecke) with hok | hle
    · exact hok
    · have hbad : (q ^ 8 + 1) * (1000 * sHecke - 696) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) (by linarith)
      linarith
  have hsH_hi : 1000 * sHecke < 698 := by
    -- (q^8 + 1) * (698 - 1000 * sHecke) = 698 - 302 * q^8 > 0 since 100 q^8 < 231 (302*231 = 69762 < 69800)
    have hpos : 0 < (q ^ 8 + 1) * (698 - 1000 * sHecke) := by
      have hid : (q ^ 8 + 1) * (698 - 1000 * sHecke) = 698 - 302 * q ^ 8 := by
        linear_combination -1000 * hcoll
      rw [hid]
      linarith
    rcases lt_or_ge (1000 * sHecke) 698 with hok | hge
    · exact hok
    · have hbad : (q ^ 8 + 1) * (698 - 1000 * sHecke) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) (by linarith)
      linarith
  exact ⟨htF_lo, htF_hi, htQ_lo, htQ_hi, hq8_lo, hq8_hi, hsH_lo, hsH_hi⟩

end PillarTwoF5Ordered

/-! ## §3. Honest `§3b-cond` Reading Boundary (`fake_retirements = 0`, Zero Global Instances) -/

section ConditionalCapstone

/-- **`§3b-cond` Reading Premise (`N20F5PeriodAndKoszulReadingPremise`, zero global instances):**
Explicitly isolates the minimal conditional readings that remain beyond our unconditional ring
theorems (`fake_retirements = 0`):
1. **`N20` Koszul/Pauli dimension reading (`hKoszulDim`):** single-mode exterior Hilbert dimension
   `1 + ε = 2` (equivalent to adopting the cited exclusion principle `N36` or `N18` unit slope);
2. **`F5` effective-period identification (`hPeriodMatch`):** identifying the effective Weinberg
   running period `L_IR + (44/109) L_UV` (cleared: `109 L_IR + 44 L_UV`) with the custodial
   bidoublet period `109 t_F = 109 [2]_q²` (beyond selecting `c = 1` inside `4 + c h²`). -/
structure N20F5PeriodAndKoszulReadingPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi ε LIR LUV : R) : Prop where
  hinv : q * qi = 1
  hq1 : 1 < q
  hTotality : 0 ≤ ε
  hKoszulDim : 1 + ε = 2
  hActiveLR : 0 < LUV
  hPeriodMatch : 109 * LIR + 44 * LUV = 109 * periodF q qi

/-- **Theorem 10 (`n20_f5_conditional_capstone`):**
Unified `§3b-cond` capstone over `N20F5PeriodAndKoszulReadingPremise` (`fake_retirements = 0`):
1. Uniquely locks `N20` statistics to the Koszul exterior value `ε = 1`, ensuring pole-free totality
   `slotFactor ε x qi m ≥ 1` for all `x ≥ 0, m : ℕ` and `N70`/`N32` deck-dual lock
   `bringDenBar q qi (2m + 1) = slotFactor ε (hParam q qi) qi m > 1`;
2. Locks the two-stage Weinberg running law directly onto the custodial `F5` period `t_F = [2]_q²`:
   `24 u₂ = 9 u_EM - 109 periodF q qi`;
3. Simultaneously resolves the single-desert `α_s` obstruction via `sm1Triangle u₁ u₂ u₃ = -571 L_UV < 0`
   and strict excess of the effective strong period `109(3 u_EM - 8 u₃) > 67(9 u_EM - 24 u₂)`. -/
theorem n20_f5_conditional_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi ε LIR LUV uU τIR τUV u1 u2 u3 uEM : R}
    (P : N20F5PeriodAndKoszulReadingPremise R q qi ε LIR LUV)
    (hLIR : LIR = 30 * τIR) (hLUV : LUV = 30 * τUV)
    (h1 : u1 = uU + 3 * τUV + 123 * τIR)
    (h2 : u2 = uU - 85 * τUV - 95 * τIR)
    (h3 : u3 = uU - 210 * τUV - 210 * τIR)
    (hEM : 3 * uEM = 5 * u1 + 3 * u2) :
    ε = 1 ∧
    (∀ x : R, 0 ≤ x → ∀ m : ℕ, 1 ≤ slotFactor ε x qi m) ∧
    (∀ m : ℕ, bringDenBar q qi (2 * m + 1) = slotFactor ε (hParam q qi) qi m ∧
      1 < bringDenBar q qi (2 * m + 1)) ∧
    24 * u2 = 9 * uEM - 109 * periodF q qi ∧
    sm1Triangle u1 u2 u3 < 0 ∧
    67 * (9 * uEM - 24 * u2) < 109 * (3 * uEM - 8 * u3) := by
  have hdich := n20_statistics_dichotomy_and_unique_koszul_lock P.hinv P.hq1
  have hε1 : ε = 1 := (hdich.2.2.2.2 ε).mp ⟨P.hTotality, P.hKoszulDim⟩
  have htot : ∀ x : R, 0 ≤ x → ∀ m : ℕ, 1 ≤ slotFactor ε x qi m := by
    intro x hx m
    exact (hdich.1 ε x P.hTotality hx m).1
  have hdeck : ∀ m : ℕ, bringDenBar q qi (2 * m + 1) = slotFactor ε (hParam q qi) qi m ∧
      1 < bringDenBar q qi (2 * m + 1) := by
    intro m
    rw [hε1]
    exact ⟨(n20_n70_n32_deck_dual_lock P.hinv m).1,
      (n20_totality_vs_n70_proton_pin_ceiling P.hinv P.hq1).1 m⟩
  have hts := f5_two_stage_lr_exact_period_inversion uU τIR τUV u1 u2 u3 uEM LIR LUV
    hLIR hLUV h1 h2 h3 hEM
  have hw_f5 : 24 * u2 = 9 * uEM - 109 * periodF q qi := by
    linear_combination hts.1 - P.hPeriodMatch
  have htri_neg : sm1Triangle u1 u2 u3 < 0 := by
    have hpos : 0 < 571 * LUV := by linarith [P.hActiveLR]
    linarith [hts.2.2.2.1]
  have hsep_gt : 67 * (9 * uEM - 24 * u2) < 109 * (3 * uEM - 8 * u3) := by
    have hpos : 0 < 2284 * LUV := by linarith [P.hActiveLR]
    linarith [hts.2.2.2.2.2.2]
  exact ⟨hε1, htot, hdeck, hw_f5, htri_neg, hsep_gt⟩

end ConditionalCapstone

end QOU.StandardModel.N20F5KoszulTotalityAndWeinbergPeriodRootBridge
