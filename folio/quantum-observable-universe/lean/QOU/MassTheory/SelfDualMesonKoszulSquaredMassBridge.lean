/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
Audit: docs/audits/2026-12-30-self-dual-qqbar-meson-koszul-audit.md
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.MassTheory.SelfDualMesonKoszulSquaredMassBridge

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`,
zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero measured literals) algebraic bridge
answering what Koszul homology says for `q q̄` mesons (`W ⊗ W* = 1 ⊕ ad(W)`), contrasting all
three fundamental-strand topologies side-by-side:

1. **Self-Dual `W ⊗ W*` Koszul Shift-Laplacian & Three-Sector Taxonomy:**
   - Whereas chiral leptons (`V`, `r_W = 0`) and coupled baryons (`V ⊗ Λ^{r_W} W`, `r_W = 3`,
     PR `#21783`) carry unidirectional shift weight `p = q⁻¹` with chiral Koszul operator
     `(1 - p)² = ħ_q²` acting on **linear mass** `m`, a `q q̄` meson (`W ⊗ W*`, closed via
     `ev : W ⊗ W* → 1`) has net `W`-charge `1 + (-1) = 0` (hence zero determinant winding in
     `L = Λ^{r_V} V` and zero cusp excess `N_cusp = 0`) and opposite shift weights `(p, p⁻¹)`.
   - Its two-letter Koszul operator is the **self-dual bar-even shift-Laplacian**
     `K_{W, W*}(x) = s(x) + s⁻¹(x) - 2 • x`, whose eigenvalue is
     `-(1 - p)(1 - q) = q + p - 2 = [2]_q - 2 = q · (1 - p)² > 0` for all `q > 1`
     (`selfDual_koszul_of_bimodule_shift`, `selfDual_koszul_bar_even_and_pos`): identical to
     the non-tachyonic bosonic shift-Laplacian (`#21774`) and the Kauffman loop defect `-(d + 2)`,
     strictly `C`-symmetric (`p ↔ q`), and naturally governing **bosonic squared mass `m²`**.
2. **Exact Quantum-Dimension Dipole-to-Baryon Ratio `[2]_q / [3]_q`:**
   - Over every `[CommRing R]` with `q · qi = 1`, we prove the exact bridge identity
     `2 · [3]_q - 3 · [2]_q = (2 · [2]_q + 1) · K_{W, W*}(qi, q)` (`qdim_dipole_baryon_gap_identity`).
   - For all `q > 1`, this forces the strict universal ordering of the three canonical chiral
     squared-mass scales:
     `(2 / [3]_q) m_p² < ([2]_q / [3]_q) m_p² < (2 / 3) m_p²` (`chiral_squared_mass_arm_ordering`).
3. **Self-Dual Koszul `f_π` / KSRF Squared-Mass Equivalence & Ideal-Nonet GMO Sum Rules:**
   - Combining `[3]_q · ΔM² = [2]_q · m_p²` with QOU's decay-constant law `f_π = (1 - qi) · m_p`
     yields the exact bosonic self-dual Koszul equation
     `[3]_q · (K_{W, W*}(qi, q) · ΔM²) = q · [2]_q · f_π²` (`selfDual_koszul_fpi_ksrf_identity`),
     the exact squared-mass counterpart of the chiral lepton equation `(1 - p)² m_μ = Vol(4₁) m_e`,
     together with exact ideal-nonet GMO squared-mass sum rules (`gmo_ideal_nonet_squared_mass_sum_rules`).
4. **Honest Zero-Instance `§3b-cond` Premise (`SelfDualMesonKoszulSquaredMassPremise`):**
   - Zero global instances (`fake_retirements = 0`), cleanly marking the dynamical identification
     of the chiral-limit vector squared-mass ratio as Conditional.
-/

namespace QOU.MassTheory.SelfDualMesonKoszulSquaredMassBridge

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

/-! ## Pillar 1: Self-Dual `W ⊗ W*` Koszul Shift-Laplacian & Three-Sector Taxonomy -/

section Pillar1SelfDualKoszul

/-- The self-dual `W ⊗ W*` Koszul shift-Laplacian eigenvalue `-(1 - p)(1 - q)`. -/
def selfDualLaplacian {R : Type*} [CommRing R] (p q : R) : R :=
  -(1 - p) * (1 - q)

/-- **Self-dual Koszul bimodule operator on Grothendieck group `M`:**
    if `s, si : M →+ M` act on an additive squared-mass functional `μ : M →+ R` with opposite
    shift weights `p` (on `W`) and `q` (on `W*`, with `p · q = 1`), then the self-dual Koszul
    shift-Laplacian `K_sd(x) = s(x) + si(x) - 2 • x` multiplies `μ(x)` by
    `selfDualLaplacian p q = p + q - 2 = q · (1 - p)²`. -/
theorem selfDual_koszul_of_bimodule_shift {M R : Type*} [AddCommGroup M] [CommRing R]
    (s si : M →+ M) (μ : M →+ R) {p q : R}
    (hpq : p * q = 1)
    (hs : ∀ x, μ (s x) = p * μ x)
    (hsi : ∀ x, μ (si x) = q * μ x)
    (x : M) :
    μ (s x + si x - (2 : ℤ) • x) = selfDualLaplacian p q * μ x ∧
    selfDualLaplacian p q = p + q - 2 ∧
    selfDualLaplacian p q = q * (1 - p) ^ 2 := by
  have h1 : μ (s x + si x - (2 : ℤ) • x) = (p + q - 2) * μ x := by
    rw [map_sub, map_add, map_zsmul, hs, hsi, zsmul_eq_mul, Int.cast_ofNat]
    ring
  have h2 : selfDualLaplacian p q = p + q - 2 := by
    unfold selfDualLaplacian
    linear_combination -hpq
  have h3 : selfDualLaplacian p q = q * (1 - p) ^ 2 := by
    unfold selfDualLaplacian
    linear_combination (1 - p) * hpq
  exact ⟨by rw [h1, h2], h2, h3⟩

/-- **Charge-conjugation (`C`) bar-symmetry, strict positivity, and chiral-ratio dominance:**
    for `q > 1` with `q · qi = 1`:
    1. `selfDualLaplacian qi q = selfDualLaplacian q qi` (strictly bar-even / `C`-invariant);
    2. `0 < selfDualLaplacian qi q` (non-tachyonic bosonic sign, opposite to tachyonic Higgs);
    3. `(1 - qi)² < selfDualLaplacian qi q` (strictly larger than the chiral fermion Koszul factor `(1 - p)²`
       by the chirality factor `q > 1`). -/
theorem selfDual_koszul_bar_even_and_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) :
    selfDualLaplacian qi q = selfDualLaplacian q qi ∧
    0 < selfDualLaplacian qi q ∧
    (1 - qi) ^ 2 < selfDualLaplacian qi q := by
  have hq0 : 0 < q := by linarith
  have hqi_lt : qi < 1 := inv_lt_one_of_one_lt hq hq1
  have h1mqi : 0 < 1 - qi := by linarith
  have hsq : 0 < (1 - qi) ^ 2 := by rw [sq]; exact mul_pos h1mqi h1mqi
  have hrel : selfDualLaplacian qi q = q * (1 - qi) ^ 2 := by
    unfold selfDualLaplacian
    linear_combination (1 - qi) * hq
  refine ⟨by unfold selfDualLaplacian; ring, ?_, ?_⟩
  · rw [hrel]; exact mul_pos hq0 hsq
  · rw [hrel]
    have hdiff : 0 < (q - 1) * (1 - qi) ^ 2 := mul_pos (by linarith) hsq
    linarith

/-- **Three-sector cusp-excess taxonomy for general `(r_V, r_W)`:**
    the coupled `(V, W)` cusp excess `N_cusp(r_V, w_net) = 2 · r_V · w_net` vanishes identically
    for colourless leptons (`w_net = 0`) and for `q q̄` mesons in `W ⊗ W*` (`w_net = 1 + (-1) = 0`),
    while evaluating to `2 · r_V · r_W` (`= 12` at `(r_V, r_W) = (2, 3)`) for `r_W`-strand baryons. -/
theorem three_sector_cusp_excess_taxonomy (rV rW : ℤ) :
    let cuspExcess (wNet : ℤ) : ℤ := 2 * rV * wNet
    cuspExcess 0 = 0 ∧
    cuspExcess (1 + (-1)) = 0 ∧
    cuspExcess rW = 2 * rV * rW ∧
    (rV = 2 → rW = 3 → cuspExcess rW = 12) := by
  dsimp only
  refine ⟨by ring, by ring, rfl, ?_⟩
  intro hV hW
  subst hV; subst hW; rfl

end Pillar1SelfDualKoszul

/-! ## Pillar 2: Quantum-Dimension Dipole-to-Baryon Ratio `[2]_q / [3]_q` & Chiral Arm Ordering -/

section Pillar2QuantumDimDipole

/-- Balanced quantum integers `[2]_q = q + q⁻¹` and `[3]_q = q² + 1 + q⁻²`. -/
def qdim2 {R : Type*} [CommRing R] (q qi : R) : R := q + qi
def qdim3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- **Exact `[CommRing R]` bridge identity linking `[2]_q / [3]_q` to the self-dual Koszul Laplacian:**
    whenever `q · qi = 1`:
    1. `[3]_q = [2]_q² - 1`;
    2. `2 · [3]_q - 3 · [2]_q = (2 · [2]_q + 1) · selfDualLaplacian qi q` (the departure from
       classical `2/3` is proportional to the `W ⊗ W*` self-dual shift-Laplacian!);
    3. `(q - qi)² = selfDualLaplacian qi q · ([2]_q + 2)`. -/
theorem qdim_dipole_baryon_gap_identity {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    qdim3 q qi = (qdim2 q qi) ^ 2 - 1 ∧
    2 * qdim3 q qi - 3 * qdim2 q qi = (2 * qdim2 q qi + 1) * selfDualLaplacian qi q ∧
    (q - qi) ^ 2 = selfDualLaplacian qi q * (qdim2 q qi + 2) := by
  unfold qdim2 qdim3 selfDualLaplacian
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -2 * hq
  · linear_combination (2 * (q + qi) + 1) * hq - 4 * hq
  · linear_combination (q + qi - 2) * hq

/-- **Universal strict ordering of the three canonical chiral squared-mass arms for all `q > 1`:**
    `(2 / [3]_q) m_p² < ([2]_q / [3]_q) m_p² < (2 / 3) m_p²`, proved in cleared form
    `2 < [2]_q`, `3 < [3]_q`, `3 · [2]_q < 2 · [3]_q`, and hence `M_hyb² < M_qdim² < M_class²`
    for any `m_p² > 0`. -/
theorem chiral_squared_mass_arm_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi mp2 M_hyb2 M_qdim2 M_class2 : R}
    (hq : q * qi = 1) (hq1 : 1 < q) (hmp2 : 0 < mp2)
    (hHyb : qdim3 q qi * M_hyb2 = 2 * mp2)
    (hQdim : qdim3 q qi * M_qdim2 = qdim2 q qi * mp2)
    (hClass : 3 * M_class2 = 2 * mp2) :
    2 < qdim2 q qi ∧
    3 < qdim3 q qi ∧
    3 * qdim2 q qi < 2 * qdim3 q qi ∧
    M_hyb2 < M_qdim2 ∧
    M_qdim2 < M_class2 := by
  have hsd_pos : 0 < selfDualLaplacian qi q := (selfDual_koszul_bar_even_and_pos hq hq1).2.1
  have hsd_eq : selfDualLaplacian qi q = qdim2 q qi - 2 := by
    unfold selfDualLaplacian qdim2
    linear_combination -hq
  have h2lt : 2 < qdim2 q qi := by linarith
  have hgap := qdim_dipole_baryon_gap_identity hq
  have h3lt : 3 < qdim3 q qi := by
    have h1 : 0 < (qdim2 q qi - 2) * (qdim2 q qi + 2) := mul_pos (by linarith) (by linarith)
    have h2 : qdim3 q qi - 3 = (qdim2 q qi - 2) * (qdim2 q qi + 2) := by
      rw [hgap.1]; ring
    linarith
  have hratio : 3 * qdim2 q qi < 2 * qdim3 q qi := by
    have h1 : 0 < (2 * qdim2 q qi + 1) * selfDualLaplacian qi q := mul_pos (by linarith) hsd_pos
    linarith [hgap.2.1]
  have hq3_pos : 0 < qdim3 q qi := by linarith
  have hlt1 : M_hyb2 < M_qdim2 := by
    have hdiff : qdim3 q qi * (M_qdim2 - M_hyb2) = (qdim2 q qi - 2) * mp2 := by
      linear_combination hQdim - hHyb
    have hpos : 0 < qdim3 q qi * (M_qdim2 - M_hyb2) := by
      rw [hdiff]; exact mul_pos (by linarith) hmp2
    have := pos_of_mul_pos_left hq3_pos hpos
    linarith
  have hlt2 : M_qdim2 < M_class2 := by
    have hdiff : (3 * qdim3 q qi) * (M_class2 - M_qdim2) = (2 * qdim3 q qi - 3 * qdim2 q qi) * mp2 := by
      linear_combination qdim3 q qi * hClass - 3 * hQdim
    have hpos : 0 < (3 * qdim3 q qi) * (M_class2 - M_qdim2) := by
      rw [hdiff]; exact mul_pos (by linarith) hmp2
    have h3q3 : 0 < 3 * qdim3 q qi := by linarith
    have := pos_of_mul_pos_left h3q3 hpos
    linarith
  exact ⟨h2lt, h3lt, hratio, hlt1, hlt2⟩

end Pillar2QuantumDimDipole

/-! ## Pillar 3: Self-Dual Koszul `f_π` / KSRF Squared-Mass Equivalence & Ideal-Nonet GMO Sum Rules -/

section Pillar3KSRFGMO

/-- **Exact Self-Dual Koszul `f_π` / KSRF Squared-Mass Law:**
    from `q · qi = 1`, QOU's pion decay constant `f_π = (1 - qi) · m_p`, and the quantum-dimension
    dipole-to-baryon splitting `[3]_q · ΔM² = [2]_q · m_p²`:
    1. `[3]_q · (selfDualLaplacian qi q · ΔM²) = q · [2]_q · f_π²` (exact bosonic self-dual
       Koszul counterpart of `(1 - p)² m_μ = Vol(4₁) m_e`!);
    2. For KSRF `m_ρ² = ΔM² + m_π² = 2 g² f_π²`,
       `2 · [3]_q · (1 - qi)² · g² · m_p² = [2]_q · m_p² + [3]_q · m_π²`. -/
theorem selfDual_koszul_fpi_ksrf_identity {R : Type*} [CommRing R]
    {q qi mp fpi dM2 mpi2 mrho2 g : R}
    (hq : q * qi = 1)
    (hfpi : fpi = (1 - qi) * mp)
    (hSplit : qdim3 q qi * dM2 = qdim2 q qi * mp ^ 2)
    (hRho : mrho2 = dM2 + mpi2)
    (hKSRF : mrho2 = 2 * g ^ 2 * fpi ^ 2) :
    qdim3 q qi * (selfDualLaplacian qi q * dM2) = q * qdim2 q qi * fpi ^ 2 ∧
    2 * qdim3 q qi * (1 - qi) ^ 2 * g ^ 2 * mp ^ 2 = qdim2 q qi * mp ^ 2 + qdim3 q qi * mpi2 := by
  have hsd : selfDualLaplacian qi q = q * (1 - qi) ^ 2 := by
    unfold selfDualLaplacian
    linear_combination (1 - qi) * hq
  constructor
  · rw [hsd, hfpi]
    linear_combination q * (1 - qi) ^ 2 * hSplit
  · rw [hfpi] at hKSRF
    linear_combination qdim3 q qi * (hRho - hKSRF) + hSplit

/-- **Exact GMO Ideal-Nonet Squared-Mass Sum Rules & Universal Hyperfine Splitting:**
    if `m_{K*}² - m_ρ² = m_K² - m_π²` and `m_φ² - m_ρ² = 2(m_K² - m_π²)`, then:
    1. Equal-spacing rule `m_φ² + m_ρ² = 2 m_{K*}²`;
    2. Universal hyperfine invariance `m_{K*}² - m_K² = m_ρ² - m_π²`;
    3. Strange-octet closure `m_φ² - 2 m_K² = m_ρ² - 2 m_π²`. -/
theorem gmo_ideal_nonet_squared_mass_sum_rules {R : Type*} [CommRing R]
    {mpi2 mK2 mrho2 mKst2 mphi2 : R}
    (hKst : mKst2 - mrho2 = mK2 - mpi2)
    (hPhi : mphi2 - mrho2 = 2 * (mK2 - mpi2)) :
    mphi2 + mrho2 = 2 * mKst2 ∧
    mKst2 - mK2 = mrho2 - mpi2 ∧
    mphi2 - 2 * mK2 = mrho2 - 2 * mpi2 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hPhi - 2 * hKst
  · linear_combination hKst
  · linear_combination hPhi

end Pillar3KSRFGMO

/-! ## Pillar 4: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar4Premise

/-- **Honest `§3b-cond` premise (`SelfDualMesonKoszulSquaredMassPremise`, ZERO global instances):**
    records the chiral-limit identification `[3]_q · (m_ρ² - m_π²) = [2]_q · m_p²` (equivalently
    `[3]_q · K_{W, W*} · (m_ρ² - m_π²) = q · [2]_q · f_π²` with `f_π = (1 - qi) · m_p`).
    No global instance is declared; no empirical target enters this class. -/
class SelfDualMesonKoszulSquaredMassPremise {R : Type*} [CommRing R]
    (q qi mp fpi mpi2 mrho2 : R) : Prop where
  unit_q : q * qi = 1
  pion_decay_law : fpi = (1 - qi) * mp
  chiral_dipole_law : qdim3 q qi * (mrho2 - mpi2) = qdim2 q qi * mp ^ 2

/-- Immediate deduction from `SelfDualMesonKoszulSquaredMassPremise`: the exact bosonic self-dual
    Koszul shift-Laplacian squared-mass equation `[3]_q · K_{W, W*} · (m_ρ² - m_π²) = q · [2]_q · f_π²`. -/
theorem selfDual_koszul_law_of_premise {R : Type*} [CommRing R]
    {q qi mp fpi mpi2 mrho2 : R}
    [h : SelfDualMesonKoszulSquaredMassPremise q qi mp fpi mpi2 mrho2] :
    qdim3 q qi * (selfDualLaplacian qi q * (mrho2 - mpi2)) = q * qdim2 q qi * fpi ^ 2 := by
  have hsd : selfDualLaplacian qi q = q * (1 - qi) ^ 2 := by
    unfold selfDualLaplacian
    linear_combination (1 - qi) * h.unit_q
  rw [hsd, h.pion_decay_law]
  linear_combination q * (1 - qi) ^ 2 * h.chiral_dipole_law

end Pillar4Premise

end QOU.MassTheory.SelfDualMesonKoszulSquaredMassBridge
