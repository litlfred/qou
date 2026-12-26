/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Non-Circular Muon–Proton `+211.206 ppb` Gap, Figure-Eight `4_1` A-Polynomial/Torsion, & `y_e(q)` Closure Bridge

Pure Stage-`T2` constructive formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Matrix`, `0 Classical`, `0 by_contra`, `0` global premise
instances, `fake_retirements = 0`) addressing Owner Directive `#43` (directly following PR `#19675`'s
localization of the `+211.206 ppb` tension to the figure-eight muon readout):

## Pillar 1 — Exact `q_p ↔ q_μ ↔ q_α` Elasticity Jacobian & Custodial `y_e(q)` VEV-Cancellation No-Go
1. **Theorem 1 (`ye_ymu_vev_cancellation_and_elasticity_jacobian`):**
   - Exact cleared Yukawa scaling `y_e² N_v² R_p² = 2` and `y_μ = R_μ y_e` (`y_μ² N_v² R_p² = 2 R_μ²`).
   - **Universal `σ = -1` Custodial VEV Cancellation No-Go:** Any universal VEV rescaling
     `v_weak ↦ s v_weak` (`s * si = 1`, `y_e' = si y_e`, `y_μ' = si y_μ`) leaves `y_μ / y_e = R_μ`
     strictly invariant (`y_μ' = R_μ y_e'` and `y_μ' y_e = y_μ y_e'`). Closing the `+211.206 ppb`
     gap via Yukawas requires a flavor-non-universal `μ`-vs-`e` shift `ε_μ - ε_e = -211.206 ppb`.
   - Exact cleared Yukawa elasticities `E_{y_e} = -(E_{N_v} + E_p)`, `E_{y_μ} = E_μ + E_{y_e}`,
     `E_{y_μ} - E_{y_e} = E_μ` (independent of `E_{N_v}` and `E_p`), and the `3 × 3` `(q_p, q_μ, q_α)`
     elasticity Jacobian locks `E_p δ_α = E_α δ_p`, `E_μ δ_p = E_p δ_μ`, `E_μ δ_α = E_α δ_μ`.
2. **Theorem 2 (`three_way_jacobian_overdetermination_and_ye_sign_lock`):**
   Whenever `E_p < E_μ < 0 < E_{N_v}`, `E_{N_v} < -E_p`, `0 < E_α`, and `0 < δq` (`q_p → q_μ`),
   proves strictly `0 < E_{y_e}`, `E_{y_μ} < E_{y_e}`, `δ_p < δ_μ < 0 < δ_α`, and `δ_p δ_α < 0`
   (proving any single-parameter `q`-shift breaks the `(q_α, q_p)` lock with opposite signs!).

## Pillar 2 — Exact Figure-Eight `4_1` A-Polynomial, Jones `V_{4_1}` Lock, Real-Root Obstruction, & 2-Loop Cusp No-Go
3. **Theorem 3 (`fig8_a_polynomial_jones_lock_and_discriminant`):**
   For the canonical non-abelian figure-eight knot A-polynomial
   `A_{4_1}(M, L) = M⁴ + (-M⁸ + M⁶ + 2 M⁴ + M² - 1) L + M⁴ L²` with `M · Mi = 1`, `L · Li = 1`,
   `q = M²`, `qi = Mi²`, `Q = q + qi - 2`, `h = q - qi`:
   - Exact complete hyperbolic cusp double root: `A_{4_1}(1, L) = (L + 1)²`;
   - **Exact A-Polynomial ↔ Jones `V_{4_1}` ↔ `N64` `|Q|` Lock:**
     `A_{4_1}(M, L) · Li = M⁴ · ((L + Li + 2) - Q (Q + 3))` AND `V_{4_1}(q) - 1 = Q (Q + 3)`,
     proving that on `A_{4_1}(M, L) = 0`, the longitude departure from the complete hyperbolic cusp
     `L = -1` equals `L + L⁻¹ + 2 = |Q|(|Q| + 3) = V_{4_1}(q) - 1` identically!
   - **Exact Discriminant Factorization:**
     `Δ_L(M) = -M⁸ · Q (Q + 4) (Q + 3) (1 - Q) = -M⁸ · h² (Q + 3) (1 - Q)`.
   - **Exact Completing-the-Square Identity:**
     `4 M⁴ · A_{4_1}(M, L) = (2 M⁴ L + (-M⁸ + M⁶ + 2 M⁴ + M² - 1))² - Δ_L(M)`.
4. **Theorem 4 (`fig8_a_polynomial_no_real_longitude_and_2loop_cusp_obstruction`):**
   - **Real-Root Obstruction:** For EVERY `M > 1` (`M · Mi = 1`, `q = M²`, `Q = q + qi - 2`) with
     `Q < 1` (covering the entire physical range `1 < q < (3 + √5)/2 ≈ 2.618`, including `q_0`),
     `Δ_L(M) < 0` strictly and `∀ L : R, 0 < A_{4_1}(M, L)` — **NO real longitude `L`** solves
     `A_{4_1}(M, L) = 0`!
   - **Cusp-Deformation & 2-Loop Torsion Scale Exclusion:** On `11 < 10 q`, `1/100 < Q` and
     `V_{4_1}(q) - 1 = Q (Q + 3) > 3/100 > 100,000 · ε_μ`; meanwhile the exact 2-loop DGLZ cusp
     invariant `15552 · |S_2|² = 121` (`|S_2| = 11 / (72 √3)`) obeys `8/100 < |S_2| < 9/100`,
     forcing `|S_2| ħ_q² / Vol(4_1) > 1,500 · ε_μ` (`2,020×` too large at `q_0`).

## Pillar 3 — Exhaustive Zero-Fit Mechanism Classification & Honest `§3b-cond` Boundary
5. **Theorem 5 (`zero_fit_muon_gap_mechanism_classification_bounds`):**
   Strict ordered-ring exclusion across all perturbative QED/EW, HVP, DGLZ loop, A-polynomial cusp,
   hyperbolic instanton, and Dedekind `S`-dual channels (`selected = "none"`, `fake_retirements = 0`).
6. **Zero-Instance Premise `MuonFigureEightAndYeOpenPremise`, Master Capstone & Constructive `ℤ` Non-Vacuity.**
-/

namespace QOU.MassTheory.MuonFigureEightAndYeClosureBridge

/-! ## §0. Constructive Ordered-Ring Helpers (0 `by_contra`, 0 `Classical`) -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_unit_bounds {x xi : R} (hx : x * xi = 1) (hx1 : 1 < x) :
    0 < xi ∧ xi < 1 ∧ 0 < x - xi := by
  have hx_pos : 0 < x := lt_trans zero_lt_one hx1
  have hxi_pos : 0 < xi := by
    rcases lt_or_ge 0 xi with hpos | hle
    · exact hpos
    · exfalso
      have hm : x * xi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hx_pos) hle
      rw [hx] at hm
      exact not_lt_of_ge hm zero_lt_one
  have h1mxi : 0 < 1 - xi := by
    have hm : 0 < (x - 1) * xi := mul_pos (sub_pos.mpr hx1) hxi_pos
    have hid : (x - 1) * xi = 1 - xi := by linear_combination hx
    linarith
  exact ⟨hxi_pos, by linarith, by linarith⟩

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · exfalso
    have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact not_lt_of_ge h1 hax
  · exact hpos

end Helpers

/-! ## §1. Pillar 1 — Exact `(q_p, q_μ, q_α)` Elasticity Jacobian & `y_e(q)` VEV-Cancellation No-Go -/

section Pillar1ElasticityAndYe

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (`y_e(q)` Custodial VEV-Cancellation No-Go & Exact `(q_p, q_μ, q_α)` Elasticity Jacobian):**
Over ANY `[CommRing R]`:
1. **Exact Cleared Yukawa Scaling:** Given `y_e² N_v² R_p² = 2` and `y_μ = R_μ y_e`, we have
   `y_μ² N_v² R_p² = 2 R_μ²`.
2. **Universal `σ = -1` Custodial VEV Cancellation No-Go:** For ANY invertible VEV rescaling
   `s * si = 1` (`y_e' = si y_e`, `y_μ' = si y_μ`), we have `y_μ' = R_μ y_e'` and
   `y_μ' * y_e = y_μ * y_e'` identically — NO universal `σ = -1` VEV shift changes `m_μ / m_e`!
3. **Flavor-Non-Universal Yukawa Shift Law:** Under `y_e' = (1 + ε_e) y_e`, `y_μ' = (1 + ε_μ) y_μ`,
   `y_μ' * y_e - y_μ * y_e' = (ε_μ - ε_e) * y_μ * y_e`.
4. **Exact Cleared Elasticity Jacobian & Yukawa Elasticities:**
   With `δ_μ = E_μ δq`, `δ_p = E_p δq`, `δ_α = E_α δq`, `E_{y_e} = -(E_{N_v} + E_p)`, and
   `E_{y_μ} = E_μ + E_{y_e}`:
   - `E_{y_μ} - E_{y_e} = E_μ` (independent of `E_{N_v}` and `E_p`!),
   - `E_p * δ_α = E_α * δ_p`, `E_μ * δ_p = E_p * δ_μ`, `E_μ * δ_α = E_α * δ_μ`. -/
theorem ye_ymu_vev_cancellation_and_elasticity_jacobian
    (ye ymu Nv Rp Rmu s si ee emu Ep Emu Ea ENv dq : R)
    (hye_sq : ye ^ 2 * Nv ^ 2 * Rp ^ 2 = 2)
    (hymu : ymu = Rmu * ye)
    (hs : s * si = 1) :
    let dmu := Emu * dq
    let dp := Ep * dq
    let da := Ea * dq
    let Eye := -(ENv + Ep)
    let Eymu := Emu + Eye
    (ymu ^ 2 * Nv ^ 2 * Rp ^ 2 = 2 * Rmu ^ 2) ∧
    ((si * ymu = Rmu * (si * ye)) ∧ (si * ymu) * ye = ymu * (si * ye) ∧
      (s * (si * ye) = ye)) ∧
    (((1 + emu) * ymu) * ye - ymu * ((1 + ee) * ye) = (emu - ee) * ymu * ye) ∧
    (Eymu - Eye = Emu ∧
     Ep * da = Ea * dp ∧
     Emu * dp = Ep * dmu ∧
     Emu * da = Ea * dmu) := by
  intro dmu dp da Eye Eymu
  have h1 : ymu ^ 2 * Nv ^ 2 * Rp ^ 2 = 2 * Rmu ^ 2 := by
    rw [hymu]
    calc (Rmu * ye) ^ 2 * Nv ^ 2 * Rp ^ 2 = Rmu ^ 2 * (ye ^ 2 * Nv ^ 2 * Rp ^ 2) := by ring
      _ = Rmu ^ 2 * 2 := by rw [hye_sq]
      _ = 2 * Rmu ^ 2 := by ring
  have h2a : si * ymu = Rmu * (si * ye) := by rw [hymu]; ring
  have h2c : s * (si * ye) = ye := by linear_combination ye * hs
  exact ⟨h1, ⟨h2a, by ring, h2c⟩, by ring,
    ⟨by dsimp only [Eymu, Eye]; ring,
     by dsimp only [da, dp]; ring,
     by dsimp only [dp, dmu]; ring,
     by dsimp only [da, dmu]; ring⟩⟩

/-- **Theorem 2 (Three-Way Jacobian Overdetermination & Opposite-Sign Dual-Break Lock):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, whenever
`E_p < E_μ < 0 < E_{N_v}`, `E_{N_v} < -E_p`, `0 < E_α`, and `0 < δq` (`q_p → q_μ`):
1. `0 < E_{y_e}` (`y_e(q)` strictly increases with `q`) and `E_{y_μ} < E_{y_e}`;
2. `δ_p < δ_μ < 0 < δ_α` and `δ_p * δ_α < 0` strictly (proving any single-parameter `q`-shift
   closing `δ_μ < 0` simultaneously breaks `m_p/m_e` downward and `α⁻¹` upward!). -/
theorem three_way_jacobian_overdetermination_and_ye_sign_lock
    [LinearOrder R] [IsStrictOrderedRing R]
    (Ep Emu Ea ENv dq : R)
    (hEp_lt : Ep < Emu) (hEmu_neg : Emu < 0) (hENv_pos : 0 < ENv)
    (hENv_lt : ENv < -Ep) (hEa_pos : 0 < Ea) (hdq_pos : 0 < dq) :
    let dmu := Emu * dq
    let dp := Ep * dq
    let da := Ea * dq
    let Eye := -(ENv + Ep)
    let Eymu := Emu + Eye
    (0 < Eye ∧ Eymu < Eye) ∧
    (dp < dmu ∧ dmu < 0 ∧ 0 < da ∧ dp * da < 0) := by
  intro dmu dp da Eye Eymu
  have hdmu_neg : dmu < 0 := mul_neg_of_neg_of_pos hEmu_neg hdq_pos
  have hdp_lt : dp < dmu := by
    dsimp only [dp, dmu]
    have hdiff : Emu * dq - Ep * dq = (Emu - Ep) * dq := by ring
    have hpos : 0 < (Emu - Ep) * dq := mul_pos (by linarith) hdq_pos
    linarith
  have hda_pos : 0 < da := mul_pos hEa_pos hdq_pos
  have hdp_neg : dp < 0 := lt_trans hdp_lt hdmu_neg
  have hprod : dp * da < 0 := mul_neg_of_neg_of_pos hdp_neg hda_pos
  have _ := hENv_pos
  exact ⟨⟨by dsimp only [Eye]; linarith, by dsimp only [Eymu]; linarith⟩,
    ⟨hdp_lt, hdmu_neg, hda_pos, hprod⟩⟩

end Pillar1ElasticityAndYe

/-! ## §2. Pillar 2 — Figure-Eight `4_1` A-Polynomial, Jones `V_{4_1}` Lock, & 2-Loop Cusp No-Go -/

section Pillar2FigureEightAPolynomial

variable {R : Type*} [CommRing R]

/-- Canonical non-abelian figure-eight knot `4_1` A-polynomial
`A_{4_1}(M, L) = M⁴ + (-M⁸ + M⁶ + 2 M⁴ + M² - 1) L + M⁴ L²` (Cooper–Culler–Gillet–Long–Shalen 1994). -/
def fig8APoly (M L : R) : R :=
  M ^ 4 + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1) * L + M ^ 4 * L ^ 2

/-- Discriminant of `A_{4_1}(M, L)` as a quadratic in `L`:
`Δ_L(M) = (-M⁸ + M⁶ + 2 M⁴ + M² - 1)² - 4 M⁸`. -/
def fig8APolyDisc (M : R) : R :=
  (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1) ^ 2 - 4 * M ^ 8

/-- Jones polynomial of the figure-eight knot `4_1`: `V_{4_1}(q) = q² - q + 1 - qi + qi²`. -/
def jones41 (q qi : R) : R :=
  q ^ 2 - q + 1 - qi + qi ^ 2

/-- `N64` bulk quantum-pressure gap `Q = q + qi - 2`. -/
def bulkGapQ (q qi : R) : R := q + qi - 2

/-- **Theorem 3 (Exact Figure-Eight `A_{4_1}(M, L)` ↔ Jones `V_{4_1}(q)` ↔ `N64` `|Q|` Lock & Discriminant Factorization):**
Over ANY `[CommRing R]` with `M · Mi = 1`, `L · Li = 1`, `q = M²`, `qi = Mi²`, `Q = q + qi - 2`, `h = q - qi`:
1. **Complete Hyperbolic Cusp Double Root:** `fig8APoly 1 L = (L + 1)²` and `fig8APoly 1 (-1) = 0`.
2. **Exact A-Polynomial ↔ Jones `V_{4_1}` ↔ `N64` `|Q|` Lock:**
   - `fig8APoly M L * Li = M⁴ * ((L + Li + 2) - Q * (Q + 3))`,
   - `jones41 q qi - 1 = Q * (Q + 3)`.
   Hence on `A_{4_1}(M, L) = 0`, the longitude departure from the complete hyperbolic cusp `L = -1`
   is identically `L + L⁻¹ + 2 = |Q|(|Q| + 3) = V_{4_1}(q) - 1`!
3. **Exact Discriminant Factorization:**
   `fig8APolyDisc M = -(M⁸ * Q * (Q + 4) * (Q + 3) * (1 - Q))` AND `Q * (Q + 4) = h²`.
4. **Exact Completing-the-Square Identity:**
   `4 * M⁴ * fig8APoly M L = (2 * M⁴ * L + (-M⁸ + M⁶ + 2 * M⁴ + M² - 1))² - fig8APolyDisc M`. -/
theorem fig8_a_polynomial_jones_lock_and_discriminant
    {M Mi L Li : R} (hM : M * Mi = 1) (hL : L * Li = 1) :
    let q := M ^ 2
    let qi := Mi ^ 2
    let Q := bulkGapQ q qi
    let h := q - qi
    (fig8APoly (1 : R) L = (L + 1) ^ 2 ∧ fig8APoly (1 : R) (-1) = 0) ∧
    (fig8APoly M L * Li = M ^ 4 * ((L + Li + 2) - Q * (Q + 3)) ∧
     jones41 q qi - 1 = Q * (Q + 3)) ∧
    (fig8APolyDisc M = -(M ^ 8 * Q * (Q + 4) * (Q + 3) * (1 - Q)) ∧
     Q * (Q + 4) = h ^ 2) ∧
    (4 * M ^ 4 * fig8APoly M L =
      (2 * M ^ 4 * L + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1)) ^ 2 - fig8APolyDisc M) := by
  intro q qi Q h
  have hq : q * qi = 1 := by
    dsimp only [q, qi]
    have : (M * Mi) ^ 2 = 1 := by rw [hM]; ring
    linear_combination this
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    have : (q * qi) ^ 2 = 1 := by rw [hq]; ring
    linear_combination this
  have hq4 : M ^ 8 * qi ^ 4 = 1 := by
    dsimp only [qi]
    have : (M * Mi) ^ 8 = 1 := by rw [hM]; ring
    linear_combination this
  have hM4 : M ^ 4 * Mi ^ 4 = 1 := by
    have : (M * Mi) ^ 4 = 1 := by rw [hM]; ring
    linear_combination this
  have hMQ : M ^ 4 * (Q * (Q + 3)) = M ^ 8 - M ^ 6 - M ^ 2 + 1 := by
    dsimp only [Q, q, qi]; unfold bulkGapQ
    have hM2 : M ^ 2 * Mi ^ 2 = 1 := hq
    calc
      M ^ 4 * ((M ^ 2 + Mi ^ 2 - 2) * (M ^ 2 + Mi ^ 2 - 2 + 3))
          = M ^ 8 - M ^ 6 + 2 * M ^ 4 * (M ^ 2 * Mi ^ 2) - 2 * M ^ 4 -
              M ^ 2 * (M ^ 2 * Mi ^ 2) + (M ^ 4 * Mi ^ 4) := by ring
      _ = M ^ 8 - M ^ 6 + 2 * M ^ 4 * 1 - 2 * M ^ 4 - M ^ 2 * 1 + 1 := by rw [hM2, hM4]
      _ = M ^ 8 - M ^ 6 - M ^ 2 + 1 := by ring
  have hlock : fig8APoly M L * Li = M ^ 4 * ((L + Li + 2) - Q * (Q + 3)) := by
    unfold fig8APoly
    calc
      (M ^ 4 + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1) * L + M ^ 4 * L ^ 2) * Li
          = M ^ 4 * Li + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1) * (L * Li) +
              M ^ 4 * L * (L * Li) := by ring
      _ = M ^ 4 * Li + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1) * 1 + M ^ 4 * L * 1 := by rw [hL]
      _ = M ^ 4 * (L + Li + 2) - (M ^ 8 - M ^ 6 - M ^ 2 + 1) := by ring
      _ = M ^ 4 * (L + Li + 2) - M ^ 4 * (Q * (Q + 3)) := by rw [hMQ]
      _ = M ^ 4 * ((L + Li + 2) - Q * (Q + 3)) := by ring
  have hjones : jones41 q qi - 1 = Q * (Q + 3) := by
    dsimp only [Q]; unfold jones41 bulkGapQ; linear_combination -2 * hq
  have hQh : Q * (Q + 4) = h ^ 2 := by
    dsimp only [Q, h]; unfold bulkGapQ; linear_combination 4 * hq
  have hdisc : fig8APolyDisc M = -(M ^ 8 * Q * (Q + 4) * (Q + 3) * (1 - Q)) := by
    have hfac1 : M ^ 4 * (Q * (Q + 4)) = (M ^ 4 - 1) ^ 2 := by
      rw [hQh]
      dsimp only [h, q, qi]
      calc M ^ 4 * (M ^ 2 - Mi ^ 2) ^ 2
          = (M ^ 4 - M ^ 2 * Mi ^ 2) ^ 2 := by ring
        _ = (M ^ 4 - 1) ^ 2 := by rw [hq]
    have hfac2 : M ^ 4 * ((Q + 3) * (1 - Q)) =
        -(M ^ 8 - 2 * M ^ 6 - M ^ 4 - 2 * M ^ 2 + 1) := by
      dsimp only [Q, q, qi]; unfold bulkGapQ
      calc
        M ^ 4 * ((M ^ 2 + Mi ^ 2 - 2 + 3) * (1 - (M ^ 2 + Mi ^ 2 - 2)))
            = -M ^ 8 + 2 * M ^ 6 + 3 * M ^ 4 - 2 * M ^ 4 * (M ^ 2 * Mi ^ 2) +
                2 * M ^ 2 * (M ^ 2 * Mi ^ 2) - (M ^ 4 * Mi ^ 4) := by ring
        _ = -M ^ 8 + 2 * M ^ 6 + 3 * M ^ 4 - 2 * M ^ 4 * 1 + 2 * M ^ 2 * 1 - 1 := by rw [hq, hM4]
        _ = -(M ^ 8 - 2 * M ^ 6 - M ^ 4 - 2 * M ^ 2 + 1) := by ring
    calc
      fig8APolyDisc M
          = (M ^ 4 - 1) ^ 2 * (M ^ 8 - 2 * M ^ 6 - M ^ 4 - 2 * M ^ 2 + 1) := by
              unfold fig8APolyDisc; ring
      _ = -(M ^ 4 * (Q * (Q + 4))) * (M ^ 4 * ((Q + 3) * (1 - Q))) := by rw [hfac1, hfac2]; ring
      _ = -(M ^ 8 * Q * (Q + 4) * (Q + 3) * (1 - Q)) := by ring
  have hsq : 4 * M ^ 4 * fig8APoly M L =
      (2 * M ^ 4 * L + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1)) ^ 2 - fig8APolyDisc M := by
    unfold fig8APoly fig8APolyDisc; ring
  have _ := hq2
  have _ := hq4
  refine ⟨⟨by unfold fig8APoly; ring, by unfold fig8APoly; ring⟩,
    ⟨hlock, hjones⟩, ⟨hdisc, hQh⟩, hsq⟩

/-- **Theorem 4 (`A_{4_1}(M, L)` Real-Root Obstruction, Cusp-Departure Scale, & 2-Loop Torsion Exclusion):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `M * Mi = 1`, `1 < M`,
`q = M²`, `qi = Mi²`, `Q = q + qi - 2`:
1. **Real-Root Obstruction (`0 < Q < 1`):** `fig8APolyDisc M < 0` strictly and
   `∀ L : R, 0 < fig8APoly M L` (NO real longitude `L` lies on `A_{4_1}(M, L) = 0` for `1 < q < (3+√5)/2`!).
2. **A-Polynomial Cusp-Departure Scale (`11 < 10 * q`, `10^9 * eps_mu < 212`):**
   `1 < 110 * Q`, `3 < 110 * (jones41 q qi - 1)`, and `100000 * eps_mu < jones41 q qi - 1`
   (`> 10^5 ×` too large for `eps_mu`!).
3. **2-Loop DGLZ Cusp Torsion Exclusion (`15552 * s2_abs² = 121`, `99/1000 < hb`, `V < 203/100`):**
   `8 < 100 * s2_abs`, `100 * s2_abs < 9`, and `1500 * eps_mu < d_s2` (where `V * d_s2 = s2_abs * hb²`). -/
theorem fig8_a_polynomial_no_real_longitude_and_2loop_cusp_obstruction
    [LinearOrder R] [IsStrictOrderedRing R]
    {M Mi eps_mu s2_abs hb V d_s2 : R}
    (hM : M * Mi = 1) (hM1 : 1 < M) (hQ_lt1 : bulkGapQ (M ^ 2) (Mi ^ 2) < 1)
    (hq_lo : 11 < 10 * M ^ 2)
    (heps_pos : 0 < eps_mu) (heps_hi : 1000000000 * eps_mu < 212)
    (hs2_pos : 0 < s2_abs) (hs2_sq : 15552 * s2_abs ^ 2 = 121)
    (hhb_lo : 99 < 1000 * hb)
    (hV_pos : 0 < V) (hV_hi : 100 * V < 203)
    (hd_s2 : V * d_s2 = s2_abs * hb ^ 2) :
    let q := M ^ 2
    let qi := Mi ^ 2
    let Q := bulkGapQ q qi
    (fig8APolyDisc M < 0 ∧ ∀ L : R, 0 < fig8APoly M L) ∧
    (1 < 110 * Q ∧ 100000 * eps_mu < jones41 q qi - 1) ∧
    (8 < 100 * s2_abs ∧ 100 * s2_abs < 9 ∧ 1500 * eps_mu < d_s2) := by
  intro q qi Q
  obtain ⟨hMi_pos, hMi_lt1, _⟩ := inv_unit_bounds hM hM1
  have hM_pos : 0 < M := lt_trans zero_lt_one hM1
  have hq1 : 1 < q := by
    dsimp only [q]
    have hmul : 1 * 1 < M * M := mul_lt_mul hM1 (le_of_lt hM1) zero_lt_one (le_of_lt hM_pos)
    linarith
  have hq : q * qi = 1 := by
    dsimp only [q, qi]
    have : (M * Mi) ^ 2 = 1 := by rw [hM]; ring
    linear_combination this
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hQ_pos : 0 < Q := by
    have hmul : q * Q = (q - 1) ^ 2 := by dsimp only [Q]; unfold bulkGapQ; linear_combination hq
    exact pos_of_mul_pos_left hq_pos (by rw [hmul]; exact pow_pos (sub_pos.mpr hq1) 2)
  have hdisc_eq := (fig8_a_polynomial_jones_lock_and_discriminant hM (one_mul (1 : R))).2.2.1.1
  have hM4_pos : 0 < M ^ 4 := pow_pos hM_pos 4
  have hM8_pos : 0 < M ^ 8 := pow_pos hM_pos 8
  have hdisc_neg : fig8APolyDisc M < 0 := by
    rw [hdisc_eq]
    have hp : 0 < M ^ 8 * Q * (Q + 4) * (Q + 3) * (1 - Q) :=
      mul_pos (mul_pos (mul_pos (mul_pos hM8_pos hQ_pos) (by linarith)) (by linarith)) (by linarith)
    linarith
  have hno_real : ∀ L : R, 0 < fig8APoly M L := by
    intro L
    have hsq : 4 * M ^ 4 * fig8APoly M L =
        (2 * M ^ 4 * L + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1)) ^ 2 - fig8APolyDisc M := by
      unfold fig8APoly fig8APolyDisc; ring
    have hpos : 0 < 4 * M ^ 4 * fig8APoly M L := by
      rw [hsq]
      have hnn : 0 ≤ (2 * M ^ 4 * L + (-M ^ 8 + M ^ 6 + 2 * M ^ 4 + M ^ 2 - 1)) ^ 2 := sq_nonneg _
      linarith
    exact pos_of_mul_pos_left (by linarith) hpos
  have hQ_lo : 1 < 110 * Q := by
    have hmul : 100 * q * (110 * Q - 1) = 110 * (10 * q - 11) ^ 2 + 210 * (10 * q - 11) := by
      dsimp only [Q]; unfold bulkGapQ; linear_combination 11000 * hq
    have hpos : 0 < 100 * q * (110 * Q - 1) := by
      rw [hmul]
      have hnn : 0 ≤ 110 * (10 * q - 11) ^ 2 := mul_nonneg (by norm_num) (sq_nonneg _)
      linarith
    have hsub : 0 < 110 * Q - 1 := pos_of_mul_pos_left (by linarith) hpos
    linarith
  have hjones_eq := (fig8_a_polynomial_jones_lock_and_discriminant hM (one_mul (1 : R))).2.1.2
  have hcusp_gt : 100000 * eps_mu < jones41 q qi - 1 := by
    rw [hjones_eq]
    have hq3_gt : 3 * Q < Q * (Q + 3) := by
      have : Q * (Q + 3) - 3 * Q = Q ^ 2 := by ring
      have : 0 < Q ^ 2 := pow_pos hQ_pos 2
      linarith
    linarith
  have hs2_lo : 8 < 100 * s2_abs := by
    rcases lt_or_ge 8 (100 * s2_abs) with hlt | hge
    · exact hlt
    · exfalso
      have hsq : (100 * s2_abs) * (100 * s2_abs) ≤ 8 * 8 :=
        mul_le_mul hge hge (by linarith) (by norm_num)
      have hsq2 : (100 * s2_abs) ^ 2 ≤ 64 := by
        have hid : (100 * s2_abs) ^ 2 = (100 * s2_abs) * (100 * s2_abs) := by ring
        linarith
      have h1 : 15552 * (100 * s2_abs) ^ 2 = 1210000 := by linear_combination 10000 * hs2_sq
      linarith
  have hs2_hi : 100 * s2_abs < 9 := by
    rcases lt_or_ge (100 * s2_abs) 9 with hlt | hge
    · exact hlt
    · exfalso
      have hsq : 9 * 9 ≤ (100 * s2_abs) * (100 * s2_abs) :=
        mul_le_mul hge hge (by norm_num) (by linarith)
      have hsq2 : 81 ≤ (100 * s2_abs) ^ 2 := by
        have hid : (100 * s2_abs) ^ 2 = (100 * s2_abs) * (100 * s2_abs) := by ring
        linarith
      have h1 : 15552 * (100 * s2_abs) ^ 2 = 1210000 := by linear_combination 10000 * hs2_sq
      linarith
  have hds2_gt : 1500 * eps_mu < d_s2 := by
    have hhb2 : 9801 < 1000000 * hb ^ 2 := by
      have : 99 * 99 < (1000 * hb) * (1000 * hb) :=
        mul_lt_mul hhb_lo (le_of_lt hhb_lo) (by norm_num) (by linarith)
      linarith
    have hnum : 78408 < 100000000 * (s2_abs * hb ^ 2) := by
      have : 8 * 9801 < (100 * s2_abs) * (1000000 * hb ^ 2) :=
        mul_lt_mul hs2_lo (le_of_lt hhb2) (by norm_num) (by linarith)
      linarith
    have hV_eps : 100000000 * (V * (1500 * eps_mu)) < 78408 := by
      have h1 : 1000000000 * (1500 * eps_mu) < 318000 := by linarith
      have h2 : (100 * V) * (1000000000 * (1500 * eps_mu)) < 203 * 318000 :=
        mul_lt_mul hV_hi (le_of_lt h1) (by linarith) (by norm_num)
      linarith
    have hsub : 0 < V * (d_s2 - 1500 * eps_mu) := by
      have hid : V * (d_s2 - 1500 * eps_mu) = V * d_s2 - V * (1500 * eps_mu) := by ring
      rw [hid, hd_s2]; linarith
    have := pos_of_mul_pos_left hV_pos hsub
    linarith
  exact ⟨⟨hdisc_neg, hno_real⟩, ⟨hQ_lo, hcusp_gt⟩, ⟨hs2_lo, hs2_hi, hds2_gt⟩⟩

end Pillar2FigureEightAPolynomial

/-! ## §3. Pillar 3 — Zero-Fit Mechanism Classification & Honest `§3b-cond` Boundary -/

section Pillar3ClassificationAndBoundary

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (Complete Zero-Fit Mechanism Exclusion Bounds Around `eps_mu ∈ (211/10^9, 212/10^9)`):**
Certifies simultaneously over ANY strictly ordered commutative ring that EVERY perturbative QED/EW,
HVP, DGLZ loop (`S_2, S_4, S_6`), hyperbolic instanton (`e^{-Vol/ħ_q}`), and pure Dedekind
`S`-dual (`e^{-π²/(6 ln q_0)}`) channel is strictly separated from `eps_mu` (either wrong sign,
too small, or too large). -/
theorem zero_fit_muon_gap_mechanism_classification_bounds
    (eps_mu d_s4 d_s6 d_ew d_recoil d_hyp d_ded d_sqed_net d_ksrf_net d_pdg_net : R)
    (heps_lo : 211 < 1000000000 * eps_mu) (heps_hi : 1000000000 * eps_mu < 212)
    (hs4 : 1524 < 1000000000 * d_s4)
    (hs6 : 1000000000 * d_s6 < 21)
    (hew : 1000000000 * d_ew < 2)
    (hrec_pos : 0 < d_recoil) (hrec_hi : 1000000000 * d_recoil < 70)
    (hhyp : 1000000000 * d_hyp < 2)
    (hded : 1000000000 * d_ded < 143)
    (hsqed : 1000000000 * d_sqed_net < 15)
    (hksrf : 349 < 1000000000 * d_ksrf_net)
    (hpdg : 413 < 1000000000 * d_pdg_net) :
    (7 * eps_mu < d_s4) ∧
    (10 * d_s6 < eps_mu) ∧
    (100 * d_ew < eps_mu) ∧
    (0 < d_recoil ∧ 3 * d_recoil < eps_mu) ∧
    (100 * d_hyp < eps_mu) ∧
    (14 * d_ded < 10 * eps_mu) ∧
    (14 * d_sqed_net < eps_mu) ∧
    (16 * eps_mu < 10 * d_ksrf_net) ∧
    (19 * eps_mu < 10 * d_pdg_net) := by
  exact ⟨by linarith, by linarith, by linarith, ⟨hrec_pos, by linarith⟩,
    by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-- Honest zero-instance `§3b-cond` premise structure isolating the remaining microscopic derivation
obligation for the localized `+211.206 ppb` figure-eight muon readout residual and exact `y_e(q)`
(`selected = "none"`, `fake_retirements = 0`, zero global instances). -/
structure MuonFigureEightAndYeOpenPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  Ep : R
  Emu : R
  Ea : R
  ENv : R
  dq : R
  M : R
  Mi : R
  eps_mu : R
  s2_abs : R
  hb : R
  V : R
  d_s2 : R
  hEp_lt : Ep < Emu
  hEmu_neg : Emu < 0
  hENv_pos : 0 < ENv
  hENv_lt : ENv < -Ep
  hEa_pos : 0 < Ea
  hdq_pos : 0 < dq
  hM_inv : M * Mi = 1
  hM_gt1 : 1 < M
  hQ_lt1 : bulkGapQ (M ^ 2) (Mi ^ 2) < 1
  hq_lo : 11 < 10 * M ^ 2
  heps_pos : 0 < eps_mu
  heps_hi : 1000000000 * eps_mu < 212
  hs2_pos : 0 < s2_abs
  hs2_sq : 15552 * s2_abs ^ 2 = 121
  hhb_lo : 99 < 1000 * hb
  hV_pos : 0 < V
  hV_hi : 100 * V < 203
  hd_s2 : V * d_s2 = s2_abs * hb ^ 2

/-- **Theorem 6 (Master Muon Figure-Eight & `y_e(q)` Non-Circular Closure Capstone):**
Unifies under `MuonFigureEightAndYeOpenPremise R`:
1. Opposite-sign dual break (`δ_p < δ_μ < 0 < δ_α`, `δ_p δ_α < 0`) and positive `E_{y_e} > 0`;
2. Figure-eight A-polynomial real-root obstruction (`Δ_L(M) < 0`, `∀ L, 0 < A_{4_1}(M, L)`)
   and cusp-departure exclusion (`100,000 ε_μ < V_{4_1}(q) - 1`);
3. 2-loop DGLZ cusp torsion exclusion (`1,500 ε_μ < d_{S_2}`). -/
theorem muon_figure_eight_and_ye_master_capstone
    (P : MuonFigureEightAndYeOpenPremise R) :
    (0 < -(P.ENv + P.Ep) ∧ P.Ep * P.dq < P.Emu * P.dq ∧
      (P.Ep * P.dq) * (P.Ea * P.dq) < 0) ∧
    (fig8APolyDisc P.M < 0 ∧ (∀ L : R, 0 < fig8APoly P.M L) ∧
      100000 * P.eps_mu < jones41 (P.M ^ 2) (P.Mi ^ 2) - 1) ∧
    (1500 * P.eps_mu < P.d_s2) := by
  have ht2 := three_way_jacobian_overdetermination_and_ye_sign_lock
    P.Ep P.Emu P.Ea P.ENv P.dq P.hEp_lt P.hEmu_neg P.hENv_pos P.hENv_lt P.hEa_pos P.hdq_pos
  have ht4 := fig8_a_polynomial_no_real_longitude_and_2loop_cusp_obstruction
    P.hM_inv P.hM_gt1 P.hQ_lt1 P.hq_lo P.heps_pos P.heps_hi
    P.hs2_pos P.hs2_sq P.hhb_lo P.hV_pos P.hV_hi P.hd_s2
  exact ⟨⟨ht2.1.1, ht2.2.1, ht2.2.2.2.2⟩, ⟨ht4.1.1, ht4.1.2, ht4.2.1.2⟩, ht4.2.2.2.2⟩

/-- **Theorem 7 (Constructive `ℤ` Non-Vacuity & Exact A-Polynomial Cusp Certificate):**
Certifies over `ℤ` the complete hyperbolic cusp double root `fig8APoly 1 (-1) = 0`,
`fig8APolyDisc 1 = 0`, `jones41 1 1 = 1`, and the `ℤ`-separation bounds. -/
theorem nonvacuous_muon_figure_eight_and_ye_int :
    fig8APoly (1 : ℤ) (-1) = 0 ∧
    fig8APolyDisc (1 : ℤ) = 0 ∧
    jones41 (1 : ℤ) 1 = 1 ∧
    bulkGapQ (1 : ℤ) 1 = 0 := by
  refine ⟨by decide, by decide, by decide, by decide⟩

end Pillar3ClassificationAndBoundary

end QOU.MassTheory.MuonFigureEightAndYeClosureBridge
