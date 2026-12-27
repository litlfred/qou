/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` `q`-Chebyshev Crossing-Energy Second-Order GMO & Decuplet Discriminator (`qou-8pl2`)

Drains Eightfold Way derivation-gap bean `qou-8pl2` (*`q`-deformed crossing-energy second-order
discriminator beyond first-order Gell-Mann–Okubo*) under Epic `qou-8lxd`, strictly at
pre-transcription Stage `T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` coordinate-array or linear-map types, `0` `[Field]`,
`0` `Classical`, `0` `ℝ`/`ℂ`, `0` measured empirical values):

1. **Joint First-Order Blindness Across All Three Light-Hadron Multiplets:**
   - `firstOrder_joint_blindness`: under the cleared `4×` first-order octet/decuplet hypercharge–
     isospin mass law `4 m₀ + 4 b Y + c (2I(2I + 2) - Y²)`, the charge-averaged meson GMO operator
     `2(M_{K⁺} + M_{K⁻}) - 3 M_{η₈} - M_π`, the baryon octet GMO operator
     `2(M_N + M_Ξ) - 3 M_Λ - M_Σ`, and both baryon decuplet equal-spacing second differences
     `Δ²_low = M_{Ξ*} - 2 M_{Σ*} + M_Δ` and `Δ²_high = M_Ω - 2 M_{Ξ*} + M_{Σ*}` vanish identically
     for all `(m₀, b, c)` — no first-order calculation can test a specific breaking mechanism.

2. **Balanced `q`-Chebyshev Crossing-Energy Ladder & Universal Curvature Laws:**
   - Defines `crossingH q qi = q - qi` (`h = 2 E_×(q)`), `loopD q qi = q + qi` (`d = [2]_q`),
     proving `d² = h² + 4` and `(d - 2)(d + 2) = h²` whenever `q * qi = 1`, together with the
     balanced quantum-Chebyshev sequence `qCheb q qi k` (`[0]_q = 0`, `[1]_q = 1`,
     `[k+2]_q = d [k+1]_q - [k]_q`).
   - `qCheb_unit_second_diff`: `[k+2]_q - 2 [k+1]_q + [k]_q = (d - 2) [k+1]_q` for all `k : ℕ`.
   - `qCheb_two_step_second_diff`: `[k+4]_q - 2 [k+2]_q + [k]_q = h² [k+2]_q` for all `k : ℕ`
     whenever `q * qi = 1`.

3. **Exact Parameter-Free `O(h²)` Second-Order Multiplet Ratios & Cross-Multiplet Locks:**
   - `unit_step_baryon_decuplet_and_octet_discriminators` &
     `two_step_baryon_decuplet_and_octet_h_sq_discriminators`: adding a `q`-Chebyshev strange-rung
     energy `κ [step · s + r]_q` (`s = 1 - Y`) breaks equal-spacing and GMO with **zero free
     parameters** in the cross-rung and cross-multiplet ratios:
     * `[r+1]_q · Δ²_high = [r+2]_q · Δ²_low` (unit-step; at `r = 0`, `Δ²_high = d · Δ²_low`);
     * `[r+2]_q · Δ²_high = [r+4]_q · Δ²_low` (two-step; at `r = 0`, `Δ²_high = (h² + 2) Δ²_low`);
     * `baryonGmoOp = 2 · Δ²_low` identically for shared `κ`, independent of `(m₀, b, c, κ, q, r)`.
   - `meson_qCheb_gmo_h_sq_and_singlet_mixing`: on the `12×`-cleared meson octet with `η₈`
     strange-projector weights `(1/3) [r]_q + (2/3) [2·step + r]_q`, the two-step `r = 0` crossing
     ladder yields the exact parameter-free relative GMO defect
     `2 · GMO₁₂(η₈) = -h² · 4 (M_K - M_π)₁₂` (`GMO / (4(M_K² - M_π²)) = -h² / 2`), and with
     `η₈–η₀` singlet level repulsion `M_η² = M_{η₈}² - δ_mix`, decomposes the observed defect
     into `-24 κ d h² + 3 δ_mix₁₂`.

4. **Strict Ordered-Ring Positivity & Non-Vanishing Discriminator (`1 < q`):**
   - `qCheb_pos_and_strictMono_of_gt_two` & `qCheb_second_order_discriminators_nonzero`: proves
     for `1 < q` (`q * qi = 1`) over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
     that `0 < h²`, `0 < d - 2`, `0 < [m+1]_q` for all `m : ℕ`, and every second-order defect is
     strictly non-zero whenever `κ ≠ 0` (vanishing at fixed `κ ≠ 0` iff `q = 1` / `h² = 0`).

-- Ref: [gellmann1962] M. Gell-Mann, Phys. Rev. 125 (1962), 1067
-- Ref: [okubo1962] S. Okubo, Prog. Theor. Phys. 27 (1962), 949
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator

/-! ## Section 1 — First-Order Multiplet Blindness (`[CommRing R]`) -/

section FirstOrderBlindness

/-- Cleared `4×` first-order octet/decuplet hypercharge–isospin mass formula
`4 M(I, Y) = 4 m₀ + 4 b Y + c (2I(2I + 2) - Y²)` over `[CommRing R]`, where `twoI = 2 I`. -/
def fourFirstOrderMass {R : Type*} [CommRing R] (m0 b c twoI Y : R) : R :=
  4 * m0 + 4 * b * Y + c * (twoI * (twoI + 2) - Y ^ 2)

/-- Charge-averaged meson octet Gell-Mann–Okubo operator `2(M_{K⁺} + M_{K⁻}) - 3 M_{η₈} - M_π`. -/
def mesonGmoAvgOp {R : Type*} [CommRing R] (mPi mKPlus mKMinus mEta8 : R) : R :=
  2 * (mKPlus + mKMinus) - 3 * mEta8 - mPi

/-- Baryon octet Gell-Mann–Okubo operator `2(M_N + M_Ξ) - 3 M_Λ - M_Σ`. -/
def baryonGmoOp {R : Type*} [CommRing R] (mN mLam mSig mXi : R) : R :=
  2 * (mN + mXi) - 3 * mLam - mSig

/-- Lower baryon decuplet equal-spacing second difference `Δ²_low = M_{Ξ*} - 2 M_{Σ*} + M_Δ`. -/
def decupletLowSecondDiff {R : Type*} [CommRing R] (mDelta mSigStar mXiStar : R) : R :=
  mXiStar - 2 * mSigStar + mDelta

/-- Upper baryon decuplet equal-spacing second difference `Δ²_high = M_Ω - 2 M_{Ξ*} + M_{Σ*}`. -/
def decupletHighSecondDiff {R : Type*} [CommRing R] (mSigStar mXiStar mOmega : R) : R :=
  mOmega - 2 * mXiStar + mSigStar

/-- **Joint First-Order Blindness Theorem (`qou-8pl2`):**
For every `(m0, b, c)` over `[CommRing R]`, the meson GMO combination, the baryon GMO combination,
and both decuplet equal-spacing second differences vanish identically (`= 0`), so any two
first-order parameter triples `(m0, b, c)` and `(m0', b', c')` produce identical zero defects. -/
theorem firstOrder_joint_blindness {R : Type*} [CommRing R] (m0 b c : R) :
    mesonGmoAvgOp
      (fourFirstOrderMass m0 b c 2 0)
      (fourFirstOrderMass m0 b c 1 1)
      (fourFirstOrderMass m0 b c 1 (-1))
      (fourFirstOrderMass m0 b c 0 0) = 0 ∧
    baryonGmoOp
      (fourFirstOrderMass m0 b c 1 1)
      (fourFirstOrderMass m0 b c 0 0)
      (fourFirstOrderMass m0 b c 2 0)
      (fourFirstOrderMass m0 b c 1 (-1)) = 0 ∧
    decupletLowSecondDiff
      (fourFirstOrderMass m0 b c 3 1)
      (fourFirstOrderMass m0 b c 2 0)
      (fourFirstOrderMass m0 b c 1 (-1)) = 0 ∧
    decupletHighSecondDiff
      (fourFirstOrderMass m0 b c 2 0)
      (fourFirstOrderMass m0 b c 1 (-1))
      (fourFirstOrderMass m0 b c 0 (-2)) = 0 := by
  unfold mesonGmoAvgOp baryonGmoOp decupletLowSecondDiff decupletHighSecondDiff fourFirstOrderMass
  exact ⟨by ring, by ring, by ring, by ring⟩

end FirstOrderBlindness

/-! ## Section 2 — Balanced `q`-Chebyshev Crossing-Energy Ladder (`[k]_q`, `h`, `d`) -/

section QChebyshevLadder

/-- Cleared crossing-energy parameter `h = 2 E_×(q) = q - q⁻¹` over `[CommRing R]`. -/
def crossingH {R : Type*} [CommRing R] (q qi : R) : R :=
  q - qi

/-- Balanced two-strand loop / quantum-integer parameter `d = [2]_q = q + q⁻¹` over `[CommRing R]`. -/
def loopD {R : Type*} [CommRing R] (q qi : R) : R :=
  q + qi

/-- Fundamental polynomial relations linking `d = q + qi` and `h = q - qi` when `q * qi = 1`:
`d² = h² + 4`, `q (d - 2) = (q - 1)²`, and `(d - 2)(d + 2) = h²`. -/
theorem loopD_and_crossingH_identities {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    loopD q qi ^ 2 = crossingH q qi ^ 2 + 4 ∧
    q * (loopD q qi - 2) = (q - 1) ^ 2 ∧
    (loopD q qi - 2) * (loopD q qi + 2) = crossingH q qi ^ 2 := by
  unfold loopD crossingH
  refine ⟨?_, ?_, ?_⟩
  · linear_combination 4 * hq
  · linear_combination hq
  · linear_combination 4 * hq

/-- Balanced `q`-Chebyshev / quantum-integer ladder `[k]_q` over `[CommRing R]`:
`[0]_q = 0`, `[1]_q = 1`, `[k+2]_q = d · [k+1]_q - [k]_q`. -/
def qCheb {R : Type*} [CommRing R] (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => loopD q qi * qCheb q qi (k + 1) - qCheb q qi k

/-- Explicit low-rung polynomials `[0]_q .. [5]_q` in `d` and `h²` whenever `q * qi = 1`. -/
theorem qCheb_low_rungs {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    qCheb q qi 0 = 0 ∧
    qCheb q qi 1 = 1 ∧
    qCheb q qi 2 = loopD q qi ∧
    qCheb q qi 3 = crossingH q qi ^ 2 + 3 ∧
    qCheb q qi 4 = loopD q qi * (crossingH q qi ^ 2 + 2) ∧
    qCheb q qi 5 = crossingH q qi ^ 4 + 5 * crossingH q qi ^ 2 + 5 := by
  have hd : loopD q qi ^ 2 = crossingH q qi ^ 2 + 4 := (loopD_and_crossingH_identities q qi hq).1
  refine ⟨rfl, rfl, ?_, ?_, ?_, ?_⟩
  · simp [qCheb]
  · simp only [qCheb, mul_one]; linear_combination hd
  · simp only [qCheb, mul_one]; linear_combination loopD q qi * hd
  · simp only [qCheb, mul_one]
    linear_combination (loopD q qi ^ 2 + crossingH q qi ^ 2 + 1) * hd

/-- **Universal Unit-Step `q`-Chebyshev Second-Difference Law (`[CommRing R]`):**
For every `k : ℕ`, `[k+2]_q - 2 [k+1]_q + [k]_q = (d - 2) [k+1]_q`. -/
theorem qCheb_unit_second_diff {R : Type*} [CommRing R] (q qi : R) (k : ℕ) :
    qCheb q qi (k + 2) - 2 * qCheb q qi (k + 1) + qCheb q qi k =
      (loopD q qi - 2) * qCheb q qi (k + 1) := by
  simp only [qCheb]
  ring

/-- **Universal Two-Step `q`-Chebyshev `O(h²)` Second-Difference Law (`[CommRing R]`):**
For every `k : ℕ` and `q * qi = 1`, `[k+4]_q - 2 [k+2]_q + [k]_q = h² · [k+2]_q`. -/
theorem qCheb_two_step_second_diff {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    qCheb q qi (k + 4) - 2 * qCheb q qi (k + 2) + qCheb q qi k =
      crossingH q qi ^ 2 * qCheb q qi (k + 2) := by
  have h2 : qCheb q qi (k + 2) = loopD q qi * qCheb q qi (k + 1) - qCheb q qi k := rfl
  have h3 : qCheb q qi (k + 3) = loopD q qi * qCheb q qi (k + 2) - qCheb q qi (k + 1) := rfl
  have h4 : qCheb q qi (k + 4) = loopD q qi * qCheb q qi (k + 3) - qCheb q qi (k + 2) := rfl
  have hd : loopD q qi ^ 2 = crossingH q qi ^ 2 + 4 := (loopD_and_crossingH_identities q qi hq).1
  linear_combination h4 + loopD q qi * h3 + h2 + qCheb q qi (k + 2) * hd

end QChebyshevLadder

/-! ## Section 3 — Parameter-Free Second-Order Multiplet Ratios & Discriminators (`qou-8pl2`) -/

section MultipletDiscriminators

/-- Cleared `4×` baryon mass law augmenting `fourFirstOrderMass` with a `q`-Chebyshev
strange-crossing ladder term `4 κ [step · s + r]_q` at strangeness count `s ∈ {0, 1, 2, 3}`. -/
def fourQChebBaryonMass {R : Type*} [CommRing R]
    (m0 b c kappa q qi : R) (step r s : ℕ) (twoI Y : R) : R :=
  fourFirstOrderMass m0 b c twoI Y + 4 * kappa * qCheb q qi (step * s + r)

/-- **Unit-Step (`step = 1`) Baryon Decuplet Curvature & Cross-Multiplet Octet Lock:**
For arbitrary independent first-order parameters `(m0₁₀, b₁₀, c₁₀)` on the decuplet and
`(m0₈, b₈, c₈)` on the octet with shared strange-rung coupling `kappa` and base rung `r`:
1. `Δ²_low(10) = 4 κ (d - 2) [r+1]_q` and `Δ²_high(10) = 4 κ (d - 2) [r+2]_q`;
2. **Zero-parameter decuplet curvature ratio:** `[r+1]_q · Δ²_high(10) = [r+2]_q · Δ²_low(10)`
   (at `r = 0`, `Δ²_high(10) = d · Δ²_low(10)`);
3. **Zero-parameter cross-multiplet lock:** `GMO(8) = 8 κ (d - 2) [r+1]_q = 2 · Δ²_low(10)`. -/
theorem unit_step_baryon_decuplet_and_octet_discriminators {R : Type*} [CommRing R]
    (m0_10 b_10 c_10 m0_8 b_8 c_8 kappa q qi : R) (r : ℕ) :
    let dLow := decupletLowSecondDiff
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 0 3 1)
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 1 2 0)
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 2 1 (-1))
    let dHigh := decupletHighSecondDiff
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 1 2 0)
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 2 1 (-1))
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 3 0 (-2))
    let gmo8 := baryonGmoOp
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 0 1 1)
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 1 0 0)
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 1 2 0)
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 2 1 (-1))
    dLow = 4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) ∧
    dHigh = 4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 2) ∧
    qCheb q qi (r + 1) * dHigh = qCheb q qi (r + 2) * dLow ∧
    gmo8 = 8 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) ∧
    gmo8 = 2 * dLow := by
  dsimp only
  have hu0 := qCheb_unit_second_diff q qi r
  have hu1 := qCheb_unit_second_diff q qi (r + 1)
  have hidx0 : 1 * 0 + r = r := by omega
  have hidx1 : 1 * 1 + r = r + 1 := by omega
  have hidx2 : 1 * 2 + r = r + 2 := by omega
  have hidx3 : 1 * 3 + r = r + 1 + 2 := by omega
  unfold decupletLowSecondDiff decupletHighSecondDiff baryonGmoOp fourQChebBaryonMass
    fourFirstOrderMass
  rw [hidx0, hidx1, hidx2, hidx3]
  have hdLow :
      (4 * m0_10 + 4 * b_10 * -1 + c_10 * (1 * (1 + 2) - (-1) ^ 2) +
          4 * kappa * qCheb q qi (r + 2)) -
        2 * (4 * m0_10 + 4 * b_10 * 0 + c_10 * (2 * (2 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 1)) +
        (4 * m0_10 + 4 * b_10 * 1 + c_10 * (3 * (3 + 2) - 1 ^ 2) +
          4 * kappa * qCheb q qi r) =
      4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) := by
    linear_combination 4 * kappa * hu0
  have hdHigh :
      (4 * m0_10 + 4 * b_10 * -2 + c_10 * (0 * (0 + 2) - (-2) ^ 2) +
          4 * kappa * qCheb q qi (r + 1 + 2)) -
        2 * (4 * m0_10 + 4 * b_10 * -1 + c_10 * (1 * (1 + 2) - (-1) ^ 2) +
          4 * kappa * qCheb q qi (r + 2)) +
        (4 * m0_10 + 4 * b_10 * 0 + c_10 * (2 * (2 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 1)) =
      4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 2) := by
    have h2eq : r + 1 + 1 = r + 2 := by omega
    rw [← h2eq]
    linear_combination 4 * kappa * hu1
  have hgmo8 :
      2 * ((4 * m0_8 + 4 * b_8 * 1 + c_8 * (1 * (1 + 2) - 1 ^ 2) +
            4 * kappa * qCheb q qi r) +
          (4 * m0_8 + 4 * b_8 * -1 + c_8 * (1 * (1 + 2) - (-1) ^ 2) +
            4 * kappa * qCheb q qi (r + 2))) -
        3 * (4 * m0_8 + 4 * b_8 * 0 + c_8 * (0 * (0 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 1)) -
        (4 * m0_8 + 4 * b_8 * 0 + c_8 * (2 * (2 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 1)) =
      8 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) := by
    linear_combination 8 * kappa * hu0
  refine ⟨hdLow, hdHigh, ?_, hgmo8, ?_⟩
  · rw [hdLow, hdHigh]; ring
  · rw [hgmo8, hdLow]; ring

/-- **Two-Step (`step = 2`) Baryon Decuplet & Octet `O(h²)` Discriminators (`q * qi = 1`):**
Under the two-step `q`-Chebyshev strange-crossing ladder `κ [2 s + r]_q`:
1. `Δ²_low(10) = 4 κ h² [r+2]_q` and `Δ²_high(10) = 4 κ h² [r+4]_q`;
2. **Zero-parameter decuplet curvature ratio:** `[r+2]_q · Δ²_high(10) = [r+4]_q · Δ²_low(10)`;
3. **Zero-parameter cross-multiplet lock:** `GMO(8) = 8 κ h² [r+2]_q = 2 · Δ²_low(10)`. -/
theorem two_step_baryon_decuplet_and_octet_h_sq_discriminators {R : Type*} [CommRing R]
    (m0_10 b_10 c_10 m0_8 b_8 c_8 kappa q qi : R) (hq : q * qi = 1) (r : ℕ) :
    let dLow := decupletLowSecondDiff
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 0 3 1)
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 1 2 0)
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 2 1 (-1))
    let dHigh := decupletHighSecondDiff
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 1 2 0)
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 2 1 (-1))
      (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 3 0 (-2))
    let gmo8 := baryonGmoOp
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 0 1 1)
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 1 0 0)
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 1 2 0)
      (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 2 1 (-1))
    dLow = 4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ∧
    dHigh = 4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 4) ∧
    qCheb q qi (r + 2) * dHigh = qCheb q qi (r + 4) * dLow ∧
    gmo8 = 8 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ∧
    gmo8 = 2 * dLow := by
  dsimp only
  have ht0 := qCheb_two_step_second_diff q qi hq r
  have ht1 := qCheb_two_step_second_diff q qi hq (r + 2)
  have hidx0 : 2 * 0 + r = r := by omega
  have hidx1 : 2 * 1 + r = r + 2 := by omega
  have hidx2 : 2 * 2 + r = r + 4 := by omega
  have hidx3 : 2 * 3 + r = r + 2 + 4 := by omega
  unfold decupletLowSecondDiff decupletHighSecondDiff baryonGmoOp fourQChebBaryonMass
    fourFirstOrderMass
  rw [hidx0, hidx1, hidx2, hidx3]
  have hdLow :
      (4 * m0_10 + 4 * b_10 * -1 + c_10 * (1 * (1 + 2) - (-1) ^ 2) +
          4 * kappa * qCheb q qi (r + 4)) -
        2 * (4 * m0_10 + 4 * b_10 * 0 + c_10 * (2 * (2 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 2)) +
        (4 * m0_10 + 4 * b_10 * 1 + c_10 * (3 * (3 + 2) - 1 ^ 2) +
          4 * kappa * qCheb q qi r) =
      4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) := by
    linear_combination 4 * kappa * ht0
  have hdHigh :
      (4 * m0_10 + 4 * b_10 * -2 + c_10 * (0 * (0 + 2) - (-2) ^ 2) +
          4 * kappa * qCheb q qi (r + 2 + 4)) -
        2 * (4 * m0_10 + 4 * b_10 * -1 + c_10 * (1 * (1 + 2) - (-1) ^ 2) +
          4 * kappa * qCheb q qi (r + 4)) +
        (4 * m0_10 + 4 * b_10 * 0 + c_10 * (2 * (2 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 2)) =
      4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 4) := by
    have h4eq : r + 2 + 2 = r + 4 := by omega
    rw [← h4eq]
    linear_combination 4 * kappa * ht1
  have hgmo8 :
      2 * ((4 * m0_8 + 4 * b_8 * 1 + c_8 * (1 * (1 + 2) - 1 ^ 2) +
            4 * kappa * qCheb q qi r) +
          (4 * m0_8 + 4 * b_8 * -1 + c_8 * (1 * (1 + 2) - (-1) ^ 2) +
            4 * kappa * qCheb q qi (r + 4))) -
        3 * (4 * m0_8 + 4 * b_8 * 0 + c_8 * (0 * (0 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 2)) -
        (4 * m0_8 + 4 * b_8 * 0 + c_8 * (2 * (2 + 2) - 0 ^ 2) +
          4 * kappa * qCheb q qi (r + 2)) =
      8 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) := by
    linear_combination 8 * kappa * ht0
  refine ⟨hdLow, hdHigh, ?_, hgmo8, ?_⟩
  · rw [hdLow, hdHigh]; ring
  · rw [hgmo8, hdLow]; ring

/-- **Meson Octet Strange-Projector `O(h²)` GMO Defect & `η–η′` Singlet-Mixing Split (`qou-8pl2`):**
On the `12×`-cleared meson squared-mass scale where `η₈ = (u ū + d d̄ - 2 s s̄)/√6` carries weight
`1/3` on the non-strange rung `[r]_q` and weight `2/3` on the double-strange rung `[r+4]_q`:
1. For arbitrary `(m0, b, c)`, `GMO₁₂(η₈) = -24 κ h² [r+2]_q` (at `r = 0`, `-24 κ d h²`);
2. At `r = 0, c = 0` (where the `12×` kaon–pion splitting is `Δ_{Kπ,12} = 12 κ d`), the relative
   unmixed octet GMO defect satisfies the **zero-parameter exact identity**
   `2 · GMO₁₂(η₈) = -h² · (4 · Δ_{Kπ,12})` (`(4 M_K² - 3 M_{η₈}² - M_π²) / (4(M_K² - M_π²)) = -h²/2`);
3. Including downward `η₈–η₀` singlet level repulsion `M_η² = M_{η₈}² - δ_mix` shifts the observed
   combination to `GMO₁₂(η) = -24 κ d h² + 3 δ_mix₁₂`. -/
theorem meson_qCheb_gmo_h_sq_and_singlet_mixing {R : Type*} [CommRing R]
    (m0 b c kappa q qi deltaMix12 : R) (hq : q * qi = 1) (r : ℕ) :
    let mPi12 := 3 * fourFirstOrderMass m0 b c 2 0 + 12 * kappa * qCheb q qi r
    let mKp12 := 3 * fourFirstOrderMass m0 b c 1 1 + 12 * kappa * qCheb q qi (r + 2)
    let mKm12 := 3 * fourFirstOrderMass m0 b c 1 (-1) + 12 * kappa * qCheb q qi (r + 2)
    let mEta8_12 := 3 * fourFirstOrderMass m0 b c 0 0 +
      4 * kappa * (qCheb q qi r + 2 * qCheb q qi (r + 4))
    mesonGmoAvgOp mPi12 mKp12 mKm12 mEta8_12 =
      -24 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ∧
    (r = 0 → c = 0 →
      2 * mesonGmoAvgOp mPi12 mKp12 mKm12 mEta8_12 =
        -(crossingH q qi ^ 2) * (2 * (mKp12 + mKm12) - 4 * mPi12)) ∧
    mesonGmoAvgOp mPi12 mKp12 mKm12 (mEta8_12 - deltaMix12) =
      -24 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) + 3 * deltaMix12 := by
  dsimp only
  have ht := qCheb_two_step_second_diff q qi hq r
  have hgmo :
      mesonGmoAvgOp
        (3 * fourFirstOrderMass m0 b c 2 0 + 12 * kappa * qCheb q qi r)
        (3 * fourFirstOrderMass m0 b c 1 1 + 12 * kappa * qCheb q qi (r + 2))
        (3 * fourFirstOrderMass m0 b c 1 (-1) + 12 * kappa * qCheb q qi (r + 2))
        (3 * fourFirstOrderMass m0 b c 0 0 +
          4 * kappa * (qCheb q qi r + 2 * qCheb q qi (r + 4))) =
      -24 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) := by
    unfold mesonGmoAvgOp fourFirstOrderMass
    linear_combination -24 * kappa * ht
  refine ⟨hgmo, ?_, ?_⟩
  · rintro rfl rfl
    rw [hgmo]
    have hlow := qCheb_low_rungs q qi hq
    rw [hlow.1, hlow.2.2.1]
    unfold fourFirstOrderMass
    ring
  · have hshift :
        mesonGmoAvgOp
          (3 * fourFirstOrderMass m0 b c 2 0 + 12 * kappa * qCheb q qi r)
          (3 * fourFirstOrderMass m0 b c 1 1 + 12 * kappa * qCheb q qi (r + 2))
          (3 * fourFirstOrderMass m0 b c 1 (-1) + 12 * kappa * qCheb q qi (r + 2))
          (3 * fourFirstOrderMass m0 b c 0 0 +
            4 * kappa * (qCheb q qi r + 2 * qCheb q qi (r + 4)) - deltaMix12) =
        mesonGmoAvgOp
          (3 * fourFirstOrderMass m0 b c 2 0 + 12 * kappa * qCheb q qi r)
          (3 * fourFirstOrderMass m0 b c 1 1 + 12 * kappa * qCheb q qi (r + 2))
          (3 * fourFirstOrderMass m0 b c 1 (-1) + 12 * kappa * qCheb q qi (r + 2))
          (3 * fourFirstOrderMass m0 b c 0 0 +
            4 * kappa * (qCheb q qi r + 2 * qCheb q qi (r + 4))) + 3 * deltaMix12 := by
      unfold mesonGmoAvgOp
      ring
    rw [hshift, hgmo]

end MultipletDiscriminators

/-! ## Section 4 — Strict Ordered-Ring Positivity & Exact Non-Vanishing (`1 < q`) -/

section OrderedNonVanishing

/-- For `1 < q` with `q * qi = 1` over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 < qi`, `qi < 1`, `0 < h = q - qi`, `0 < h²`, and `2 < d = q + qi` (`0 < d - 2`). -/
theorem crossingH_and_loopD_strict_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq1 : 1 < q) (hq : q * qi = 1) :
    0 < qi ∧ qi < 1 ∧ 0 < crossingH q qi ∧ 0 < crossingH q qi ^ 2 ∧ 0 < loopD q qi - 2 := by
  have hq0 : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy 0 qi with hpos | hzero | hneg
    · exact hpos
    · rw [← hzero, mul_zero] at hq; linarith
    · have hprod : q * qi < 0 := by nlinarith
      linarith
  have hqi_lt1 : qi < 1 := by
    have hsub : q * (1 - qi) = q - 1 := by linear_combination -hq
    rcases lt_trichotomy qi 1 with hlt | heq | hgt
    · exact hlt
    · rw [heq, mul_one] at hq; linarith
    · have hneg : q * (1 - qi) < 0 := by nlinarith
      linarith
  have hh_pos : 0 < crossingH q qi := by
    unfold crossingH
    linarith
  have hh_sq_pos : 0 < crossingH q qi ^ 2 := by
    rw [sq]
    exact mul_pos hh_pos hh_pos
  have hd_sub_pos : 0 < loopD q qi - 2 := by
    have hfac : q * (loopD q qi - 2) = (q - 1) ^ 2 :=
      (loopD_and_crossingH_identities q qi hq).2.1
    have hq1_pos : 0 < q - 1 := by linarith
    have hq1_sq : 0 < (q - 1) ^ 2 := by
      rw [sq]
      exact mul_pos hq1_pos hq1_pos
    rcases lt_trichotomy 0 (loopD q qi - 2) with hpos | hzero | hneg
    · exact hpos
    · rw [← hzero, mul_zero] at hfac; linarith
    · have hprod : q * (loopD q qi - 2) < 0 := by nlinarith
      linarith
  exact ⟨hqi_pos, hqi_lt1, hh_pos, hh_sq_pos, hd_sub_pos⟩

/-- Whenever `0 < d - 2` (`2 < d`), the `q`-Chebyshev ladder `[m]_q` is strictly increasing
(`[m]_q < [m+1]_q`) and strictly positive (`0 < [m+1]_q`) for all `m : ℕ`. -/
theorem qCheb_pos_and_strictMono_of_gt_two
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hd : 0 < loopD q qi - 2) :
    ∀ m : ℕ, 0 ≤ qCheb q qi m ∧ qCheb q qi m < qCheb q qi (m + 1) := by
  intro m
  induction m with
  | zero =>
    simp [qCheb]
  | succ m ih =>
    have hm_nonneg : 0 ≤ qCheb q qi m := ih.1
    have hm_lt : qCheb q qi m < qCheb q qi (m + 1) := ih.2
    have hmp1_pos : 0 < qCheb q qi (m + 1) := lt_of_le_of_lt hm_nonneg hm_lt
    refine ⟨le_of_lt hmp1_pos, ?_⟩
    have hstep : qCheb q qi (m + 2) - qCheb q qi (m + 1) =
        (loopD q qi - 2) * qCheb q qi (m + 1) + (qCheb q qi (m + 1) - qCheb q qi m) := by
      have hu := qCheb_unit_second_diff q qi m
      linear_combination hu
    have hterm1 : 0 < (loopD q qi - 2) * qCheb q qi (m + 1) := mul_pos hd hmp1_pos
    linarith

/-- **Strict Non-Vanishing Second-Order Discriminator Theorem (`qou-8pl2`):**
For any `1 < q` (`q * qi = 1`), any base rung `r : ℕ`, and any non-zero coupling `kappa ≠ 0`
over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, both the unit-step curvature
`4 * kappa * (d - 2) * [r+1]_q` and the two-step crossing curvature `4 * kappa * h² * [r+2]_q`
are strictly non-zero (`≠ 0`), breaking first-order GMO and decuplet equal-spacing blindness. -/
theorem qCheb_second_order_discriminators_nonzero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi kappa : R) (hq1 : 1 < q) (hq : q * qi = 1) (hkappa : kappa ≠ 0) (r : ℕ) :
    4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) ≠ 0 ∧
    4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ≠ 0 := by
  have hpos := crossingH_and_loopD_strict_pos q qi hq1 hq
  have hd_pos : 0 < loopD q qi - 2 := hpos.2.2.2.2
  have hh_sq_pos : 0 < crossingH q qi ^ 2 := hpos.2.2.2.1
  have hr1_pos : 0 < qCheb q qi (r + 1) :=
    lt_of_le_of_lt (qCheb_pos_and_strictMono_of_gt_two q qi hd_pos r).1
      (qCheb_pos_and_strictMono_of_gt_two q qi hd_pos r).2
  have hr2_pos : 0 < qCheb q qi (r + 2) :=
    lt_of_le_of_lt (qCheb_pos_and_strictMono_of_gt_two q qi hd_pos (r + 1)).1
      (qCheb_pos_and_strictMono_of_gt_two q qi hd_pos (r + 1)).2
  have hfac1 : 0 < 4 * (loopD q qi - 2) * qCheb q qi (r + 1) :=
    mul_pos (mul_pos (by norm_num) hd_pos) hr1_pos
  have hfac2 : 0 < 4 * crossingH q qi ^ 2 * qCheb q qi (r + 2) :=
    mul_pos (mul_pos (by norm_num) hh_sq_pos) hr2_pos
  rcases lt_or_gt_of_ne hkappa with hk_neg | hk_pos
  · refine ⟨?_, ?_⟩
    · have hneg : kappa * (4 * (loopD q qi - 2) * qCheb q qi (r + 1)) < 0 := by nlinarith
      intro heq
      have heq' : kappa * (4 * (loopD q qi - 2) * qCheb q qi (r + 1)) = 0 := by
        linear_combination heq
      linarith
    · have hneg : kappa * (4 * crossingH q qi ^ 2 * qCheb q qi (r + 2)) < 0 := by nlinarith
      intro heq
      have heq' : kappa * (4 * crossingH q qi ^ 2 * qCheb q qi (r + 2)) = 0 := by
        linear_combination heq
      linarith
  · refine ⟨?_, ?_⟩
    · have hpos1 : 0 < kappa * (4 * (loopD q qi - 2) * qCheb q qi (r + 1)) :=
        mul_pos hk_pos hfac1
      intro heq
      have heq' : kappa * (4 * (loopD q qi - 2) * qCheb q qi (r + 1)) = 0 := by
        linear_combination heq
      linarith
    · have hpos2 : 0 < kappa * (4 * crossingH q qi ^ 2 * qCheb q qi (r + 2)) :=
        mul_pos hk_pos hfac2
      intro heq
      have heq' : kappa * (4 * crossingH q qi ^ 2 * qCheb q qi (r + 2)) = 0 := by
        linear_combination heq
      linarith

end OrderedNonVanishing

/-! ## Section 5 — The Bundled Proposition (`prop:crossing-energy-second-order-discriminators`) -/

section Bundle

/-- **`prop:crossing-energy-second-order-discriminators` (items 1–5).** Over a commutative ring `R`:
1. first-order joint blindness of the meson GMO, baryon GMO and both decuplet second differences;
2. the unit-step (`a = 1`) decuplet curvatures `4 κ (d - 2) [r+1]_q`, `4 κ (d - 2) [r+2]_q`, their
   cross-multiplied ratio, and the octet lock `GMO(8) = 2 Δ²_low`;
3. for `q * qi = 1`, the two-step (`a = 2`) curvatures `4 κ h² [r+2]_q`, `4 κ h² [r+4]_q`, their
   ratio and the octet lock;
4. for `q * qi = 1`, the `12×` meson GMO `-24 κ h² [r+2]_q`, the `r = 0, c = 0` identity and the
   singlet shift `+3 δ_mix`;
5. if moreover `R` carries a strict linear ring order, `1 < q` and `q * qi = 1`: `0 < h²`,
   `0 < d - 2`, `[m]_q` non-negative and strictly increasing, and for `κ ≠ 0` both
   discriminators `4 κ (d - 2) [r+1]_q` and `4 κ h² [r+2]_q` are nonzero. -/
theorem crossing_energy_second_order_discriminators {R : Type*} [CommRing R] :
    -- (1)
    (∀ m0 b c : R,
      mesonGmoAvgOp
        (fourFirstOrderMass m0 b c 2 0)
        (fourFirstOrderMass m0 b c 1 1)
        (fourFirstOrderMass m0 b c 1 (-1))
        (fourFirstOrderMass m0 b c 0 0) = 0 ∧
      baryonGmoOp
        (fourFirstOrderMass m0 b c 1 1)
        (fourFirstOrderMass m0 b c 0 0)
        (fourFirstOrderMass m0 b c 2 0)
        (fourFirstOrderMass m0 b c 1 (-1)) = 0 ∧
      decupletLowSecondDiff
        (fourFirstOrderMass m0 b c 3 1)
        (fourFirstOrderMass m0 b c 2 0)
        (fourFirstOrderMass m0 b c 1 (-1)) = 0 ∧
      decupletHighSecondDiff
        (fourFirstOrderMass m0 b c 2 0)
        (fourFirstOrderMass m0 b c 1 (-1))
        (fourFirstOrderMass m0 b c 0 (-2)) = 0) ∧
    -- (2)
    (∀ (m0_10 b_10 c_10 m0_8 b_8 c_8 kappa q qi : R) (r : ℕ),
      let dLow := decupletLowSecondDiff
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 0 3 1)
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 1 2 0)
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 2 1 (-1))
      let dHigh := decupletHighSecondDiff
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 1 2 0)
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 2 1 (-1))
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 1 r 3 0 (-2))
      let gmo8 := baryonGmoOp
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 0 1 1)
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 1 0 0)
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 1 2 0)
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 1 r 2 1 (-1))
      dLow = 4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) ∧
      dHigh = 4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 2) ∧
      qCheb q qi (r + 1) * dHigh = qCheb q qi (r + 2) * dLow ∧
      gmo8 = 8 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) ∧
      gmo8 = 2 * dLow) ∧
    -- (3)
    (∀ (m0_10 b_10 c_10 m0_8 b_8 c_8 kappa q qi : R), q * qi = 1 → ∀ r : ℕ,
      let dLow := decupletLowSecondDiff
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 0 3 1)
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 1 2 0)
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 2 1 (-1))
      let dHigh := decupletHighSecondDiff
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 1 2 0)
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 2 1 (-1))
        (fourQChebBaryonMass m0_10 b_10 c_10 kappa q qi 2 r 3 0 (-2))
      let gmo8 := baryonGmoOp
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 0 1 1)
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 1 0 0)
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 1 2 0)
        (fourQChebBaryonMass m0_8 b_8 c_8 kappa q qi 2 r 2 1 (-1))
      dLow = 4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ∧
      dHigh = 4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 4) ∧
      qCheb q qi (r + 2) * dHigh = qCheb q qi (r + 4) * dLow ∧
      gmo8 = 8 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ∧
      gmo8 = 2 * dLow) ∧
    -- (4)
    (∀ (m0 b c kappa q qi deltaMix12 : R), q * qi = 1 → ∀ r : ℕ,
      let mPi12 := 3 * fourFirstOrderMass m0 b c 2 0 + 12 * kappa * qCheb q qi r
      let mKp12 := 3 * fourFirstOrderMass m0 b c 1 1 + 12 * kappa * qCheb q qi (r + 2)
      let mKm12 := 3 * fourFirstOrderMass m0 b c 1 (-1) + 12 * kappa * qCheb q qi (r + 2)
      let mEta8_12 := 3 * fourFirstOrderMass m0 b c 0 0 +
        4 * kappa * (qCheb q qi r + 2 * qCheb q qi (r + 4))
      mesonGmoAvgOp mPi12 mKp12 mKm12 mEta8_12 =
        -24 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ∧
      (r = 0 → c = 0 →
        2 * mesonGmoAvgOp mPi12 mKp12 mKm12 mEta8_12 =
          -(crossingH q qi ^ 2) * (2 * (mKp12 + mKm12) - 4 * mPi12)) ∧
      mesonGmoAvgOp mPi12 mKp12 mKm12 (mEta8_12 - deltaMix12) =
        -24 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) + 3 * deltaMix12) ∧
    -- (5)
    (∀ [LinearOrder R] [IsStrictOrderedRing R] (q qi : R), 1 < q → q * qi = 1 →
      0 < crossingH q qi ^ 2 ∧ 0 < loopD q qi - 2 ∧
      (∀ m : ℕ, 0 ≤ qCheb q qi m ∧ qCheb q qi m < qCheb q qi (m + 1)) ∧
      ∀ kappa : R, kappa ≠ 0 → ∀ r : ℕ,
        4 * kappa * (loopD q qi - 2) * qCheb q qi (r + 1) ≠ 0 ∧
        4 * kappa * crossingH q qi ^ 2 * qCheb q qi (r + 2) ≠ 0) :=
  ⟨firstOrder_joint_blindness,
   unit_step_baryon_decuplet_and_octet_discriminators,
   two_step_baryon_decuplet_and_octet_h_sq_discriminators,
   meson_qCheb_gmo_h_sq_and_singlet_mixing,
   fun q qi hq1 hq =>
    have hpos := crossingH_and_loopD_strict_pos q qi hq1 hq
    ⟨hpos.2.2.2.1, hpos.2.2.2.2, qCheb_pos_and_strictMono_of_gt_two q qi hpos.2.2.2.2,
     fun kappa hk r => qCheb_second_order_discriminators_nonzero q qi kappa hq1 hq hk r⟩⟩

end Bundle

end QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator
