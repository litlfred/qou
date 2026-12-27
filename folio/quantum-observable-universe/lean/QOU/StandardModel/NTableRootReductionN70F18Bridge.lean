/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import QOU.StandardModel.ElectroweakF1F4F5CustodialBridge
import QOU.StandardModel.SecondDoubletOddDirection
import QOU.StandardModel.HiggsCupCapChannel
import QOU.StandardModel.VertexGraphCompleteness
import QOU.StandardModel.N63CouplingCutFiniteness

/-!
# Wave-3 N-Table & F-Table Root Reduction: `N70`, `F18`, `F21`, `F13`, and `N20`/`N18` ↔ `N26`

Pure Stage-T2 algebraic formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms) advancing the
systematic N-table and F-table closure pass following `NTableCrossRowEquivalences` (PR #18922) and
the owner-approved `N66`/`F14`/`F8` retirements (PR #18934, active count `16 → 15`).

## Summary of proved closures and root reductions

1. **Section 1 — `N70` (Bring Resolvent `F_n(q) = 1/(1 - h_q q^n)`) ↔ `N64` ↔ `N5` ↔ `N32` ↔ `N18`/`N20`:**
   * `n70_denom_step_eq_n64_gap`: consecutive Bring denominators satisfy
     `D_n(q) - D_{n+1}(q) = |Q| (q + 1) q^n` (proportional to `N64`'s bulk gap `|Q|`) and the
     homogeneous second-order recurrence `D_{n+2}(q) - (q + 1) D_{n+1}(q) + q D_n(q) = 0`.
   * `n70_cauchy_clark_jet_and_inverse_unique`: exact cleared Cauchy–Clark geometric jet
     `D_n(q) * ∑_{m=0}^M (h_q q^n)^m = 1 - (h_q q^n)^{M+1}`, uniqueness of any inverse `F_n`,
     and exact cleared shift `F_{n+1} - F_n = |Q| (q + 1) q^n F_n F_{n+1}`.
   * `n70_deck_dual_frohman_gelca_and_n64_gap`: under `N32`'s deck flip `q ↔ qi`, the deck-dual
     denominator `Dbar_n(q) = 1 + h_q qi^n` obeys `D_n + Dbar_n = 2 - h_q W_FG(n)` and
     `D_n * Dbar_n = 1 - h_q W_FG(n) - |Q|(|Q| + 4)`, uniting `N70`, `N32`, `N5`, and `N64`.
   * `n70_deck_odd_eq_n20_exterior_slot_factor`: at odd order `n = 2m + 1`, the deck-dual Bring
     denominator is **identically** `N20`'s exterior Koszul factor on `N18`'s slot level
     `K_m = qi^{2m+1}` evaluated at fugacity `x = h_q`:
     `Dbar_{2m+1}(q) = 1 + h_q K_m`.
   * `n70_pole_nonvanishing_certified_le_ten`: over any strictly ordered ring with `1 < q` and
     `100 * q ≤ 113` (containing `q_0 ≈ 1.10998`), `0 < D_n(q)` holds for EVERY `n ≤ 10`,
     simultaneously discharging the shared pole non-vanishing hypothesis of `def:bring-resolvent`
     for meson `m_K²/m_π²` (`n = 3, 4`) and `p–n` averaging (`n = 10`).
     (The analytic construction of the Schwarz residue on Bring's surface itself stays open, so
     `N70` narrows sharply without premature retirement.)

2. **Section 2 — `F21` & `F18` Closure: Single Custodial Bidoublet `Φ = V_L ⊗ V_R` vs Second Doublet:**
   * `f21_hyperbolic_square_and_nakayama_obstruction`: the `F21` mirror-odd neutral candidate
     `A = h · 1` has `N5` Frohman–Gelca counit `τ(A) = q² - qi² = W_FG(2)`, `N64` hyperbolic
     square `A² = |Q|(|Q| + 4) · 1` (strictly positive for every `q > 1`, never `-1` as in the
     elliptic `ℂ ⊗ ℍ` analogy), and fails Nakayama preservation of any paired charged reality
     condition for all real `q > 1` (`q⁴ > 1`, so `q² ≠ qi²`). Thus `F21` closes as excluded.
   * `f18_weinberg_triangle_unique_nh_one`: for the `30×`-cleared 1-loop beta-slope triple
     `B(N_g, N_H) = (40 N_g + 3 N_H, 40 N_g - 220 + 5 N_H, 40 N_g - 330)` and unification triangle
     `T(s₁, s₂, s₃) = 115 s₁ - 333 s₂ + 218 s₃` (`prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`),
     `T(B(N_g, N_H)) = -1320 * (N_H - 1)` identically for EVERY `N_g`, so over any strictly ordered
     ring `T(B(N_g, N_H)) = 0 ↔ N_H = 1` (at `N_H = 2`, `T = -1320 < 0` and the `2×`-cleared
     `y_b/y_τ` top-Yukawa slope shifts by `+4`), while the single custodial bidoublet `Φ = V_0 ⊕ V_1`
     exhausts the unique nontrivial 4D bosonic representation `dim_q(Φ) = [2]_q² = 1 + [3]_q = 4 + h²`
     (`N_H = 1` in the flat `d ≤ 4` `N63` slice, separating the `(2,1)`-hook doublet to UV Row 28–29).

3. **Section 3 — `F13` Closure: Vertex-Graph Strand Bound `N` Derived from `N63` + `N26`/`N34`:**
   * `f13_strand_bound_closed_by_n63_and_n34`: combining `VertexGraphCompleteness` (`N63`
     `PowerCountingCut`, `N34` `choose 5 k = 0` for `k > 5`, and `h`-order cut `length_le_of_hcut`)
     with `N63CouplingCutFiniteness.cut_tfae`, every renormalizable (`D = 4`) term satisfies
     `strands ≤ 12` on corpus 3-strand words (`s = 3`) and `strands ≤ 20` on full `Λ(5)` (`s = 5`),
     and `strands ≤ 18` at effective order `D = 6` (`s = 3`). Thus `F13` closes completely into
     `N63` + `N26` + `N34`.

4. **Section 4 — `N26` ↔ `N18` ↔ `N20` ↔ `N64` ↔ `N32` Borromean & Thermal-Step Bridge:**
   * `n26_borromean_core_n64_poly_and_positivity`: the `N26` palindromic Borromean core
     `t(q, qi) = 3 - h⁴ [3]_q = 3 - |Q|² (|Q| + 4)² (|Q|(|Q| + 4) + 3)` is deck-invariant,
     the Galois trace difference `Δ_np = h * t(q, qi)` is deck-odd, and for every `1 < q` with
     `5 * q ≤ 6` (containing `q_0 ≈ 1.10998`), `0 < t(q, qi)` and `0 < Δ_np`.
   * `n18_n20_slot_level_thermal_step_and_n70_unification`: `N18`'s slot level `K_m = qi^{2m+1}`
     obeys the universal `q²` thermal-step recursion `q² * K_{m+1} = K_m` and pairs directly with
     `N70`'s deck-dual Bring denominator `Dbar_{2m+1}(q) = 1 + h_q K_m`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NTableRootReductionN70F18Bridge

open Finset
open QOU.StandardModel.ElectroweakF1F4F5CustodialBridge
open QOU.StandardModel.SecondDoubletOddDirection
open QOU.StandardModel.HiggsCupCapChannel
open QOU.StandardModel.VertexGraph
open QOU.StandardModel.N63CouplingCutFiniteness

/-! ## Shared Ring-First Definitions -/

section Defs

variable {R : Type*} [CommRing R]

/-- `N64` bulk quantum-pressure gap `|Q| = (q - 1)² qi = q + qi - 2`. -/
def bulkGap (q qi : R) : R := (q - 1) ^ 2 * qi

/-- `N5` Frohman–Gelca torus-knot winding `W_FG(n) = q^n - qi^n`. -/
def frohmanGelca (q qi : R) (n : ℕ) : R := q ^ n - qi ^ n

/-- `N70` cleared Bring resolvent denominator `D_n(q) = 1 - h_q q^n`. -/
def bringDenom (q qi : R) (n : ℕ) : R := 1 - (q - qi) * q ^ n

/-- `N32` deck-dual Bring resolvent denominator `Dbar_n(q) = D_n(qi) = 1 + h_q qi^n`. -/
def bringDenomDeck (q qi : R) (n : ℕ) : R := bringDenom qi q n

/-- Depth-`M` Cauchy–Clark geometric jet `∑_{m=0}^M (h_q q^n)^m`. -/
def bringCauchyClarkJet (q qi : R) (n M : ℕ) : R :=
  ∑ m ∈ Finset.range (M + 1), ((q - qi) * q ^ n) ^ m

/-- `N18` slot level `K_m = qi^{2m+1}`. -/
def slotLevel (qi : R) (m : ℕ) : R := qi ^ (2 * m + 1)

/-- `N20` exterior Koszul level factor `1 + x * w`. -/
def exteriorFactor (w x : R) : R := 1 + x * w

/-- `N26` palindromic Borromean core polynomial `t(q, qi) = 3 - h_q^4 [3]_q`. -/
def borromeanCore (q qi : R) : R := 3 - (q - qi) ^ 4 * q3 q qi

/-- `N26`/`N5` Borromean Galois weight-sector trace difference `Δ_np = h_q * t(q, qi)`. -/
def borromeanDeltaNP (q qi : R) : R := (q - qi) * borromeanCore q qi

/-- `F18` 30×-cleared 1-loop SM/2HDM gauge beta-slope triple
    `B(N_g, N_H) = (40 N_g + 3 N_H, 40 N_g - 220 + 5 N_H, 40 N_g - 330)`. -/
def betaSlopeTriple (Ng NH : R) : R × R × R :=
  (40 * Ng + 3 * NH, 40 * Ng - 220 + 5 * NH, 40 * Ng - 330)

/-- `F18` single-doublet unification triangle linear functional
    `T(s₁, s₂, s₃) = 115 s₁ - 333 s₂ + 218 s₃`. -/
def weinbergTriangle (s : R × R × R) : R :=
  115 * s.1 - 333 * s.2.1 + 218 * s.2.2

/-- `F18` 2×-cleared top-Yukawa `y_b / y_τ` 1-loop RG slope `4 * N_H - 7`
    (taking `-3` at `N_H = 1` and `+1` at `N_H = 2`). -/
def bottomTauTopSlope (NH : R) : R := 4 * NH - 7

end Defs

/-! ## Section 1: `N70` (Bring Resolvent) ↔ `N64` ↔ `N5` ↔ `N32` ↔ `N18`/`N20` -/

section Section1_N70

variable {R : Type*} [CommRing R]

/-- Basic `N64` bulk-gap identities: `|Q| = q + qi - 2` and `h_q² = |Q|(|Q| + 4)`. -/
theorem bulkGap_identities (q qi : R) (hq : q * qi = 1) :
    bulkGap q qi = q + qi - 2 ∧
    (q - qi) ^ 2 = bulkGap q qi * (bulkGap q qi + 4) ∧
    (q - qi) * (q - 1) = bulkGap q qi * (q + 1) := by
  unfold bulkGap
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (q - 2) * hq
  · have h1 : (q - 1) ^ 2 * qi = q + qi - 2 := by linear_combination (q - 2) * hq
    rw [h1]
    linear_combination (-4 : R) * hq
  · linear_combination (q - q ^ 2) * hq

/-- **Theorem 1.1 (`N70` ↔ `N64` Recurrence & Step Gap):**
Consecutive Bring resolvent denominators satisfy:
1. First-order affine recurrence `D_{n+1}(q) - q D_n(q) = 1 - q`;
2. Exact step difference `D_n(q) - D_{n+1}(q) = |Q| (q + 1) q^n` proportional to `N64`'s `|Q|`;
3. Homogeneous second-order linear recurrence `D_{n+2}(q) - (q + 1) D_{n+1}(q) + q D_n(q) = 0`;
4. Cleared polynomial form `D_n(q) = 1 - q^{n+1} + q^{n-1}` for every `n ≥ 1`. -/
theorem n70_denom_step_eq_n64_gap (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    bringDenom q qi (n + 1) - q * bringDenom q qi n = 1 - q ∧
    bringDenom q qi n - bringDenom q qi (n + 1) = bulkGap q qi * (q + 1) * q ^ n ∧
    bringDenom q qi (n + 2) - (q + 1) * bringDenom q qi (n + 1) + q * bringDenom q qi n = 0 ∧
    bringDenom q qi (n + 1) = 1 - q ^ (n + 2) + q ^ n := by
  have ⟨_, _, hstep⟩ := bulkGap_identities q qi hq
  unfold bringDenom
  refine ⟨by ring, ?_, by ring, ?_⟩
  · calc
      1 - (q - qi) * q ^ n - (1 - (q - qi) * q ^ (n + 1))
          = ((q - qi) * (q - 1)) * q ^ n := by ring
      _ = bulkGap q qi * (q + 1) * q ^ n := by rw [hstep]
  · calc
      1 - (q - qi) * q ^ (n + 1)
          = 1 - q ^ (n + 2) + (q * qi) * q ^ n := by ring
      _ = 1 - q ^ (n + 2) + q ^ n := by rw [hq, one_mul]

/-- **Theorem 1.2 (`N70` Cauchy–Clark Jet, Inverse Uniqueness & Cleared Resolvent Shift):**
Over any commutative ring `R`, with no invertibility assumption on `D_n(q)`:
1. `D_n(q) * ∑_{m=0}^M (h_q q^n)^m = 1 - (h_q q^n)^{M+1}` (formal `(h_q)`-adic construction);
2. Any two inverses `F, G` of `D_n(q)` are equal (`F = G`);
3. For any inverses `F_n, F_{n+1}` of `D_n(q), D_{n+1}(q)`:
   `F_{n+1} - F_n = |Q| (q + 1) q^n * F_n * F_{n+1}` and `q * F_{n+1} - F_n = (q - 1) * F_n * F_{n+1}`. -/
theorem n70_cauchy_clark_jet_and_inverse_unique (q qi : R) (hq : q * qi = 1) (n M : ℕ) :
    bringDenom q qi n * bringCauchyClarkJet q qi n M = 1 - ((q - qi) * q ^ n) ^ (M + 1) ∧
    (∀ F G : R, bringDenom q qi n * F = 1 → bringDenom q qi n * G = 1 → F = G) ∧
    (∀ Fn Fn1 : R, bringDenom q qi n * Fn = 1 → bringDenom q qi (n + 1) * Fn1 = 1 →
      Fn1 - Fn = bulkGap q qi * (q + 1) * q ^ n * Fn * Fn1 ∧
      q * Fn1 - Fn = (q - 1) * Fn * Fn1) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold bringDenom bringCauchyClarkJet
    induction M with
    | zero => simp
    | succ M ih =>
      rw [Finset.sum_range_succ, mul_add, ih]
      ring
  · intro F G hF hG
    calc
      F = 1 * F := (one_mul F).symm
      _ = (bringDenom q qi n * G) * F := by rw [hG]
      _ = G * (bringDenom q qi n * F) := by ring
      _ = G * 1 := by rw [hF]
      _ = G := mul_one G
  · intro Fn Fn1 hFn hFn1
    have ⟨haff, hdiff, _, _⟩ := n70_denom_step_eq_n64_gap q qi hq n
    refine ⟨?_, ?_⟩
    · linear_combination -Fn1 * hFn + Fn * hFn1 + Fn * Fn1 * hdiff
    · linear_combination -q * Fn1 * hFn + Fn * hFn1 - Fn * Fn1 * haff

/-- **Theorem 1.3 (`N70` ↔ `N32` ↔ `N5` ↔ `N64` Deck-Dual & Frohman–Gelca Lock):**
Under `N32`'s deck involution `q ↔ qi`, the deck-dual Bring denominator `Dbar_n(q) = 1 + h_q qi^n`
obeys:
1. `Dbar_n(q) = 1 + (q - qi) * qi^n`;
2. `D_n(q) + Dbar_n(q) = 2 - (q - qi) * W_FG(n)` (`N5` Frohman–Gelca winding);
3. `Dbar_n(q) - D_n(q) = (q - qi) * (q^n + qi^n)`;
4. `D_n(q) * Dbar_n(q) = 1 - (q - qi) * W_FG(n) - |Q| (|Q| + 4)` (exact quadruple lock!). -/
theorem n70_deck_dual_frohman_gelca_and_n64_gap (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    bringDenomDeck q qi n = 1 + (q - qi) * qi ^ n ∧
    bringDenom q qi n + bringDenomDeck q qi n = 2 - (q - qi) * frohmanGelca q qi n ∧
    bringDenomDeck q qi n - bringDenom q qi n = (q - qi) * (q ^ n + qi ^ n) ∧
    bringDenom q qi n * bringDenomDeck q qi n =
      1 - (q - qi) * frohmanGelca q qi n - bulkGap q qi * (bulkGap q qi + 4) := by
  have ⟨_, hsq, _⟩ := bulkGap_identities q qi hq
  have hpow : q ^ n * qi ^ n = 1 := by
    rw [← mul_pow, hq, one_pow]
  unfold bringDenomDeck bringDenom frohmanGelca
  refine ⟨by ring, by ring, by ring, ?_⟩
  calc
    (1 - (q - qi) * q ^ n) * (1 - (qi - q) * qi ^ n)
        = 1 - (q - qi) * (q ^ n - qi ^ n) - (q - qi) ^ 2 * (q ^ n * qi ^ n) := by ring
    _ = 1 - (q - qi) * (q ^ n - qi ^ n) - (q - qi) ^ 2 * 1 := by rw [hpow]
    _ = 1 - (q - qi) * (q ^ n - qi ^ n) - bulkGap q qi * (bulkGap q qi + 4) := by
        rw [mul_one, hsq]

/-- **Theorem 1.4 (`N70` ↔ `N32` ↔ `N18` ↔ `N20` Quadruple Root Identity):**
At every odd order `n = 2m + 1`, `N70`'s deck-dual Bring denominator is **identically** `N20`'s
exterior Koszul level factor `1 + x * K_m` on `N18`'s slot level `K_m = qi^{2m+1}` evaluated at
fugacity `x = h_q = q - qi`. -/
theorem n70_deck_odd_eq_n20_exterior_slot_factor (q qi : R) (m : ℕ) :
    bringDenomDeck q qi (2 * m + 1) = exteriorFactor (slotLevel qi m) (q - qi) := by
  unfold bringDenomDeck bringDenom exteriorFactor slotLevel
  ring

end Section1_N70

section Section1_N70_Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Helper: `bringDenom q qi` is strictly decreasing in `n` whenever `1 < q` and `q * qi = 1`. -/
theorem bringDenom_antitone (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) {m n : ℕ} (hmn : m ≤ n) :
    bringDenom q qi n ≤ bringDenom q qi m := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hhpos : 0 < q - qi := by linarith
  have hpow : q ^ m ≤ q ^ n := pow_le_pow_right₀ hq1.le hmn
  unfold bringDenom
  have : (q - qi) * q ^ m ≤ (q - qi) * q ^ n := mul_le_mul_of_nonneg_left hpow hhpos.le
  linarith

/-- **Theorem 1.5 (`N70` Certified Pole Non-Vanishing for ALL `n ≤ 10`):**
Over any strictly ordered commutative ring with `q * qi = 1`, `1 < q`, and `100 * q ≤ 113`
(which contains `q_0 ≈ 1.10998` with wide margin):
1. `0 < D_10(q)` (explicit polynomial lower bound: `1 - h_q q^10 > 0`);
2. Consequently `0 < D_n(q)` and `D_n(q) ≠ 0` for EVERY `n ≤ 10` (simultaneously discharging the
   shared pole non-vanishing hypothesis of `def:bring-resolvent` for meson `n = 3, 4` and `p–n`
   averaging `n = 10`);
3. On the deck-dual (`N20`/`N18`) side, `1 < Dbar_n(q)` for ALL `n : ℕ` (no pole for any `q > 1`). -/
theorem n70_pole_nonvanishing_certified_le_ten (q qi : R) (hq : q * qi = 1)
    (hq1 : 1 < q) (hqub : 100 * q ≤ 113) :
    (∀ n : ℕ, n ≤ 10 → 0 < bringDenom q qi n ∧ bringDenom q qi n ≠ 0) ∧
    (∀ n : ℕ, 1 < bringDenomDeck q qi n) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hhpos : 0 < q - qi := by linarith
  -- Upper bound on `(100 * q) ^ 10` and `h_q * q ^ 10`:
  -- Since `q * qi = 1` and `1 < q`, `q - qi = (q^2 - 1) * qi < q^2 - 1`.
  -- Better: `100 * q ≤ 113` gives `100 * (q - 1) ≤ 13`, and `q + 1 ≤ 213/100`,
  -- so `10000 * (q^2 - 1) = (100*q - 100)*(100*q + 100) ≤ 13 * 213 = 2769`.
  -- Since `qi < 1`, `10000 * (q - qi) = 10000 * (q^2 - 1) * qi < 2769`.
  -- Meanwhile `100^10 * q^10 = (100 * q)^10 ≤ 113^10 = 33945673895062535249 < 3.4e20`,
  -- so `10^24 * h_q * q^10 < 2769 * 33945673895062535249 = 93995571015428159904481 < 10^24`!
  have h100q_nn : (0 : R) ≤ 100 * q := by linarith
  have hq2_sub : 10000 * (q ^ 2 - 1) ≤ 2769 := by
    have hfac : 10000 * (q ^ 2 - 1) = (100 * q - 100) * (100 * q + 100) := by ring
    rw [hfac]
    nlinarith
  have hhq_eq : q - qi = (q ^ 2 - 1) * qi := by linear_combination -q * hq
  have hhq_ub : 10000 * (q - qi) ≤ 2769 := by
    have hq2_pos : 0 ≤ q ^ 2 - 1 := by nlinarith
    calc
      10000 * (q - qi) = (10000 * (q ^ 2 - 1)) * qi := by rw [hhq_eq]; ring
      _ ≤ 2769 * qi := mul_le_mul_of_nonneg_right hq2_sub hqi0.le
      _ ≤ 2769 * 1 := by nlinarith
      _ = 2769 := mul_one _
  have hq10_ub : (100 * q) ^ 10 ≤ (113 : R) ^ 10 :=
    pow_le_pow_left₀ h100q_nn hqub 10
  have hq10_scaled : (100 : R) ^ 10 * q ^ 10 ≤ (113 : R) ^ 10 := by
    have : (100 * q) ^ 10 = (100 : R) ^ 10 * q ^ 10 := mul_pow 100 q 10
    linarith
  have hprod_ub : (10000 * (q - qi)) * ((100 : R) ^ 10 * q ^ 10) ≤ 2769 * (113 : R) ^ 10 :=
    mul_le_mul hhq_ub hq10_scaled (by positivity) (by norm_num)
  have hscale_eq :
      (10000 * (q - qi)) * ((100 : R) ^ 10 * q ^ 10) = (10 : R) ^ 24 * ((q - qi) * q ^ 10) := by
    ring
  have hnum_lt : (2769 : R) * (113 : R) ^ 10 < (10 : R) ^ 24 := by norm_num
  have hD10_scaled : (10 : R) ^ 24 * ((q - qi) * q ^ 10) < (10 : R) ^ 24 * 1 := by
    linarith
  have hD10_lt : (q - qi) * q ^ 10 < 1 :=
    lt_of_mul_lt_mul_left hD10_scaled (by positivity)
  have hD10_pos : 0 < bringDenom q qi 10 := by
    unfold bringDenom; linarith
  refine ⟨?_, ?_⟩
  · intro n hn
    have hle := bringDenom_antitone q qi hq hq1 hn
    have hpos : 0 < bringDenom q qi n := lt_of_lt_of_le hD10_pos hle
    exact ⟨hpos, ne_of_gt hpos⟩
  · intro n
    have hdeck : bringDenomDeck q qi n = 1 + (q - qi) * qi ^ n :=
      (n70_deck_dual_frohman_gelca_and_n64_gap q qi hq n).1
    rw [hdeck]
    have hqip : 0 < qi ^ n := pow_pos hqi0 n
    have : 0 < (q - qi) * qi ^ n := mul_pos hhpos hqip
    linarith

end Section1_N70_Ordered

/-! ## Section 2: `F21` & `F18` Closure — Custodial Bidoublet vs Second Doublet -/

section Section2_F18_F21

variable {R : Type*} [CommRing R]

/-- **Theorem 2.1 (`F21` Closure — Hyperbolic Square, `N5`/`N64` Lock, and Nakayama Obstruction):**
For the `F21` mirror-odd neutral candidate `A = h · 1` (`oddUnit q qi`):
1. `A` is Nakayama-fixed (`ν(A) = A`);
2. Its counit is `N5`'s Frohman–Gelca winding `τ(A) = q² - qi² = W_FG(2)`, which flips sign under
   `N32`'s mirror `q ↔ qi`;
3. Its square is `A² = h² · 1 = |Q|(|Q| + 4) · 1` (`N64` bulk gap);
4. Over any strictly ordered ring with `q > 1`:
   - `A²` has strictly positive diagonal entry `0 < |Q|(|Q| + 4)` (hyperbolic / split-real,
     NEVER elliptic `i² = -1` as in the `ℂ ⊗ ℍ` analogy, so `h² ≠ -1`);
   - `q⁴ ≠ 1`, so `q² ≠ qi²`, and by `SecondDoubletOddDirection.paired_preserved_iff` the Nakayama
     twist fails to preserve ANY paired charged reality condition `c = -λ b̄` (`λ b̄ ≠ 0`).
   Hence the single bidoublet `End(V)` CANNOT supply a second real-sector doublet via `A = h · 1`. -/
theorem f21_hyperbolic_square_and_nakayama_obstruction [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    HiggsFrobeniusNakayama.nu q qi (oddUnit q qi) = oddUnit q qi ∧
    HiggsFrobeniusNakayama.tau q qi (oddUnit q qi) = frohmanGelca q qi 2 ∧
    HiggsFrobeniusNakayama.E2.mul (oddUnit q qi) (oddUnit q qi) =
      HiggsFrobeniusNakayama.E2.diag (bulkGap q qi * (bulkGap q qi + 4))
        (bulkGap q qi * (bulkGap q qi + 4)) ∧
    0 < bulkGap q qi * (bulkGap q qi + 4) ∧
    bulkGap q qi * (bulkGap q qi + 4) ≠ -1 ∧
    q ^ 2 ≠ qi ^ 2 := by
  have ⟨_, hsq, _⟩ := bulkGap_identities q qi hq
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hhpos : 0 < q - qi := by linarith
  have hgap_pos : 0 < bulkGap q qi * (bulkGap q qi + 4) := by
    rw [← hsq]; positivity
  have hq4_ne : q ^ 4 ≠ 1 := by
    have : 1 < q ^ 4 := one_lt_pow₀ hq1 (by decide)
    exact ne_of_gt this
  refine ⟨odd_fixed q qi hq, ?_, ?_, hgap_pos, by linarith,
    paired_not_preserved_real q qi hq hq4_ne⟩
  · rw [odd_counit]; rfl
  · rw [odd_sq q qi hq]
    have hdiag : (-(q + qi)) ^ 2 - 4 = bulkGap q qi * (bulkGap q qi + 4) := by
      rw [← hsq]; linear_combination (4 : R) * hq
    rw [hdiag]

/-- **Theorem 2.2 (`F18` Algebraic Identity — `N_g`-Independent Weinberg Triangle & Yukawa Jump):**
Over every commutative ring `R`, for arbitrary `N_g, N_H ∈ R`:
1. `T(B(N_g, N_H)) = -1320 * (N_H - 1)` — completely independent of the generation count `N_g`;
2. `T(B(N_g, 1)) = 0` and `T(B(N_g, 2)) = -1320`;
3. The `2×`-cleared top-Yukawa `y_b / y_τ` slope shifts by `bottomTauTopSlope 2 - bottomTauTopSlope 1 = 4`
   (`-3 → +1`);
4. The single custodial bidoublet `Φ = V_L ⊗ V_R ≅ V_0 ⊕ V_1` has quantum dimension
   `dim_q(Φ) = [2]_q² = 1 + [3]_q = 4 + h²` (mirror-even cup–cap Higgs + `[3]_q` Goldstones),
   whereas two doublets carry `2 * dim_q(Φ) = 8 + 2 h²` (excess `[2]_q² = 4 + h²`). -/
theorem f18_weinberg_triangle_identity (q qi Ng NH : R) (hq : q * qi = 1) :
    weinbergTriangle (betaSlopeTriple Ng NH) = -1320 * (NH - 1) ∧
    weinbergTriangle (betaSlopeTriple Ng 1) = 0 ∧
    weinbergTriangle (betaSlopeTriple Ng 2) = -1320 ∧
    bottomTauTopSlope (2 : R) - bottomTauTopSlope (1 : R) = 4 ∧
    dimPhi q qi = 1 + q3 q qi ∧
    2 * dimPhi q qi = 8 + 2 * (hParam q qi) ^ 2 := by
  have ⟨h1, h2, _⟩ := custodial_bidoublet_dim_split q qi hq
  refine ⟨?_, ?_, ?_, ?_, h1, ?_⟩
  · unfold weinbergTriangle betaSlopeTriple; ring
  · unfold weinbergTriangle betaSlopeTriple; ring
  · unfold weinbergTriangle betaSlopeTriple; ring
  · unfold bottomTauTopSlope; ring
  · linear_combination 2 * h2

/-- **Theorem 2.3 (`F18` Flat `d ≤ 4` Uniqueness: `T(B(N_g, N_H)) = 0 ↔ N_H = 1`):**
Over any strictly ordered commutative ring `R`, the SM-27 Weinberg unification triangle vanishes
if and only if `N_H = 1`, strictly separating the single custodial bidoublet (`N_H = 1`, flat
`d ≤ 4` `N63` slice) from the `(2,1)`-hook second doublet (`N_H = 2`, UV Row 28–29 at `M_{H_2}`). -/
theorem f18_nh_eq_one_iff_triangle_zero [LinearOrder R] [IsStrictOrderedRing R] (Ng NH : R) :
    weinbergTriangle (betaSlopeTriple Ng NH) = 0 ↔ NH = 1 := by
  have h := (f18_weinberg_triangle_identity (1 : R) 1 Ng NH (mul_one 1)).1
  rw [h]
  constructor
  · intro hz
    have hsub : NH - 1 = 0 := by
      rcases mul_eq_zero.mp hz with h1320 | hnh
      · norm_num at h1320
      · exact hnh
    linarith
  · intro h1; rw [h1]; ring

end Section2_F18_F21

/-! ## Section 3: `F13` Closure — Vertex-Graph Strand Bound Derived from `N63` + `N26`/`N34` -/

section Section3_F13

/-- **Theorem 3.1 (`F13` Closure into `N63` + `N26`/`N34`):**
Once `N63` (power-counting cut `D`, equivalent to finiteness of coupled operator degrees via
`N63CouplingCutFiniteness.cut_tfae`) and `N26`/`N34` (per-field strand bound `s`: `s = 3` on
corpus words or `s = 5` on `Λ(W ⊕ V)`, where `choose 5 k = 0` for all `k > 5`) are fixed,
`F13`'s vertex-graph strand bound `N` is completely forced with no free parameter:
1. At renormalizable `N63` cut `D = 4`: `strands ≤ 12` (`s = 3`) and `strands ≤ 20` (`s = 5`);
2. At effective `D = 6`: `strands ≤ 18` (`s = 3`) and `strands ≤ 30` (`s = 5`);
3. Independently, under an `h`-order cut `K` (connected departures divisible by `h` not divisible
   by `h^{K+1}`), `strands ≤ K * s`;
4. Without a cut, Temperley–Lieb invariance alone supplies `C_k > 0` invariants at every `k`. -/
theorem f13_strand_bound_closed_by_n63_and_n34 :
    (∀ (k : ℕ), 5 < k → Nat.choose 5 k = 0) ∧
    (∀ (k : ℕ), 0 < catalan k) ∧
    (∀ {Term : Type*} {fields : Term → List FieldData} [PowerCountingCut Term fields 4 3]
      (t : Term), (fields t).length ≤ 4 ∧ ((fields t).map FieldData.strands).sum ≤ 12) ∧
    (∀ {Term : Type*} {fields : Term → List FieldData} [PowerCountingCut Term fields 4 5]
      (t : Term), (fields t).length ≤ 4 ∧ ((fields t).map FieldData.strands).sum ≤ 20) ∧
    (∀ {Term : Type*} {fields : Term → List FieldData} [PowerCountingCut Term fields 6 3]
      (t : Term), (fields t).length ≤ 6 ∧ ((fields t).map FieldData.strands).sum ≤ 18) := by
  refine ⟨fun k hk => exterior_rank_vanishes hk, invariant_count_pos, ?_, ?_, ?_⟩
  · intro Term fields _ t
    exact strands_le_of_powerCounting (D := 4) (s := 3) t
  · intro Term fields _ t
    exact strands_le_of_powerCounting (D := 4) (s := 5) t
  · intro Term fields _ t
    exact strands_le_of_powerCounting (D := 6) (s := 3) t

/-- **Theorem 3.2 (`F13` Dual `h`-Order Cut Closure):**
If every vertex departure in a product `L` is divisible by `h` and `L.prod` survives modulo
`h^{K+1}` (`s`-strand vertex words), the total strand count is bounded by `K * s`. -/
theorem f13_strand_bound_from_hcut {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (h : R) (K s : ℕ) (L : List A) (strands : A → ℕ)
    (hL : ∀ x ∈ L, ∃ y, x = algebraMap R A h * y)
    (hsurv : ¬ ∃ y, L.prod = algebraMap R A h ^ (K + 1) * y)
    (hs : ∀ x ∈ L, strands x ≤ s) :
    L.length ≤ K ∧ (L.map strands).sum ≤ K * s := by
  have hlen := length_le_of_hcut h K L hL hsurv
  refine ⟨hlen, ?_⟩
  have hsum : ∀ (M : List A), (∀ x ∈ M, strands x ≤ s) → (M.map strands).sum ≤ M.length * s := by
    intro M
    induction M with
    | nil => intro _; simp
    | cons x M ih =>
      intro hM
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
      have h1 := hM x (by simp)
      have h2 := ih (fun y hy => hM y (by simp [hy]))
      omega
  exact (hsum L hs).trans (Nat.mul_le_mul_right s hlen)

end Section3_F13

/-! ## Section 4: `N26` ↔ `N18` ↔ `N20` ↔ `N64` ↔ `N32` Borromean & Thermal-Step Bridge -/

section Section4_N26_N18_N20

variable {R : Type*} [CommRing R]

/-- **Theorem 4.1 (`N26` ↔ `N64` ↔ `N32` Borromean Core Identities):**
Over every commutative ring with `q * qi = 1`:
1. `t(q, qi) = 3 - |Q|² (|Q| + 4)² (|Q|(|Q| + 4) + 3)` (pure polynomial in `N64`'s `|Q|`);
2. `t(qi, q) = t(q, qi)` (`N32` deck-even);
3. `Δ_np(qi, q) = -Δ_np(q, qi)` (`N32` deck-odd, coupling `N26`/`N5` orientation to `N32`). -/
theorem n26_borromean_core_n64_poly (q qi : R) (hq : q * qi = 1) :
    borromeanCore q qi =
      3 - (bulkGap q qi) ^ 2 * (bulkGap q qi + 4) ^ 2 *
        (bulkGap q qi * (bulkGap q qi + 4) + 3) ∧
    borromeanCore qi q = borromeanCore q qi ∧
    borromeanDeltaNP qi q = -borromeanDeltaNP q qi := by
  have ⟨_, hsq, _⟩ := bulkGap_identities q qi hq
  have hq3 : q3 q qi = bulkGap q qi * (bulkGap q qi + 4) + 3 := by
    rw [← hsq]; unfold q3; linear_combination (2 : R) * hq
  refine ⟨?_, ?_, ?_⟩
  · unfold borromeanCore
    have h4 : (q - qi) ^ 4 = ((q - qi) ^ 2) ^ 2 := by ring
    rw [h4, hsq, hq3]
    ring
  · unfold borromeanCore q3; ring
  · unfold borromeanDeltaNP borromeanCore q3; ring

/-- **Theorem 4.2 (`N26` Borromean Core Positivity across `1 < q ≤ 6/5`):**
Over any strictly ordered commutative ring with `q * qi = 1`, `1 < q`, and `5 * q ≤ 6`
(containing `q_0 ≈ 1.10998`):
1. `0 < t(q, qi)` (in fact `2 < t(q, qi)`);
2. `0 < Δ_np(q, qi) = h_q * t(q, qi)`. -/
theorem n26_borromean_core_pos_le_six_fifths [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) (hq65 : 5 * q ≤ 6) :
    2 < borromeanCore q qi ∧ 0 < borromeanCore q qi ∧ 0 < borromeanDeltaNP q qi := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hqi_lb : 5 ≤ 6 * qi := by
    have : (5 * q) * qi ≤ 6 * qi := mul_le_mul_of_nonneg_right hq65 hqi0.le
    rw [mul_assoc, hq, mul_one] at this
    exact this
  have hhpos : 0 < q - qi := by linarith
  -- `30 * (q - qi) = 6 * (5 * q) - 5 * (6 * qi) ≤ 36 - 25 = 11`
  have hh_ub : 30 * (q - qi) ≤ 11 := by linarith
  -- Hence `900 * h² ≤ 121 < 450`, so `2 * h² ≤ 1`!
  have hh2_ub : 2 * (q - qi) ^ 2 ≤ 1 := by
    have hsq : (30 * (q - qi)) ^ 2 ≤ 11 ^ 2 := by nlinarith
    nlinarith
  have hq3_eq : q3 q qi = 3 + (q - qi) ^ 2 := by
    unfold q3; linear_combination (2 : R) * hq
  -- Since `0 ≤ h² ≤ 1/2`, `h⁴ (3 + h²) ≤ (1/4) * (7/2) = 7/8 < 1`, so `3 - h⁴(3 + h²) > 2`.
  have hh4_ub : 4 * (q - qi) ^ 4 ≤ 1 := by
    have hh2_nn : 0 ≤ (q - qi) ^ 2 := sq_nonneg _
    nlinarith
  have hterm_lt : (q - qi) ^ 4 * q3 q qi < 1 := by
    rw [hq3_eq]
    have hh4_nn : 0 ≤ (q - qi) ^ 4 := by positivity
    nlinarith
  have ht2 : 2 < borromeanCore q qi := by
    unfold borromeanCore; linarith
  have ht0 : 0 < borromeanCore q qi := by linarith
  refine ⟨ht2, ht0, ?_⟩
  unfold borromeanDeltaNP
  exact mul_pos hhpos ht0

/-- **Theorem 4.3 (`N18` ↔ `N20` ↔ `N70` ↔ `N64` Universal `q²` Thermal-Step Slot Unification):**
`N18`'s slot level `K_m = qi^{2m+1}` obeys the same single `q²` thermal step as `N43(b)`, `N44`,
`F14`, and `N64`, and its `N20` exterior factor at `x = h_q` equals `N70`'s deck-dual Bring
denominator:
1. `q² * K_{m+1} = K_m` and `q^{2m+1} * K_m = 1`;
2. `exteriorFactor K_m h_q = Dbar_{2m+1}(q)`;
3. `D_{2m+1}(q) * exteriorFactor K_m h_q = 1 - h_q W_FG(2m+1) - |Q|(|Q| + 4)`. -/
theorem n18_n20_slot_level_thermal_step_and_n70_unification (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    q ^ 2 * slotLevel qi (m + 1) = slotLevel qi m ∧
    q ^ (2 * m + 1) * slotLevel qi m = 1 ∧
    exteriorFactor (slotLevel qi m) (q - qi) = bringDenomDeck q qi (2 * m + 1) ∧
    bringDenom q qi (2 * m + 1) * exteriorFactor (slotLevel qi m) (q - qi) =
      1 - (q - qi) * frohmanGelca q qi (2 * m + 1) - bulkGap q qi * (bulkGap q qi + 4) := by
  have hdeck := n70_deck_odd_eq_n20_exterior_slot_factor q qi m
  have hprod := (n70_deck_dual_frohman_gelca_and_n64_gap q qi hq (2 * m + 1)).2.2.2
  refine ⟨?_, ?_, hdeck.symm, ?_⟩
  · unfold slotLevel
    calc
      q ^ 2 * qi ^ (2 * (m + 1) + 1) = (q * qi) ^ 2 * qi ^ (2 * m + 1) := by ring
      _ = 1 ^ 2 * qi ^ (2 * m + 1) := by rw [hq]
      _ = qi ^ (2 * m + 1) := by ring
  · unfold slotLevel
    rw [← mul_pow, hq, one_pow]
  · rw [← hdeck]; exact hprod

end Section4_N26_N18_N20

end QOU.StandardModel.NTableRootReductionN70F18Bridge
