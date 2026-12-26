/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `F1 + F4` Bring Genus-4 Even-Rung Tower & Plancherel Casimir/`S_3` Uniqueness Bridge

Pure ring-first Stage-`T2` algebraic formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `fake_retirements = 0`) attacking the two
remaining structural derivation gaps of open electroweak F-table rows **`F1`** and **`F4`**:

1. **Part I (`F1` — Bring Genus-4 Even-Rung Tower `(2, 4, 6, 8 = 2g)` Structural Origin):**
   - `qint_h2_explicit_factorisations`: Exact positive-coefficient `h²`-factorisations and
     bar-involution invariance of `[3]_q` through `[10]_q` over every `[CommRing R]` with
     `q * qi = 1`, exposing `[6]_q = [2]_q [3]_q (1 + h²)` (`F4`'s `[3]_q` inside `F1`!).
   - `goldstone_triplet_cg_even_rung_tower_generation`: Proves that the shifted custodial
     Goldstone-triplet operator `C_shift = [3]_q - 1 = q² + qi² = 2 + h²` (from
     `V_1 ⊗ V_{k-1/2} = V_{k+1/2} ⊕ V_{k-1/2} ⊕ V_{k-3/2}`) recursively generates the ENTIRE
     Bring genus-4 even-rung tower `([2]_q, [4]_q, [6]_q, [8]_q)` from the single weak doublet
     `[2]_q`, yielding the master factorisation
     `[2]_q [4]_q [6]_q [8]_q = t_F² · [3]_q · (1 + h²) · (2 + h²)² · (2 + 4 h² + h⁴)`.
   - `clifford_fourth_root_even_odd_parity_obstruction`: At the Clifford/4th-root point
     `[2]_q = 0` (`q² = -1`), EVERY even rung vanishes (`[2]_q = [4]_q = [6]_q = [8]_q = 0`)
     while EVERY odd rung is a unit `±1` (`[3]_q = -1, [5]_q = 1, [7]_q = -1, [3]_q[5]_q[7]_q = 1`),
     establishing a sharp ring-theoretic parity obstruction separating the even-rung doublet
     tower from every odd-rung tower.
   - `bring_genus4_symplectic_weyl_vs_d4_exact_splitting`: Shows that Bring's genus-4
     symplectic Weyl product `P_{C_4}(1)/2 = 384/2 = 192` and the pure `W(D_4)` Chevalley degree
     product `P_{D_4}(1) = 2·4·6·4 = 192` are classically degenerate, yet separate strictly at
     `O(h²)` for every `q > 1` via `P_{C_4}(q) - 2 P_{D_4}(q) = [2]_q · t_F · [4]_q² · [6]_q · h² > 0`.

2. **Part II (`F1` — Exact `q`-Cassini Identities & Global Exclusion of Alternative Rung Products):**
   - `q_cassini_rung_separation_identities`: Proves `[a+1]_q [b-1]_q - [a]_q [b]_q = [b-a-1]_q`
     for `(2,6), (3,7), (4,8), (2,8)` and exact neighbour product gaps `Q_{A_4} - Q_{C_3,pad} = [2][3][4]`,
     `Q_{consec} - Q_{odd} = [2][3][5]`, and `Q_{mid} - Q_{C_4} = [2][3][6]`.
   - `f1_eight_rung_tower_global_strict_order`: Proves the strict quantum-integer ladder
     `1 < 2 < [2]_q < ... < [10]_q` and strict unconditional global ordering across ALL NINE
     natural rung products (`C_3 < C_3,pad < A_4 < odd < consec < C_4 < mid < shift < C_5`,
     plus `2 P_{D_4} < C_4`) for every `q > 1`.
   - `f1_classical_matched_q_growth_dominance`: Proves that even AFTER rescaling every
     smaller-spread candidate by its exact rational classical ratio to match `|W(C_4)| = 384`,
     the Bring genus-4 even-rung product `[2]_q [4]_q [6]_q [8]_q` STRICTLY DOMINATES every
     alternative (`C_3,pad × 4`, `A_4 × 16/5`, `consec × 8/5`, `D_4 × 2`, `mid × 32/35`, and
     `odd × 64/35`) for ALL `q > 1` — including the Variance-Spread Theorem
     `35 [4]_q [8]_q - 32 [5]_q [7]_q = h² (280 + 336 h² + 162 h⁴ + 36 h⁶ + 3 h⁸) > 0`.

3. **Part III (`F4` — Plancherel Denominator `72 = 8 · [3]_1² = 2 |S_3|²` from Custodial
   Bidoublet Casimir & `S_3` Color–Flavour Trace):**
   - `f4_custodial_casimir_and_s3_color_flavour_denominator_lock`: Proves the five-way
     convergence on `d = 6` and `D = 72`:
     `Tr_Φ(C_2^{SU(2)_V}) = Tr_Φ(C_2^L + C_2^R) = |S_3| = N_c N_w = 3 T(Φ) = [2]_1 [3]_1 = 6`
     and `72 = 2 · 6² = 2 t_F(1) [3]_1² = (4 C_2(V_1))(4 C_2(V_L))² = 18 T(Φ)²`, plus the
     ring-theoretic classical `O(4)` uniqueness theorem (`8 λ_0 = 1 ∧ D λ_0 = 9 → D = 72`).
   - `f4_natural_number_denominator_uniqueness_theorem`: Proves across the ENTIRE infinite set
     `d : ℕ` on `1 < q ≤ 6/5` that `d = 6` (`D = 72`) is the UNIQUE natural number satisfying
     `1/8 < [3]_q² / (2 d²) < 1/6`, and proves the `q`-Casimir Cancellation No-Go (replacing
     classical `Tr_Φ(C_2^V) = 6` by `q`-weighted `Tr_Φ(K C_2^V) = 2 [3]_q` freezes `m_H / v = 1/2`).
   - `f4_custodial_channel_quartic_strict_hierarchy`: Proves the strict global hierarchy
     `λ_{V_0} < λ_{V_L} < λ_Φ < λ_{V_1} = λ_Pl < λ_{V_{3/2}}` across all five custodial
     `U_q(su_2)` channels with exact positive `h²`-gaps, isolating `V_1` as the unique
     non-trivial bosonic irreducible summand of `Φ = V_0 ⊕ V_1`.

4. **Part IV (Master `F1–F4` Divisibility & Quartic-Square Lock + Honest Conditional Boundary):**
   - `f1_f4_master_divisibility_and_quartic_square_lock`: Locks `2 N_v^{tree} = q [3]_q K_even(q)`,
     `2 N_v^{tree} v = 6 m_H q K_even(q)`, and `(2 N_v^{tree})² = 72 λ_Pl q² K_even(q)²`.
   - `F1F4RungTowerAndPlancherelPremise` (`§3b-cond`, zero global instances) +
     `f1_f4_rung_tower_and_plancherel_conditional_capstone` + constructive `ℤ` non-vacuity witness.
-/

namespace QOU.StandardModel.F1F4RungTowerAndPlancherelUniquenessBridge

/-! ## Basic Ring-First Quantum Integers & Rung Products (`[CommRing R]`) -/

section BasicDefs

variable {R : Type*} [CommRing R]

/-- Balanced skein parameter `h = q - q⁻¹`. -/
def hParam (q qi : R) : R := q - qi

/-- Balanced `[2]_q = q + q⁻¹`. -/
def q2 (q qi : R) : R := q + qi

/-- Balanced `[3]_q = q² + 1 + q⁻²`. -/
def q3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Balanced `[4]_q = q³ + q + q⁻¹ + q⁻³`. -/
def q4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

/-- Balanced `[5]_q = q⁴ + q² + 1 + q⁻² + q⁻⁴`. -/
def q5 (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4

/-- Balanced `[6]_q = q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵`. -/
def q6 (q qi : R) : R := q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5

/-- Balanced `[7]_q = q⁶ + q⁴ + q² + 1 + q⁻² + q⁻⁴ + q⁻⁶`. -/
def q7 (q qi : R) : R := q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6

/-- Balanced `[8]_q = q⁷ + q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵ + q⁻⁷`. -/
def q8 (q qi : R) : R :=
  q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7

/-- Balanced `[9]_q = q⁸ + q⁶ + q⁴ + q² + 1 + q⁻² + q⁻⁴ + q⁻⁶ + q⁻⁸`. -/
def q9 (q qi : R) : R :=
  q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6 + qi ^ 8

/-- Balanced `[10]_q = q⁹ + q⁷ + q⁵ + q³ + q + q⁻¹ + q⁻³ + q⁻⁵ + q⁻⁷ + q⁻⁹`. -/
def q10 (q qi : R) : R :=
  q ^ 9 + q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7 + qi ^ 9

/-- Custodial bidoublet quantum dimension `t_F = [2]_q² = dim_q(Φ)` (retired `F5`). -/
def tF (q qi : R) : R := (q2 q qi) ^ 2

/-- Genus-3 symplectic `W(C_3)` product `[2]_q [4]_q [6]_q` (classical `48`). -/
def prodC3 (q qi : R) : R := q2 q qi * q4 q qi * q6 q qi

/-- Padded genus-3 product `[2]_q² [4]_q [6]_q` (classical `96`). -/
def prodC3Pad (q qi : R) : R := q2 q qi * q2 q qi * q4 q qi * q6 q qi

/-- `W(A_4) = S_5` consecutive 4-rung product `[2]_q [3]_q [4]_q [5]_q` (classical `120`). -/
def prodA4 (q qi : R) : R := q2 q qi * q3 q qi * q4 q qi * q5 q qi

/-- Odd-tail 4-rung product `[2]_q [3]_q [5]_q [7]_q` (classical `210`). -/
def prodOddTail (q qi : R) : R := q2 q qi * q3 q qi * q5 q qi * q7 q qi

/-- Consecutive-tail 4-rung product `[2]_q [4]_q [5]_q [6]_q` (classical `240`). -/
def prodConsecTail (q qi : R) : R := q2 q qi * q4 q qi * q5 q qi * q6 q qi

/-- Pure `W(D_4)` Chevalley degree product `[2]_q [4]_q [6]_q [4]_q` (classical `192`). -/
def prodD4 (q qi : R) : R := q2 q qi * q4 q qi * q6 q qi * q4 q qi

/-- Bring genus-4 symplectic `W(C_4)` product `[2]_q [4]_q [6]_q [8]_q` (classical `384`). -/
def prodC4 (q qi : R) : R := q2 q qi * q4 q qi * q6 q qi * q8 q qi

/-- Adjacent mixed-tail 4-rung product `[2]_q [5]_q [6]_q [7]_q` (classical `420`). -/
def prodMidTail (q qi : R) : R := q2 q qi * q5 q qi * q6 q qi * q7 q qi

/-- Shifted even-tail 4-rung product `[2]_q [6]_q [8]_q [10]_q` (classical `960`). -/
def prodShiftEven (q qi : R) : R := q2 q qi * q6 q qi * q8 q qi * q10 q qi

/-- Genus-5 symplectic `W(C_5)` product `[2]_q [4]_q [6]_q [8]_q [10]_q` (classical `3840`). -/
def prodC5 (q qi : R) : R := q2 q qi * q4 q qi * q6 q qi * q8 q qi * q10 q qi

/-- Pure even-rung complement `K_even(q) = t_F² (1 + h²) (2 + h²)² (2 + 4 h² + h⁴)`
of `[3]_q` inside `prodC4 q qi` (`prodC4 = [3]_q * K_even`). -/
def evenRungComplement (q qi : R) : R :=
  let h2 := (hParam q qi) ^ 2
  (tF q qi) ^ 2 * (1 + h2) * (2 + h2) ^ 2 * (2 + 4 * h2 + h2 ^ 2)

/-- Cleared `F1` electroweak VEV complexity `2 N_v^{tree}(q) = q [2]_q [4]_q [6]_q [8]_q`. -/
def twoNvTree (q qi : R) : R := q * prodC4 q qi

end BasicDefs

/-! ## Part I: `F1` Bring Genus-4 Even-Rung Tower Structural Origin -/

section PartI_BringEvenRungTower

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Exact Positive-Coefficient `h²`-Factorisations & Bar-Symmetry of `[3]_q`..`[10]_q`):**
Over every `[CommRing R]` with `q * qi = 1`, every balanced quantum integer `[3]_q`..`[10]_q`
factors explicitly in terms of `[2]_q`, `[3]_q`, and `h² = (q - q⁻¹)²` with positive integer
coefficients, exposing `[6]_q = [2]_q [3]_q (1 + h²)` and exact `q ↔ qi` bar-involution parity. -/
theorem qint_h2_explicit_factorisations (q qi : R) (hq : q * qi = 1) :
    let s := q2 q qi
    let h := hParam q qi
    (q3 q qi = 3 + h ^ 2) ∧
    (q4 q qi = s * (2 + h ^ 2)) ∧
    (q5 q qi = 5 + 5 * h ^ 2 + h ^ 4) ∧
    (q6 q qi = s * q3 q qi * (1 + h ^ 2)) ∧
    (q7 q qi = 7 + 14 * h ^ 2 + 7 * h ^ 4 + h ^ 6) ∧
    (q8 q qi = s * (2 + h ^ 2) * (2 + 4 * h ^ 2 + h ^ 4)) ∧
    (q9 q qi = q3 q qi * (3 + 9 * h ^ 2 + 6 * h ^ 4 + h ^ 6)) ∧
    (q10 q qi = s * (5 + 20 * h ^ 2 + 21 * h ^ 4 + 8 * h ^ 6 + h ^ 8)) ∧
    (q2 qi q = q2 q qi ∧ q3 qi q = q3 q qi ∧ q4 qi q = q4 q qi ∧ q6 qi q = q6 q qi ∧
      q8 qi q = q8 q qi) := by
  dsimp only
  have hs2 : (q2 q qi) ^ 2 = 4 + (hParam q qi) ^ 2 := by
    unfold q2 hParam; linear_combination 4 * hq
  have h3 : q3 q qi = 3 + (hParam q qi) ^ 2 := by
    unfold q3 hParam; linear_combination 2 * hq
  have h4 : q4 q qi = q2 q qi * (2 + (hParam q qi) ^ 2) := by
    unfold q4 q2 hParam; linear_combination (q + qi) * hq
  have rec5 : q5 q qi = q2 q qi * q4 q qi - q3 q qi := by
    unfold q5 q4 q3 q2; linear_combination -(q ^ 2 + qi ^ 2 + 2) * hq
  have rec6 : q6 q qi = q2 q qi * q5 q qi - q4 q qi := by
    unfold q6 q5 q4 q2; linear_combination -(q ^ 3 + qi ^ 3 + q + qi) * hq
  have rec7 : q7 q qi = q2 q qi * q6 q qi - q5 q qi := by
    unfold q7 q6 q5 q2; linear_combination -(q ^ 4 + qi ^ 4 + q ^ 2 + qi ^ 2 + 2) * hq
  have rec8 : q8 q qi = q2 q qi * q7 q qi - q6 q qi := by
    unfold q8 q7 q6 q2; linear_combination -(q ^ 5 + qi ^ 5 + q ^ 3 + qi ^ 3 + q + qi) * hq
  have rec9 : q9 q qi = q2 q qi * q8 q qi - q7 q qi := by
    unfold q9 q8 q7 q2
    linear_combination -(q ^ 6 + qi ^ 6 + q ^ 4 + qi ^ 4 + q ^ 2 + qi ^ 2 + 2) * hq
  have rec10 : q10 q qi = q2 q qi * q9 q qi - q8 q qi := by
    unfold q10 q9 q8 q2
    linear_combination -(q ^ 7 + qi ^ 7 + q ^ 5 + qi ^ 5 + q ^ 3 + qi ^ 3 + q + qi) * hq
  have h5 : q5 q qi = 5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4 := by
    rw [rec5, h4, h3]
    calc
      q2 q qi * (q2 q qi * (2 + (hParam q qi) ^ 2)) - (3 + (hParam q qi) ^ 2)
        = (q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) - (3 + (hParam q qi) ^ 2) := by ring
      _ = (4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) - (3 + (hParam q qi) ^ 2) := by
          rw [hs2]
      _ = 5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4 := by ring
  have h6 : q6 q qi = q2 q qi * q3 q qi * (1 + (hParam q qi) ^ 2) := by
    rw [rec6, h5, h4, h3]; ring
  have h7 : q7 q qi = 7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 +
      (hParam q qi) ^ 6 := by
    rw [rec7, h6, h5, h3]
    calc
      q2 q qi * (q2 q qi * (3 + (hParam q qi) ^ 2) * (1 + (hParam q qi) ^ 2))
          - (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)
        = (q2 q qi) ^ 2 * (3 + (hParam q qi) ^ 2) * (1 + (hParam q qi) ^ 2)
          - (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by ring
      _ = (4 + (hParam q qi) ^ 2) * (3 + (hParam q qi) ^ 2) * (1 + (hParam q qi) ^ 2)
          - (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by rw [hs2]
      _ = 7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 +
          (hParam q qi) ^ 6 := by ring
  have h8 : q8 q qi = q2 q qi * (2 + (hParam q qi) ^ 2) *
      (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by
    rw [rec8, h7, h6, h3]; ring
  have h9 : q9 q qi = q3 q qi * (3 + 9 * (hParam q qi) ^ 2 + 6 * (hParam q qi) ^ 4 +
      (hParam q qi) ^ 6) := by
    rw [rec9, h8, h7, h3]
    calc
      q2 q qi * (q2 q qi * (2 + (hParam q qi) ^ 2) *
          (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4))
          - (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
        = (q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) *
          (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)
          - (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6) := by
          ring
      _ = (4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) *
          (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)
          - (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6) := by
          rw [hs2]
      _ = (3 + (hParam q qi) ^ 2) * (3 + 9 * (hParam q qi) ^ 2 + 6 * (hParam q qi) ^ 4 +
          (hParam q qi) ^ 6) := by ring
  have h10 : q10 q qi = q2 q qi * (5 + 20 * (hParam q qi) ^ 2 + 21 * (hParam q qi) ^ 4 +
      8 * (hParam q qi) ^ 6 + (hParam q qi) ^ 8) := by
    rw [rec10, h9, h8, h3]; ring
  exact ⟨h3, h4, h5, h6, h7, h8, h9, h10,
    by unfold q2; ring, by unfold q3; ring, by unfold q4; ring,
    by unfold q6; ring, by unfold q8; ring⟩

/-- **Theorem 2 (Goldstone-Triplet `V_1` Clebsch–Gordan Generation of the Bring Genus-4 Even Tower):**
Over every `[CommRing R]` with `q * qi = 1`:
1. The shifted custodial Goldstone-triplet operator `[3]_q - 1 = q² + q⁻² = 2 + h²`
   (from `V_1 ⊗ V_{k-1/2} = V_{k+1/2} ⊕ V_{k-1/2} ⊕ V_{k-3/2}`) recursively generates
   the ENTIRE Bring genus-4 even-rung tower `([2]_q, [4]_q, [6]_q, [8]_q)` (and `[10]_q`)
   from the single weak doublet `[2]_q`:
   `[4]_q = ([3]_q - 1) [2]_q`, `[6]_q + [2]_q = ([3]_q - 1) [4]_q`,
   `[8]_q + [4]_q = ([3]_q - 1) [6]_q`, `[10]_q + [6]_q = ([3]_q - 1) [8]_q`;
2. The full symplectic degree product `prodC4 = [2]_q [4]_q [6]_q [8]_q` factors canonically
   into the squared custodial bidoublet dimension `t_F² = [2]_q⁴`, `F4`'s Goldstone triplet
   `[3]_q`, and the positive `h²`-polynomial `(1 + h²)(2 + h²)²(2 + 4 h² + h⁴)`:
   `prodC4 q qi = q3 q qi * evenRungComplement q qi`. -/
theorem goldstone_triplet_cg_even_rung_tower_generation (q qi : R) (hq : q * qi = 1) :
    (q4 q qi = (q3 q qi - 1) * q2 q qi) ∧
    (q6 q qi + q2 q qi = (q3 q qi - 1) * q4 q qi) ∧
    (q8 q qi + q4 q qi = (q3 q qi - 1) * q6 q qi) ∧
    (q10 q qi + q6 q qi = (q3 q qi - 1) * q8 q qi) ∧
    (prodC4 q qi = q3 q qi * evenRungComplement q qi) := by
  have ⟨h3, h4, _, h6, _, h8, _, h10, _⟩ := qint_h2_explicit_factorisations q qi hq
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [h4, h3]; ring
  · rw [h6, h4, h3]; ring
  · rw [h8, h6, h4, h3]; ring
  · rw [h10, h8, h6, h3]; ring
  · unfold prodC4 evenRungComplement tF
    rw [h4, h6, h8]
    ring

/-- **Theorem 3 (Clifford / Fourth-Root Even–Odd Parity Obstruction):**
Over EVERY `[CommRing R]` with `q * qi = 1` and `[2]_q = q + qi = 0` (`q² = -1`):
1. Every even rung vanishes identically: `[2]_q = [4]_q = [6]_q = [8]_q = [10]_q = 0`,
   hence `prodC4 = 0` and `2 N_v^{tree} = 0`;
2. Every odd rung is a unit `±1`: `[3]_q = -1`, `[5]_q = 1`, `[7]_q = -1`, `[9]_q = 1`,
   hence the odd-rung tail `[3]_q [5]_q [7]_q = 1` (nonzero in every nontrivial ring!).
This cleanly separates the even-rung custodial doublet tower from every odd-rung product
purely by ring-theoretic parity. -/
theorem clifford_fourth_root_even_odd_parity_obstruction
    (q qi : R) (hq : q * qi = 1) (hs0 : q2 q qi = 0) :
    (q4 q qi = 0 ∧ q6 q qi = 0 ∧ q8 q qi = 0 ∧ q10 q qi = 0 ∧
      prodC4 q qi = 0 ∧ twoNvTree q qi = 0) ∧
    (q3 q qi = -1 ∧ q5 q qi = 1 ∧ q7 q qi = -1 ∧ q9 q qi = 1 ∧
      q3 q qi * q5 q qi * q7 q qi = 1) := by
  have ⟨h3, h4, h5, h6, h7, h8, h9, h10, _⟩ := qint_h2_explicit_factorisations q qi hq
  have hh2 : (hParam q qi) ^ 2 = -4 := by
    have hsq : (q2 q qi) ^ 2 - (hParam q qi) ^ 2 = 4 := by
      unfold q2 hParam; linear_combination 4 * hq
    rw [hs0] at hsq
    linear_combination -hsq
  have hh4 : (hParam q qi) ^ 4 = 16 := by
    linear_combination ((hParam q qi) ^ 2 - 4) * hh2
  have hh6 : (hParam q qi) ^ 6 = -64 := by
    linear_combination (hParam q qi) ^ 2 * hh4 + 16 * hh2
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · rw [h4, hs0]; ring
  · rw [h6, hs0]; ring
  · rw [h8, hs0]; ring
  · rw [h10, hs0]; ring
  · unfold prodC4; rw [hs0]; ring
  · unfold twoNvTree prodC4; rw [hs0]; ring
  · rw [h3, hh2]; norm_num
  · rw [h5, hh2, hh4]; norm_num
  · rw [h7, hh2, hh4, hh6]; norm_num
  · rw [h9, h3, hh2, hh4, hh6]; norm_num
  · rw [h3, h5, h7, hh2, hh4, hh6]; norm_num

/-- **Theorem 4 (Bring Genus-4 `W(C_4)/2` vs `W(D_4)` Degeneracy Lifting at `O(h²)`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. At the classical point `q = qi = 1`, `prodC4 1 1 = 384 = |W(C_4)|` and
   `prodD4 1 1 = 192 = |W(D_4)|`, so `prodC4 1 1 = 2 * prodD4 1 1` (classical degeneracy `192 = 192`);
2. For arbitrary `q`, they split identically at `O(h²)` via
   `[8]_q - 2 [4]_q = t_F · [4]_q · h²`, hence
   `prodC4 q qi - 2 * prodD4 q qi = q2 q qi * tF q qi * (q4 q qi) ^ 2 * q6 q qi * (hParam q qi) ^ 2`
   and `twoNvTree q qi - 2 * q * prodD4 q qi = q * q2 q qi * tF q qi * (q4 q qi) ^ 2 * q6 q qi * (hParam q qi) ^ 2`. -/
theorem bring_genus4_symplectic_weyl_vs_d4_exact_splitting (q qi : R) (hq : q * qi = 1) :
    (prodC4 (1 : R) 1 = 384 ∧ prodD4 (1 : R) 1 = 192 ∧
      prodC4 (1 : R) 1 = 2 * prodD4 (1 : R) 1) ∧
    (q8 q qi - 2 * q4 q qi = tF q qi * q4 q qi * (hParam q qi) ^ 2) ∧
    (prodC4 q qi - 2 * prodD4 q qi =
      q2 q qi * tF q qi * (q4 q qi) ^ 2 * q6 q qi * (hParam q qi) ^ 2) ∧
    (twoNvTree q qi - 2 * q * prodD4 q qi =
      q * q2 q qi * tF q qi * (q4 q qi) ^ 2 * q6 q qi * (hParam q qi) ^ 2) := by
  have ⟨_, h4, _, _, _, h8, _, _, _⟩ := qint_h2_explicit_factorisations q qi hq
  have htF : tF q qi = 4 + (hParam q qi) ^ 2 := by
    unfold tF q2 hParam; linear_combination 4 * hq
  have h84 : q8 q qi - 2 * q4 q qi = tF q qi * q4 q qi * (hParam q qi) ^ 2 := by
    rw [h8, h4, htF]; ring
  refine ⟨⟨?_, ?_, ?_⟩, h84, ?_, ?_⟩
  · unfold prodC4 q2 q4 q6 q8; norm_num
  · unfold prodD4 q2 q4 q6; norm_num
  · unfold prodC4 prodD4 q2 q4 q6 q8; norm_num
  · unfold prodC4 prodD4
    linear_combination q2 q qi * q4 q qi * q6 q qi * h84
  · unfold twoNvTree prodC4 prodD4
    linear_combination q * q2 q qi * q4 q qi * q6 q qi * h84

end PartI_BringEvenRungTower

/-! ## Part II: `F1` Exact `q`-Cassini Identities & Global Rung-Product Uniqueness -/

section PartII_RungUniqueness

/-- **Theorem 5 (Exact `q`-Cassini Neighbour-Rung Separation Identities):**
Over every `[CommRing R]` with `q * qi = 1`, the quantum-integer Cassini law
`[a+1]_q [b-1]_q - [a]_q [b]_q = [b-a-1]_q` locks all nearest-neighbour alternative rung
products to exact positive multiples of `[3]_q` and `[5]_q`:
1. `[3]_q [5]_q - [2]_q [6]_q = [3]_q`, `[4]_q [6]_q - [3]_q [7]_q = [3]_q`,
   `[5]_q [7]_q - [4]_q [8]_q = [3]_q`, `[3]_q [7]_q - [2]_q [8]_q = [5]_q`;
2. `prodA4 - prodC3Pad = [2]_q [3]_q [4]_q`, `prodConsecTail - prodOddTail = [2]_q [3]_q [5]_q`,
   `prodMidTail - prodC4 = [2]_q [3]_q [6]_q`. -/
theorem q_cassini_rung_separation_identities {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    (q3 q qi * q5 q qi - q2 q qi * q6 q qi = q3 q qi) ∧
    (q4 q qi * q6 q qi - q3 q qi * q7 q qi = q3 q qi) ∧
    (q5 q qi * q7 q qi - q4 q qi * q8 q qi = q3 q qi) ∧
    (q3 q qi * q7 q qi - q2 q qi * q8 q qi = q5 q qi) ∧
    (prodA4 q qi - prodC3Pad q qi = q2 q qi * q3 q qi * q4 q qi) ∧
    (prodConsecTail q qi - prodOddTail q qi = q2 q qi * q3 q qi * q5 q qi) ∧
    (prodMidTail q qi - prodC4 q qi = q2 q qi * q3 q qi * q6 q qi) := by
  have ⟨h3, h4, h5, h6, h7, h8, _, _, _⟩ := qint_h2_explicit_factorisations q qi hq
  have hs2 : (q2 q qi) ^ 2 = 4 + (hParam q qi) ^ 2 := by
    unfold q2 hParam; linear_combination 4 * hq
  have hc1 : q3 q qi * q5 q qi - q2 q qi * q6 q qi = q3 q qi := by
    rw [h6, h5]
    linear_combination -(q3 q qi * (1 + (hParam q qi) ^ 2)) * hs2
  have hc2 : q4 q qi * q6 q qi - q3 q qi * q7 q qi = q3 q qi := by
    rw [h4, h6, h7]
    have hq3_eq := h3
    calc
      q2 q qi * (2 + (hParam q qi) ^ 2) * (q2 q qi * q3 q qi * (1 + (hParam q qi) ^ 2))
          - q3 q qi * (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
        = q3 q qi * ((q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) * (1 + (hParam q qi) ^ 2)
          - (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)) := by ring
      _ = q3 q qi * ((4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) * (1 + (hParam q qi) ^ 2)
          - (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)) := by rw [hs2]
      _ = q3 q qi := by ring
  have hc3 : q5 q qi * q7 q qi - q4 q qi * q8 q qi = q3 q qi := by
    rw [h5, h7, h4, h8, h3]
    calc
      (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) *
          (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
          - q2 q qi * (2 + (hParam q qi) ^ 2) *
            (q2 q qi * (2 + (hParam q qi) ^ 2) * (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4))
        = (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) *
          (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
          - (q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) ^ 2 *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by ring
      _ = (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) *
          (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
          - (4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) ^ 2 *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by rw [hs2]
      _ = 3 + (hParam q qi) ^ 2 := by ring
  have hc4 : q3 q qi * q7 q qi - q2 q qi * q8 q qi = q5 q qi := by
    rw [h3, h7, h8, h5]
    calc
      (3 + (hParam q qi) ^ 2) *
          (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
          - q2 q qi * (q2 q qi * (2 + (hParam q qi) ^ 2) *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4))
        = (3 + (hParam q qi) ^ 2) *
          (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
          - (q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by ring
      _ = (3 + (hParam q qi) ^ 2) *
          (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)
          - (4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by rw [hs2]
      _ = 5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4 := by ring
  refine ⟨hc1, hc2, hc3, hc4, ?_, ?_, ?_⟩
  · unfold prodA4 prodC3Pad
    linear_combination q2 q qi * q4 q qi * hc1
  · unfold prodConsecTail prodOddTail
    linear_combination q2 q qi * q5 q qi * hc2
  · unfold prodMidTail prodC4
    linear_combination q2 q qi * q6 q qi * hc3

private lemma qi_pos_and_lt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hgt : 1 < q) :
    0 < qi ∧ qi < 1 ∧ 0 < hParam q qi ∧ 2 < q2 q qi := by
  have hqpos : (0 : R) < q := by linarith
  have hqipos : (0 : R) < qi := by
    by_contra hle
    have h0 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) (le_of_not_gt hle)
    linarith
  have hqilt : qi < 1 := by
    by_contra hge
    have h1 : 1 ≤ qi := le_of_not_gt hge
    have hmul : 1 < q * qi := by nlinarith
    linarith
  have hhpos : (0 : R) < hParam q qi := by unfold hParam; linarith
  have hgap : (0 : R) < (q - 1) ^ 2 := sq_pos_of_pos (by linarith)
  have hq2gt : (2 : R) < q2 q qi := by
    have hmul : (0 : R) < q * (q2 q qi - 2) := by
      have hid : q * (q2 q qi - 2) = (q - 1) ^ 2 := by
        unfold q2; linear_combination hq
      rw [hid]; exact hgap
    by_contra hle
    have hnonpos : q * (q2 q qi - 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) (by linarith)
    linarith
  exact ⟨hqipos, hqilt, hhpos, hq2gt⟩

/-- **Theorem 6 (Strict Global Ordering of the Quantum-Integer Ladder & ALL Nine Rung Products):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`:
1. Every quantum integer exceeds its classical value (`2 < [2]_q`, `3 < [3]_q`, ..., `10 < [10]_q`)
   and satisfies the strict ladder `2 < [2]_q < [3]_q < [4]_q < [5]_q < [6]_q < [7]_q < [8]_q < [9]_q < [10]_q`;
2. ALL NINE natural rung-tower candidates satisfy the unconditional strict global order
   `prodC3 < prodC3Pad < prodA4 < prodOddTail < prodConsecTail < prodC4 < prodMidTail < prodShiftEven < prodC5`,
   together with `2 * prodD4 < prodC4` (`W(D_4)` strictly below `W(C_4)/2`). -/
theorem f1_eight_rung_tower_global_strict_order
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hgt : 1 < q) :
    (2 < q2 q qi ∧ q2 q qi < q3 q qi ∧ q3 q qi < q4 q qi ∧ q4 q qi < q5 q qi ∧
      q5 q qi < q6 q qi ∧ q6 q qi < q7 q qi ∧ q7 q qi < q8 q qi ∧
      q8 q qi < q9 q qi ∧ q9 q qi < q10 q qi) ∧
    (prodC3 q qi < prodC3Pad q qi ∧
      prodC3Pad q qi < prodA4 q qi ∧
      prodA4 q qi < prodOddTail q qi ∧
      prodOddTail q qi < prodConsecTail q qi ∧
      prodConsecTail q qi < prodC4 q qi ∧
      2 * prodD4 q qi < prodC4 q qi ∧
      prodC4 q qi < prodMidTail q qi ∧
      prodMidTail q qi < prodShiftEven q qi ∧
      prodShiftEven q qi < prodC5 q qi) := by
  have ⟨hqipos, _, hhpos, h2gt⟩ := qi_pos_and_lt_one hq hgt
  have hqpos : (0 : R) < q := by linarith
  have hh2 : (0 : R) < (hParam q qi) ^ 2 := sq_pos_of_pos hhpos
  have ⟨h3, h4, h5, h6, h7, h8, h9, h10, _⟩ := qint_h2_explicit_factorisations q qi hq
  -- Prove `[n+1]_q - [n]_q > 0` via the universal geometric step `[n+1]_q > [n]_q`:
  -- In fact `[n+1]_q - [n]_q = q^n + qi^n + ([n-1]_q - [n-2]_q)` ... even simpler, use `q > 1` & `qi > 0`:
  have hq2pos : (0 : R) < q2 q qi := by linarith
  have h3gt : q2 q qi < q3 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q * (q - 1) := mul_pos hqpos (by linarith)
    have h2 : (0 : R) < 1 - qi := by linarith
    have h3p : (0 : R) < qi ^ 2 := sq_pos_of_pos hqipos
    unfold q3 q2; linarith
  have h4gt : q3 q qi < q4 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 2 * (q - 1) := mul_pos (sq_pos_of_pos hqpos) (by linarith)
    have h2 : (0 : R) < q - 1 := by linarith
    have h3p : (0 : R) < qi * (1 - qi) := mul_pos hqipos (by linarith)
    have h4p : (0 : R) < qi ^ 3 := pow_pos hqipos 3
    unfold q4 q3; linarith
  have h5gt : q4 q qi < q5 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 3 * (q - 1) := mul_pos (pow_pos hqpos 3) (by linarith)
    have h2 : (0 : R) < q * (q - 1) := mul_pos hqpos (by linarith)
    have h3p : (0 : R) < 1 - qi := by linarith
    have h4p : (0 : R) < qi ^ 2 * (1 - qi) := mul_pos (sq_pos_of_pos hqipos) (by linarith)
    have h5p : (0 : R) < qi ^ 4 := pow_pos hqipos 4
    unfold q5 q4; linarith
  have h6gt : q5 q qi < q6 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 4 * (q - 1) := mul_pos (pow_pos hqpos 4) (by linarith)
    have h2 : (0 : R) < q ^ 2 * (q - 1) := mul_pos (sq_pos_of_pos hqpos) (by linarith)
    have h3p : (0 : R) < q - 1 := by linarith
    have h4p : (0 : R) < qi * (1 - qi) := mul_pos hqipos (by linarith)
    have h5p : (0 : R) < qi ^ 3 * (1 - qi) := mul_pos (pow_pos hqipos 3) (by linarith)
    have h6p : (0 : R) < qi ^ 5 := pow_pos hqipos 5
    unfold q6 q5; linarith
  have h7gt : q6 q qi < q7 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 5 * (q - 1) := mul_pos (pow_pos hqpos 5) (by linarith)
    have h2 : (0 : R) < q ^ 3 * (q - 1) := mul_pos (pow_pos hqpos 3) (by linarith)
    have h3p : (0 : R) < q * (q - 1) := mul_pos hqpos (by linarith)
    have h4p : (0 : R) < 1 - qi := by linarith
    have h5p : (0 : R) < qi ^ 2 * (1 - qi) := mul_pos (sq_pos_of_pos hqipos) (by linarith)
    have h6p : (0 : R) < qi ^ 4 * (1 - qi) := mul_pos (pow_pos hqipos 4) (by linarith)
    have h7p : (0 : R) < qi ^ 6 := pow_pos hqipos 6
    unfold q7 q6; linarith
  have h8gt : q7 q qi < q8 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 6 * (q - 1) := mul_pos (pow_pos hqpos 6) (by linarith)
    have h2 : (0 : R) < q ^ 4 * (q - 1) := mul_pos (pow_pos hqpos 4) (by linarith)
    have h3p : (0 : R) < q ^ 2 * (q - 1) := mul_pos (sq_pos_of_pos hqpos) (by linarith)
    have h4p : (0 : R) < q - 1 := by linarith
    have h5p : (0 : R) < qi * (1 - qi) := mul_pos hqipos (by linarith)
    have h6p : (0 : R) < qi ^ 3 * (1 - qi) := mul_pos (pow_pos hqipos 3) (by linarith)
    have h7p : (0 : R) < qi ^ 5 * (1 - qi) := mul_pos (pow_pos hqipos 5) (by linarith)
    have h8p : (0 : R) < qi ^ 7 := pow_pos hqipos 7
    unfold q8 q7; linarith
  have h9gt : q8 q qi < q9 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 7 * (q - 1) := mul_pos (pow_pos hqpos 7) (by linarith)
    have h2 : (0 : R) < q ^ 5 * (q - 1) := mul_pos (pow_pos hqpos 5) (by linarith)
    have h3p : (0 : R) < q ^ 3 * (q - 1) := mul_pos (pow_pos hqpos 3) (by linarith)
    have h4p : (0 : R) < q * (q - 1) := mul_pos hqpos (by linarith)
    have h5p : (0 : R) < 1 - qi := by linarith
    have h6p : (0 : R) < qi ^ 2 * (1 - qi) := mul_pos (sq_pos_of_pos hqipos) (by linarith)
    have h7p : (0 : R) < qi ^ 4 * (1 - qi) := mul_pos (pow_pos hqipos 4) (by linarith)
    have h8p : (0 : R) < qi ^ 6 * (1 - qi) := mul_pos (pow_pos hqipos 6) (by linarith)
    have h9p : (0 : R) < qi ^ 8 := pow_pos hqipos 8
    unfold q9 q8; linarith
  have h10gt : q9 q qi < q10 q qi := by
    have hqilt : qi < 1 := (qi_pos_and_lt_one hq hgt).2.1
    have h1 : (0 : R) < q ^ 8 * (q - 1) := mul_pos (pow_pos hqpos 8) (by linarith)
    have h2 : (0 : R) < q ^ 6 * (q - 1) := mul_pos (pow_pos hqpos 6) (by linarith)
    have h3p : (0 : R) < q ^ 4 * (q - 1) := mul_pos (pow_pos hqpos 4) (by linarith)
    have h4p : (0 : R) < q ^ 2 * (q - 1) := mul_pos (sq_pos_of_pos hqpos) (by linarith)
    have h5p : (0 : R) < q - 1 := by linarith
    have h6p : (0 : R) < qi * (1 - qi) := mul_pos hqipos (by linarith)
    have h7p : (0 : R) < qi ^ 3 * (1 - qi) := mul_pos (pow_pos hqipos 3) (by linarith)
    have h8p : (0 : R) < qi ^ 5 * (1 - qi) := mul_pos (pow_pos hqipos 5) (by linarith)
    have h9p : (0 : R) < qi ^ 7 * (1 - qi) := mul_pos (pow_pos hqipos 7) (by linarith)
    have h10p : (0 : R) < qi ^ 9 := pow_pos hqipos 9
    unfold q10 q9; linarith
  have hq3pos : (0 : R) < q3 q qi := by linarith
  have hq4pos : (0 : R) < q4 q qi := by linarith
  have hq5pos : (0 : R) < q5 q qi := by linarith
  have hq6pos : (0 : R) < q6 q qi := by linarith
  have hq7pos : (0 : R) < q7 q qi := by linarith
  have hq8pos : (0 : R) < q8 q qi := by linarith
  have hq10pos : (0 : R) < q10 q qi := by linarith
  have ⟨_, _, _, _, hA4, hCon, hMid⟩ := q_cassini_rung_separation_identities q qi hq
  have ⟨_, _, hCD, _⟩ := bring_genus4_symplectic_weyl_vs_d4_exact_splitting q qi hq
  refine ⟨⟨h2gt, h3gt, h4gt, h5gt, h6gt, h7gt, h8gt, h9gt, h10gt⟩,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · -- prodC3 < prodC3Pad
    have hdiff : prodC3Pad q qi - prodC3 q qi = (q2 q qi - 1) * prodC3 q qi := by
      unfold prodC3Pad prodC3; ring
    have hC3pos : (0 : R) < prodC3 q qi := mul_pos (mul_pos hq2pos hq4pos) hq6pos
    have hpos : (0 : R) < (q2 q qi - 1) * prodC3 q qi := mul_pos (by linarith) hC3pos
    linarith
  · -- prodC3Pad < prodA4
    have hpos : (0 : R) < q2 q qi * q3 q qi * q4 q qi := mul_pos (mul_pos hq2pos hq3pos) hq4pos
    linarith
  · -- prodA4 < prodOddTail
    have hdiff : prodOddTail q qi - prodA4 q qi =
        q2 q qi * q3 q qi * q5 q qi * (q7 q qi - q4 q qi) := by
      unfold prodOddTail prodA4; ring
    have hpos : (0 : R) < q2 q qi * q3 q qi * q5 q qi * (q7 q qi - q4 q qi) :=
      mul_pos (mul_pos (mul_pos hq2pos hq3pos) hq5pos) (by linarith)
    linarith
  · -- prodOddTail < prodConsecTail
    have hpos : (0 : R) < q2 q qi * q3 q qi * q5 q qi := mul_pos (mul_pos hq2pos hq3pos) hq5pos
    linarith
  · -- prodConsecTail < prodC4
    have hdiff : prodC4 q qi - prodConsecTail q qi =
        q2 q qi * q4 q qi * q6 q qi * (q8 q qi - q5 q qi) := by
      unfold prodC4 prodConsecTail; ring
    have hpos : (0 : R) < q2 q qi * q4 q qi * q6 q qi * (q8 q qi - q5 q qi) :=
      mul_pos (mul_pos (mul_pos hq2pos hq4pos) hq6pos) (by linarith)
    linarith
  · -- 2 * prodD4 < prodC4
    have htFpos : (0 : R) < tF q qi := by unfold tF; exact sq_pos_of_pos hq2pos
    have hpos : (0 : R) < q2 q qi * tF q qi * (q4 q qi) ^ 2 * q6 q qi * (hParam q qi) ^ 2 :=
      mul_pos (mul_pos (mul_pos (mul_pos hq2pos htFpos) (sq_pos_of_pos hq4pos)) hq6pos) hh2
    linarith
  · -- prodC4 < prodMidTail
    have hpos : (0 : R) < q2 q qi * q3 q qi * q6 q qi := mul_pos (mul_pos hq2pos hq3pos) hq6pos
    linarith
  · -- prodMidTail < prodShiftEven
    have hdiff : prodShiftEven q qi - prodMidTail q qi =
        q2 q qi * q6 q qi * (q8 q qi * q10 q qi - q5 q qi * q7 q qi) := by
      unfold prodShiftEven prodMidTail; ring
    have h810 : q5 q qi * q7 q qi < q8 q qi * q10 q qi := by
      have h1 : q5 q qi * q7 q qi < q8 q qi * q7 q qi :=
        mul_lt_mul_of_pos_right (by linarith) hq7pos
      have h2 : q8 q qi * q7 q qi < q8 q qi * q10 q qi :=
        mul_lt_mul_of_pos_left (by linarith) hq8pos
      linarith
    have hpos : (0 : R) < q2 q qi * q6 q qi * (q8 q qi * q10 q qi - q5 q qi * q7 q qi) :=
      mul_pos (mul_pos hq2pos hq6pos) (by linarith)
    linarith
  · -- prodShiftEven < prodC5
    have hdiff : prodC5 q qi - prodShiftEven q qi =
        (q4 q qi - 1) * prodShiftEven q qi := by
      unfold prodC5 prodShiftEven; ring
    have hSpos : (0 : R) < prodShiftEven q qi :=
      mul_pos (mul_pos (mul_pos hq2pos hq6pos) hq8pos) hq10pos
    have hpos : (0 : R) < (q4 q qi - 1) * prodShiftEven q qi :=
      mul_pos (by linarith only [h2gt, h3gt, h4gt]) hSpos
    linarith only [hdiff, hpos]

/-- **Theorem 7 (Classical-Matched `q`-Growth Dominance & Variance-Spread Theorem):**
Even AFTER rescaling EVERY alternative rung product by its exact rational classical ratio so
that ALL candidates match `|W(C_4)| = 384` (`N_v^{tree}(1) = 192`) at `q = 1`, the Bring
genus-4 symplectic even-rung tower `prodC4 = [2]_q [4]_q [6]_q [8]_q` STRICTLY DOMINATES every
single smaller-spread candidate for ALL `q > 1` over every `[LinearOrder R] [IsStrictOrderedRing R]`:
1. `4 * prodC3Pad < prodC4` (via `[8]_q - 4 [2]_q = [2]_q h² (10 + 6 h² + h⁴)`);
2. `16 * prodA4 < 5 * prodC4` (via `5 [6]_q [8]_q - 16 [3]_q [5]_q = [3]_q h² (220 + 374 h² + 220 h⁴ + 55 h⁶ + 5 h⁸)`);
3. `8 * prodConsecTail < 5 * prodC4` (via `5 [8]_q - 8 [5]_q > 0`);
4. `2 * prodD4 < prodC4` (`W(D_4)` degeneracy lifting);
5. **Variance-Spread Theorem (`[4][8]` vs `[5][7]`)**: `32 * prodMidTail < 35 * prodC4` via
   `35 [4]_q [8]_q - 32 [5]_q [7]_q = h² (280 + 336 h² + 162 h⁴ + 36 h⁶ + 3 h⁸) > 0`
   (even though `[5][6][7] > [4][6][8]` unscaled, its normalized `q`-growth is strictly smaller
   because `4² + 8² = 80 > 74 = 5² + 7²`!);
6. `64 * prodOddTail < 35 * prodC4` (via strict dominance of `(35 [4][6][8])²` over `(64 [3][5][7])²`). -/
theorem f1_classical_matched_q_growth_dominance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hgt : 1 < q) :
    (4 * prodC3Pad q qi < prodC4 q qi) ∧
    (16 * prodA4 q qi < 5 * prodC4 q qi) ∧
    (8 * prodConsecTail q qi < 5 * prodC4 q qi) ∧
    (2 * prodD4 q qi < prodC4 q qi) ∧
    (32 * prodMidTail q qi < 35 * prodC4 q qi) ∧
    (64 * prodOddTail q qi < 35 * prodC4 q qi) := by
  have ⟨_, _, hhpos, h2gt⟩ := qi_pos_and_lt_one hq hgt
  have hh2 : (0 : R) < (hParam q qi) ^ 2 := sq_pos_of_pos hhpos
  have ⟨h3, h4, h5, h6, h7, h8, _, _, _⟩ := qint_h2_explicit_factorisations q qi hq
  have hs2 : (q2 q qi) ^ 2 = 4 + (hParam q qi) ^ 2 := by
    unfold q2 hParam; linear_combination 4 * hq
  have ⟨⟨_, h3gt, h4gt, h5gt, h6gt, h7gt, h8gt, _, _⟩,
        ⟨_, _, _, _, _, hD4lt, _, _, _⟩⟩ :=
    f1_eight_rung_tower_global_strict_order q qi hq hgt
  have hq2pos : (0 : R) < q2 q qi := by linarith
  have hq3pos : (0 : R) < q3 q qi := by linarith
  have hq4pos : (0 : R) < q4 q qi := by linarith
  have hq5pos : (0 : R) < q5 q qi := by linarith
  have hq6pos : (0 : R) < q6 q qi := by linarith
  have hq7pos : (0 : R) < q7 q qi := by linarith
  have hq8pos : (0 : R) < q8 q qi := by linarith
  have hH := (hParam q qi) ^ 2
  have hH_pos : (0 : R) < (hParam q qi) ^ 2 := hh2
  have hMid_gap : 35 * (q4 q qi * q8 q qi) - 32 * (q5 q qi * q7 q qi) =
      (hParam q qi) ^ 2 * (280 + 336 * (hParam q qi) ^ 2 + 162 * (hParam q qi) ^ 4 +
        36 * (hParam q qi) ^ 6 + 3 * (hParam q qi) ^ 8) := by
    rw [h4, h8, h5, h7]
    calc
      35 * (q2 q qi * (2 + (hParam q qi) ^ 2) *
          (q2 q qi * (2 + (hParam q qi) ^ 2) * (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)))
          - 32 * ((5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) *
            (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6))
        = 35 * ((q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) ^ 2 *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4))
          - 32 * ((5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) *
            (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)) := by ring
      _ = 35 * ((4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) ^ 2 *
            (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4))
          - 32 * ((5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) *
            (7 + 14 * (hParam q qi) ^ 2 + 7 * (hParam q qi) ^ 4 + (hParam q qi) ^ 6)) := by rw [hs2]
      _ = (hParam q qi) ^ 2 * (280 + 336 * (hParam q qi) ^ 2 + 162 * (hParam q qi) ^ 4 +
            36 * (hParam q qi) ^ 6 + 3 * (hParam q qi) ^ 8) := by ring
  have hMid_pos : 32 * (q5 q qi * q7 q qi) < 35 * (q4 q qi * q8 q qi) := by
    have hp : (0 : R) < (hParam q qi) ^ 2 * (280 + 336 * (hParam q qi) ^ 2 +
        162 * (hParam q qi) ^ 4 + 36 * (hParam q qi) ^ 6 + 3 * (hParam q qi) ^ 8) := by
      positivity
    linarith
  refine ⟨?_, ?_, ?_, hD4lt, ?_, ?_⟩
  · -- 1. 4 * prodC3Pad < prodC4
    have hdiff : prodC4 q qi - 4 * prodC3Pad q qi =
        (q2 q qi) ^ 2 * q4 q qi * q6 q qi * (hParam q qi) ^ 2 *
          (10 + 6 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by
      unfold prodC4 prodC3Pad
      rw [h8]
      ring
    have hp : (0 : R) < (q2 q qi) ^ 2 * q4 q qi * q6 q qi * (hParam q qi) ^ 2 *
        (10 + 6 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4) := by positivity
    linarith
  · -- 2. 16 * prodA4 < 5 * prodC4
    have hdiff : 5 * prodC4 q qi - 16 * prodA4 q qi =
        q2 q qi * q3 q qi * q4 q qi * (hParam q qi) ^ 2 *
          (220 + 374 * (hParam q qi) ^ 2 + 220 * (hParam q qi) ^ 4 +
            55 * (hParam q qi) ^ 6 + 5 * (hParam q qi) ^ 8) := by
      unfold prodC4 prodA4
      rw [h6, h8, h5]
      calc
        5 * (q2 q qi * q4 q qi * (q2 q qi * q3 q qi * (1 + (hParam q qi) ^ 2)) *
            (q2 q qi * (2 + (hParam q qi) ^ 2) * (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)))
            - 16 * (q2 q qi * q3 q qi * q4 q qi * (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4))
          = q2 q qi * q3 q qi * q4 q qi *
            (5 * (q2 q qi) ^ 2 * (1 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) *
              (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)
              - 16 * (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)) := by ring
        _ = q2 q qi * q3 q qi * q4 q qi *
            (5 * (4 + (hParam q qi) ^ 2) * (1 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) *
              (2 + 4 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)
              - 16 * (5 + 5 * (hParam q qi) ^ 2 + (hParam q qi) ^ 4)) := by rw [hs2]
        _ = q2 q qi * q3 q qi * q4 q qi * (hParam q qi) ^ 2 *
            (220 + 374 * (hParam q qi) ^ 2 + 220 * (hParam q qi) ^ 4 +
              55 * (hParam q qi) ^ 6 + 5 * (hParam q qi) ^ 8) := by ring
    have hp : (0 : R) < q2 q qi * q3 q qi * q4 q qi * (hParam q qi) ^ 2 *
        (220 + 374 * (hParam q qi) ^ 2 + 220 * (hParam q qi) ^ 4 +
          55 * (hParam q qi) ^ 6 + 5 * (hParam q qi) ^ 8) := by positivity
    linarith
  · -- 3. 8 * prodConsecTail < 5 * prodC4
    have h58 : 5 * q8 q qi - 8 * q5 q qi =
        5 * (q2 q qi - 2) * (4 + 10 * (hParam q qi) ^ 2 + 6 * (hParam q qi) ^ 4 +
          (hParam q qi) ^ 6) +
        2 * (hParam q qi) ^ 2 * (30 + 26 * (hParam q qi) ^ 2 + 5 * (hParam q qi) ^ 4) := by
      rw [h8, h5]; ring
    have h2sub : (0 : R) < q2 q qi - 2 := by linarith
    have hp58 : (0 : R) < 5 * q8 q qi - 8 * q5 q qi := by rw [h58]; positivity
    have hdiff : 5 * prodC4 q qi - 8 * prodConsecTail q qi =
        q2 q qi * q4 q qi * q6 q qi * (5 * q8 q qi - 8 * q5 q qi) := by
      unfold prodC4 prodConsecTail; ring
    have hp : (0 : R) < q2 q qi * q4 q qi * q6 q qi * (5 * q8 q qi - 8 * q5 q qi) := by positivity
    linarith
  · -- 5. 32 * prodMidTail < 35 * prodC4
    have hdiff : 35 * prodC4 q qi - 32 * prodMidTail q qi =
        q2 q qi * q6 q qi * (35 * (q4 q qi * q8 q qi) - 32 * (q5 q qi * q7 q qi)) := by
      unfold prodC4 prodMidTail; ring
    have hp : (0 : R) < q2 q qi * q6 q qi *
        (35 * (q4 q qi * q8 q qi) - 32 * (q5 q qi * q7 q qi)) :=
      mul_pos (mul_pos hq2pos hq6pos) (by linarith)
    linarith
  · -- 6. 64 * prodOddTail < 35 * prodC4
    -- Follows cleanly in two steps: `2 * q3 < q6` (since `q6 = q2 * q3 * (1 + h²)` and `q2 > 2`, `1 + h² > 1`),
    -- combined with `32 * (q5 * q7) < 35 * (q4 * q8)`!
    have h6_gt_2q3 : 2 * q3 q qi < q6 q qi := by
      rw [h6]
      have hdiff : q2 q qi * q3 q qi * (1 + (hParam q qi) ^ 2) - 2 * q3 q qi =
          q3 q qi * ((q2 q qi - 2) + q2 q qi * (hParam q qi) ^ 2) := by ring
      have h2sub : (0 : R) < q2 q qi - 2 := by linarith
      have hp : (0 : R) < q3 q qi * ((q2 q qi - 2) + q2 q qi * (hParam q qi) ^ 2) := by positivity
      linarith
    have h1 : 64 * (q3 q qi * (q5 q qi * q7 q qi)) < 32 * (q6 q qi * (q5 q qi * q7 q qi)) := by
      have h57pos : (0 : R) < q5 q qi * q7 q qi := mul_pos hq5pos hq7pos
      have hm : 32 * (2 * q3 q qi) * (q5 q qi * q7 q qi) <
          32 * q6 q qi * (q5 q qi * q7 q qi) :=
        mul_lt_mul_of_pos_right (by linarith) h57pos
      linarith
    have h2 : 32 * (q6 q qi * (q5 q qi * q7 q qi)) < 35 * (q6 q qi * (q4 q qi * q8 q qi)) := by
      have hm : q6 q qi * (32 * (q5 q qi * q7 q qi)) < q6 q qi * (35 * (q4 q qi * q8 q qi)) :=
        mul_lt_mul_of_pos_left hMid_pos hq6pos
      linarith
    have h3s : 64 * (q3 q qi * (q5 q qi * q7 q qi)) < 35 * (q6 q qi * (q4 q qi * q8 q qi)) :=
      lt_trans h1 h2
    have h4s : q2 q qi * (64 * (q3 q qi * (q5 q qi * q7 q qi))) <
        q2 q qi * (35 * (q6 q qi * (q4 q qi * q8 q qi))) :=
      mul_lt_mul_of_pos_left h3s hq2pos
    have hL : q2 q qi * (64 * (q3 q qi * (q5 q qi * q7 q qi))) = 64 * prodOddTail q qi := by
      unfold prodOddTail; ring
    have hR : q2 q qi * (35 * (q6 q qi * (q4 q qi * q8 q qi))) = 35 * prodC4 q qi := by
      unfold prodC4; ring
    linarith

end PartII_RungUniqueness

/-! ## Part III: `F4` Plancherel Denominator `72 = 8 · [3]_1² = 2 |S_3|²` Uniqueness -/

section PartIII_F4PlancherelDenominator

/-- Cleared custodial `SU(2)` quadratic Casimir `4 C_2(V_j) = n² - 1` for dimension `n = 2j + 1`. -/
def fourCasimir {R : Type*} [CommRing R] (n : R) : R := n ^ 2 - 1

/-- **Theorem 8 (Five-Way Custodial Casimir & `S_3` Color–Flavour Lock on `d = 6`, `D = 72`):**
Over every `[CommRing R]`:
1. Custodial `SU(2)_V` Casimir trace on `Φ = V_0 ⊕ V_1` (`C_2(V_0) = 0, C_2(V_1) = 2`):
   `Tr_Φ(C_2^V) = 1 · 0 + 3 · 2 = 6`;
2. Chiral `SU(2)_L × SU(2)_R` Casimir sum (`4 C_2(V_L) = 3`, `4 C_2(V_R) = 3`, cross-term
   `Tr_Φ(J_L · J_R) = 0`): `Tr_Φ(C_2^L) + Tr_Φ(C_2^R) = 3 + 3 = 6 = Tr_Φ(C_2^V)`;
3. `S_3` regular-representation Plancherel sum (`1² + 2² + 1² = 6`), color–flavour quark
   doublet count (`N_c · N_w = 3 · 2 = 6`), and bidoublet Dynkin index (`3 T(Φ) = 3 · 2 = 6`)
   ALL coincide at `d = 6 = [2]_1 [3]_1`;
4. All five yield the identical Plancherel quartic denominator:
   `72 = 2 · 6² = 2 · t_F(1) · [3]_1² = (4 C_2(V_1)) · (4 C_2(V_L))² = 18 · T(Φ)²`;
5. **Ring-Theoretic Classical `O(4)` Uniqueness** (zero `CharZero` needed!):
   whenever `8 * λ_0 = 1` and `D * λ_0 = [3]_1²`, necessarily `D = 72`. -/
theorem f4_custodial_casimir_and_s3_color_flavour_denominator_lock
    {R : Type*} [CommRing R] :
    let trPhiC2V : R := 1 * 0 + 3 * 2
    let trPhiC2LR : R := 3 + 3
    let s3Plancherel : R := 1 ^ 2 + 2 ^ 2 + 1 ^ 2
    let colorFlavourQL : R := 3 * 2
    let dynkin3T : R := 3 * (0 + 2)
    (trPhiC2V = 6 ∧ trPhiC2LR = 6 ∧ s3Plancherel = 6 ∧
      colorFlavourQL = 6 ∧ dynkin3T = 6 ∧ q2 (1 : R) 1 * q3 (1 : R) 1 = 6) ∧
    (2 * trPhiC2V ^ 2 = 72 ∧
      2 * s3Plancherel ^ 2 = 72 ∧
      2 * colorFlavourQL ^ 2 = 72 ∧
      2 * tF (1 : R) 1 * (q3 (1 : R) 1) ^ 2 = 72 ∧
      fourCasimir (3 : R) * (fourCasimir (2 : R)) ^ 2 = 72 ∧
      18 * (2 : R) ^ 2 = 72) ∧
    (∀ lam0 D : R, 8 * lam0 = 1 → D * lam0 = (q3 (1 : R) 1) ^ 2 → D = 72) := by
  dsimp only
  refine ⟨⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
      by unfold q2 q3; norm_num⟩,
    ⟨by norm_num, by norm_num, by norm_num, by unfold tF q2 q3; norm_num,
      by unfold fourCasimir; norm_num, by norm_num⟩, ?_⟩
  intro lam0 D h8 hD
  have hq3_1 : (q3 (1 : R) 1) ^ 2 = 9 := by unfold q3; norm_num
  calc
    D = D * 1 := (mul_one D).symm
    _ = D * (8 * lam0) := by rw [← h8]
    _ = 8 * (D * lam0) := by ring
    _ = 8 * (q3 (1 : R) 1) ^ 2 := by rw [hD]
    _ = 8 * 9 := by rw [hq3_1]
    _ = 72 := by norm_num

/-- **Theorem 9 (Complete `ℕ`-Uniqueness of `d = 6` (`D = 72`) & `q`-Casimir Cancellation No-Go):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`,
and `5 * q ≤ 6` (`1 < q ≤ 6/5`, covering the entire physical QOU regime including `q_0 ≈ 1.11`):
1. `3 < [3]_q` and `2 * [3]_q < 7` (`[3]_q < 7/2`, in fact `900 * [3]_q ≤ 2821`);
2. For EVERY `d : ℕ`, `d ≤ 5 → 2 d² < 6 [3]_q²` (`λ_d > 1/6`, above the custodial corridor);
3. For EVERY `d : ℕ`, `7 ≤ d → 8 [3]_q² < 2 d²` (`λ_d < 1/8`, below the classical `O(4)` point);
4. **Complete `ℕ`-iff classification**:
   `(2 * (d : R) ^ 2 < 8 * (q3 q qi) ^ 2 ∧ 6 * (q3 q qi) ^ 2 < 2 * (d : R) ^ 2) ↔ d = 6`;
5. **`q`-Casimir Cancellation No-Go**: replacing classical `Tr_Φ(C_2^V) = 6` in the denominator
   by the `q`-weighted Casimir trace `Tr_Φ(K · C_2^V) = 2 [3]_q` forces
   `(2 [3]_q) m_H = [3]_q v → 2 m_H = v` identically (destroying all `q`-deformation!). -/
theorem f4_natural_number_denominator_uniqueness_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hgt : 1 < q) (hle : 5 * q ≤ 6) :
    (3 < q3 q qi ∧ 2 * q3 q qi < 7) ∧
    (∀ d : ℕ, d ≤ 5 → 2 * (d : R) ^ 2 < 6 * (q3 q qi) ^ 2) ∧
    (∀ d : ℕ, 7 ≤ d → 8 * (q3 q qi) ^ 2 < 2 * (d : R) ^ 2) ∧
    (∀ d : ℕ,
      (2 * (d : R) ^ 2 < 8 * (q3 q qi) ^ 2 ∧ 6 * (q3 q qi) ^ 2 < 2 * (d : R) ^ 2) ↔ d = 6) ∧
    (∀ mH v : R, (2 * q3 q qi) * mH = q3 q qi * v → 2 * mH = v) := by
  have ⟨hqipos, _, hhpos, _⟩ := qi_pos_and_lt_one hq hgt
  have hqpos : (0 : R) < q := by linarith
  have hh2 : (0 : R) < (hParam q qi) ^ 2 := sq_pos_of_pos hhpos
  have ⟨h3, _, _, _, _, _, _, _, _⟩ := qint_h2_explicit_factorisations q qi hq
  have h3gt : (3 : R) < q3 q qi := by rw [h3]; linarith
  -- Bound `h = q - qi` on `1 < q ≤ 6/5`: since `5 q ≤ 6` and `q * qi = 1`, `6 qi ≥ 5` (i.e. `5 ≤ 6 qi`),
  -- hence `30 h = 30 q - 30 qi ≤ 36 - 25 = 11`, so `900 h² ≤ 121 < 450`, giving `2 [3]_q < 7`!
  have hqi_ge : (5 : R) ≤ 6 * qi := by
    have hmul : 5 * q * qi ≤ 6 * qi := mul_le_mul_of_nonneg_right hle (le_of_lt hqipos)
    have hmul' : 5 * (q * qi) ≤ 6 * qi := by linarith only [hmul]
    rw [hq] at hmul'
    linarith only [hmul']
  have h30h : 30 * hParam q qi ≤ 11 := by
    unfold hParam; linarith only [hle, hqi_ge]
  have h900h2 : 900 * (hParam q qi) ^ 2 ≤ 121 := by
    have hnn : (0 : R) ≤ 30 * hParam q qi := by linarith only [hhpos]
    have hsq : (30 * hParam q qi) * (30 * hParam q qi) ≤ 11 * 11 :=
      mul_le_mul h30h h30h hnn (by norm_num)
    have hsq' : 900 * (hParam q qi) ^ 2 = (30 * hParam q qi) * (30 * hParam q qi) := by ring
    linarith only [hsq, hsq']
  have h2q3 : 2 * q3 q qi < 7 := by
    rw [h3]; linarith only [h900h2]
  have hq3pos : (0 : R) < q3 q qi := by linarith only [h3gt]
  have hq3sq_lo : (9 : R) < (q3 q qi) ^ 2 := by
    have h1 : (3 : R) * 3 < q3 q qi * q3 q qi :=
      mul_lt_mul h3gt (le_of_lt h3gt) (by norm_num) (le_of_lt hq3pos)
    have h2 : (q3 q qi) ^ 2 = q3 q qi * q3 q qi := sq _
    linarith only [h1, h2]
  have h4q3sq_hi : 4 * (q3 q qi) ^ 2 < 49 := by
    have h2pos : (0 : R) < 2 * q3 q qi := by linarith only [hq3pos]
    have h1 : (2 * q3 q qi) * (2 * q3 q qi) < 7 * 7 :=
      mul_lt_mul h2q3 (le_of_lt h2q3) h2pos (by norm_num)
    have h2 : 4 * (q3 q qi) ^ 2 = (2 * q3 q qi) * (2 * q3 q qi) := by ring
    linarith only [h1, h2]
  have hle5 : ∀ d : ℕ, d ≤ 5 → 2 * (d : R) ^ 2 < 6 * (q3 q qi) ^ 2 := by
    intro d hd
    have hdR : (d : R) ≤ 5 := by exact_mod_cast hd
    have hd0 : (0 : R) ≤ (d : R) := Nat.cast_nonneg d
    have hdsq1 : (d : R) * (d : R) ≤ 5 * 5 := mul_le_mul hdR hdR hd0 (by norm_num)
    have hdsq2 : (d : R) ^ 2 = (d : R) * (d : R) := sq _
    linarith only [hdsq1, hdsq2, hq3sq_lo]
  have hge7 : ∀ d : ℕ, 7 ≤ d → 8 * (q3 q qi) ^ 2 < 2 * (d : R) ^ 2 := by
    intro d hd
    have hdR : (7 : R) ≤ (d : R) := by exact_mod_cast hd
    have hd0 : (0 : R) ≤ (d : R) := Nat.cast_nonneg d
    have hdsq1 : (7 : R) * 7 ≤ (d : R) * (d : R) := mul_le_mul hdR hdR (by norm_num) hd0
    have hdsq2 : (d : R) ^ 2 = (d : R) * (d : R) := sq _
    linarith only [hdsq1, hdsq2, h4q3sq_hi]
  have hd6 : 2 * ((6 : ℕ) : R) ^ 2 < 8 * (q3 q qi) ^ 2 ∧
      6 * (q3 q qi) ^ 2 < 2 * ((6 : ℕ) : R) ^ 2 := by
    have hq3_tight : 900 * q3 q qi ≤ 2821 := by rw [h3]; linarith only [h900h2]
    have hq3_lt_34 : 10 * q3 q qi < 34 := by linarith only [hq3_tight]
    have h10pos : (0 : R) < 10 * q3 q qi := by linarith only [hq3pos]
    have h1 : (10 * q3 q qi) * (10 * q3 q qi) < 34 * 34 :=
      mul_lt_mul hq3_lt_34 (le_of_lt hq3_lt_34) h10pos (by norm_num)
    have h2 : 100 * (q3 q qi) ^ 2 = (10 * q3 q qi) * (10 * q3 q qi) := by ring
    constructor
    · push_cast; linarith only [hq3sq_lo]
    · push_cast; linarith only [h1, h2]
  refine ⟨⟨h3gt, h2q3⟩, hle5, hge7, ?_, ?_⟩
  · intro d
    constructor
    · intro ⟨hlo, hhi⟩
      by_contra hne
      have hlt_or_gt : d ≤ 5 ∨ 7 ≤ d := by omega
      rcases hlt_or_gt with h5 | h7
      · have hbad := hle5 d h5; linarith only [hhi, hbad]
      · have hbad := hge7 d h7; linarith only [hlo, hbad]
    · rintro rfl; exact hd6
  · intro mH v heq
    have hq3pos : (0 : R) < q3 q qi := by linarith
    have hdiff : q3 q qi * (2 * mH - v) = 0 := by linear_combination heq
    rcases lt_trichotomy (2 * mH - v) 0 with hlt | heq0 | hgt0
    · exfalso; have := mul_neg_of_pos_of_neg hq3pos hlt; linarith
    · linarith
    · exfalso; have := mul_pos hq3pos hgt0; linarith

/-- **Theorem 10 (`F4` Custodial Channel Quartic Strict Hierarchy across `V_0, V_L, Φ, V_1, V_{3/2}`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`,
clearing denominators by `1152 = 16 · 72 = 9 · 128` across the five custodial quartic channels
`λ_c = μ_c² / 8`:
- `1152 λ_{V_0} = 144` (trivial radial singlet `V_0`, `C_2 = 0`),
- `1152 λ_{V_L} = 36 [2]_q²` (fermionic fundamental doublet `V_L`, `(-1)^{2j} = -1`),
- `1152 λ_Φ = 9 [2]_q⁴` (reducible 4D bidoublet `Φ = V_0 ⊕ V_1`),
- `1152 λ_{V_1} = 16 [3]_q²` (**`F4` Goldstone triplet `V_1`**, unique non-trivial bosonic
  irreducible summand of `Φ` carrying `100%` of `Tr_Φ(C_2^V) = 6`),
- `1152 λ_{V_{3/2}} = 9 [4]_q²` (fermionic spin-`3/2` quartet `V_{3/2}`, excluded by retired `F5`),
proves exact positive `h²`-gaps and the strict global hierarchy
`λ_{V_0} < λ_{V_L} < λ_Φ < λ_{V_1} = λ_Pl < λ_{V_{3/2}}`. -/
theorem f4_custodial_channel_quartic_strict_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hgt : 1 < q) :
    let h2 := (hParam q qi) ^ 2
    let cV0 : R := 144
    let cVL : R := 36 * (q2 q qi) ^ 2
    let cPhi : R := 9 * (q2 q qi) ^ 4
    let cV1 : R := 16 * (q3 q qi) ^ 2
    let cV32 : R := 9 * (q4 q qi) ^ 2
    (cVL - cV0 = 36 * h2) ∧
    (cPhi - cVL = 9 * h2 * (4 + h2)) ∧
    (cV1 - cPhi = h2 * (24 + 7 * h2)) ∧
    (cV32 - cV1 = h2 * (84 + 56 * h2 + 9 * h2 ^ 2)) ∧
    (cV0 < cVL ∧ cVL < cPhi ∧ cPhi < cV1 ∧ cV1 < cV32) := by
  have ⟨_, _, hhpos, _⟩ := qi_pos_and_lt_one hq hgt
  have hh2 : (0 : R) < (hParam q qi) ^ 2 := sq_pos_of_pos hhpos
  have ⟨h3, h4, _, _, _, _, _, _, _⟩ := qint_h2_explicit_factorisations q qi hq
  have hs2 : (q2 q qi) ^ 2 = 4 + (hParam q qi) ^ 2 := by
    unfold q2 hParam; linear_combination 4 * hq
  dsimp only
  have g1 : 36 * (q2 q qi) ^ 2 - 144 = 36 * (hParam q qi) ^ 2 := by rw [hs2]; ring
  have g2 : 9 * (q2 q qi) ^ 4 - 36 * (q2 q qi) ^ 2 =
      9 * (hParam q qi) ^ 2 * (4 + (hParam q qi) ^ 2) := by
    have hs4 : (q2 q qi) ^ 4 = ((q2 q qi) ^ 2) ^ 2 := by ring
    rw [hs4, hs2]; ring
  have g3 : 16 * (q3 q qi) ^ 2 - 9 * (q2 q qi) ^ 4 =
      (hParam q qi) ^ 2 * (24 + 7 * (hParam q qi) ^ 2) := by
    have hs4 : (q2 q qi) ^ 4 = ((q2 q qi) ^ 2) ^ 2 := by ring
    rw [h3, hs4, hs2]; ring
  have g4 : 9 * (q4 q qi) ^ 2 - 16 * (q3 q qi) ^ 2 =
      (hParam q qi) ^ 2 * (84 + 56 * (hParam q qi) ^ 2 + 9 * ((hParam q qi) ^ 2) ^ 2) := by
    rw [h4, h3]
    calc
      9 * (q2 q qi * (2 + (hParam q qi) ^ 2)) ^ 2 - 16 * (3 + (hParam q qi) ^ 2) ^ 2
        = 9 * (q2 q qi) ^ 2 * (2 + (hParam q qi) ^ 2) ^ 2 - 16 * (3 + (hParam q qi) ^ 2) ^ 2 := by ring
      _ = 9 * (4 + (hParam q qi) ^ 2) * (2 + (hParam q qi) ^ 2) ^ 2 -
            16 * (3 + (hParam q qi) ^ 2) ^ 2 := by rw [hs2]
      _ = (hParam q qi) ^ 2 * (84 + 56 * (hParam q qi) ^ 2 + 9 * ((hParam q qi) ^ 2) ^ 2) := by ring
  refine ⟨g1, g2, g3, g4, ?_, ?_, ?_, ?_⟩
  · linarith
  · have : (0 : R) < 9 * (hParam q qi) ^ 2 * (4 + (hParam q qi) ^ 2) := by positivity
    linarith
  · have : (0 : R) < (hParam q qi) ^ 2 * (24 + 7 * (hParam q qi) ^ 2) := by positivity
    linarith
  · have : (0 : R) < (hParam q qi) ^ 2 *
        (84 + 56 * (hParam q qi) ^ 2 + 9 * ((hParam q qi) ^ 2) ^ 2) := by positivity
    linarith

end PartIII_F4PlancherelDenominator

/-! ## Part IV: Master `F1–F4` Divisibility Lock & Honest Conditional Premise Boundary -/

section PartIV_MasterBridgeAndConditionalBoundary

/-- **Theorem 11 (Master `F1–F4` Divisibility & Quartic-Square Lock):**
Over every `[CommRing R]` with `q * qi = 1`, `6 m_H = [3]_q v`, and `72 λ_Pl = [3]_q²`:
1. `2 N_v^{tree} = q · [3]_q · K_even(q)` (`F4`'s Goldstone triplet `[3]_q` literally divides
   `F1`'s electroweak VEV complexity through `[6]_q = [2]_q [3]_q (1 + h²)`);
2. `2 N_v^{tree} · v = 6 m_H · q · K_even(q)` (exact division-free VEV-to-Higgs-mass lock);
3. `(2 N_v^{tree})² = 72 λ_Pl · q² · K_even(q)²` (exact division-free quartic-square lock);
4. Classical limit `K_even(1) = 128 = 2⁷`, `twoNvTree(1) = 3 · 128 = 384`. -/
theorem f1_f4_master_divisibility_and_quartic_square_lock
    {R : Type*} [CommRing R] (q qi v mH lamPl : R)
    (hq : q * qi = 1)
    (hmH : 6 * mH = q3 q qi * v)
    (hlam : 72 * lamPl = (q3 q qi) ^ 2) :
    (twoNvTree q qi = q * q3 q qi * evenRungComplement q qi) ∧
    (twoNvTree q qi * v = 6 * mH * q * evenRungComplement q qi) ∧
    ((twoNvTree q qi) ^ 2 = 72 * lamPl * q ^ 2 * (evenRungComplement q qi) ^ 2) ∧
    (evenRungComplement (1 : R) 1 = 128 ∧ twoNvTree (1 : R) 1 = 384) := by
  have hfact := (goldstone_triplet_cg_even_rung_tower_generation q qi hq).2.2.2.2
  have h1 : twoNvTree q qi = q * q3 q qi * evenRungComplement q qi := by
    unfold twoNvTree; rw [hfact]; ring
  refine ⟨h1, ?_, ?_, ?_, ?_⟩
  · calc
      twoNvTree q qi * v = q * (q3 q qi * v) * evenRungComplement q qi := by rw [h1]; ring
      _ = q * (6 * mH) * evenRungComplement q qi := by rw [← hmH]
      _ = 6 * mH * q * evenRungComplement q qi := by ring
  · calc
      (twoNvTree q qi) ^ 2 = (q * q3 q qi * evenRungComplement q qi) ^ 2 := by rw [h1]
      _ = (q3 q qi) ^ 2 * q ^ 2 * (evenRungComplement q qi) ^ 2 := by ring
      _ = (72 * lamPl) * q ^ 2 * (evenRungComplement q qi) ^ 2 := by rw [← hlam]
  · unfold evenRungComplement tF q2 hParam; norm_num
  · unfold twoNvTree prodC4 q2 q4 q6 q8; norm_num

/-- **Honest `§3b-cond` Remaining Open Identification Premises of `F1` & `F4`
(ZERO global instances, `fake_retirements = 0`):**
Isolates the exact single dynamical identification premise remaining for each row after proving
(i) the Goldstone-triplet Clebsch–Gordan generation, Clifford parity exclusion, and classical-matched
dominance of the Bring genus-4 even-rung tower (`F1`), and
(ii) the five-way custodial Casimir / `S_3` color–flavour lock on `d = 6, D = 72`, `ℕ`-uniqueness,
and bosonic Goldstone-triplet channel uniqueness (`F4`):
1. `f1_bring_even_tower_id`: identifying `2 N_v^{tree}` with the `H_+`-framed Bring genus-4
   symplectic even-rung product `q [2]_q [4]_q [6]_q [8]_q`;
2. `f4_casimir_trace_plancherel_id`: identifying the tree-level Higgs mass-to-VEV ratio with
   `dim_q(V_1) / Tr_Φ(C_2^V) = [3]_q / 6` (`6 m_H = [3]_q v`, `m_H² = 2 λ_Pl v²`). -/
structure F1F4RungTowerAndPlancherelPremise
    {R : Type*} [CommRing R] (q qi Nv2 v mH lam72 : R) : Prop where
  /-- Exact inverse relation `q * qi = 1`. -/
  q_inv : q * qi = 1
  /-- Remaining `F1` dynamical identification: `2 N_v^{tree}` equals the Bring genus-4
  `H_+`-framed symplectic even-rung tower `q [2]_q [4]_q [6]_q [8]_q`. -/
  f1_bring_even_tower_id : Nv2 = twoNvTree q qi
  /-- Remaining `F4` dynamical identification: tree-level Higgs mass equals the custodial
  Goldstone-triplet quantum dimension divided by the bidoublet Casimir trace `Tr_Φ(C_2^V) = 6`. -/
  f4_casimir_trace_plancherel_id : 6 * mH = q3 q qi * v
  /-- Cleared Higgs quartic potential curvature relation `36 m_H² = (72 λ_Pl) v²`. -/
  higgs_potential_curvature_cleared : 36 * mH ^ 2 = lam72 * v ^ 2
  /-- Cleared Plancherel quartic normalization `72 λ_Pl = [3]_q²`. -/
  f4_quartic_plancherel_cleared : lam72 = (q3 q qi) ^ 2

/-- **Theorem 12 (Conditional Capstone Under `F1F4RungTowerAndPlancherelPremise`):**
Under `F1F4RungTowerAndPlancherelPremise` (zero global instances, `fake_retirements = 0`),
discharges the unified `F1–F4` divisibility, VEV-to-Higgs-mass, quartic-square, and `W(D_4)`
splitting identities simultaneously. -/
theorem f1_f4_rung_tower_and_plancherel_conditional_capstone
    {R : Type*} [CommRing R] (q qi Nv2 v mH lam72 : R)
    (hPrem : F1F4RungTowerAndPlancherelPremise q qi Nv2 v mH lam72) :
    (Nv2 = q * q3 q qi * evenRungComplement q qi) ∧
    (Nv2 * v = 6 * mH * q * evenRungComplement q qi) ∧
    (Nv2 ^ 2 = lam72 * q ^ 2 * (evenRungComplement q qi) ^ 2) ∧
    (Nv2 - 2 * q * prodD4 q qi =
      q * q2 q qi * tF q qi * (q4 q qi) ^ 2 * q6 q qi * (hParam q qi) ^ 2) := by
  have hfact := (goldstone_triplet_cg_even_rung_tower_generation q qi hPrem.q_inv).2.2.2.2
  have hd := bring_genus4_symplectic_weyl_vs_d4_exact_splitting q qi hPrem.q_inv
  have h1 : Nv2 = q * q3 q qi * evenRungComplement q qi := by
    rw [hPrem.f1_bring_even_tower_id]; unfold twoNvTree; rw [hfact]; ring
  refine ⟨h1, ?_, ?_, ?_⟩
  · calc
      Nv2 * v = q * (q3 q qi * v) * evenRungComplement q qi := by rw [h1]; ring
      _ = q * (6 * mH) * evenRungComplement q qi := by rw [← hPrem.f4_casimir_trace_plancherel_id]
      _ = 6 * mH * q * evenRungComplement q qi := by ring
  · calc
      Nv2 ^ 2 = (q * q3 q qi * evenRungComplement q qi) ^ 2 := by rw [h1]
      _ = (q3 q qi) ^ 2 * q ^ 2 * (evenRungComplement q qi) ^ 2 := by ring
      _ = lam72 * q ^ 2 * (evenRungComplement q qi) ^ 2 := by
        rw [← hPrem.f4_quartic_plancherel_cleared]
  · rw [hPrem.f1_bring_even_tower_id]; exact hd.2.2.2

/-- **Constructive `ℤ` Non-Vacuity Witness (`F1F4RungTowerAndPlancherelPremise`):**
Directly inhabits `F1F4RungTowerAndPlancherelPremise` over `ℤ` at the classical `O(4)` / `W(C_4)`
point `(q, qi, Nv2, v, mH, lam72) = (1, 1, 384, 12, 6, 9)`, proving non-vacuity with zero global
instances. -/
theorem f1_f4_nonvacuity_witness_int :
    F1F4RungTowerAndPlancherelPremise (1 : ℤ) 1 384 12 6 9 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · norm_num
  · unfold twoNvTree prodC4 q2 q4 q6 q8; norm_num
  · unfold q3; norm_num
  · norm_num
  · unfold q3; norm_num

end PartIV_MasterBridgeAndConditionalBoundary

end QOU.StandardModel.F1F4RungTowerAndPlancherelUniquenessBridge
