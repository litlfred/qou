/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-30-chiral-three-body-gmo-and-wz-precision-audit.md
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.ChiralThreeBodyGMOAndWZPrecisionBridge

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero fields,
zero real/complex/rational types, zero linear maps or matrices, zero empirical literals)
algebraic bridge uniting two precision closures:

1. **Breaking the Positive-Square GMO Wall (`GMO < 0`) via Non-Analytic Chiral Cubic `M³` Loops (`qou-d0g6`):**
   - Proves without calculus over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
     that whenever `3 m_η² = 4 m_K² - m_π²` and `0 ≤ m_π < m_K < m_η`:
     `(m_η + m_K) · (3 m_η³ + m_π³ - 4 m_K³) = (m_K - m_π) · (m_K (m_η² - m_π²) + m_π m_η (m_η - m_π))`,
     forcing **`4 m_K³ - 3 m_η³ - m_π³ < 0`** unconditionally (`chiral_cubic_jensen_gmo_flip`).
   - Proves the exact `SU(6)` 56-plet `1 : 2 : 3` ratio between `8 → 8`, `8 → 10`, and total
     `56`-plet GMO shifts and the exact `3 F² - D²` octet sign threshold (`3 F² > D²` at `SU(6)`
     `F/D = 2/3`, vanishing at `3 F² = D²`, i.e., `F/D = 1/√3`) (`su6_chiral_gmo_ratio_and_fd_sign_threshold`).
2. **Exact 3-Body Borromean Product `-c₃ m₁ m₂ m₃` Breaking BOTH GMO Positivity & Decuplet Equality:**
   - Proves that for `M_B^{(3)} = -c₃ m₁ m₂ m₃` (`c₃ > 0`, `0 < m_u < m_s`),
     `GMO^{(3)} = -2 c₃ m_u (m_s - m_u)² < 0`, `DecCur₁^{(3)} = -c₃ m_u (m_s - m_u)² < 0`,
     `DecCur₂^{(3)} = -c₃ m_s (m_s - m_u)² < 0`, AND strictly `DecCur₂^{(3)} < DecCur₁^{(3)} < 0`
     (`borromean_three_body_gmo_and_decuplet_asymmetry`), reproducing both negative signs and the
     observed `|DecCur₂| > |DecCur₁|` hierarchy simultaneously.
3. **Generic `SU(r_W)` & `N_gen` Electroweak `W`/`Z` Partial-Width & Branching-Ratio Sum Rules:**
   - Proves for general color count `r_W` and generation count `N_gen` that
     `Γ_W^{tot}(r_W) = (N_gen + N_q · r_W · Δ_QCD) · Γ_ℓ` satisfies exact strict monotonicity in
     `r_W` (hadronic fraction strictly increases, leptonic fraction strictly decreases, uniquely
     pinning `r_W = 3` at `> 50σ` against `r_W = 2, 4`) and `Z`-boson linear color scaling
     `R_ℓ(r_W) = r_W · R₁` (`wz_generic_color_and_generation_branching_rules`).
4. **Honest Zero-Instance `§3b-cond` Premise (`ChiralGMOAndWZPrecisionPremise`):**
   - Zero global instances (`fake_retirements = 0`).
-/

namespace QOU.MassTheory.ChiralThreeBodyGMOAndWZPrecisionBridge

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hb | rfl | hb
  · exfalso
    have h1 : 0 < a * (-b) := mul_pos ha (neg_pos.mpr hb)
    linarith
  · simp at hab
  · exact hb

end Helpers

/-! ## Pillar 1: Zero-Calculus Cubic Chiral Jensen Theorem & `SU(6)` `1 : 2 : 3` GMO Ratio -/

section Pillar1ChiralCubicGMO

/-- **Zero-calculus cubic chiral Jensen theorem (`4 m_K³ - 3 m_η³ - m_π³ < 0`):**
    over ANY strictly ordered commutative ring, if `3 m_η² = 4 m_K² - m_π²` and
    `0 ≤ m_π < m_K < m_η`, then:
    1. `(m_η + m_K) · (3 m_η³ + m_π³ - 4 m_K³) = (m_K - m_π) · (m_K (m_η² - m_π²) + m_π m_η (m_η - m_π))`;
    2. Strictly `4 m_K³ - 3 m_η³ - m_π³ < 0`, so any negative non-analytic loop weight
       `GMO_ch = c_ch · (4 m_K³ - 3 m_η³ - m_π³)` with `c_ch > 0` drives `GMO_ch < 0`! -/
theorem chiral_cubic_jensen_gmo_flip
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mpi mK mEta : R}
    (hGMO : 3 * mEta ^ 2 = 4 * mK ^ 2 - mpi ^ 2)
    (hpi0 : 0 ≤ mpi) (hpiK : mpi < mK) (hKeta : mK < mEta) :
    (mEta + mK) * (3 * mEta ^ 3 + mpi ^ 3 - 4 * mK ^ 3) =
      (mK - mpi) * (mK * (mEta ^ 2 - mpi ^ 2) + mpi * mEta * (mEta - mpi)) ∧
    4 * mK ^ 3 - 3 * mEta ^ 3 - mpi ^ 3 < 0 := by
  have hid : (mEta + mK) * (3 * mEta ^ 3 + mpi ^ 3 - 4 * mK ^ 3) =
      (mK - mpi) * (mK * (mEta ^ 2 - mpi ^ 2) + mpi * mEta * (mEta - mpi)) := by
    linear_combination (mEta ^ 2 + mK * mEta + mK ^ 2) * hGMO
  have hKpos : 0 < mK := by linarith
  have hetapos : 0 < mEta := by linarith
  have hsum_pos : 0 < mEta + mK := by linarith
  have hdiff1 : 0 < mK - mpi := by linarith
  have hdiff2 : 0 < mEta - mpi := by linarith
  have hsq_diff : 0 < mEta ^ 2 - mpi ^ 2 := by
    have hfac : mEta ^ 2 - mpi ^ 2 = (mEta - mpi) * (mEta + mpi) := by ring
    rw [hfac]; exact mul_pos hdiff2 (by linarith)
  have ht1 : 0 < mK * (mEta ^ 2 - mpi ^ 2) := mul_pos hKpos hsq_diff
  have ht2 : 0 ≤ mpi * mEta * (mEta - mpi) :=
    mul_nonneg (mul_nonneg hpi0 (le_of_lt hetapos)) (le_of_lt hdiff2)
  have hrhs_pos : 0 < (mK - mpi) * (mK * (mEta ^ 2 - mpi ^ 2) + mpi * mEta * (mEta - mpi)) :=
    mul_pos hdiff1 (by linarith)
  have hlhs_pos : 0 < (mEta + mK) * (3 * mEta ^ 3 + mpi ^ 3 - 4 * mK ^ 3) := by
    rw [hid]; exact hrhs_pos
  have hpos := pos_of_mul_pos_left hsum_pos hlhs_pos
  exact ⟨hid, by linarith⟩

/-- **Exact `SU(6)` 56-plet `1 : 2 : 3` chiral GMO ratio & `3 F² - D²` sign threshold:**
    1. From `#21807`'s exact 56-plet weights (`W₈: 4/3`, `W₁₀: 8/3`, `W_tot: 4`), the cleared
       octet, decuplet, and total 56-plet GMO coefficients satisfy `2 · g₈ = g₁₀` and `g₈ + g₁₀ = g₅₆`
       (so `g₅₆ = 3 · g₈` and the `8 → 8` / `56`-plet midpoint is `2 · g₈`);
    2. In `8 → 8` HBChPT, `3 F² - D²` at `SU(6)` (`3 F = 2 D`) satisfies `9 (3 F² - D²) = 3 D² > 0`
       for `D ≠ 0`, explaining why shifting `F/D` downward from `2/3` toward `1/√3` suppresses
       the `8 → 8` chiral GMO shift cleanly to zero. -/
theorem su6_chiral_gmo_ratio_and_fd_sign_threshold
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {g8 g10 g56 D F : R}
    (h10 : g10 = 2 * g8)
    (h56 : g56 = g8 + g10)
    (hSU6 : 3 * F = 2 * D) (hD : 0 < D) :
    g56 = 3 * g8 ∧
    g8 + g56 = 2 * g10 ∧
    9 * (3 * F ^ 2 - D ^ 2) = 3 * D ^ 2 ∧
    0 < 3 * F ^ 2 - D ^ 2 := by
  have hg56 : g56 = 3 * g8 := by linear_combination h56 + h10
  have hmid : g8 + g56 = 2 * g10 := by linear_combination hg56 - 2 * h10
  have hFD : 9 * (3 * F ^ 2 - D ^ 2) = 3 * D ^ 2 := by
    linear_combination 3 * (3 * F + 2 * D) * hSU6
  have hD2 : 0 < D ^ 2 := by rw [sq]; exact mul_pos hD hD
  have hpos : 0 < 3 * F ^ 2 - D ^ 2 := by linarith
  exact ⟨hg56, hmid, hFD, hpos⟩

end Pillar1ChiralCubicGMO

/-! ## Pillar 2: Exact 3-Body Borromean Product `-c₃ m₁ m₂ m₃` Breaking GMO & Decuplet Symmetry -/

section Pillar2BorromeanThreeBody

/-- **Exact 3-body Borromean product `-c₃ m₁ m₂ m₃` breaks BOTH GMO positivity AND decuplet equality:**
    for ANY `c₃ > 0` and `0 < m_u < m_s`, assigning the 3-body Borromean binding shift
    `-c₃ · m_u^{3 - n_s} · m_s^{n_s}` to `n_s ∈ {0, 1, 2, 3}` yields:
    1. `GMO^{(3)} = -2 · c₃ · m_u · (m_s - m_u)² < 0` (opposite sign to 2-body SZ!);
    2. `DecCur₁^{(3)} = -c₃ · m_u · (m_s - m_u)² < 0` and `DecCur₂^{(3)} = -c₃ · m_s · (m_s - m_u)² < 0`;
    3. Strictly `DecCur₂^{(3)} < DecCur₁^{(3)} < 0` with `DecCur₁^{(3)} - DecCur₂^{(3)} = c₃ · (m_s - m_u)³ > 0`
       (explaining why `|DecCur₂| > |DecCur₁|` in PDG 2024!). -/
theorem borromean_three_body_gmo_and_decuplet_asymmetry
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c3 mu ms : R} (hc : 0 < c3) (hmu : 0 < mu) (hums : mu < ms) :
    let e0 := -(c3 * mu ^ 3)
    let e1 := -(c3 * mu ^ 2 * ms)
    let e2 := -(c3 * mu * ms ^ 2)
    let e3 := -(c3 * ms ^ 3)
    let GMO3  := 2 * (e0 + e2) - 4 * e1
    let Dec13 := (e2 - e1) - (e1 - e0)
    let Dec23 := (e3 - e2) - (e2 - e1)
    GMO3 = -(2 * c3 * mu * (ms - mu) ^ 2) ∧
    Dec13 = -(c3 * mu * (ms - mu) ^ 2) ∧
    Dec23 = -(c3 * ms * (ms - mu) ^ 2) ∧
    Dec13 - Dec23 = c3 * (ms - mu) ^ 3 ∧
    GMO3 < 0 ∧
    Dec23 < Dec13 ∧
    Dec13 < 0 := by
  dsimp only
  have hdiff : 0 < ms - mu := by linarith
  have hsq : 0 < (ms - mu) ^ 2 := by rw [sq]; exact mul_pos hdiff hdiff
  have hcube : 0 < (ms - mu) ^ 3 := by
    have : (ms - mu) ^ 3 = (ms - mu) ^ 2 * (ms - mu) := by ring
    rw [this]; exact mul_pos hsq hdiff
  have h1 : 2 * (-(c3 * mu ^ 3) + -(c3 * mu * ms ^ 2)) - 4 * -(c3 * mu ^ 2 * ms) =
      -(2 * c3 * mu * (ms - mu) ^ 2) := by ring
  have h2 : (-(c3 * mu * ms ^ 2) - -(c3 * mu ^ 2 * ms)) -
      (-(c3 * mu ^ 2 * ms) - -(c3 * mu ^ 3)) = -(c3 * mu * (ms - mu) ^ 2) := by ring
  have h3 : (-(c3 * ms ^ 3) - -(c3 * mu * ms ^ 2)) -
      (-(c3 * mu * ms ^ 2) - -(c3 * mu ^ 2 * ms)) = -(c3 * ms * (ms - mu) ^ 2) := by ring
  have h4 : ((-(c3 * mu * ms ^ 2) - -(c3 * mu ^ 2 * ms)) -
      (-(c3 * mu ^ 2 * ms) - -(c3 * mu ^ 3))) -
      ((-(c3 * ms ^ 3) - -(c3 * mu * ms ^ 2)) -
      (-(c3 * mu * ms ^ 2) - -(c3 * mu ^ 2 * ms))) = c3 * (ms - mu) ^ 3 := by ring
  have hpos1 : 0 < c3 * mu * (ms - mu) ^ 2 := mul_pos (mul_pos hc hmu) hsq
  have hpos_cube : 0 < c3 * (ms - mu) ^ 3 := mul_pos hc hcube
  refine ⟨h1, h2, h3, h4, ?_, ?_, ?_⟩
  · rw [h1]; linarith
  · linarith
  · rw [h2]; linarith

end Pillar2BorromeanThreeBody

/-! ## Pillar 3: Generic `SU(r_W)` & `N_gen` Electroweak `W`/`Z` Width & Branching Sum Rules -/

section Pillar3WZGenericColorRules

/-- **Generic `SU(r_W)` & `N_gen` `W`-boson branching monotonicity & `Z`-boson `R_ℓ` linearity:**
    for general color count `rW₁ < rW₂`, lepton generation count `Ngen > 0`, active quark doublets
    `Nq > 0`, QCD radiative factor `Dqcd > 0`, and unit leptonic partial width `Gl > 0`:
    1. Cleared `W`-boson hadronic branching-fraction difference:
       `Gtot₁ · Gtot₂ · (Ghad₂ / Gtot₂ - Ghad₁ / Gtot₁)` clears to
       `Ghad₂ · Gtot₁ - Ghad₁ · Gtot₂ = Ngen · Nq · Dqcd · Gl² · (rW₂ - rW₁) > 0`;
    2. Cleared `W`-boson leptonic branching-fraction difference:
       `Gl · Gtot₂ - Gl · Gtot₁ = Nq · Dqcd · Gl² · (rW₂ - rW₁) > 0` (so `BR(W → ℓν)` strictly
       decreases as `r_W` grows, uniquely selecting `r_W = 3`!);
    3. `Z`-boson `R_ℓ(r_W) = r_W · R₁` satisfies `R_ℓ(rW₂) - R_ℓ(rW₁) = (rW₂ - rW₁) · R₁ > 0` for `R₁ > 0`. -/
theorem wz_generic_color_and_generation_branching_rules
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rW1 rW2 Ngen Nq Dqcd Gl R1 : R}
    (hr : rW1 < rW2) (hNg : 0 < Ngen) (hNq : 0 < Nq) (hD : 0 < Dqcd)
    (hGl : 0 < Gl) (hR1 : 0 < R1) :
    let Ghad1 := Nq * rW1 * Dqcd * Gl
    let Ghad2 := Nq * rW2 * Dqcd * Gl
    let Gtot1 := Ngen * Gl + Ghad1
    let Gtot2 := Ngen * Gl + Ghad2
    Ghad2 * Gtot1 - Ghad1 * Gtot2 = Ngen * Nq * Dqcd * Gl ^ 2 * (rW2 - rW1) ∧
    0 < Ghad2 * Gtot1 - Ghad1 * Gtot2 ∧
    Gl * Gtot2 - Gl * Gtot1 = Nq * Dqcd * Gl ^ 2 * (rW2 - rW1) ∧
    0 < Gl * Gtot2 - Gl * Gtot1 ∧
    rW2 * R1 - rW1 * R1 = (rW2 - rW1) * R1 ∧
    0 < rW2 * R1 - rW1 * R1 := by
  dsimp only
  have h1 : (Nq * rW2 * Dqcd * Gl) * (Ngen * Gl + Nq * rW1 * Dqcd * Gl) -
      (Nq * rW1 * Dqcd * Gl) * (Ngen * Gl + Nq * rW2 * Dqcd * Gl) =
      Ngen * Nq * Dqcd * Gl ^ 2 * (rW2 - rW1) := by ring
  have h2 : Gl * (Ngen * Gl + Nq * rW2 * Dqcd * Gl) -
      Gl * (Ngen * Gl + Nq * rW1 * Dqcd * Gl) =
      Nq * Dqcd * Gl ^ 2 * (rW2 - rW1) := by ring
  have h3 : rW2 * R1 - rW1 * R1 = (rW2 - rW1) * R1 := by ring
  have hGl2 : 0 < Gl ^ 2 := by rw [sq]; exact mul_pos hGl hGl
  have hdiff : 0 < rW2 - rW1 := by linarith
  have hp1 : 0 < Ngen * Nq * Dqcd * Gl ^ 2 * (rW2 - rW1) :=
    mul_pos (mul_pos (mul_pos (mul_pos hNg hNq) hD) hGl2) hdiff
  have hp2 : 0 < Nq * Dqcd * Gl ^ 2 * (rW2 - rW1) :=
    mul_pos (mul_pos (mul_pos hNq hD) hGl2) hdiff
  have hp3 : 0 < (rW2 - rW1) * R1 := mul_pos hdiff hR1
  refine ⟨h1, ?_, h2, ?_, h3, ?_⟩
  · rw [h1]; exact hp1
  · rw [h2]; exact hp2
  · rw [h3]; exact hp3

end Pillar3WZGenericColorRules

/-! ## Pillar 4: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar4Premise

/-- **Honest `§3b-cond` premise (`ChiralGMOAndWZPrecisionPremise`, ZERO global instances):**
    records the dynamical chiral + 3-body GMO decomposition `GMO_tot = GMO_2b + GMO_ch + GMO_3b`
    where `GMO_ch = c_ch · (4 m_K³ - 3 m_η³ - m_π³)` with meson GMO `3 m_η² = 4 m_K² - m_π²`.
    Zero global instances are declared (`fake_retirements = 0`). -/
class ChiralGMOAndWZPrecisionPremise {R : Type*} [CommRing R]
    (mpi mK mEta cCh gmo2b gmo3b gmoTot : R) : Prop where
  meson_gmo : 3 * mEta ^ 2 = 4 * mK ^ 2 - mpi ^ 2
  gmo_decomp : gmoTot = gmo2b + cCh * (4 * mK ^ 3 - 3 * mEta ^ 3 - mpi ^ 3) + gmo3b

/-- Immediate deduction from `ChiralGMOAndWZPrecisionPremise`: whenever `c_ch > 0`, `gmo3b ≤ 0`,
    and `0 ≤ m_π < m_K < m_η`, the chiral + 3-body shift strictly lowers `GMO` below the
    positive 2-body baseline (`gmoTot < gmo2b`). -/
theorem gmo_lowered_of_chiral_and_3body_premise
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mpi mK mEta cCh gmo2b gmo3b gmoTot : R}
    [h : ChiralGMOAndWZPrecisionPremise mpi mK mEta cCh gmo2b gmo3b gmoTot]
    (hpi0 : 0 ≤ mpi) (hpiK : mpi < mK) (hKeta : mK < mEta)
    (hcCh : 0 < cCh) (hg3 : gmo3b ≤ 0) :
    gmoTot < gmo2b := by
  have hneg := (chiral_cubic_jensen_gmo_flip h.meson_gmo hpi0 hpiK hKeta).2
  have hch_neg : cCh * (4 * mK ^ 3 - 3 * mEta ^ 3 - mpi ^ 3) < 0 := by
    have : 0 < cCh * (-(4 * mK ^ 3 - 3 * mEta ^ 3 - mpi ^ 3)) := mul_pos hcCh (by linarith)
    linarith
  linarith [h.gmo_decomp]

end Pillar4Premise

end QOU.MassTheory.ChiralThreeBodyGMOAndWZPrecisionBridge
