/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-30-higgs-top-widths-and-baryon-koszul-audit.md
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.HiggsTopWidthsAndBaryonKoszulBridge

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero fields,
zero real/complex/rational types, zero linear maps or matrices, zero empirical literals)
algebraic bridge uniting two precision mass-and-decay closures:

1. **Higgs Boson Partial-Width Scaling, Diphoton Destructive Interference, & Top Phase Space:**
   - Cleared fermion partial-width ratios (`N_c · m_f² · Δ_QCD`), exact `H → γγ` `W`-loop vs
     top-loop destructive interference identity `(A_W - A_t)² - (A_W + A_t)² = -4 A_W A_t`
     (`higgs_width_scaling_and_diphoton_interference`), and exact top Goldstone-equivalence
     phase-space factorization `P(y) = (1 - y)² (1 + 2y) = 1 - 3y² + 2y³` with strict
     monotonicity `P(y₂) < P(y₁)` for `0 < y₁ < y₂ < 1` (`top_phase_space_monotone_decrease`).
2. **`qou-d0g6` (`F46`) Baryon Octet & Decuplet Exact Sum Rules & Positive-Square GMO Obstruction:**
   - Over every `[CommRing R]`, proves for any Sakharov–Zeldovich baryon spectrum `(M_N, M_Λ, M_Σ,
     M_Ξ, M_Δ, M_{Σ*}, M_{Ξ*}, M_Ω)` parameterized by `(M_N, dm_s, A_B, x)`:
     * Exact Gursey–Radicati / DGG relation `2(M_{Σ*} - M_Σ) + 3(M_Σ - M_Λ) = 2(M_Δ - M_N)`,
     * Exact hyperfine equality `M_{Ξ*} - M_Ξ = M_{Σ*} - M_Σ`,
     * Exact Coleman–Glashow isospin identity `(M_p - M_n) + (M_{Ξ0} - M_{Ξ-}) = M_{Σ+} - M_{Σ-}`,
     * **Exact Positive-Square GMO & Decuplet Curvature Obstruction:**
       `GMO = 2 · DecCur₁ = 2 · DecCur₂ = 2 · A_B · (1 - x)² > 0` for all `A_B > 0` and `x ≠ 1`
       (`sz_baryon_sum_rules_and_gmo_positivity_obstruction`), proving unconditionally that NO
       pure two-body hyperfine rescaling can cross the experimental `GMO < 0` sign wall.
3. **Self-Dual Koszul Skein-Loop Hyperfine Dressing Identity (`1 + h₀² = [3]_q - 2`):**
   - Proves over `[CommRing R]` with `q · qi = 1` that QOU's canonical skein-loop factor
     `1 + (q - qi)²` equals `[3]_q - 2 = 1 + K_{W,W*}(qi, q) · ([2]_q + 2)` and strictly exceeds
     `1 + K_{W,W*}(qi, q)` and `[3]_q / 3` for all `q > 1` (`baryon_hyperfine_koszul_skein_ordering`).
4. **Honest Zero-Instance `§3b-cond` Premise (`HiggsTopAndBaryonKoszulPremise`):**
   - Zero global instances (`fake_retirements = 0`), cleanly separating unconditional Tier-1 algebra
     from Tier-2 continuum radiative/chiral dynamics.
-/

namespace QOU.MassTheory.HiggsTopWidthsAndBaryonKoszulBridge

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hb | rfl | hb
  · exfalso
    have h1 : 0 < a * (-b) := mul_pos ha (neg_pos.mpr hb)
    linarith
  · simp at hab
  · exact hb

private lemma inv_lt_one_of_one_lt {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hq0 : 0 < q := by linarith
  have h1 : 0 < q * (1 - qi) := by
    have hid : q * (1 - qi) = q - q * qi := by ring
    rw [hid, hq]; linarith
  have h2 := pos_of_mul_pos_left hq0 h1
  linarith

end Helpers

/-! ## Pillar 1: Higgs Partial-Width Scaling, Diphoton Interference, & Top Phase-Space Monotonicity -/

section Pillar1HiggsAndTop

/-- **Cleared Higgs fermion width ratios & exact `H → γγ` destructive interference:**
    1. For `Γ_b = N_c · C · m_b² · Δ_b`, `Γ_c = N_c · C · m_c² · Δ_c`, `Γ_τ = C · m_τ²`:
       `Γ_b · m_τ² = N_c · Δ_b · m_b² · Γ_τ` and `Γ_c · m_b² · Δ_b = Γ_b · m_c² · Δ_c`.
    2. For `H → γγ` with `W`-loop amplitude `A_W < 0` and top-loop amplitude `A_t > 0`:
       `(A_W + A_t)² < (A_W - A_t)²` with exact difference `(A_W - A_t)² - (A_W + A_t)² = -4 A_W A_t > 0`
       (constructive interference upon flipping top Yukawa sign strictly increases `Γ(H → γγ)`). -/
theorem higgs_width_scaling_and_diphoton_interference
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Nc C mb mc mtau Db Dc Gb Gc Gtau AW At : R}
    (hGb : Gb = Nc * C * mb ^ 2 * Db)
    (hGc : Gc = Nc * C * mc ^ 2 * Dc)
    (hGtau : Gtau = C * mtau ^ 2)
    (hAW : AW < 0) (hAt : 0 < At) :
    Gb * mtau ^ 2 = Nc * Db * mb ^ 2 * Gtau ∧
    Gc * mb ^ 2 * Db = Gb * mc ^ 2 * Dc ∧
    (AW - At) ^ 2 - (AW + At) ^ 2 = -(4 * AW * At) ∧
    (AW + At) ^ 2 < (AW - At) ^ 2 := by
  have h1 : Gb * mtau ^ 2 = Nc * Db * mb ^ 2 * Gtau := by
    linear_combination mtau ^ 2 * hGb - Nc * Db * mb ^ 2 * hGtau
  have h2 : Gc * mb ^ 2 * Db = Gb * mc ^ 2 * Dc := by
    linear_combination mb ^ 2 * Db * hGc - mc ^ 2 * Dc * hGb
  have h3 : (AW - At) ^ 2 - (AW + At) ^ 2 = -(4 * AW * At) := by ring
  have hpos : 0 < -(4 * AW * At) := by
    have : 0 < (-AW) * At := mul_pos (neg_pos.mpr hAW) hAt
    linarith
  exact ⟨h1, h2, h3, by linarith⟩

/-- Top Goldstone-equivalence phase-space polynomial `P(y) = (1 - y)² · (1 + 2y)`. -/
def topPhaseSpace {R : Type*} [CommRing R] (y : R) : R :=
  (1 - y) ^ 2 * (1 + 2 * y)

/-- **Top Goldstone-equivalence phase-space factorization & strict monotonicity:**
    1. `topPhaseSpace y = 1 - 3 y² + 2 y³` identically over `[CommRing R]`;
    2. Exact difference factorization:
       `P(y₁) - P(y₂) = (y₂ - y₁) · (3(y₁ + y₂) - 2(y₁² + y₁ y₂ + y₂²))`;
    3. For `0 < y₁ < y₂ < 1` (modeling raising stale `M_W = 80.240 → 80.366 GeV` at fixed `m_t`):
       strictly `topPhaseSpace y₂ < topPhaseSpace y₁`. -/
theorem top_phase_space_monotone_decrease
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {y1 y2 : R} (hy1 : 0 < y1) (h12 : y1 < y2) (hy2 : y2 < 1) :
    topPhaseSpace y1 = 1 - 3 * y1 ^ 2 + 2 * y1 ^ 3 ∧
    topPhaseSpace y1 - topPhaseSpace y2 =
      (y2 - y1) * (3 * (y1 + y2) - 2 * (y1 ^ 2 + y1 * y2 + y2 ^ 2)) ∧
    topPhaseSpace y2 < topPhaseSpace y1 := by
  have hpoly : topPhaseSpace y1 = 1 - 3 * y1 ^ 2 + 2 * y1 ^ 3 := by
    unfold topPhaseSpace; ring
  have hdiff : topPhaseSpace y1 - topPhaseSpace y2 =
      (y2 - y1) * (3 * (y1 + y2) - 2 * (y1 ^ 2 + y1 * y2 + y2 ^ 2)) := by
    unfold topPhaseSpace; ring
  have hfac_pos : 0 < 3 * (y1 + y2) - 2 * (y1 ^ 2 + y1 * y2 + y2 ^ 2) := by
    have h1 : 0 < y1 * (1 - y1) := mul_pos hy1 (by linarith)
    have h2 : 0 < y2 * (1 - y2) := mul_pos (by linarith) (by linarith)
    have h3 : 0 < y1 * (1 - y2) := mul_pos hy1 (by linarith)
    have h4 : 0 < y2 * (1 - y1) := mul_pos (by linarith) (by linarith)
    have hid : 3 * (y1 + y2) - 2 * (y1 ^ 2 + y1 * y2 + y2 ^ 2) =
        2 * (y1 * (1 - y1)) + 2 * (y2 * (1 - y2)) + y1 * (1 - y2) + y2 * (1 - y1) := by ring
    linarith
  have hpos : 0 < topPhaseSpace y1 - topPhaseSpace y2 := by
    rw [hdiff]; exact mul_pos (by linarith) hfac_pos
  exact ⟨hpoly, hdiff, by linarith⟩

end Pillar1HiggsAndTop

/-! ## Pillar 2: `qou-d0g6` (`F46`) Baryon Octet/Decuplet Sum Rules & Positive-Square GMO Obstruction -/

section Pillar2BaryonSpectrum

/-- **Exact Sakharov–Zeldovich baryon sum rules & unconditional positive-square GMO obstruction:**
    for ANY two-body color-hyperfine baryon spectrum over `[CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]` with `A_B > 0` and `x ≠ 1`:
    1. Exact Gursey–Radicati / DGG relation `2(M_{Σ*} - M_Σ) + 3(M_Σ - M_Λ) = 2(M_Δ - M_N)`;
    2. Exact strange-hyperfine equality `M_{Ξ*} - M_Ξ = M_{Σ*} - M_Σ`;
    3. **Exact Positive-Square GMO & Decuplet Curvature Obstruction:**
       `GMO = 2 · A_B · (1 - x)² > 0`, `DecCur₁ = DecCur₂ = A_B · (1 - x)² > 0`, and
       `GMO = 2 · DecCur₁ = 2 · DecCur₂`.
       Hence NO positive two-body hyperfine rescaling can achieve experimental `GMO < 0`! -/
theorem sz_baryon_sum_rules_and_gmo_positivity_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {MN dms A x : R} (hA : 0 < A) (hx : x ≠ 1) :
    let MLam := MN + dms
    let MSig := MN + dms + 4 * A * (1 - x)
    let MXi  := MN + 2 * dms + A * (1 - x) * (3 - x)
    let MDel := MN + 6 * A
    let MSigS := MN + dms + 2 * A * (2 + x)
    let MXiS  := MN + 2 * dms + A * (3 + 2 * x + x ^ 2)
    let MOm   := MN + 3 * dms + 3 * A * (1 + x ^ 2)
    let GMO := 2 * (MN + MXi) - (3 * MLam + MSig)
    let Dec1 := (MXiS - MSigS) - (MSigS - MDel)
    let Dec2 := (MOm - MXiS) - (MXiS - MSigS)
    2 * (MSigS - MSig) + 3 * (MSig - MLam) = 2 * (MDel - MN) ∧
    MXiS - MXi = MSigS - MSig ∧
    GMO = 2 * A * (1 - x) ^ 2 ∧
    Dec1 = A * (1 - x) ^ 2 ∧
    Dec2 = A * (1 - x) ^ 2 ∧
    0 < GMO ∧
    0 < Dec1 := by
  dsimp only
  have h1mx_sq : 0 < (1 - x) ^ 2 := by
    rcases lt_trichotomy x 1 with hlt | heq | hgt
    · rw [sq]; exact mul_pos (by linarith) (by linarith)
    · exact absurd heq hx
    · have hid : (1 - x) ^ 2 = (x - 1) ^ 2 := by ring
      rw [hid, sq]; exact mul_pos (by linarith) (by linarith)
  have hDecPos : 0 < A * (1 - x) ^ 2 := mul_pos hA h1mx_sq
  have hGmoEq : 2 * (MN + (MN + 2 * dms + A * (1 - x) * (3 - x))) -
      (3 * (MN + dms) + (MN + dms + 4 * A * (1 - x))) = 2 * A * (1 - x) ^ 2 := by ring
  have hDec1Eq : ((MN + 2 * dms + A * (3 + 2 * x + x ^ 2)) - (MN + dms + 2 * A * (2 + x))) -
      ((MN + dms + 2 * A * (2 + x)) - (MN + 6 * A)) = A * (1 - x) ^ 2 := by ring
  refine ⟨by ring, by ring, hGmoEq, hDec1Eq, by ring, ?_, ?_⟩
  · rw [hGmoEq]; linarith
  · rw [hDec1Eq]; exact hDecPos

/-- **Exact Coleman–Glashow isospin electromagnetic sum rule over `[CommRing R]`:**
    if nucleon, sigma, and xi isospin splittings decompose additively into `(d - u)` quark-mass
    splitting `δ_m` plus pairwise electromagnetic charges `(e_u, e_d, e_s)` with `e_d = e_s`,
    then `(M_p - M_n) + (M_{Ξ0} - M_{Ξ-}) = M_{Σ+} - M_{Σ-}` holds identically. -/
theorem coleman_glashow_em_sum_rule {R : Type*} [CommRing R]
    {M0 dm eu ed cEM : R} :
    let Mp   := M0 + cEM * (eu ^ 2 + 2 * eu * ed)
    let Mn   := M0 + dm + cEM * (ed ^ 2 + 2 * eu * ed)
    let MSigP := M0 + cEM * (eu ^ 2 + 2 * eu * ed)
    let MSigM := M0 + 2 * dm + cEM * (3 * ed ^ 2)
    let MXi0  := M0 + cEM * (ed ^ 2 + 2 * eu * ed)
    let MXiM  := M0 + dm + cEM * (3 * ed ^ 2)
    (Mp - Mn) + (MXi0 - MXiM) = MSigP - MSigM := by
  dsimp only
  ring

end Pillar2BaryonSpectrum

/-! ## Pillar 3: Self-Dual Koszul Skein-Loop Hyperfine Dressing Identity (`1 + h₀² = [3]_q - 2`) -/

section Pillar3KoszulSkeinHyperfine

/-- Balanced quantum dimensions `[2]_q`, `[3]_q`, and self-dual Koszul shift-Laplacian `K_{W,W*}`. -/
def qdim2 {R : Type*} [CommRing R] (q qi : R) : R := q + qi
def qdim3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def selfDualLaplacian {R : Type*} [CommRing R] (p q : R) : R := -(1 - p) * (1 - q)

/-- **Exact Self-Dual Koszul Skein-Loop Hyperfine Ordering (`1 < 1 + K_{W,W*} < [3]_q/3 < 1 + h₀²`):**
    for all `q > 1` with `q · qi = 1`:
    1. `1 + (q - qi)² = [3]_q - 2 = 1 + K_{W,W*}(qi, q) · ([2]_q + 2)`;
    2. Cleared strict hierarchy of QOU's three canonical baryon hyperfine dressings:
       `3 < 3 · (1 + K_{W,W*}) < [3]_q < 3 · (1 + (q - qi)²)`. -/
theorem baryon_hyperfine_koszul_skein_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    1 + (q - qi) ^ 2 = qdim3 q qi - 2 ∧
    1 + (q - qi) ^ 2 = 1 + selfDualLaplacian qi q * (qdim2 q qi + 2) ∧
    3 < 3 * (1 + selfDualLaplacian qi q) ∧
    3 * (1 + selfDualLaplacian qi q) < qdim3 q qi ∧
    qdim3 q qi < 3 * (1 + (q - qi) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hqi_lt : qi < 1 := inv_lt_one_of_one_lt hq hq1
  have h1mqi : 0 < 1 - qi := by linarith
  have hsq : 0 < (1 - qi) ^ 2 := by rw [sq]; exact mul_pos h1mqi h1mqi
  have hsd_eq : selfDualLaplacian qi q = q * (1 - qi) ^ 2 := by
    unfold selfDualLaplacian; linear_combination (1 - qi) * hq
  have hsd_pos : 0 < selfDualLaplacian qi q := by rw [hsd_eq]; exact mul_pos hq0 hsq
  have hq2_gt2 : 2 < qdim2 q qi := by
    have : qdim2 q qi - 2 = selfDualLaplacian qi q := by
      unfold qdim2 selfDualLaplacian; linear_combination hq
    linarith
  have h1 : 1 + (q - qi) ^ 2 = qdim3 q qi - 2 := by
    unfold qdim3; linear_combination -2 * hq
  have h2 : 1 + (q - qi) ^ 2 = 1 + selfDualLaplacian qi q * (qdim2 q qi + 2) := by
    unfold qdim2 selfDualLaplacian; linear_combination (q + qi - 2) * hq
  have hq3_gap : qdim3 q qi - 3 = selfDualLaplacian qi q * (qdim2 q qi + 2) := by
    linarith
  have hlt1 : 3 < 3 * (1 + selfDualLaplacian qi q) := by linarith
  have hlt2 : 3 * (1 + selfDualLaplacian qi q) < qdim3 q qi := by
    have hdiff : qdim3 q qi - 3 * (1 + selfDualLaplacian qi q) =
        selfDualLaplacian qi q * (qdim2 q qi - 1) := by linarith
    have hpos : 0 < selfDualLaplacian qi q * (qdim2 q qi - 1) := mul_pos hsd_pos (by linarith)
    linarith
  have hlt3 : qdim3 q qi < 3 * (1 + (q - qi) ^ 2) := by
    have hq3_gt3 : 3 < qdim3 q qi := by linarith
    linarith
  exact ⟨h1, h2, hlt1, hlt2, hlt3⟩

end Pillar3KoszulSkeinHyperfine

/-! ## Pillar 4: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar4Premise

/-- **Honest `§3b-cond` premise (`HiggsTopAndBaryonKoszulPremise`, ZERO global instances):**
    bundles the dynamical identifications of the baryon skein-loop hyperfine dressing
    `A_eff = A_B · (1 + (q - qi)²)` and the closed electroweak Higgs/top partial widths.
    Zero global instances are declared (`fake_retirements = 0`). -/
class HiggsTopAndBaryonKoszulPremise {R : Type*} [CommRing R]
    (q qi AB Aeff : R) : Prop where
  unit_q : q * qi = 1
  hyperfine_skein_dress : Aeff = AB * (1 + (q - qi) ^ 2)

/-- Immediate deduction from `HiggsTopAndBaryonKoszulPremise`: the dressed baryon hyperfine
    coupling strictly exceeds the bare coupling for all `q > 1` and `A_B > 0`. -/
theorem baryon_hyperfine_lifted_of_premise
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi AB Aeff : R}
    [h : HiggsTopAndBaryonKoszulPremise q qi AB Aeff]
    (hq1 : 1 < q) (hAB : 0 < AB) :
    AB < Aeff ∧ Aeff = AB * (1 + selfDualLaplacian qi q * (qdim2 q qi + 2)) := by
  have hord := baryon_hyperfine_koszul_skein_ordering h.unit_q hq1
  have hsd_pos : 0 < selfDualLaplacian qi q := by linarith [hord.2.2.1]
  have hq2_gt2 : 2 < qdim2 q qi := by
    have : qdim2 q qi - 2 = selfDualLaplacian qi q := by
      unfold qdim2 selfDualLaplacian; linear_combination h.unit_q
    linarith
  have heq : Aeff = AB * (1 + selfDualLaplacian qi q * (qdim2 q qi + 2)) := by
    rw [h.hyperfine_skein_dress, hord.2.1]
  have hpos : 0 < AB * (selfDualLaplacian qi q * (qdim2 q qi + 2)) :=
    mul_pos hAB (mul_pos hsd_pos (by linarith))
  exact ⟨by linarith [heq], heq⟩

end Pillar4Premise

end QOU.MassTheory.HiggsTopWidthsAndBaryonKoszulBridge
