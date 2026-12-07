import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic
import HeckeTemperleyLieb.OcneanuWeight
import BraidKnotOctonion.TwoRowDimCatalan
import BraidKnotOctonion.BorromeanMarkovTrace
import QOU.Nuclear.WeightedTraceSide
import QOU.Nuclear.PairTermSectorSymmetry
import QOU.Nuclear.NeutralExchangeSplit
import QOU.Nuclear.CoulombNeedsZRemoval
import QOU.MassTheory.QuarkChargeReduction
import QOU.Core.CrossNucleonPairWedderburnZRemoval

/-!
# All-`q` `H₇(q), H₈(q)` Two-Row Wedderburn Pair Identities, Coideal Killing-Norm Hypercharge Slope `1/2`, and Separated-Hadron `Z`-Channel Removal: the field and real-place remainder

The algebraic part of this module lives in `QOU.Core.CrossNucleonPairWedderburnZRemoval` (same
namespace, same declaration names), over a commutative ring with `q⁻¹ = Ring.inverse q`: the
two-row Wedderburn accounting (`zD`, `zDBar`, `twoRowWeightD`, the `H₇`/`H₈` weight and generator
sums), the weighted-trace extension (`rightTrace_*_norm_*`, `rightTrace2_*`, `leftChainOp_*`), the
pair parameter `alphaSix` and `alphaSix_add_betaSix`, and the cross-cluster skein identities
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e; milestone `qou-tnz0`).

This file keeps:

1. `h7_h8_pinned_alphaSix_not_coulomb`, which applies the field-typed
   `PairTermSectorSymmetry.not_coulomb_of_pinned_alpha` to the Core `alphaSix`;
2. §3, the split-bundle hypercharge traces with rational constants over a characteristic-zero field;
3. §4, the `Z`-channel residuals of the field-typed `CoulombNeedsZRemoval.exch`;
4. the archimedean Yukawa decoupling bound.

Archimedean step: T2 sixty_five_div_twenty_four_le_exp_one
-/

namespace QOU.QBeta.CrossNucleonPairWedderburnZRemoval

open scoped BigOperators
open QOU.Mathlib (ballot dimHLF_two_row_sq_sum)
open QOU.SchurWeyl (ocneanuWeight ocneanuWeight_conventionD_eq_zero_of_three_rows)
open QOU.QBeta.WeightedTraceSide (Kw R Rinv rightTrace leftTrace rightTrace_R rightTrace_Rinv
  leftTrace_R)
open QOU.QBeta.PairTermSectorSymmetry (pairTerm not_coulomb_of_pinned_alpha)
open QOU.QBeta.CoulombNeedsZRemoval (exch CoulombShape coulombShape_iff_Z_removed)
open QOU.MassTheory.QuarkChargeReduction (qu qd charges_of_c)

section WeightedTraceExtension

variable {F : Type*} [Field F]

/-- **All-`q` Exclusion of Pure Coulomb on `H₇(q)` and `H₈(q)` (`L7e, L7s, L8e, L8s`):**
In any bar-closed reachable pair-shift span (`σ : F ≃+* F` involutive) whose `Q_B`-centre `α` is
pinned to `α₆(q)`, no pure Coulomb pair term `c + κ Q_A Q_B` (`α = 0`, `κ ≠ 0`) is reachable. -/
theorem h7_h8_pinned_alphaSix_not_coulomb (Reach : Set (F → F → F)) (σ : F ≃+* F)
    (hσ : ∀ x, σ (σ x) = x)
    (hbar : ∀ f ∈ Reach, (fun x y => σ (f (1 - σ x) (1 - σ y))) ∈ Reach) (q : F)
    (hpin : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = alphaSix q)
    (c κ β : F) (hκ : κ ≠ 0) :
    pairTerm c κ 0 β ∉ Reach :=
  not_coulomb_of_pinned_alpha Reach σ hσ hbar (alphaSix q) hpin c κ β hκ


end WeightedTraceExtension

section SplitBundleHyperchargeSlope

variable {K : Type*} [Field K] [CharZero K]

/-- Weak-isospin Cartan generator `T₃ = diag(+1/2, -1/2, 0, 0, 0)` on the 5-dimensional split
bundle `F = V₂ ⊕ W₃*`. -/
def splitT3 : Fin 5 → K := ![1 / 2, -1 / 2, 0, 0, 0]

/-- `SU(2) × SU(3)`-centralizer hypercharge generator `Y = diag(y₂, y₂, y₃, y₃, y₃)` on
`F = V₂ ⊕ W₃*`. -/
def splitY (y2 y3 : K) : Fin 5 → K := ![y2, y2, y3, y3, y3]

/-- Candidate electric charge `Q = T₃ + α_Y · Y` on `F = V₂ ⊕ W₃*`. -/
def splitQ (αY y2 y3 : K) (i : Fin 5) : K := splitT3 i + αY * splitY y2 y3 i

/-- **Weak-Isospin Traces on `F = V₂ ⊕ W₃*`:**
`Tr_F(T₃) = 0`, `Tr_F(T₃²) = 1/2`, and `Tr_F((2 T₃)²) = 2`. -/
theorem splitT3_traces :
    (∑ i : Fin 5, splitT3 (K := K) i = 0) ∧
    (∑ i : Fin 5, (splitT3 (K := K) i) ^ 2 = 1 / 2) ∧
    (∑ i : Fin 5, (2 * splitT3 (K := K) i) ^ 2 = 2) := by
  refine ⟨?_, ?_, ?_⟩ <;> (simp [Fin.sum_univ_five, splitT3]; try norm_num)

/-- **Exact Killing Orthogonality (`Tr_F(T₃ Y) = 0`):** -/
theorem splitT3_orthogonal_splitY (y2 y3 : K) :
    ∑ i : Fin 5, splitT3 i * splitY y2 y3 i = 0 := by
  simp [Fin.sum_univ_five, splitT3, splitY]
  ring

/-- **Traceless `su(5)` Hypercharge Ratio (`Tr_F(Y) = 0 ↔ y₃ = -(2/3) y₂`):** -/
theorem traceless_splitY_iff (y2 y3 : K) :
    (∑ i : Fin 5, splitY y2 y3 i = 0) ↔ y3 = -(2 / 3) * y2 := by
  have hsum_eq : (∑ i : Fin 5, splitY y2 y3 i) = 2 * y2 + 3 * y3 := by
    simp [Fin.sum_univ_five, splitY]
    ring
  rw [hsum_eq]
  constructor
  · intro h
    linear_combination h / 3
  · intro h
    rw [h]
    ring

/-- **Hypercharge Killing Norm `Tr_F((Y/2)²) = 5/6` on `F = V₂ ⊕ W₃*`:**
At the standard weak-doublet unit `y₂ = -1` (`y₃ = 2/3`), `Tr_F((Y/2)²) = 5/6` and
`Tr_F(Y²) = 10/3`. -/
theorem splitY_half_sq_trace :
    (∑ i : Fin 5, (splitY (-1 : K) (2 / 3) i / 2) ^ 2 = 5 / 6) ∧
    (∑ i : Fin 5, (splitY (-1 : K) (2 / 3) i) ^ 2 = 10 / 3) := by
  constructor <;> (simp [Fin.sum_univ_five, splitY]; norm_num)

/-- **Full Chiral SM Generation (`5̄ ⊕ 10`, 15 Weyl States) Killing Traces & `sin²θ_W⁰ = 3/8` (`qou-fbrp`):**
Across one complete chiral generation (`6` `Q_L`, `3` `u_R^c`, `3` `d_R^c`, `2` `L_L`, `1` `e_R^c`),
`Tr_G(T₃²) = 2` and `Tr_G((Y/2)²) = 10/3 = 4 · (5/6)`, giving the exact unrenormalized Weinberg
mixing ratio `3/8` on both `F = V₂ ⊕ W₃*` and `G = 5̄ ⊕ 10`. -/
theorem weinberg_trace_ratio_three_eighths :
    let trF_T3Sq : K := ∑ i : Fin 5, (splitT3 (K := K) i) ^ 2
    let trF_HalfYSq : K := ∑ i : Fin 5, (splitY (-1 : K) (2 / 3) i / 2) ^ 2
    let trG_T3Sq : K := 6 * (1 / 2) ^ 2 + 2 * (1 / 2) ^ 2
    let trG_HalfYSq : K :=
      6 * ((1 / 3 : K) / 2) ^ 2 + 3 * ((-4 / 3 : K) / 2) ^ 2 + 3 * ((2 / 3 : K) / 2) ^ 2 +
        2 * ((-1 : K) / 2) ^ 2 + 1 * ((2 : K) / 2) ^ 2
    trG_T3Sq = 2 ∧
    trG_HalfYSq = 10 / 3 ∧
    trG_HalfYSq = 4 * trF_HalfYSq ∧
    trF_T3Sq / (trF_T3Sq + trF_HalfYSq) = 3 / 8 ∧
    trG_T3Sq / (trG_T3Sq + trG_HalfYSq) = 3 / 8 := by
  dsimp only
  rw [splitT3_traces.2.1, splitY_half_sq_trace.1]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- **Unconditional GMN Slope `α_Y = 1/2` from Coideal Highest-Weight Neutrality (`qou-20sx`):**
On `F = V₂ ⊕ W₃*` at `y₂ = -1`, tracelessness `Tr_F(Y) = 0` together with neutrality of the upper
weak-doublet ray `Q(ν_L) = splitQ α_Y (-1) y₃ 0 = 0` holds **iff** `α_Y = 1/2` and `y₃ = 2/3`. -/
theorem gmn_slope_half_iff (αY y3 : K) :
    (∑ i : Fin 5, splitY (-1 : K) y3 i = 0) ∧ splitQ αY (-1) y3 0 = 0 ↔
      αY = 1 / 2 ∧ y3 = 2 / 3 := by
  rw [traceless_splitY_iff (-1) y3]
  unfold splitQ splitT3 splitY
  simp only [Matrix.cons_val_zero]
  constructor
  · rintro ⟨hy3, hQ⟩
    exact ⟨by linear_combination -hQ, by linear_combination hy3⟩
  · rintro ⟨rfl, rfl⟩
    constructor <;> norm_num

/-- **GMN Slope `α_Y = ±1/2` from Killing-Norm Closure `Tr_F(Q²) = 4/3`:**
By Killing orthogonality `Tr_F(T₃ Y) = 0`, `Tr_F(Q²) = 1/2 + (10/3) α_Y²`, so `Tr_F(Q²) = 4/3`
(matching `Tr_F(T₃²) / Tr_F(Q²) = 3/8`) forces `α_Y² = 1/4` (`α_Y = ±1/2`), and `Q(ν_L) = 0`
selects `α_Y = 1/2` uniquely. -/
theorem gmn_slope_half_from_killing_norm (αY : K) :
    (∑ i : Fin 5, (splitQ αY (-1 : K) (2 / 3) i) ^ 2 = 4 / 3 ↔ αY = 1 / 2 ∨ αY = -1 / 2) ∧
    ((∑ i : Fin 5, (splitQ αY (-1 : K) (2 / 3) i) ^ 2 = 4 / 3 ∧
        splitQ αY (-1) (2 / 3) 0 = 0) ↔ αY = 1 / 2) := by
  have hquad :
      ∑ i : Fin 5, (splitQ αY (-1 : K) (2 / 3) i) ^ 2 = 1 / 2 + (10 / 3) * αY ^ 2 := by
    simp [Fin.sum_univ_five, splitQ, splitT3, splitY]
    ring
  rw [hquad]
  have hiff : (1 / 2 : K) + (10 / 3) * αY ^ 2 = 4 / 3 ↔ αY = 1 / 2 ∨ αY = -1 / 2 := by
    constructor
    · intro h
      have hfac : (αY - 1 / 2) * (αY + 1 / 2) = 0 := by
        linear_combination (3 / 10 : K) * h
      rcases mul_eq_zero.mp hfac with hminus | hplus
      · left; exact sub_eq_zero.mp hminus
      · right; linear_combination hplus
    · rintro (rfl | rfl) <;> norm_num
  refine ⟨hiff, ?_⟩
  rw [hiff]
  unfold splitQ splitT3 splitY
  simp only [Matrix.cons_val_zero]
  constructor
  · rintro ⟨_, h0⟩
    linear_combination -h0
  · rintro rfl
    exact ⟨Or.inl rfl, by norm_num⟩

/-- **Derived Quark Charges `(2/3, -1/3)`, Nucleon Charges `(1, 0)`, and Chiral Anomaly Cancellation:**
Exterior-square primitive coproduct `Y(Q_L) = (-y₂) + (-y₃) = 1 - 2/3 = 1/3` together with the
derived slope `α_Y = 1/2` pins `c = α_Y Y(Q_L) = 1/6` in `QuarkChargeReduction` (over `[CharZero K]`),
deriving `(q_u, q_d) = (2/3, -1/3)`, `(Q_p, Q_n) = (1, 0)`, and exact cancellation of gravitational
`Tr_G(Y)`, mixed `SU(2)² U(1)_Y`, and cubic `Tr_G(Y³)` anomalies. -/
theorem chiral_generation_anomaly_cancellation :
    let y2 : K := -1
    let y3 : K := 2 / 3
    let αY : K := 1 / 2
    let yQL : K := (-y2) + (-y3)
    let c : K := αY * yQL
    yQL = 1 / 3 ∧
    c = 1 / 6 ∧
    qu c = 2 / 3 ∧
    qd c = -1 / 3 ∧
    2 * qu c + qd c = 1 ∧
    qu c + 2 * qd c = 0 ∧
    (6 * yQL + 3 * (-2 * y3) + 3 * y3 + 2 * y2 + 1 * (-2 * y2) = 0) ∧
    (3 * yQL + 1 * y2 = 0) ∧
    (6 * yQL ^ 3 + 3 * (-2 * y3) ^ 3 + 3 * y3 ^ 3 + 2 * y2 ^ 3 + 1 * (-2 * y2) ^ 3 = 0) := by
  dsimp only
  have hc : (1 / 2 : K) * (-(-1) + -(2 / 3)) = 1 / 6 := by ring
  obtain ⟨hqu, hqd⟩ := charges_of_c ((1 / 2 : K) * (-(-1) + -(2 / 3))) hc
  refine ⟨by ring, hc, hqu, hqd, ?_, ?_, by ring, by ring, by ring⟩
  · rw [hqu, hqd]; ring
  · rw [hqu, hqd]; ring

end SplitBundleHyperchargeSlope

section ZChannelRemovalAlgebraic

variable {K : Type*} [Field K]

/-- In the unbroken `λ = 1` limit (`r → 0`), `CoulombNeedsZRemoval.exch` reduces to the Weyl-even
exchange `g² T T' + g'² / 4` and equates `pp = nn` (`(g² + g'²)/4`), exhibiting zero Coulomb
asymmetry between proton pairs and neutron pairs. -/
theorem exch_at_one_pp_eq_nn (g2 gp2 T T' : K) (hs : g2 + gp2 ≠ 0) (h2 : (2 : K) ≠ 0) :
    exch g2 gp2 1 T T' = g2 * T * T' + gp2 * (1 / 2) * (1 / 2) ∧
    exch g2 gp2 1 (1 / 2) (1 / 2) = exch g2 gp2 1 (-1 / 2) (-1 / 2) := by
  unfold exch QOU.QBeta.CoulombNeedsZRemoval.q
  constructor <;> (field_simp; ring)

/-- **Exact Closed-Form `Z`-Contamination Residuals on `(pp, pn, np, nn)`:**
For any surviving `Z`-fraction `lam`, the deviations of `exch g2 gp2 lam` from pure `e² Q Q'`
Coulomb (`(e², 0, 0, 0)`) are exact linear multiples of `lam`. -/
theorem exch_residuals_exact (g2 gp2 lam : K) (hs : g2 + gp2 ≠ 0) (h2 : (2 : K) ≠ 0) :
    let e2 := g2 * gp2 / (g2 + gp2)
    exch g2 gp2 lam (-1 / 2) (-1 / 2) = lam * (g2 + gp2) / 4 ∧
    exch g2 gp2 lam (1 / 2) (-1 / 2) = -lam * (g2 - gp2) / 4 ∧
    exch g2 gp2 lam (-1 / 2) (1 / 2) = -lam * (g2 - gp2) / 4 ∧
    exch g2 gp2 lam (1 / 2) (1 / 2) - e2 = lam * (g2 - gp2) ^ 2 / (4 * (g2 + gp2)) := by
  dsimp only
  have h4 : (4 : K) ≠ 0 := by rw [show (4 : K) = 2 * 2 by norm_num]; exact mul_ne_zero h2 h2
  unfold exch QOU.QBeta.CoulombNeedsZRemoval.q
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (field_simp; ring)

/-- **Neutral Exchange at Unrenormalized `SU(5)` Mixing `g'² = (3/5) g²` (`sin²θ_W⁰ = 3/8`):**
At `g'² = (3/5) g²`, `(pp, pn, np, nn) = ((3/8) g² + (1/40) λ g², -(1/10) λ g², -(1/10) λ g², (2/5) λ g²)`,
collapsing at `λ = 0` to pure `e² = (3/8) g²` Coulomb (`1 : 0 : 0`). -/
theorem exch_at_weinberg_three_eighths [CharZero K] (g2 lam : K) (hg : g2 ≠ 0) :
    let gp2 := (3 / 5 : K) * g2
    exch g2 gp2 lam (1 / 2) (1 / 2) = (3 / 8) * g2 + (1 / 40) * lam * g2 ∧
    exch g2 gp2 lam (1 / 2) (-1 / 2) = -(1 / 10) * lam * g2 ∧
    exch g2 gp2 lam (-1 / 2) (-1 / 2) = (2 / 5) * lam * g2 ∧
    CoulombShape (exch g2 gp2 0) 0 ((3 / 8) * g2) := by
  dsimp only
  have hs : g2 + (3 / 5 : K) * g2 ≠ 0 := by
    have : g2 + (3 / 5 : K) * g2 = (8 / 5 : K) * g2 := by ring
    rw [this]
    exact mul_ne_zero (by norm_num) hg
  unfold CoulombShape exch QOU.QBeta.CoulombNeedsZRemoval.q
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (field_simp; ring)

end ZChannelRemovalAlgebraic

section YukawaZDecouplingArchimedean

/-- Archimedean `ℝ` specialisation of `exch_residuals_exact` (prescribed `§7c` `_real` bridge). -/
theorem exch_residuals_exact_real (g2 gp2 lam : ℝ) (hs : g2 + gp2 ≠ 0) :
    let e2 := g2 * gp2 / (g2 + gp2)
    exch g2 gp2 lam (-1 / 2) (-1 / 2) = lam * (g2 + gp2) / 4 ∧
    exch g2 gp2 lam (1 / 2) (-1 / 2) = -lam * (g2 - gp2) / 4 ∧
    exch g2 gp2 lam (-1 / 2) (1 / 2) = -lam * (g2 - gp2) / 4 ∧
    exch g2 gp2 lam (1 / 2) (1 / 2) - e2 = lam * (g2 - gp2) ^ 2 / (4 * (g2 + gp2)) :=
  exch_residuals_exact (K := ℝ) g2 gp2 lam hs (by norm_num)

/-- Massive-`Z` Yukawa suppression factor `λ(x) = exp(-x)` at dimensionless Compton separation
`x = M_Z r / (ℏ c)`. -/
noncomputable def yukawaZ (x : ℝ) : ℝ := Real.exp (-x)

/-- Degree-4 Taylor lower bound `65 / 24 ≤ exp 1`. -/
theorem sixty_five_div_twenty_four_le_exp_one : (65 / 24 : ℝ) ≤ Real.exp 1 := by
  have h := Real.sum_le_exp_of_nonneg (by positivity : (0 : ℝ) ≤ 1) 5
  have hsum : (∑ i ∈ Finset.range 5, (1 : ℝ) ^ i / i.factorial) = 65 / 24 := by
    simp [Finset.sum_range_succ, Nat.factorial]
    norm_num
  linarith

/-- Elementary rational-power certificate `10²⁸² < exp 653` without numerical axioms. -/
theorem ten_pow_282_lt_exp_653 : (10 : ℝ) ^ (282 : ℕ) < Real.exp 653 := by
  have he1 : (65 / 24 : ℝ) ≤ Real.exp 1 := sixty_five_div_twenty_four_le_exp_one
  have h37 : (10 : ℝ) ^ (16 : ℕ) < (65 / 24 : ℝ) ^ (37 : ℕ) := by norm_num
  have h24 : (10 : ℝ) ^ (10 : ℕ) < (65 / 24 : ℝ) ^ (24 : ℕ) := by norm_num
  have h629 : ((10 : ℝ) ^ (16 : ℕ)) ^ (17 : ℕ) < ((65 / 24 : ℝ) ^ (37 : ℕ)) ^ (17 : ℕ) :=
    pow_lt_pow_left₀ h37 (by positivity) (by decide)
  have h282 : (10 : ℝ) ^ (282 : ℕ) < (65 / 24 : ℝ) ^ (653 : ℕ) := by
    calc
      (10 : ℝ) ^ (282 : ℕ) = ((10 : ℝ) ^ (16 : ℕ)) ^ (17 : ℕ) * (10 : ℝ) ^ (10 : ℕ) := by
            rw [← pow_mul, ← pow_add]
      _ < ((65 / 24 : ℝ) ^ (37 : ℕ)) ^ (17 : ℕ) * (65 / 24 : ℝ) ^ (24 : ℕ) :=
            mul_lt_mul'' h629 h24 (by positivity) (by positivity)
      _ = (65 / 24 : ℝ) ^ (653 : ℕ) := by
            rw [← pow_mul, ← pow_add]
  have hexp653 : (65 / 24 : ℝ) ^ (653 : ℕ) ≤ Real.exp 653 := by
    calc
      (65 / 24 : ℝ) ^ (653 : ℕ) ≤ (Real.exp 1) ^ (653 : ℕ) :=
            pow_le_pow_left₀ (by positivity) he1 653
      _ = Real.exp 653 := by
            rw [← Real.exp_nat_mul]
            norm_num
  exact lt_of_lt_of_le h282 hexp653

/-- **Exponential `Z`-Channel Suppression (`0 < λ(x) < 10⁻²⁸² < 10⁻²⁸⁰` for All `x ≥ 653`):**
Purely mathematical exponential decay bound for any dimensionless separation `x ≥ 653` (evaluated
against physical Compton separations strictly in the companion Python probe). -/
theorem yukawaZ_lt_ten_neg_282 {x : ℝ} (hx : 653 ≤ x) :
    0 < yukawaZ x ∧ yukawaZ x < (10 : ℝ) ^ (-282 : ℤ) ∧ yukawaZ x < (10 : ℝ) ^ (-280 : ℤ) := by
  unfold yukawaZ
  have hpos : 0 < Real.exp (-x) := Real.exp_pos (-x)
  have hgt : (10 : ℝ) ^ (282 : ℕ) < Real.exp x :=
    lt_of_lt_of_le ten_pow_282_lt_exp_653 (Real.exp_le_exp.mpr hx)
  have hlt282 : Real.exp (-x) < (10 : ℝ) ^ (-282 : ℤ) := by
    have hz : (10 : ℝ) ^ (-282 : ℤ) = ((10 : ℝ) ^ (282 : ℕ))⁻¹ := by
      rw [show (-282 : ℤ) = -(282 : ℕ) by rfl, zpow_neg, zpow_natCast]
    rw [Real.exp_neg, hz]
    exact inv_strictAnti₀ (by positivity) hgt
  have hp282 : 0 < (10 : ℝ) ^ (-282 : ℤ) := zpow_pos (by positivity) (-282)
  have h100_eq : (10 : ℝ) ^ (-280 : ℤ) = 100 * (10 : ℝ) ^ (-282 : ℤ) := by
    rw [show (-280 : ℤ) = -282 + 2 by norm_num, zpow_add₀ (by norm_num)]
    norm_num
    ring
  have h280 : (10 : ℝ) ^ (-282 : ℤ) < (10 : ℝ) ^ (-280 : ℤ) := by linarith
  exact ⟨hpos, hlt282, lt_trans hlt282 h280⟩

/-- **Separated-Hadron `> 280`-Digit Pure-Coulomb Isolation (`pp : pn : nn = 1 : 0 : 0`):**
For any electroweak couplings in the cone `(1/4) g² ≤ g'² ≤ g²` (containing the unrenormalized
`SU(5)` ratio `g'² = (3/5) g²`) and any dimensionless separation `x ≥ 653`, the photon coupling
`e² = g² g'² / (g² + g'²)` is strictly positive and all neutral-current `Z`-contamination terms in
`exch g2 gp2 (yukawaZ x)` are suppressed relative to `e²` below `10⁻²⁸⁰`:
`|(pp - e²)/e²| < 10⁻²⁸⁰`, `|pn/e²| < 10⁻²⁸⁰`, `|nn/e²| < 10⁻²⁸⁰`, and `|(pn - nn)/e²| < 10⁻²⁸⁰`. -/
theorem nuclear_z_channel_coulomb_isolation_280_digits {g2 gp2 x : ℝ}
    (hg : 0 < g2) (hlo : (1 / 4) * g2 ≤ gp2) (hhi : gp2 ≤ g2) (hx : 653 ≤ x) :
    let e2 := g2 * gp2 / (g2 + gp2)
    let lam := yukawaZ x
    0 < e2 ∧
    |exch g2 gp2 lam (1 / 2) (1 / 2) - e2| / e2 < (10 : ℝ) ^ (-280 : ℤ) ∧
    |exch g2 gp2 lam (1 / 2) (-1 / 2)| / e2 < (10 : ℝ) ^ (-280 : ℤ) ∧
    |exch g2 gp2 lam (-1 / 2) (-1 / 2)| / e2 < (10 : ℝ) ^ (-280 : ℤ) ∧
    |exch g2 gp2 lam (1 / 2) (-1 / 2) - exch g2 gp2 lam (-1 / 2) (-1 / 2)| / e2 <
      (10 : ℝ) ^ (-280 : ℤ) := by
  dsimp only
  have hgp : 0 < gp2 := by linarith
  have hs_pos : 0 < g2 + gp2 := by linarith
  have hs : g2 + gp2 ≠ 0 := hs_pos.ne'
  have h2 : (2 : ℝ) ≠ 0 := by norm_num
  set e2 : ℝ := g2 * gp2 / (g2 + gp2)
  have he2 : 0 < e2 := div_pos (mul_pos hg hgp) hs_pos
  obtain ⟨hlam_pos, hlam_lt, -⟩ := yukawaZ_lt_ten_neg_282 hx
  obtain ⟨hnn, hpn, -, hpp⟩ := exch_residuals_exact g2 gp2 (yukawaZ x) hs h2
  have hpnsub := QOU.QBeta.CoulombNeedsZRemoval.pn_sub_nn g2 gp2 (yukawaZ x) hs h2
  have he2_ge : g2 / 8 ≤ e2 := by
    unfold e2
    rw [le_div_iff₀ hs_pos]
    nlinarith
  have hsum_le : (g2 + gp2) / (4 * e2) ≤ 4 := by
    rw [div_le_iff₀ (by positivity)]
    nlinarith
  have hp282 : 0 < (10 : ℝ) ^ (-282 : ℤ) := zpow_pos (by positivity) (-282)
  have h100_eq : (10 : ℝ) ^ (-280 : ℤ) = 100 * (10 : ℝ) ^ (-282 : ℤ) := by
    rw [show (-280 : ℤ) = -282 + 2 by norm_num, zpow_add₀ (by norm_num)]
    norm_num
    ring
  have h100 : 4 * yukawaZ x < (10 : ℝ) ^ (-280 : ℤ) := by linarith
  have hdiff_nonneg : 0 ≤ g2 - gp2 := by linarith
  refine ⟨he2, ?_, ?_, ?_, ?_⟩
  · rw [hpp, abs_of_nonneg (by positivity)]
    have hle : yukawaZ x * (g2 - gp2) ^ 2 / (4 * (g2 + gp2)) / e2 ≤ 4 * yukawaZ x := by
      have hsq : (g2 - gp2) ^ 2 ≤ (g2 + gp2) ^ 2 := by nlinarith
      have hnum_le : yukawaZ x * (g2 - gp2) ^ 2 ≤ yukawaZ x * (g2 + gp2) ^ 2 :=
        mul_le_mul_of_nonneg_left hsq hlam_pos.le
      have hstep :
          yukawaZ x * (g2 - gp2) ^ 2 / (4 * (g2 + gp2)) ≤ yukawaZ x * (g2 + gp2) / 4 := by
        calc
          yukawaZ x * (g2 - gp2) ^ 2 / (4 * (g2 + gp2))
            ≤ yukawaZ x * (g2 + gp2) ^ 2 / (4 * (g2 + gp2)) :=
                div_le_div_of_nonneg_right hnum_le (by positivity)
          _ = yukawaZ x * (g2 + gp2) / 4 := by field_simp
      rw [div_le_iff₀ he2]
      calc
        yukawaZ x * (g2 - gp2) ^ 2 / (4 * (g2 + gp2))
          ≤ yukawaZ x * (g2 + gp2) / 4 := hstep
        _ = yukawaZ x * ((g2 + gp2) / (4 * e2)) * e2 := by field_simp
        _ ≤ yukawaZ x * 4 * e2 :=
              mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsum_le hlam_pos.le) he2.le
        _ = 4 * yukawaZ x * e2 := by ring
    exact lt_of_le_of_lt hle h100
  · rw [hpn, show -yukawaZ x * (g2 - gp2) / 4 = -(yukawaZ x * (g2 - gp2) / 4) by ring,
      abs_neg, abs_of_nonneg (by positivity)]
    have hle : yukawaZ x * (g2 - gp2) / 4 / e2 ≤ 4 * yukawaZ x := by
      rw [div_le_iff₀ he2]
      have h2' : yukawaZ x * (g2 - gp2) / 4 ≤ yukawaZ x * (g2 + gp2) / 4 := by nlinarith
      calc
        yukawaZ x * (g2 - gp2) / 4 ≤ yukawaZ x * (g2 + gp2) / 4 := h2'
        _ = yukawaZ x * ((g2 + gp2) / (4 * e2)) * e2 := by field_simp
        _ ≤ yukawaZ x * 4 * e2 :=
              mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsum_le hlam_pos.le) he2.le
        _ = 4 * yukawaZ x * e2 := by ring
    exact lt_of_le_of_lt hle h100
  · rw [hnn, abs_of_nonneg (by positivity)]
    have hle : yukawaZ x * (g2 + gp2) / 4 / e2 ≤ 4 * yukawaZ x := by
      rw [div_le_iff₀ he2]
      calc
        yukawaZ x * (g2 + gp2) / 4 = yukawaZ x * ((g2 + gp2) / (4 * e2)) * e2 := by field_simp
        _ ≤ yukawaZ x * 4 * e2 :=
              mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsum_le hlam_pos.le) he2.le
        _ = 4 * yukawaZ x * e2 := by ring
    exact lt_of_le_of_lt hle h100
  · rw [hpnsub, abs_neg, abs_of_nonneg (by positivity)]
    have hle : yukawaZ x * g2 / 2 / e2 ≤ 4 * yukawaZ x := by
      rw [div_le_iff₀ he2]
      nlinarith
    exact lt_of_le_of_lt hle h100

end YukawaZDecouplingArchimedean

end QOU.QBeta.CrossNucleonPairWedderburnZRemoval
