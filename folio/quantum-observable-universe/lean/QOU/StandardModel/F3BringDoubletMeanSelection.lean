/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Algebraic Selection Analysis of Open Free Factor `F3` (`m_{ν₂}/m_{ν₃}` Doublet-Mean Normalization)

Pure Stage-`T2` formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Matrix`, `0 Classical`) analyzing
the `O(h⁴)` doublet-mean normalization ambiguity of `F3` (`intro-named-choices.md`):
```
  r_inv(q) = 16 h² / [2]_q² = 4 h² / μ_Φ     (k = -1: normalized custodial-bidoublet readout)
  r_0(q)   = 4 h²                             (k =  0: classical dim(Φ) = 4 baseline)
  r_mul(q) = [2]_q² h²      = 4 h² · μ_Φ     (k = +1: unnormalized quantum-trace product)
```
where `h = q - q⁻¹`, `[2]_q = q + q⁻¹`, `[3]_q = q² + 1 + q⁻²`, `dim_q(Φ) = [2]_q² = 4 + h² = 1 + [3]_q`
is the retired `F5` custodial Higgs bidoublet `Φ = V_L ⊗ V_R ≅ V_0 ⊕ V_1`, and
`μ_Φ = dim_q(Φ) / dim(Φ) = [2]_q² / 4 = ([2]_q / 2)² = μ_{V₁}²` is the squared `N18` canonical
doublet trace mean.

## Summary of proved results
1. **Section 1 (`N18` + `F5` Bidoublet-Mean Ladder & Singlet–Triplet Probability Transfer):**
   * `f3_mu_phi_ladder_identities`: proves `4 μ_Φ = [2]_q²`, `[2]_q² r_inv = 16 h²`,
     `r_mul = μ_Φ r_0`, and `r_inv · r_mul = r_0²` cleanly in `[CommRing R]`.
   * `f3_custodial_probability_transfer`: for the normalized quantum-dimension probability
     weights `w_0 = 1/[2]_q²` (singlet `V_0`) and `w_1 = [3]_q/[2]_q²` (Goldstone triplet `V_1`)
     on `Φ = V_0 ⊕ V_1`, proves the exact identities
     `w_0 + w_1 = 1` and `1 - 4 w_0 = 4 w_1 - 3 = w_1 - 3 w_0 = h² / [2]_q² = a_e²`,
     linking `r_inv = 16 (w_1 - 3 w_0) = 16 a_e²` directly to both `F5`'s custodial
     probability transfer and `F9`/`F10`'s `[2]_q`-normalized skew-Cayley step `a_e = h/[2]_q`.
2. **Section 2 (`N32` Deck-Map Parity & Ocneanu–Jones Markov-Norm Factorization):**
   * `f3_deck_involution_invariance`: all three `F3` arms are strictly bar-even (`q ↔ q⁻¹`).
   * `markov_z2_deck_asymmetry_and_norm_factorization`: the raw weak Markov weight
     `z_2(q) = q²/[2]_q` breaks deck parity (`z_2(q) - z_2(q⁻¹) = h`), whereas its bar-even
     particle–antiparticle product satisfies `z_2(q) z_2(q⁻¹) = 1/[2]_q² = w_0`, yielding
     `r_inv = 16 z_2(q) z_2(q⁻¹) (z_2(q) - z_2(q⁻¹))²`.
3. **Section 3 (Complete `ℤ`-Classification Theorem — Unique Globally Monotone & Bounded Arm):**
   Across the entire infinite integer family `r_k(u) = 4 u · ((4 + u)/4)^k` (`u = h² > 0`, `k ∈ ℤ`):
   * `f3_inv_strict_monotone_and_bounded`: `k = -1` (`r_inv = 16 u / (4 + u)`) is strictly
     positive, strictly increasing in `u > 0` (cleared gap `64 (u₂ - u₁) > 0`), and uniformly
     bounded above by `16` (cleared headroom `16 (4 + u) - 16 u = 64 > 0`).
   * `f3_nonneg_ladder_unbounded`: EVERY `k ≥ 0` (including `r_0` and `r_mul`) is unbounded on
     `u > 0` (explicit constructive witness `u = B + 1` exceeds any `B ≥ 0`).
   * `f3_sub_minus_one_ladder_nonmonotone`: EVERY `k ≤ -2` fails monotonicity between the explicit
     pair `u₁ = 4 < 12 = u₂` (cleared ratio `3 < 2^{|k|}`).
   * `f3_well_posedness_selects_k_neg_one`: under the explicit conditional premise
     `F3LadderWellPosednessPremise R k` (global strict monotonicity + uniform boundedness on
     `u > 0`, zero global instances), **`k = -1` (`r_inv`) is uniquely forced over all `k : ℤ`**.
4. **Section 4 (Normal-Ordering Domain Nesting & Seesaw Phenomenology Monotonicity):**
   * `f3_normal_ordering_thresholds`: exact NO thresholds `15 h² < 4` (`r_inv`), `4 h² < 1`
     (`r_0`), `h⁴ + 4 h² < 1` (`r_mul`), strict domain nesting `D_mul ⊂neq D_0 ⊂neq D_inv`,
     strict separation at `4 h² = 1`, and simultaneous NO validity on `0 < 5 h² < 1`.
   * `f3_seesaw_phenomenology_monotonicity`: strict ordering across arms for `Δm²₂₁/Δm²₃₁`,
     cosmological `Σ m_ν`, KATRIN `m_β²`, and constructive Majorana `m_{ββ}^{max}`.
5. **Section 5 (Master Package & Concrete `ℤ` Non-Vacuity Witness).**

## Honest Conditional Scope
This module proves unconditionally that `r_inv` is the unique globally monotone and uniformly
bounded member of the `μ_Φ^k` ladder (`k ∈ ℤ`) and equals the `N18`+`F5` normalized custodial
bidoublet transfer `16 (w_1 - 3 w_0) = 16 a_e² = 16 z_2 z_2bar (z_2 - z_2bar)²`. At fixed finite
`q_0`, `r_0(q_0)` and `r_mul(q_0)` remain algebraically consistent if global boundedness and
`τ_Φ`-normalized readout are not imposed; therefore `F3LadderWellPosednessPremise` is kept an
explicit conditional structure with zero global instances.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F3BringDoubletMeanSelection

/-! ## Basic Ring-First Definitions (`[CommRing R]`) -/

section BasicDefs

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[2]_q = q + qi`. -/
def q2 (q qi : R) : R := q + qi

/-- Balanced skein parameter `h = q - qi`. -/
def hSkein (q qi : R) : R := q - qi

/-- Balanced spin-1 quantum dimension `[3]_q = q² + 1 + qi²`. -/
def q3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Custodial Higgs bidoublet quantum dimension `dim_q(Φ) = [2]_q²`. -/
def dimPhi (q qi : R) : R := (q2 q qi) ^ 2

/-- Cleared numerator of the `k = -1` normalized `F3` ratio `r_inv = 16 h² / [2]_q²`
(denominator `dimPhi q qi = [2]_q²`). -/
def f3InvNum (q qi : R) : R := 16 * (hSkein q qi) ^ 2

/-- Classical-4 `k = 0` baseline `r_0 = 4 h²`. -/
def f3Class4 (q qi : R) : R := 4 * (hSkein q qi) ^ 2

/-- Unnormalized `k = +1` doublet-product arm `r_mul = [2]_q² h² = 4 h² + h⁴`. -/
def f3Mul (q qi : R) : R := dimPhi q qi * (hSkein q qi) ^ 2

/-- Cleared numerator of `r_k(u) = 4 u · ((4 + u)/4)^k` for `k : ℕ` (`u = h²`, denominator `4^k`). -/
def ladderPosNum (u : R) (k : ℕ) : R := 4 * u * (4 + u) ^ k

/-- Cleared denominator `4^k` of `r_k(u)` for `k : ℕ`. -/
def ladderPosDen (k : ℕ) : R := (4 : R) ^ k

/-- Cleared numerator of `r_{-m}(u) = 4 u / ((4 + u)/4)^m = 4^{m+1} u / (4 + u)^m` for `m : ℕ`. -/
def ladderNegNum (u : R) (m : ℕ) : R := 4 * (4 : R) ^ m * u

/-- Cleared denominator `(4 + u)^m` of `r_{-m}(u)` for `m : ℕ`. -/
def ladderNegDen (u : R) (m : ℕ) : R := (4 + u) ^ m

end BasicDefs

/-! ## Section 1: `N18` + `F5` Bidoublet-Mean Ladder & Singlet–Triplet Probability Transfer -/

section CustodialBidoubletTransfer

variable {R : Type*} [CommRing R]

/-- Fundamental `F5` custodial bidoublet identities (`Φ = V_L ⊗ V_R ≅ V_0 ⊕ V_1`):
`[2]_q² = 4 + h² = 1 + [3]_q`, `[3]_q = 3 + h²`, and `4 [3]_q - 3 [2]_q² = h²`. -/
theorem custodial_bidoublet_identities (q qi : R) (hq : q * qi = 1) :
    dimPhi q qi = 4 + (hSkein q qi) ^ 2 ∧
    dimPhi q qi = 1 + q3 q qi ∧
    q3 q qi = 3 + (hSkein q qi) ^ 2 ∧
    4 * q3 q qi - 3 * dimPhi q qi = (hSkein q qi) ^ 2 := by
  unfold dimPhi q2 q3 hSkein
  have h1 : (q + qi) ^ 2 = 4 + (q - qi) ^ 2 := by
    calc
      (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 4 * 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 4 + (q - qi) ^ 2 := by ring
  have h2 : (q + qi) ^ 2 = 1 + (q ^ 2 + 1 + qi ^ 2) := by
    calc
      (q + qi) ^ 2 = 2 * (q * qi) + q ^ 2 + qi ^ 2 := by ring
      _ = 2 * 1 + q ^ 2 + qi ^ 2 := by rw [hq]
      _ = 1 + (q ^ 2 + 1 + qi ^ 2) := by ring
  have h3 : q ^ 2 + 1 + qi ^ 2 = 3 + (q - qi) ^ 2 := by
    calc
      q ^ 2 + 1 + qi ^ 2 = 2 * (q * qi) + 1 + (q - qi) ^ 2 := by ring
      _ = 2 * 1 + 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 3 + (q - qi) ^ 2 := by ring
  refine ⟨h1, h2, h3, ?_⟩
  rw [h1, h3]
  ring

/-- **Exact `μ_Φ`-Exponent Ladder Connecting `N18`, `F5`, and `F3`:**
Given the `N18` doublet mean `2 μ_{V₁} = [2]_q`, the `F5` bidoublet mean `μ_Φ = μ_{V₁}²`,
and the `k = -1` normalized ratio `μ_Φ · r_inv = 4 h²`:
1. `4 μ_Φ = dim_q(Φ) = [2]_q² = 4 + h²`;
2. `dim_q(Φ) · r_inv = 16 h²` (`f3InvNum`);
3. `r_mul = μ_Φ · r_0` (`[2]_q² h² = μ_Φ · (4 h²)`);
4. `r_inv · r_mul = r_0²` (exact geometric-mean lock). -/
theorem f3_mu_phi_ladder_identities (q qi μV1 μPhi rInv : R) (hq : q * qi = 1)
    (hV1 : 2 * μV1 = q2 q qi) (hPhi : μPhi = μV1 ^ 2)
    (hInv : μPhi * rInv = f3Class4 q qi) :
    4 * μPhi = dimPhi q qi ∧
    dimPhi q qi * rInv = f3InvNum q qi ∧
    f3Mul q qi = μPhi * f3Class4 q qi ∧
    rInv * f3Mul q qi = (f3Class4 q qi) ^ 2 := by
  have h4mu : 4 * μPhi = dimPhi q qi := by
    unfold dimPhi
    rw [hPhi, ← hV1]
    ring
  have hdim_inv : dimPhi q qi * rInv = f3InvNum q qi := by
    calc
      dimPhi q qi * rInv = (4 * μPhi) * rInv := by rw [h4mu]
      _ = 4 * (μPhi * rInv) := by ring
      _ = 4 * f3Class4 q qi := by rw [hInv]
      _ = f3InvNum q qi := by unfold f3Class4 f3InvNum; ring
  have hmul : f3Mul q qi = μPhi * f3Class4 q qi := by
    unfold f3Mul f3Class4
    rw [← h4mu]
    ring
  have hgm : rInv * f3Mul q qi = (f3Class4 q qi) ^ 2 := by
    calc
      rInv * f3Mul q qi = rInv * (μPhi * f3Class4 q qi) := by rw [hmul]
      _ = (μPhi * rInv) * f3Class4 q qi := by ring
      _ = f3Class4 q qi * f3Class4 q qi := by rw [hInv]
      _ = (f3Class4 q qi) ^ 2 := by ring
  have _ := hq
  exact ⟨h4mu, hdim_inv, hmul, hgm⟩

/-- **Exact `F5` Custodial Singlet–Triplet Probability Transfer & `F9`/`F10` Step Unification:**
For the normalized quantum-state weights `w_0 = 1/[2]_q²` (singlet `V_0`) and
`w_1 = [3]_q/[2]_q²` (triplet `V_1`) on `Φ = V_0 ⊕ V_1`, and the `[2]_q`-normalized skew-Cayley
step `a_e = h/[2]_q` (`[2]_q a_e = h`):
1. `dim_q(Φ) · (w_0 + w_1) = dim_q(Φ)` (probability partition of unity);
2. `dim_q(Φ) · (1 - 4 w_0) = h²`, `dim_q(Φ) · (4 w_1 - 3) = h²`, `dim_q(Φ) · (w_1 - 3 w_0) = h²`;
3. `dim_q(Φ) · (4 w_0 + a_e²) = dim_q(Φ)` (exact probability identity `1/μ_Φ + tanh²(ln q) = 1`);
4. `dim_q(Φ) · (16 (w_1 - 3 w_0)) = f3InvNum` and `dim_q(Φ) · (16 a_e²) = f3InvNum`. -/
theorem f3_custodial_probability_transfer (q qi w0 w1 ae : R) (hq : q * qi = 1)
    (hw0 : dimPhi q qi * w0 = 1) (hw1 : dimPhi q qi * w1 = q3 q qi)
    (hae : q2 q qi * ae = hSkein q qi) :
    dimPhi q qi * (w0 + w1) = dimPhi q qi ∧
    dimPhi q qi * (1 - 4 * w0) = (hSkein q qi) ^ 2 ∧
    dimPhi q qi * (4 * w1 - 3) = (hSkein q qi) ^ 2 ∧
    dimPhi q qi * (w1 - 3 * w0) = (hSkein q qi) ^ 2 ∧
    dimPhi q qi * (4 * w0 + ae ^ 2) = dimPhi q qi ∧
    dimPhi q qi * (16 * (w1 - 3 * w0)) = f3InvNum q qi ∧
    dimPhi q qi * (16 * ae ^ 2) = f3InvNum q qi := by
  obtain ⟨hd4, hd13, hq3, h43⟩ := custodial_bidoublet_identities q qi hq
  have hae2 : dimPhi q qi * ae ^ 2 = (hSkein q qi) ^ 2 := by
    unfold dimPhi
    calc
      (q2 q qi) ^ 2 * ae ^ 2 = (q2 q qi * ae) ^ 2 := by ring
      _ = (hSkein q qi) ^ 2 := by rw [hae]
  have hsum : dimPhi q qi * (w0 + w1) = dimPhi q qi := by
    calc
      dimPhi q qi * (w0 + w1) = dimPhi q qi * w0 + dimPhi q qi * w1 := by ring
      _ = 1 + q3 q qi := by rw [hw0, hw1]
      _ = dimPhi q qi := hd13.symm
  have h1m4w0 : dimPhi q qi * (1 - 4 * w0) = (hSkein q qi) ^ 2 := by
    calc
      dimPhi q qi * (1 - 4 * w0) = dimPhi q qi - 4 * (dimPhi q qi * w0) := by ring
      _ = (4 + (hSkein q qi) ^ 2) - 4 * 1 := by rw [hw0, hd4]
      _ = (hSkein q qi) ^ 2 := by ring
  have h4w1m3 : dimPhi q qi * (4 * w1 - 3) = (hSkein q qi) ^ 2 := by
    calc
      dimPhi q qi * (4 * w1 - 3) = 4 * (dimPhi q qi * w1) - 3 * dimPhi q qi := by ring
      _ = 4 * q3 q qi - 3 * dimPhi q qi := by rw [hw1]
      _ = (hSkein q qi) ^ 2 := h43
  have hw1m3w0 : dimPhi q qi * (w1 - 3 * w0) = (hSkein q qi) ^ 2 := by
    calc
      dimPhi q qi * (w1 - 3 * w0) = dimPhi q qi * w1 - 3 * (dimPhi q qi * w0) := by ring
      _ = q3 q qi - 3 * 1 := by rw [hw1, hw0]
      _ = (3 + (hSkein q qi) ^ 2) - 3 := by rw [hq3]; ring
      _ = (hSkein q qi) ^ 2 := by ring
  have hpart : dimPhi q qi * (4 * w0 + ae ^ 2) = dimPhi q qi := by
    calc
      dimPhi q qi * (4 * w0 + ae ^ 2) = 4 * (dimPhi q qi * w0) + dimPhi q qi * ae ^ 2 := by ring
      _ = 4 * 1 + (hSkein q qi) ^ 2 := by rw [hw0, hae2]
      _ = dimPhi q qi := by rw [hd4]; ring
  have h16w : dimPhi q qi * (16 * (w1 - 3 * w0)) = f3InvNum q qi := by
    unfold f3InvNum
    calc
      dimPhi q qi * (16 * (w1 - 3 * w0)) = 16 * (dimPhi q qi * (w1 - 3 * w0)) := by ring
      _ = 16 * (hSkein q qi) ^ 2 := by rw [hw1m3w0]
  have h16a : dimPhi q qi * (16 * ae ^ 2) = f3InvNum q qi := by
    unfold f3InvNum
    calc
      dimPhi q qi * (16 * ae ^ 2) = 16 * (dimPhi q qi * ae ^ 2) := by ring
      _ = 16 * (hSkein q qi) ^ 2 := by rw [hae2]
  exact ⟨hsum, h1m4w0, h4w1m3, hw1m3w0, hpart, h16w, h16a⟩

/-- Agreement between the general `u = h²` ladder definitions and the three canonical `F3` arms
at `k = -1` (`m = 1`), `k = 0`, and `k = +1`. -/
theorem f3_ladder_specializations (q qi : R) (hq : q * qi = 1) :
    ladderNegNum ((hSkein q qi) ^ 2) 1 = f3InvNum q qi ∧
    ladderNegDen ((hSkein q qi) ^ 2) 1 = dimPhi q qi ∧
    ladderPosNum ((hSkein q qi) ^ 2) 0 = f3Class4 q qi ∧
    ladderPosDen (R := R) 0 = 1 ∧
    ladderPosNum ((hSkein q qi) ^ 2) 1 = 4 * f3Mul q qi ∧
    ladderPosDen (R := R) 1 = 4 := by
  have hd := (custodial_bidoublet_identities q qi hq).1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold ladderNegNum f3InvNum; ring
  · unfold ladderNegDen; rw [hd]; ring
  · unfold ladderPosNum f3Class4; ring
  · unfold ladderPosDen; ring
  · unfold ladderPosNum f3Mul; rw [hd]; ring
  · unfold ladderPosDen; ring

end CustodialBidoubletTransfer

/-! ## Section 2: `N32` Deck-Map Parity & Ocneanu–Jones Markov-Norm Factorization -/

section DeckParityAndMarkovNorm

variable {R : Type*} [CommRing R]

/-- **Exact `N32` Deck-Involution (`q ↔ q⁻¹`) Parity of `F3`:**
`[2]_q`, `dim_q(Φ)`, and all three `F3` arms (`f3InvNum`, `f3Class4`, `f3Mul`) are strictly
bar-even, while `h` is strictly bar-odd (`h(q⁻¹) = -h(q)`). -/
theorem f3_deck_involution_invariance (q qi : R) :
    q2 qi q = q2 q qi ∧
    hSkein qi q = -hSkein q qi ∧
    dimPhi qi q = dimPhi q qi ∧
    f3InvNum qi q = f3InvNum q qi ∧
    f3Class4 qi q = f3Class4 q qi ∧
    f3Mul qi q = f3Mul q qi := by
  unfold f3InvNum f3Class4 f3Mul dimPhi q2 hSkein
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Weak Markov Weight `z_2 = q²/[2]_q` Deck Asymmetry & Bar-Even `F3` Norm Factorization:**
Given `[2]_q z_2 = q²` and `[2]_q z_2bar = qi²` with `q · qi = 1`:
1. `[2]_q (z_2 - z_2bar) = [2]_q h` (raw `z_2` breaks `N32` deck symmetry by `h`);
2. `dim_q(Φ) · (z_2 · z_2bar) = 1` (exact particle–antiparticle Markov norm equals `w_0 = 1/[2]_q²`);
3. `dim_q(Φ) · (16 z_2 z_2bar h²) = f3InvNum` and
   `dim_q(Φ)² · (16 z_2 z_2bar (z_2 - z_2bar)²) = dim_q(Φ) · f3InvNum`
   (cleared form of `r_inv = 16 z_2 z_2bar (z_2 - z_2bar)²`). -/
theorem markov_z2_deck_asymmetry_and_norm_factorization (q qi z2 z2bar : R) (hq : q * qi = 1)
    (hz : q2 q qi * z2 = q ^ 2) (hzb : q2 q qi * z2bar = qi ^ 2) :
    q2 q qi * (z2 - z2bar) = q2 q qi * hSkein q qi ∧
    dimPhi q qi * (z2 * z2bar) = 1 ∧
    dimPhi q qi * (16 * (z2 * z2bar) * (hSkein q qi) ^ 2) = f3InvNum q qi ∧
    (dimPhi q qi) ^ 2 * (16 * (z2 * z2bar) * (z2 - z2bar) ^ 2) =
      dimPhi q qi * f3InvNum q qi := by
  have hdiff : q2 q qi * (z2 - z2bar) = q2 q qi * hSkein q qi := by
    calc
      q2 q qi * (z2 - z2bar) = q2 q qi * z2 - q2 q qi * z2bar := by ring
      _ = q ^ 2 - qi ^ 2 := by rw [hz, hzb]
      _ = q2 q qi * hSkein q qi := by unfold q2 hSkein; ring
  have hprod : dimPhi q qi * (z2 * z2bar) = 1 := by
    unfold dimPhi
    calc
      (q2 q qi) ^ 2 * (z2 * z2bar) = (q2 q qi * z2) * (q2 q qi * z2bar) := by ring
      _ = q ^ 2 * qi ^ 2 := by rw [hz, hzb]
      _ = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hq]
      _ = 1 := by ring
  have hfac1 : dimPhi q qi * (16 * (z2 * z2bar) * (hSkein q qi) ^ 2) = f3InvNum q qi := by
    unfold f3InvNum
    calc
      dimPhi q qi * (16 * (z2 * z2bar) * (hSkein q qi) ^ 2) =
          16 * (dimPhi q qi * (z2 * z2bar)) * (hSkein q qi) ^ 2 := by ring
      _ = 16 * 1 * (hSkein q qi) ^ 2 := by rw [hprod]
      _ = 16 * (hSkein q qi) ^ 2 := by ring
  have hfac2 :
      (dimPhi q qi) ^ 2 * (16 * (z2 * z2bar) * (z2 - z2bar) ^ 2) =
        dimPhi q qi * f3InvNum q qi := by
    unfold f3InvNum
    have hsq : dimPhi q qi * (z2 - z2bar) ^ 2 = dimPhi q qi * (hSkein q qi) ^ 2 := by
      unfold dimPhi
      calc
        (q2 q qi) ^ 2 * (z2 - z2bar) ^ 2 = (q2 q qi * (z2 - z2bar)) ^ 2 := by ring
        _ = (q2 q qi * hSkein q qi) ^ 2 := by rw [hdiff]
        _ = (q2 q qi) ^ 2 * (hSkein q qi) ^ 2 := by ring
    calc
      (dimPhi q qi) ^ 2 * (16 * (z2 * z2bar) * (z2 - z2bar) ^ 2) =
          16 * (dimPhi q qi * (z2 * z2bar)) * (dimPhi q qi * (z2 - z2bar) ^ 2) := by ring
      _ = 16 * 1 * (dimPhi q qi * (hSkein q qi) ^ 2) := by rw [hprod, hsq]
      _ = dimPhi q qi * (16 * (hSkein q qi) ^ 2) := by ring
  exact ⟨hdiff, hprod, hfac1, hfac2⟩

end DeckParityAndMarkovNorm

/-! ## Section 3: Complete `ℤ`-Classification Theorem — Unique Globally Monotone & Bounded Arm -/

section CompleteLadderClassification

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_pos_of_pos (a : R) (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by norm_num
  | n + 1 => by
    have ih := pow_pos_of_pos a ha n
    have : a ^ (n + 1) = a ^ n * a := by ring
    rw [this]
    exact mul_pos ih ha

private lemma pow_four_le_pow_four_add (u : R) (hu : 0 < u) :
    ∀ k : ℕ, (4 : R) ^ k ≤ (4 + u) ^ k
  | 0 => by norm_num
  | k + 1 => by
    have ih := pow_four_le_pow_four_add u hu k
    have h4k_nonneg : (0 : R) ≤ (4 : R) ^ k := le_of_lt (pow_pos_of_pos (4 : R) (by norm_num) k)
    have h4u_pos : (0 : R) < 4 + u := by linarith
    calc
      (4 : R) ^ (k + 1) = (4 : R) ^ k * 4 := by ring
      _ ≤ (4 : R) ^ k * (4 + u) := by nlinarith
      _ ≤ (4 + u) ^ k * (4 + u) := by nlinarith
      _ = (4 + u) ^ (k + 1) := by ring

private lemma three_lt_two_pow_add_two : ∀ m : ℕ, (3 : R) < (2 : R) ^ (m + 2)
  | 0 => by norm_num
  | m + 1 => by
    have ih := three_lt_two_pow_add_two m
    have : (2 : R) ^ (m + 1 + 2) = (2 : R) ^ (m + 2) * 2 := by ring
    rw [this]
    linarith

/-- **Pillar 1 (`k = -1` Is Strictly Positive, Strictly Increasing, and Uniformly Bounded by `16`):**
For `r_{-1}(u) = 16 u / (4 + u)` (`u = h² > 0`):
1. `0 < 16 u < 16 (4 + u)` with constant cleared headroom `16 (4 + u) - 16 u = 64 > 0`;
2. for all `0 < u₁ < u₂`, `16 u₁ (4 + u₂) < 16 u₂ (4 + u₁)` with exact cleared gap `64 (u₂ - u₁) > 0`. -/
theorem f3_inv_strict_monotone_and_bounded :
    (∀ u : R, 0 < u →
      0 < ladderNegNum u 1 ∧
      ladderNegNum u 1 < 16 * ladderNegDen u 1 ∧
      16 * ladderNegDen u 1 - ladderNegNum u 1 = 64) ∧
    (∀ u1 u2 : R, 0 < u1 → u1 < u2 →
      ladderNegNum u1 1 * ladderNegDen u2 1 < ladderNegNum u2 1 * ladderNegDen u1 1 ∧
      ladderNegNum u2 1 * ladderNegDen u1 1 - ladderNegNum u1 1 * ladderNegDen u2 1 =
        64 * (u2 - u1)) := by
  refine ⟨?_, ?_⟩
  · intro u hu
    unfold ladderNegNum ladderNegDen
    refine ⟨by nlinarith, by nlinarith, by ring⟩
  · intro u1 u2 _ hlt
    unfold ladderNegNum ladderNegDen
    refine ⟨by nlinarith, by ring⟩

/-- **Pillar 2 (EVERY `k ≥ 0` — Including `r_0` and `r_mul` — Is Unbounded on `u > 0`):**
For every `k : ℕ` and every proposed upper bound `B ≥ 0`, the constructive deformation `u = B + 1 > 0`
strictly exceeds `B` in cleared form: `B · 4^k < 4 (B + 1) (4 + (B + 1))^k`. -/
theorem f3_nonneg_ladder_unbounded (k : ℕ) (B : R) (hB : 0 ≤ B) :
    B * ladderPosDen k < ladderPosNum (B + 1) k := by
  unfold ladderPosDen ladderPosNum
  have hu : (0 : R) < B + 1 := by linarith
  have hpow_le : (4 : R) ^ k ≤ (4 + (B + 1)) ^ k := pow_four_le_pow_four_add (B + 1) hu k
  have h4k_pos : (0 : R) < (4 : R) ^ k := pow_pos_of_pos (4 : R) (by norm_num) k
  have hstep1 : B * (4 : R) ^ k < (4 * (B + 1)) * (4 : R) ^ k := by
    have hcoeff : B < 4 * (B + 1) := by linarith
    nlinarith
  have hstep2 : (4 * (B + 1)) * (4 : R) ^ k ≤ (4 * (B + 1)) * (4 + (B + 1)) ^ k := by
    nlinarith
  linarith

/-- **Pillar 3 (EVERY `k ≤ -2` Fails Global Monotonicity on `u > 0`):**
For every `m : ℕ` (representing exponent `k = -(m + 2) ≤ -2`), at the explicit ordered pair
`u₁ = 4 < 12 = u₂`, the value strictly DECREASES (`r_k(12) / r_k(4) = 3 / 2^{m+2} ≤ 3/4 < 1`),
proved division-free in `[IsStrictOrderedRing R]`. -/
theorem f3_sub_minus_one_ladder_nonmonotone (m : ℕ) :
    ladderNegNum (12 : R) (m + 2) * ladderNegDen (4 : R) (m + 2) <
      ladderNegNum (4 : R) (m + 2) * ladderNegDen (12 : R) (m + 2) := by
  unfold ladderNegNum ladderNegDen
  have h4pos : (0 : R) < (4 : R) ^ (m + 2) := pow_pos_of_pos (4 : R) (by norm_num) (m + 2)
  have h8pos : (0 : R) < (8 : R) ^ (m + 2) := pow_pos_of_pos (8 : R) (by norm_num) (m + 2)
  have h3lt : (3 : R) < (2 : R) ^ (m + 2) := three_lt_two_pow_add_two m
  have hlhs :
      4 * (4 : R) ^ (m + 2) * 12 * (4 + 4) ^ (m + 2) =
        16 * ((4 : R) ^ (m + 2) * (8 : R) ^ (m + 2)) * 3 := by
    have h8 : (4 + 4 : R) = 8 := by norm_num
    rw [h8]
    ring
  have hrhs :
      4 * (4 : R) ^ (m + 2) * 4 * (4 + 12) ^ (m + 2) =
        16 * ((4 : R) ^ (m + 2) * (8 : R) ^ (m + 2)) * (2 : R) ^ (m + 2) := by
    have h16 : (4 + 12 : R) = 2 * 8 := by norm_num
    rw [h16, mul_pow]
    ring
  rw [hlhs, hrhs]
  have hfac : (0 : R) < 16 * ((4 : R) ^ (m + 2) * (8 : R) ^ (m + 2)) := by
    exact mul_pos (by norm_num) (mul_pos h4pos h8pos)
  nlinarith

/-- Cleared numerator of the `ℤ`-indexed `μ_Φ^k` ladder `r_k(u)`. -/
def ladderZNum (u : R) : ℤ → R
  | Int.ofNat k => ladderPosNum u k
  | Int.negSucc m => ladderNegNum u (m + 1)

/-- Cleared denominator of the `ℤ`-indexed `μ_Φ^k` ladder `r_k(u)`. -/
def ladderZDen (u : R) : ℤ → R
  | Int.ofNat k => ladderPosDen k
  | Int.negSucc m => ladderNegDen u (m + 1)

/-- Explicit conditional well-posedness premise (`§3b-cond`, zero global instances):
an integer exponent `k : ℤ` in the `μ_Φ^k` ladder `r_k(u) = 4 u · ((4 + u)/4)^k` is both
strictly increasing on `u > 0` and uniformly bounded above on `u > 0`. -/
structure F3LadderWellPosednessPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (k : ℤ) : Prop where
  monotone : ∀ u1 u2 : R, 0 < u1 → u1 < u2 →
    ladderZNum u1 k * ladderZDen u2 k < ladderZNum u2 k * ladderZDen u1 k
  bounded : ∃ B : R, 0 ≤ B ∧ ∀ u : R, 0 < u → ladderZNum u k < B * ladderZDen u k

/-- **`k = -1` (`r_inv = 16 h² / [2]_q²`) Satisfies `F3LadderWellPosednessPremise` Unconditionally.** -/
theorem f3_k_neg_one_well_posed : F3LadderWellPosednessPremise R (-1) := by
  obtain ⟨hb, hm⟩ := f3_inv_strict_monotone_and_bounded (R := R)
  refine ⟨?_, ⟨16, by norm_num, ?_⟩⟩
  · intro u1 u2 h1 hlt
    exact (hm u1 u2 h1 hlt).1
  · intro u hu
    exact (hb u hu).2.1

/-- **Complete `ℤ`-Uniqueness Theorem (`F3` Global Well-Posedness Classification):**
Across ALL integer exponents `k : ℤ` in the custodial bidoublet trace-mean ladder
`r_k(u) = 4 u · μ_Φ^k`, `F3LadderWellPosednessPremise R k` holds **if and only if `k = -1`**
(uniquely selecting `r_inv = 16 h² / [2]_q²` and excluding both `r_0` (`k = 0`), `r_mul` (`k = +1`),
every higher positive power `k ≥ 2`, and every lower negative power `k ≤ -2`). -/
theorem f3_well_posedness_iff_k_neg_one (k : ℤ) :
    F3LadderWellPosednessPremise R k ↔ k = -1 := by
  constructor
  · intro hwp
    cases k with
    | ofNat n =>
      obtain ⟨B, hB0, hB⟩ := hwp.bounded
      have h1 : ladderPosNum (B + 1) n < B * ladderPosDen n :=
        hB (B + 1) (by linarith)
      have h2 : B * ladderPosDen n < ladderPosNum (B + 1) n :=
        f3_nonneg_ladder_unbounded n B hB0
      linarith
    | negSucc m =>
      cases m with
      | zero => rfl
      | succ j =>
        have h1 :
            ladderNegNum (4 : R) (j + 2) * ladderNegDen (12 : R) (j + 2) <
              ladderNegNum (12 : R) (j + 2) * ladderNegDen (4 : R) (j + 2) :=
          hwp.monotone (4 : R) (12 : R) (by norm_num) (by norm_num)
        have h2 :
            ladderNegNum (12 : R) (j + 2) * ladderNegDen (4 : R) (j + 2) <
              ladderNegNum (4 : R) (j + 2) * ladderNegDen (12 : R) (j + 2) :=
          f3_sub_minus_one_ladder_nonmonotone (R := R) j
        linarith
  · intro hk
    rw [hk]
    exact f3_k_neg_one_well_posed

end CompleteLadderClassification

/-! ## Section 4: Normal-Ordering Domain Nesting & Seesaw Phenomenology Monotonicity -/

section NormalOrderingAndPhenomenology

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Normal-Ordering (`m_{ν₂} < m_{ν₃}`) Domain Thresholds & Strict Nesting:**
With `u = h² > 0` and `[2]_q² = 4 + u`:
1. `r_inv < 1 ↔ 15 u < 4` (cleared: `16 u < 4 + u ↔ 15 u < 4`);
2. `r_mul < 1 → r_0 < 1 → r_inv < 1` (`D_mul ⊂ D_0 ⊂ D_inv`);
3. At the classical boundary `4 u = 1`, `r_inv < 1 = r_0 < r_mul` (strict nesting witness);
4. Whenever `0 < u` and `5 u < 1` (enclosing physical `h_0² ≈ 0.0437`), all three arms satisfy
   strict normal ordering (`r_mul < 1`, hence `r_inv < r_0 < r_mul < 1`). -/
theorem f3_normal_ordering_thresholds (u : R) (hu : 0 < u) :
    (16 * u < 4 + u ↔ 15 * u < 4) ∧
    ((4 + u) * u < 1 → 4 * u < 1) ∧
    (4 * u < 1 → 16 * u < 4 + u) ∧
    (4 * u = 1 → 16 * u < 4 + u ∧ 4 * u = 1 ∧ 1 < (4 + u) * u) ∧
    (5 * u < 1 → (4 + u) * u < 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · intro hmul
    nlinarith
  · intro hr0
    linarith
  · intro h4u
    refine ⟨by linarith, h4u, ?_⟩
    nlinarith
  · intro h5u
    nlinarith

/-- **Strict Seesaw Phenomenology Monotonicity Across `F3` Arms (Minimal `m₁ = 0` NO Limit):**
Whenever `0 < r₁ < r₂ < 1`, `0 < m₃`, `0 < ue2sq`, and `0 ≤ ue3sq`:
1. `r₁² < r₂²` (`Δm²₂₁ / Δm²₃₁`);
2. `(1 + r₁) m₃ < (1 + r₂) m₃` (cosmological `Σ m_ν`);
3. `(ue2sq · r₁² + ue3sq) m₃² < (ue2sq · r₂² + ue3sq) m₃²` (KATRIN `m_β²`);
4. `(ue2sq · r₁ + ue3sq) m₃ < (ue2sq · r₂ + ue3sq) m₃` (constructive Majorana `m_{ββ}^{max}`). -/
theorem f3_seesaw_phenomenology_monotonicity (r1 r2 m3 ue2sq ue3sq : R)
    (hr1 : 0 < r1) (hrlt : r1 < r2) (hm3 : 0 < m3) (hue2 : 0 < ue2sq) (hue3 : 0 ≤ ue3sq) :
    r1 ^ 2 < r2 ^ 2 ∧
    (1 + r1) * m3 < (1 + r2) * m3 ∧
    (ue2sq * r1 ^ 2 + ue3sq) * m3 ^ 2 < (ue2sq * r2 ^ 2 + ue3sq) * m3 ^ 2 ∧
    (ue2sq * r1 + ue3sq) * m3 < (ue2sq * r2 + ue3sq) * m3 := by
  have hr2sq : r1 ^ 2 < r2 ^ 2 := by nlinarith
  have hm3sq : 0 < m3 ^ 2 := by nlinarith
  have hsum : (1 + r1) * m3 < (1 + r2) * m3 := by nlinarith
  have hmbeta : (ue2sq * r1 ^ 2 + ue3sq) * m3 ^ 2 < (ue2sq * r2 ^ 2 + ue3sq) * m3 ^ 2 := by
    have hdiff :
        (ue2sq * r2 ^ 2 + ue3sq) * m3 ^ 2 - (ue2sq * r1 ^ 2 + ue3sq) * m3 ^ 2 =
          ue2sq * (r2 ^ 2 - r1 ^ 2) * m3 ^ 2 := by ring
    have hpos : 0 < ue2sq * (r2 ^ 2 - r1 ^ 2) * m3 ^ 2 :=
      mul_pos (mul_pos hue2 (sub_pos.mpr hr2sq)) hm3sq
    linarith
  have hmbb : (ue2sq * r1 + ue3sq) * m3 < (ue2sq * r2 + ue3sq) * m3 := by
    have hdiff :
        (ue2sq * r2 + ue3sq) * m3 - (ue2sq * r1 + ue3sq) * m3 =
          ue2sq * (r2 - r1) * m3 := by ring
    have hpos : 0 < ue2sq * (r2 - r1) * m3 :=
      mul_pos (mul_pos hue2 (sub_pos.mpr hrlt)) hm3
    linarith
  have _ := hue3
  exact ⟨hr2sq, hsum, hmbeta, hmbb⟩

end NormalOrderingAndPhenomenology

/-! ## Section 5: Master Selection Package & Concrete `ℤ` Non-Vacuity Witness -/

section MasterPackageAndNonVacuity

/-- **Master `F3` Selection Package Over Any Strictly Ordered Commutative Ring:**
Combines (1) `N18`+`F5` bidoublet-mean ladder, (2) `F5` singlet–triplet probability transfer
& `F9`/`F10` `a_e` step unification, (3) `N32` bar-even Markov-norm factorization, and
(4) complete `ℤ`-uniqueness of `k = -1` (`r_inv = 16 h² / [2]_q²`) under global monotonicity
and uniform boundedness. -/
theorem master_f3_doublet_mean_selection_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi μV1 μPhi rInv w0 w1 ae z2 z2bar : R)
    (hq : q * qi = 1)
    (hV1 : 2 * μV1 = q2 q qi) (hPhi : μPhi = μV1 ^ 2) (hInv : μPhi * rInv = f3Class4 q qi)
    (hw0 : dimPhi q qi * w0 = 1) (hw1 : dimPhi q qi * w1 = q3 q qi)
    (hae : q2 q qi * ae = hSkein q qi)
    (hz : q2 q qi * z2 = q ^ 2) (hzb : q2 q qi * z2bar = qi ^ 2) :
    (dimPhi q qi * rInv = f3InvNum q qi ∧ rInv * f3Mul q qi = (f3Class4 q qi) ^ 2) ∧
    (dimPhi q qi * (16 * (w1 - 3 * w0)) = f3InvNum q qi ∧
     dimPhi q qi * (16 * ae ^ 2) = f3InvNum q qi) ∧
    (dimPhi q qi * (z2 * z2bar) = 1 ∧
     (dimPhi q qi) ^ 2 * (16 * (z2 * z2bar) * (z2 - z2bar) ^ 2) =
       dimPhi q qi * f3InvNum q qi) ∧
    (∀ k : ℤ, F3LadderWellPosednessPremise R k ↔ k = -1) := by
  obtain ⟨_, hdim, _, hgm⟩ := f3_mu_phi_ladder_identities q qi μV1 μPhi rInv hq hV1 hPhi hInv
  obtain ⟨_, _, _, _, _, h16w, h16a⟩ :=
    f3_custodial_probability_transfer q qi w0 w1 ae hq hw0 hw1 hae
  obtain ⟨_, hprod, _, hfac2⟩ :=
    markov_z2_deck_asymmetry_and_norm_factorization q qi z2 z2bar hq hz hzb
  exact ⟨⟨hdim, hgm⟩, ⟨h16w, h16a⟩, ⟨hprod, hfac2⟩, f3_well_posedness_iff_k_neg_one (R := R)⟩

/-- Concrete non-vacuity witness over `ℤ`:
1. `F3LadderWellPosednessPremise ℤ (-1)` holds unconditionally while `k = 0`, `k = 1`, `k = -2`
   fail via explicit constructive witnesses (`u = 1` for `k ≥ 0`, `u = 4 < 12` for `k = -2`);
2. `k = -1` global headroom `16 (4 + 5) - 16 · 5 = 64` at `([2]_q, h²) = (3, 5)` and strict
   monotonicity `16 · 1 · 9 < 16 · 5 · 5` (cleared difference `64 · 4 = 256`). -/
theorem nonvacuous_f3_selection_int :
    F3LadderWellPosednessPremise ℤ (-1) ∧
    ¬ F3LadderWellPosednessPremise ℤ 0 ∧
    ¬ F3LadderWellPosednessPremise ℤ 1 ∧
    ¬ F3LadderWellPosednessPremise ℤ (-2) ∧
    (16 * ladderNegDen (5 : ℤ) 1 - ladderNegNum (5 : ℤ) 1 = 64) ∧
    (ladderNegNum (1 : ℤ) 1 * ladderNegDen (5 : ℤ) 1 <
      ladderNegNum (5 : ℤ) 1 * ladderNegDen (1 : ℤ) 1) := by
  refine ⟨f3_k_neg_one_well_posed, ?_, ?_, ?_, ?_, ?_⟩
  · intro h
    have hk : (0 : ℤ) = -1 := (f3_well_posedness_iff_k_neg_one (R := ℤ) 0).mp h
    norm_num at hk
  · intro h
    have hk : (1 : ℤ) = -1 := (f3_well_posedness_iff_k_neg_one (R := ℤ) 1).mp h
    norm_num at hk
  · intro h
    have hk : (-2 : ℤ) = -1 := (f3_well_posedness_iff_k_neg_one (R := ℤ) (-2)).mp h
    norm_num at hk
  · exact ((f3_inv_strict_monotone_and_bounded (R := ℤ)).1 5 (by norm_num)).2.2
  · exact ((f3_inv_strict_monotone_and_bounded (R := ℤ)).2 1 5 (by norm_num) (by norm_num)).1

end MasterPackageAndNonVacuity

end QOU.StandardModel.F3BringDoubletMeanSelection
