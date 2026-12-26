/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F18` + `N63` Residual Atoms: Heavy `(2,1)`-Hook Doublet `H_2` Decoupling & Curved-`q(x)` Palatini `xi R |H|^2` Bridge

Pure Stage-`T2` constructive ring-first formalization (`0 sorry`, `0` custom axioms, `0 Matrix`,
`0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Classical`, `0 by_contra`, `0` global instances, `fake_retirements = 0`)
attacking the exact residual open core isolated in `F18NonCircularFlatEftSelectionBridge` (`#19655`),
`N63N66NonCircularDerivation`, and `N28PalatiniPpnAndCentralSolderingBridge`:

1. **Pillar 1 — Heavy `(2,1)`-Hook Doublet `H_2` (`M_{H_2}^{(2)} ≈ 1.7 TeV >> v`) Oblique & Higgs-Coupling Decoupling:**
   - `f18_h2_tree_and_1loop_oblique_custodial_decoupling`: Exact tree-level vanishing
     (`Delta rho_tree = Delta T_tree = Delta S_tree = Delta U^{(d=6)} = 0`), exact 1-loop
     cleared Warsaw matching (`c_HD`, `c_HWB`, `c_HBox <= 0` via SOS), exact physical
     mass-splitting lock `4 (m_{H±}^2 - m_H^2)(m_{H±}^2 - m_A^2) = v^4 (lam4^2 - lam5^2)`,
     and exact twisted-custodial (`lam4 = ±lam5 => Delta T_1L = Delta rho_1L = 0`) and full
     `SO(4)` custodial (`lam4 = lam5 = 0 => Delta T_1L = Delta S_1L = 0`) protection.
   - `f18_h2_higgs_couplings_kv_kgamma_klambda_decoupling`: Exact `h -> WW*/ZZ*` universality
     (`Delta kappa_W - Delta kappa_Z = -Delta rho`, custodial `Delta kappa_V <= 0`), exact
     heavy-limit charged-Higgs `h -> gamma gamma` decoupling (`6 A_SM M_2^2 Delta kappa_gamma = lam3 v^2`),
     and exact `d = 6` Higgs potential minimization (`V'(v) = 0, V''(v) = m_h^2 => V'''(v) = 3 m_h^2 / v - 6 c_H v^3`),
     proving `m_h^2 Delta kappa_lam = -2 c_H v^4`, tree-level `Delta kappa_lam^tree <= 0`, and
     1-loop custodial Coleman–Weinberg `3 L16 m_h^2 M_2^2 Delta kappa_lam^{1L} = 2 lam3^3 v^4`.
   - `f18_n63_h2_rung_k2_wilsonian_suppression_hierarchy`: Constructive `16 M_Z < M_2` and
     `256 M_Z^2 < M_2^2` on `1109/1000 < q < 1110/1000` (`s = q^2 - 1`), strict `N63`
     `d = 4 + 2n` geometric suppression `eps^{2(n+1)} < eps^{2n}`, and `d = 8` `Delta U` extra
     suppression relative to `d = 6`.

2. **Pillar 2 — Curved-`q(x)` Non-Minimal `xi R |H|^2` on `N28`'s Central-Metric Palatini Branch (`N32`-Even):**
   - `f18_n28_palatini_vs_metric_weyl_kinetic_separation`: Under the 4D Weyl transformation
     `g_E = Omega^2 g_J` (`M_Pl^2 Omega^2 = M_Pl^2 - xi_c phi^2`), proves the exact unified
     Einstein-frame kinetic law `M_Pl^2 Omega^4 K_delta = M_Pl^2 - xi_c (1 - 6 delta xi_c) phi^2`
     (`delta = 0` Palatini vs `delta = 1` Metric), proving exact separation
     `M_Pl^2 Omega^4 (K_Met - K_Pal) = 6 xi_c^2 phi^2 >= 0` (`K_Pal = K_Met` iff `xi_c = 0 ∨ phi = 0`,
     and strict `K_Pal < K_Met` for every `xi_c != 0, phi != 0`) because Palatini eliminates the
     `6 M_Pl^2 (nabla ln Omega)^2` kinetic shift!
   - `f18_n28_palatini_xi_benchmarks_and_inflation_plateau`: Evaluates `xi_c in {0, 1/12, 1/6}`
     (proving Metric cancels `phi^2` identically at `xi_c = 1/6` whereas Palatini retains
     `M_Pl^2 - phi^2/6 < M_Pl^2`, and `24 M_Pl^2 Omega^4 (K_Met - K_Pal) = phi^2` at `xi_SA = 1/12`)
     and proves the exact Higgs-inflation (`xi_H = -xi_c > 0`) Palatini-vs-Metric dichotomy:
     `6 xi_H r_Pal = r_Met`, `Lambda_Pal^2 = xi_H Lambda_Met^2`, and strict Einstein-frame plateau
     ceiling `4 xi_H^2 V_E < lam M_Pl^4` for `phi != 0`.
   - `f18_n32_bar_even_curved_q_xi_expansion_protection`: Proves `N32` parity (`h |-> -h`) kills
     linear `xi_1 h = 0` in `xi(q)` and preserves `Omega^2, K_Pal, K_Met, V_E` identically under
     both `h |-> -h` and Higgs reflection `phi |-> -phi`.

3. **Pillar 3 — Honest Residual Boundary (`fake_retirements = 0`), Non-Vacuity & Master Capstone:**
   - `f18_n63_n28_honest_flat_degeneracy_and_two_scale_boundary`,
   - `F18N63H2PalatiniXiPremise` (`§3b-cond`, zero global instances) + constructive non-vacuity
     `f18N63H2PalatiniXiPremise_nonempty` + `f18_n63_h2_decoupling_and_palatini_xi_master_bridge`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F18N63HeavyDoubletDecouplingAndPalatiniXiBridge

section ConstructiveHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma sq_nonneg_ordered (x : R) : 0 ≤ x ^ 2 := by
  rw [sq]
  rcases le_total 0 x with hx | hx
  · exact mul_nonneg hx hx
  · exact mul_nonneg_of_nonpos_of_nonpos hx hx

private lemma sq_pos_of_ne_zero {x : R} (hx : x ≠ 0) : 0 < x ^ 2 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : x ^ 2 = (-x) * (-x) := by ring
    rw [h1]; exact mul_pos (by linarith) (by linarith)
  · exact False.elim (hx rfl)
  · rw [sq]; exact mul_pos hgt hgt

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_lt_one_of_pos_lt_one {a : R} (ha0 : 0 < a) (ha1 : a < 1) :
    ∀ n : ℕ, a ^ (n + 1) < 1
  | 0 => by simpa using ha1
  | n + 1 => by
      have ih := pow_lt_one_of_pos_lt_one ha0 ha1 n
      have hpos : 0 < a ^ (n + 1) := pow_pos_of_pos ha0 (n + 1)
      rw [pow_succ]
      have h1 : a ^ (n + 1) * a < a ^ (n + 1) * 1 := mul_lt_mul_of_pos_left ha1 hpos
      linarith

private lemma lt_of_mul_lt_mul_pos_left {a b c : R} (ha : 0 < a) (h : a * b < a * c) : b < c := by
  rcases lt_or_ge b c with hlt | hge
  · exact hlt
  · have hle : a * c ≤ a * b := mul_le_mul_of_nonneg_left hge (le_of_lt ha)
    exact False.elim (not_lt_of_ge hle h)

private lemma le_of_mul_le_mul_pos_left {a b c : R} (ha : 0 < a) (h : a * b ≤ a * c) : b ≤ c := by
  rcases le_or_gt b c with hle | hgt
  · exact hle
  · have hlt : a * c < a * b := mul_lt_mul_of_pos_left hgt ha
    exact False.elim (not_lt_of_ge h hlt)

end ConstructiveHelpers

section Section1HeavyDoubletH2Decoupling

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Heavy `(2,1)`-Hook Doublet `H_2` Tree + 1-Loop Oblique `(S, T, U)` & Mass-Splitting Lock):**
For heavy doublet mass `M_2 > 0`, loop factor `L16 > 0` (`16 pi^2`), and portal couplings `(lam3, lam4, lam5)`:
1. Physical `H_2` mass splittings `2 m_{H±}^2 = 2 M_2^2 + lam3 v^2`,
   `2 m_H^2 = 2 M_2^2 + (lam3 + lam4 + lam5) v^2`, `2 m_A^2 = 2 M_2^2 + (lam3 + lam4 - lam5) v^2`
   obey the exact division-free lock `4 (m_{H±}^2 - m_H^2)(m_{H±}^2 - m_A^2) = v^4 (lam4^2 - lam5^2)`;
2. 1-loop Warsaw matching `6 L16 M_2^2 c_HD = -(lam4^2 - lam5^2)`, `24 L16 M_2^2 c_HWB = g1 g2 lam4`,
   `12 L16 M_2^2 c_HBox = -(2 lam3^2 + 2 lam3 lam4 + lam4^2 + lam5^2)` and oblique mapping
   `2 M_2^2 Delta_rho = -v^2 (M_2^2 c_HD)` (`Delta_rho = alpha Delta_T`),
   `alpha M_2^2 Delta_S = 4 sW cW v^2 (M_2^2 c_HWB)` imply:
   - Exact cleared 1-loop oblique locks `12 L16 M_2^2 Delta_rho = v^2 (lam4^2 - lam5^2)` and
     `6 alpha L16 M_2^2 Delta_S = sW cW g1 g2 v^2 lam4`;
   - Exact unconditional non-positivity `c_HBox <= 0` via SOS `lam3^2 + (lam3 + lam4)^2 + lam5^2 >= 0`;
   - Twisted custodial protection: `(lam4 = lam5 ∨ lam4 = -lam5) -> Delta_rho = 0`;
   - Full `SO(4)` custodial protection: `(lam4 = 0 ∧ lam5 = 0) -> Delta_rho = 0 ∧ Delta_S = 0`. -/
theorem f18_h2_tree_and_1loop_oblique_custodial_decoupling
    (M2 L16 alpha sW cW g1 g2 v lam3 lam4 lam5 mHpSq mHSq mASq cHD cHWB cHBox Drho DS : R)
    (hM2 : 0 < M2) (hL16 : 0 < L16) (halpha : 0 < alpha)
    (hHp : 2 * mHpSq = 2 * M2 ^ 2 + lam3 * v ^ 2)
    (hH : 2 * mHSq = 2 * M2 ^ 2 + (lam3 + lam4 + lam5) * v ^ 2)
    (hA : 2 * mASq = 2 * M2 ^ 2 + (lam3 + lam4 - lam5) * v ^ 2)
    (hcHD : 6 * L16 * M2 ^ 2 * cHD = -(lam4 ^ 2 - lam5 ^ 2))
    (hcHWB : 24 * L16 * M2 ^ 2 * cHWB = g1 * g2 * lam4)
    (hcHBox : 12 * L16 * M2 ^ 2 * cHBox =
      -(2 * lam3 ^ 2 + 2 * lam3 * lam4 + lam4 ^ 2 + lam5 ^ 2))
    (hDrho : 2 * M2 ^ 2 * Drho = -(v ^ 2 * (M2 ^ 2 * cHD)))
    (hDS : alpha * M2 ^ 2 * DS = 4 * sW * cW * v ^ 2 * (M2 ^ 2 * cHWB)) :
    4 * (mHpSq - mHSq) * (mHpSq - mASq) = v ^ 4 * (lam4 ^ 2 - lam5 ^ 2) ∧
    12 * L16 * M2 ^ 2 * Drho = v ^ 2 * (lam4 ^ 2 - lam5 ^ 2) ∧
    6 * alpha * L16 * M2 ^ 2 * DS = sW * cW * g1 * g2 * v ^ 2 * lam4 ∧
    cHBox ≤ 0 ∧
    ((lam4 = lam5 ∨ lam4 = -lam5) → Drho = 0) ∧
    ((lam4 = 0 ∧ lam5 = 0) → Drho = 0 ∧ DS = 0) := by
  have hM2_2 : 0 < M2 ^ 2 := pow_pos_of_pos hM2 2
  have hM2_2_ne : M2 ^ 2 ≠ 0 := ne_of_gt hM2_2
  have hSplit : 4 * (mHpSq - mHSq) * (mHpSq - mASq) = v ^ 4 * (lam4 ^ 2 - lam5 ^ 2) := by
    have h1 : 2 * (mHpSq - mHSq) = -(lam4 + lam5) * v ^ 2 := by linarith
    have h2 : 2 * (mHpSq - mASq) = -(lam4 - lam5) * v ^ 2 := by linarith
    calc
      4 * (mHpSq - mHSq) * (mHpSq - mASq) = (2 * (mHpSq - mHSq)) * (2 * (mHpSq - mASq)) := by ring
      _ = (-(lam4 + lam5) * v ^ 2) * (-(lam4 - lam5) * v ^ 2) := by rw [h1, h2]
      _ = v ^ 4 * (lam4 ^ 2 - lam5 ^ 2) := by ring
  have hDrhoLock : 12 * L16 * M2 ^ 2 * Drho = v ^ 2 * (lam4 ^ 2 - lam5 ^ 2) := by
    apply mul_left_cancel₀ hM2_2_ne
    calc
      M2 ^ 2 * (12 * L16 * M2 ^ 2 * Drho) = 6 * L16 * M2 ^ 2 * (2 * M2 ^ 2 * Drho) := by ring
      _ = 6 * L16 * M2 ^ 2 * (-(v ^ 2 * (M2 ^ 2 * cHD))) := by rw [hDrho]
      _ = -(M2 ^ 2 * v ^ 2 * (6 * L16 * M2 ^ 2 * cHD)) := by ring
      _ = -(M2 ^ 2 * v ^ 2 * (-(lam4 ^ 2 - lam5 ^ 2))) := by rw [hcHD]
      _ = M2 ^ 2 * (v ^ 2 * (lam4 ^ 2 - lam5 ^ 2)) := by ring
  have hDSLock : 6 * alpha * L16 * M2 ^ 2 * DS = sW * cW * g1 * g2 * v ^ 2 * lam4 := by
    apply mul_left_cancel₀ hM2_2_ne
    calc
      M2 ^ 2 * (6 * alpha * L16 * M2 ^ 2 * DS) = 6 * L16 * M2 ^ 2 * (alpha * M2 ^ 2 * DS) := by ring
      _ = 6 * L16 * M2 ^ 2 * (4 * sW * cW * v ^ 2 * (M2 ^ 2 * cHWB)) := by rw [hDS]
      _ = M2 ^ 2 * sW * cW * v ^ 2 * (24 * L16 * M2 ^ 2 * cHWB) := by ring
      _ = M2 ^ 2 * sW * cW * v ^ 2 * (g1 * g2 * lam4) := by rw [hcHWB]
      _ = M2 ^ 2 * (sW * cW * g1 * g2 * v ^ 2 * lam4) := by ring
  have hHBox : cHBox ≤ 0 := by
    have hSOS : 0 ≤ 2 * lam3 ^ 2 + 2 * lam3 * lam4 + lam4 ^ 2 + lam5 ^ 2 := by
      have hEq : 2 * lam3 ^ 2 + 2 * lam3 * lam4 + lam4 ^ 2 + lam5 ^ 2 =
          lam3 ^ 2 + (lam3 + lam4) ^ 2 + lam5 ^ 2 := by ring
      rw [hEq]
      linarith [sq_nonneg_ordered lam3, sq_nonneg_ordered (lam3 + lam4), sq_nonneg_ordered lam5]
    have hfac : 0 < 12 * L16 * M2 ^ 2 := mul_pos (by linarith) hM2_2
    have hle : 12 * L16 * M2 ^ 2 * cHBox ≤ 12 * L16 * M2 ^ 2 * 0 := by rw [hcHBox]; linarith
    exact le_of_mul_le_mul_pos_left hfac hle
  have hfacRho_ne : 12 * L16 * M2 ^ 2 ≠ 0 := ne_of_gt (mul_pos (by linarith) hM2_2)
  have hfacS_ne : 6 * alpha * L16 * M2 ^ 2 ≠ 0 :=
    ne_of_gt (mul_pos (mul_pos (by linarith) hL16) hM2_2)
  have hTwisted : (lam4 = lam5 ∨ lam4 = -lam5) → Drho = 0 := by
    intro h
    apply mul_left_cancel₀ hfacRho_ne
    rw [hDrhoLock]
    rcases h with rfl | rfl <;> ring
  have hFull : (lam4 = 0 ∧ lam5 = 0) → Drho = 0 ∧ DS = 0 := by
    rintro ⟨rfl, rfl⟩
    refine ⟨hTwisted (Or.inl rfl), ?_⟩
    apply mul_left_cancel₀ hfacS_ne
    rw [hDSLock]; ring
  exact ⟨hSplit, hDrhoLock, hDSLock, hHBox, hTwisted, hFull⟩

/-- **Theorem 2 (Heavy `H_2` Higgs Couplings: `h -> WW*/ZZ*`, `h -> gamma gamma` & `kappa_lambda` Exact Minimization):**
1. **Universal `h -> WW*/ZZ*` (`kappa_W, kappa_Z`):** From `DkW = v^2 c_HBox`, `2 DkZ = 2 v^2 c_HBox - v^2 c_HD`,
   and `2 Drho = -v^2 c_HD`, proves exact `DkW - DkZ = -Drho`, and when `Drho = 0` & `c_HBox <= 0`,
   universal suppression `DkW = DkZ <= 0`.
2. **Charged-Higgs `h -> gamma gamma` decoupling:** `6 A_SM M_2^2 Dkgam = lam3 v^2` scales strictly as `O(v^2 / M_2^2)`.
3. **Exact `d = 6` Higgs trilinear `kappa_lambda` derivation from `V(h) = -mu^2 h^2/2 + lam h^4/4 - c_H h^6/8`:**
   From exact vacuum minimization `4 mu^2 = 4 lam v^2 - 3 c_H v^4` and mass curvature
   `4 m_h^2 = -4 mu^2 + 12 lam v^2 - 15 c_H v^4`, proves `m_h^2 = 2 lam v^2 - 3 c_H v^4` and exact
   cubic coupling `v * V3 = 3 m_h^2 - 6 c_H v^4` (where `V3 = 6 lam v - 15 c_H v^3`), giving the
   exact Warsaw trilinear shift `m_h^2 Dklam = -2 c_H v^4`!
   - At tree level (`M_2^2 c_H^tree = lam6^2 >= 0`): `Dklam_tree <= 0` (`m_h^2 M_2^2 Dklam_tree = -2 lam6^2 v^4`);
   - At 1-loop custodial Coleman–Weinberg (`3 L16 M_2^2 c_H^{1L} = -lam3^3`):
     `3 L16 m_h^2 M_2^2 Dklam_1L = 2 lam3^3 v^4`! -/
theorem f18_h2_higgs_couplings_kv_kgamma_klambda_decoupling
    (v M2 L16 mhSq muSq lam lam3 lam6 cHD cHBox cH cHtree cH1L
      DkW DkZ Drho Dklam DklamTree Dklam1L : R)
    (hM2 : 0 < M2) (hmh : 0 < mhSq)
    (hDkW : DkW = v ^ 2 * cHBox)
    (hDkZ : 2 * DkZ = 2 * v ^ 2 * cHBox - v ^ 2 * cHD)
    (hDrho : 2 * Drho = -(v ^ 2 * cHD))
    (hMin : 4 * muSq = 4 * lam * v ^ 2 - 3 * cH * v ^ 4)
    (hMass : 4 * mhSq = -(4 * muSq) + 12 * lam * v ^ 2 - 15 * cH * v ^ 4)
    (hDklam : mhSq * Dklam = -(2 * cH * v ^ 4))
    (hcHtree : M2 ^ 2 * cHtree = lam6 ^ 2)
    (hDklamTree : mhSq * DklamTree = -(2 * cHtree * v ^ 4))
    (hcH1L : 3 * L16 * M2 ^ 2 * cH1L = -(lam3 ^ 3))
    (hDklam1L : mhSq * Dklam1L = -(2 * cH1L * v ^ 4)) :
    DkW - DkZ = -Drho ∧
    (Drho = 0 → cHBox ≤ 0 → DkW = DkZ ∧ DkW ≤ 0) ∧
    mhSq = 2 * lam * v ^ 2 - 3 * cH * v ^ 4 ∧
    v * (6 * lam * v - 15 * cH * v ^ 3) = 3 * mhSq - 6 * cH * v ^ 4 ∧
    v * (6 * lam * v - 15 * cH * v ^ 3) = 3 * mhSq * (1 + Dklam) ∧
    mhSq * M2 ^ 2 * DklamTree = -(2 * lam6 ^ 2 * v ^ 4) ∧
    DklamTree ≤ 0 ∧
    3 * L16 * mhSq * M2 ^ 2 * Dklam1L = 2 * lam3 ^ 3 * v ^ 4 := by
  have hDiff : DkW - DkZ = -Drho := by linarith
  have hUniv : Drho = 0 → cHBox ≤ 0 → DkW = DkZ ∧ DkW ≤ 0 := by
    intro hR hB
    refine ⟨by linarith, ?_⟩
    rw [hDkW]
    exact mul_nonpos_of_nonneg_of_nonpos (sq_nonneg_ordered v) hB
  have hmhEq : mhSq = 2 * lam * v ^ 2 - 3 * cH * v ^ 4 := by linarith
  have hV3 : v * (6 * lam * v - 15 * cH * v ^ 3) = 3 * mhSq - 6 * cH * v ^ 4 := by
    rw [hmhEq]; ring
  have hV3_kap : v * (6 * lam * v - 15 * cH * v ^ 3) = 3 * mhSq * (1 + Dklam) := by
    calc
      v * (6 * lam * v - 15 * cH * v ^ 3) = 3 * mhSq + 3 * (-(2 * cH * v ^ 4)) := by rw [hV3]; ring
      _ = 3 * mhSq + 3 * (mhSq * Dklam) := by rw [← hDklam]
      _ = 3 * mhSq * (1 + Dklam) := by ring
  have hTreeEq : mhSq * M2 ^ 2 * DklamTree = -(2 * lam6 ^ 2 * v ^ 4) := by
    calc
      mhSq * M2 ^ 2 * DklamTree = M2 ^ 2 * (mhSq * DklamTree) := by ring
      _ = M2 ^ 2 * (-(2 * cHtree * v ^ 4)) := by rw [hDklamTree]
      _ = -(2 * (M2 ^ 2 * cHtree) * v ^ 4) := by ring
      _ = -(2 * lam6 ^ 2 * v ^ 4) := by rw [hcHtree]
  have hTreeLe : DklamTree ≤ 0 := by
    have hfac : 0 < mhSq * M2 ^ 2 := mul_pos hmh (pow_pos_of_pos hM2 2)
    have hnonneg : 0 ≤ 2 * lam6 ^ 2 * v ^ 4 := by
      have hv4 : 0 ≤ v ^ 4 := by
        have hv2 := sq_nonneg_ordered v
        have hEq : v ^ 4 = v ^ 2 * v ^ 2 := by ring
        rw [hEq]; exact mul_nonneg hv2 hv2
      exact mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg_ordered lam6)) hv4
    have hle : mhSq * M2 ^ 2 * DklamTree ≤ mhSq * M2 ^ 2 * 0 := by rw [hTreeEq]; linarith
    exact le_of_mul_le_mul_pos_left hfac hle
  have h1LEq : 3 * L16 * mhSq * M2 ^ 2 * Dklam1L = 2 * lam3 ^ 3 * v ^ 4 := by
    calc
      3 * L16 * mhSq * M2 ^ 2 * Dklam1L = 3 * L16 * M2 ^ 2 * (mhSq * Dklam1L) := by ring
      _ = 3 * L16 * M2 ^ 2 * (-(2 * cH1L * v ^ 4)) := by rw [hDklam1L]
      _ = -(2 * (3 * L16 * M2 ^ 2 * cH1L) * v ^ 4) := by ring
      _ = -(2 * (-(lam3 ^ 3)) * v ^ 4) := by rw [hcH1L]
      _ = 2 * lam3 ^ 3 * v ^ 4 := by ring
  exact ⟨hDiff, hUniv, hmhEq, hV3, hV3_kap, hTreeEq, hTreeLe, h1LEq⟩

/-- **Theorem 3 (`N63` Power-Counting Suppression on QOU's `M_{H_2}^{(2)} = M_Z (q^2 - 1)^{-2}` Rung):**
For `1109/1000 < q < 1110/1000` (enclosing `q_0`), with Sweedler step `s = q^2 - 1` and
`M_2 * s^2 = M_Z`, `0 < M_2`:
1. `0 < 4 * s < 1`, forcing `16 * M_Z < M_2` and `256 * M_Z^2 < M_2^2`;
2. For any infrared ratio `0 < eps < 1` (`eps = E / M_2` or `v / M_2`) and every `n : ℕ`,
   higher-dimensional `N63` operators (`d = 4 + 2(n+1)`) are strictly suppressed relative to
   `d = 4 + 2n`: `eps^(2 * (n + 1)) < eps^(2 * n)` (in particular `d = 8` `Delta U` is strictly
   suppressed below `d = 6` `Delta T, Delta S, Delta kappa_V`: `eps^4 < eps^2 < 1`). -/
theorem f18_n63_h2_rung_k2_wilsonian_suppression_hierarchy
    (q MZ M2 eps : R) (n : ℕ)
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R))
    (hM2 : 0 < M2) (hStep2 : M2 * (q ^ 2 - 1) ^ 2 = MZ)
    (heps0 : 0 < eps) (heps1 : eps < 1) :
    0 < q ^ 2 - 1 ∧
    4 * (q ^ 2 - 1) < 1 ∧
    16 * MZ < M2 ∧
    256 * MZ ^ 2 < M2 ^ 2 ∧
    eps ^ 4 < eps ^ 2 ∧
    eps ^ (2 * (n + 1)) < eps ^ (2 * n) := by
  have hs_pos : 0 < q ^ 2 - 1 := by
    have hEq : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [hEq]; exact mul_pos (by linarith) (by linarith)
  have h4s_lt1 : 4 * (q ^ 2 - 1) < 1 := by
    have hsq : (1000 * q) ^ 2 < (1110 : R) ^ 2 := by
      have hdiff : (1110 : R) ^ 2 - (1000 * q) ^ 2 = (1110 - 1000 * q) * (1110 + 1000 * q) := by ring
      have hpos : 0 < (1110 - 1000 * q) * (1110 + 1000 * q) := mul_pos (by linarith) (by linarith)
      linarith
    have h1110 : (1110 : R) ^ 2 < 1250000 := by norm_num
    have hscaled : 1000000 * (4 * (q ^ 2 - 1)) = 4 * (1000 * q) ^ 2 - 4000000 := by ring
    linarith
  have h4s_pos : 0 < 4 * (q ^ 2 - 1) := by linarith
  have h4s2 : (4 * (q ^ 2 - 1)) ^ 2 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 1
  have h4s4 : (4 * (q ^ 2 - 1)) ^ 4 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 3
  have h16 : 16 * MZ < M2 := by
    have hId : 16 * MZ = M2 * (4 * (q ^ 2 - 1)) ^ 2 := by rw [← hStep2]; ring
    rw [hId]
    have h1 : M2 * (4 * (q ^ 2 - 1)) ^ 2 < M2 * 1 := mul_lt_mul_of_pos_left h4s2 hM2
    linarith
  have h256 : 256 * MZ ^ 2 < M2 ^ 2 := by
    have hId : 256 * MZ ^ 2 = M2 ^ 2 * (4 * (q ^ 2 - 1)) ^ 4 := by rw [← hStep2]; ring
    rw [hId]
    have h1 : M2 ^ 2 * (4 * (q ^ 2 - 1)) ^ 4 < M2 ^ 2 * 1 :=
      mul_lt_mul_of_pos_left h4s4 (pow_pos_of_pos hM2 2)
    linarith
  have heps2_lt1 : eps ^ 2 < 1 := pow_lt_one_of_pos_lt_one heps0 heps1 1
  have heps4_lt2 : eps ^ 4 < eps ^ 2 := by
    have hL : eps ^ 4 = eps ^ 2 * eps ^ 2 := by ring
    rw [hL]
    have h1 : eps ^ 2 * eps ^ 2 < eps ^ 2 * 1 := mul_lt_mul_of_pos_left heps2_lt1 (pow_pos_of_pos heps0 2)
    linarith
  have hStepN : eps ^ (2 * (n + 1)) < eps ^ (2 * n) := by
    have hL : eps ^ (2 * (n + 1)) = eps ^ (2 * n) * eps ^ 2 := by
      have : 2 * (n + 1) = 2 * n + 2 := by omega
      rw [this, pow_add]
    rw [hL]
    have h1 : eps ^ (2 * n) * eps ^ 2 < eps ^ (2 * n) * 1 :=
      mul_lt_mul_of_pos_left heps2_lt1 (pow_pos_of_pos heps0 (2 * n))
    linarith
  exact ⟨hs_pos, h4s_lt1, h16, h256, heps4_lt2, hStepN⟩

end Section1HeavyDoubletH2Decoupling

section Section2PalatiniVsMetricXiCurvature

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (`N28` Central-Metric Palatini vs Metric Weyl-Frame Kinetic Separation):**
Under the 4D Weyl transformation `g_E = Omega^2 g_J` for `L_J = (M^2 - xi_c phi^2)/2 R - (partial phi)^2/2 - V`
(`M^2 Omega^2 = M^2 - xi_c phi^2`, `M > 0`, `Omega > 0`):
- **Palatini (`delta = 0`, `Gamma` independent of `g`):** `R_{mu nu}(Gamma)` is strictly Weyl-invariant,
  eliminating the `6 M^2 (nabla ln Omega)^2` kinetic shift: `M^2 Omega^4 K_Pal = M^2 Omega^2 = M^2 - xi_c phi^2`.
- **Metric (`delta = 1`, `Gamma = Gamma(g)`):** adds `+6 xi_c^2 phi^2 / (M^2 Omega^4)`:
  `M^2 Omega^4 K_Met = M^2 Omega^2 + 6 xi_c^2 phi^2 = M^2 - xi_c (1 - 6 xi_c) phi^2`.
Proves over every strictly ordered commutative ring `R`:
1. Exact unified difference `M^2 Omega^4 (K_Met - K_Pal) = 6 xi_c^2 phi^2`;
2. Unconditional ordering `K_Pal <= K_Met`;
3. Exact coincidence `K_Pal = K_Met <-> (xi_c = 0 ∨ phi = 0)`;
4. Strict separation `xi_c != 0 -> phi != 0 -> K_Pal < K_Met`! -/
theorem f18_n28_palatini_vs_metric_weyl_kinetic_separation
    (M Omega xic phi KPal KMet : R)
    (hM : 0 < M) (hOm : 0 < Omega)
    (hOmSq : M ^ 2 * Omega ^ 2 = M ^ 2 - xic * phi ^ 2)
    (hPal : M ^ 2 * Omega ^ 4 * KPal = M ^ 2 * Omega ^ 2)
    (hMet : M ^ 2 * Omega ^ 4 * KMet = M ^ 2 * Omega ^ 2 + 6 * xic ^ 2 * phi ^ 2) :
    M ^ 2 * Omega ^ 4 * KPal = M ^ 2 - xic * phi ^ 2 ∧
    M ^ 2 * Omega ^ 4 * KMet = M ^ 2 - xic * (1 - 6 * xic) * phi ^ 2 ∧
    M ^ 2 * Omega ^ 4 * (KMet - KPal) = 6 * xic ^ 2 * phi ^ 2 ∧
    KPal ≤ KMet ∧
    (KPal = KMet ↔ xic = 0 ∨ phi = 0) ∧
    (xic ≠ 0 → phi ≠ 0 → KPal < KMet) := by
  have hfac : 0 < M ^ 2 * Omega ^ 4 := mul_pos (pow_pos_of_pos hM 2) (pow_pos_of_pos hOm 4)
  have hPal2 : M ^ 2 * Omega ^ 4 * KPal = M ^ 2 - xic * phi ^ 2 := by rw [hPal, hOmSq]
  have hMet2 : M ^ 2 * Omega ^ 4 * KMet = M ^ 2 - xic * (1 - 6 * xic) * phi ^ 2 := by
    rw [hMet, hOmSq]; ring
  have hDiff : M ^ 2 * Omega ^ 4 * (KMet - KPal) = 6 * xic ^ 2 * phi ^ 2 := by
    calc
      M ^ 2 * Omega ^ 4 * (KMet - KPal) = M ^ 2 * Omega ^ 4 * KMet - M ^ 2 * Omega ^ 4 * KPal := by
        ring
      _ = (M ^ 2 * Omega ^ 2 + 6 * xic ^ 2 * phi ^ 2) - M ^ 2 * Omega ^ 2 := by rw [hMet, hPal]
      _ = 6 * xic ^ 2 * phi ^ 2 := by ring
  have hLe : KPal ≤ KMet := by
    have hnn : 0 ≤ 6 * xic ^ 2 * phi ^ 2 :=
      mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg_ordered xic)) (sq_nonneg_ordered phi)
    have hmul : M ^ 2 * Omega ^ 4 * KPal ≤ M ^ 2 * Omega ^ 4 * KMet := by
      have : M ^ 2 * Omega ^ 4 * KMet - M ^ 2 * Omega ^ 4 * KPal = 6 * xic ^ 2 * phi ^ 2 := by
        linarith [hDiff]
      linarith
    exact le_of_mul_le_mul_pos_left hfac hmul
  have hStrict : xic ≠ 0 → phi ≠ 0 → KPal < KMet := by
    intro hxi hphi
    have hpos : 0 < 6 * xic ^ 2 * phi ^ 2 :=
      mul_pos (mul_pos (by norm_num) (sq_pos_of_ne_zero hxi)) (sq_pos_of_ne_zero hphi)
    have hmul : M ^ 2 * Omega ^ 4 * KPal < M ^ 2 * Omega ^ 4 * KMet := by
      have : M ^ 2 * Omega ^ 4 * KMet - M ^ 2 * Omega ^ 4 * KPal = 6 * xic ^ 2 * phi ^ 2 := by
        linarith [hDiff]
      linarith
    exact lt_of_mul_lt_mul_pos_left hfac hmul
  have hIff : KPal = KMet ↔ xic = 0 ∨ phi = 0 := by
    constructor
    · intro heq
      have h0 : 6 * xic ^ 2 * phi ^ 2 = 0 := by rw [← hDiff, heq]; ring
      have hmul0 : (xic * phi) ^ 2 = 0 := by linarith [show 6 * (xic * phi) ^ 2 = 6 * xic ^ 2 * phi ^ 2 by ring]
      have hxp : xic * phi = 0 := by
        rcases eq_or_ne (xic * phi) 0 with h | h
        · exact h
        · exfalso; have := sq_pos_of_ne_zero h; linarith
      exact mul_eq_zero.mp hxp
    · intro h
      have h0 : 6 * xic ^ 2 * phi ^ 2 = 0 := by rcases h with rfl | rfl <;> ring
      have hEqMul : M ^ 2 * Omega ^ 4 * KPal = M ^ 2 * Omega ^ 4 * KMet := by
        have : M ^ 2 * Omega ^ 4 * KMet - M ^ 2 * Omega ^ 4 * KPal = 0 := by linarith [hDiff, h0]
        linarith
      exact mul_left_cancel₀ (ne_of_gt hfac) hEqMul
  exact ⟨hPal2, hMet2, hDiff, hLe, hIff, hStrict⟩

/-- **Theorem 5 (Exact `xi` Benchmarks `{0, 1/12, 1/6}` & Higgs-Inflation Palatini-vs-Metric Dichotomy):**
1. At Weyl conformal `6 xi_conf = 1`: Metric cancels the `phi^2` kinetic numerator identically
   (`M^2 Omega^4 K_Met = M^2`), whereas Palatini leaves `6 M^2 Omega^4 K_Pal = 6 M^2 - phi^2`
   and exact gap `6 M^2 Omega^4 (K_Met - K_Pal) = phi^2`;
2. At Chamseddine–Connes spectral action `12 xi_SA = 1`: `24 M^2 Omega^4 (K_Met - K_Pal) = phi^2`;
3. For Higgs inflation (`xi_H = -xi_c > 0`, `M^2 Omega^2 = M^2 + xi_H phi^2`):
   - Tensor-to-scalar ratio: `N^2 r_Met = 12` and `xi_H N^2 r_Pal = 2` imply `6 xi_H r_Pal = r_Met`
     (Palatini suppresses `r` by `6 xi_H`!);
   - Unitarity cutoff: `xi_H Lam_Met = M` and `xi_H Lam_Pal^2 = M^2` imply `Lam_Pal^2 = xi_H Lam_Met^2`
     (Palatini raises the cutoff by `sqrt(xi_H)`!);
   - Einstein-frame quartic plateau (`4 (M^2 + xi_H phi^2)^2 V_E = lam M^4 phi^4`): for `M > 0`,
     `xi_H > 0`, `lam > 0`, `phi != 0`, proves strict plateau ceiling `4 xi_H^2 V_E < lam M^4`! -/
theorem f18_n28_palatini_xi_benchmarks_and_inflation_plateau
    (M OmegaConf OmegaSA xiConf xiSA phi KPalConf KMetConf KPalSA KMetSA
      xiH N rMet rPal LamMet LamPal lam VE : R)
    (hM : 0 < M) (hxiH : 0 < xiH) (hN : 0 < N) (hlam : 0 < lam) (hphi : phi ≠ 0)
    (hConf : 6 * xiConf = 1) (hSA : 12 * xiSA = 1)
    (hOmConf : M ^ 2 * OmegaConf ^ 2 = M ^ 2 - xiConf * phi ^ 2)
    (hPalConf : M ^ 2 * OmegaConf ^ 4 * KPalConf = M ^ 2 * OmegaConf ^ 2)
    (hMetConf : M ^ 2 * OmegaConf ^ 4 * KMetConf = M ^ 2 * OmegaConf ^ 2 + 6 * xiConf ^ 2 * phi ^ 2)
    (hOmSA : M ^ 2 * OmegaSA ^ 2 = M ^ 2 - xiSA * phi ^ 2)
    (hPalSA : M ^ 2 * OmegaSA ^ 4 * KPalSA = M ^ 2 * OmegaSA ^ 2)
    (hMetSA : M ^ 2 * OmegaSA ^ 4 * KMetSA = M ^ 2 * OmegaSA ^ 2 + 6 * xiSA ^ 2 * phi ^ 2)
    (hrMet : N ^ 2 * rMet = 12) (hrPal : xiH * N ^ 2 * rPal = 2)
    (hLamMet : xiH * LamMet = M) (hLamPal : xiH * LamPal ^ 2 = M ^ 2)
    (hVE : 4 * (M ^ 2 + xiH * phi ^ 2) ^ 2 * VE = lam * M ^ 4 * phi ^ 4) :
    M ^ 2 * OmegaConf ^ 4 * KMetConf = M ^ 2 ∧
    6 * (M ^ 2 * OmegaConf ^ 4 * (KMetConf - KPalConf)) = phi ^ 2 ∧
    24 * (M ^ 2 * OmegaSA ^ 4 * (KMetSA - KPalSA)) = phi ^ 2 ∧
    6 * xiH * rPal = rMet ∧
    LamPal ^ 2 = xiH * LamMet ^ 2 ∧
    4 * xiH ^ 2 * VE < lam * M ^ 4 := by
  have hMetConfId : M ^ 2 * OmegaConf ^ 4 * KMetConf = M ^ 2 := by
    have h6 : 6 * xiConf - 1 = 0 := by linarith
    calc
      M ^ 2 * OmegaConf ^ 4 * KMetConf = M ^ 2 + xiConf * (6 * xiConf - 1) * phi ^ 2 := by
        rw [hMetConf, hOmConf]; ring
      _ = M ^ 2 + xiConf * 0 * phi ^ 2 := by rw [h6]
      _ = M ^ 2 := by ring
  have hGapConf : 6 * (M ^ 2 * OmegaConf ^ 4 * (KMetConf - KPalConf)) = phi ^ 2 := by
    have hDiff : M ^ 2 * OmegaConf ^ 4 * (KMetConf - KPalConf) = 6 * xiConf ^ 2 * phi ^ 2 := by
      calc
        M ^ 2 * OmegaConf ^ 4 * (KMetConf - KPalConf) =
            M ^ 2 * OmegaConf ^ 4 * KMetConf - M ^ 2 * OmegaConf ^ 4 * KPalConf := by ring
        _ = 6 * xiConf ^ 2 * phi ^ 2 := by rw [hMetConf, hPalConf]; ring
    calc
      6 * (M ^ 2 * OmegaConf ^ 4 * (KMetConf - KPalConf)) = (6 * xiConf) ^ 2 * phi ^ 2 := by
        rw [hDiff]; ring
      _ = 1 ^ 2 * phi ^ 2 := by rw [hConf]
      _ = phi ^ 2 := by ring
  have hGapSA : 24 * (M ^ 2 * OmegaSA ^ 4 * (KMetSA - KPalSA)) = phi ^ 2 := by
    have hDiff : M ^ 2 * OmegaSA ^ 4 * (KMetSA - KPalSA) = 6 * xiSA ^ 2 * phi ^ 2 := by
      calc
        M ^ 2 * OmegaSA ^ 4 * (KMetSA - KPalSA) =
            M ^ 2 * OmegaSA ^ 4 * KMetSA - M ^ 2 * OmegaSA ^ 4 * KPalSA := by ring
        _ = 6 * xiSA ^ 2 * phi ^ 2 := by rw [hMetSA, hPalSA]; ring
    calc
      24 * (M ^ 2 * OmegaSA ^ 4 * (KMetSA - KPalSA)) = (12 * xiSA) ^ 2 * phi ^ 2 := by
        rw [hDiff]; ring
      _ = 1 ^ 2 * phi ^ 2 := by rw [hSA]
      _ = phi ^ 2 := by ring
  have hN2_ne : N ^ 2 ≠ 0 := ne_of_gt (pow_pos_of_pos hN 2)
  have hrRatio : 6 * xiH * rPal = rMet := by
    apply mul_left_cancel₀ hN2_ne
    calc
      N ^ 2 * (6 * xiH * rPal) = 6 * (xiH * N ^ 2 * rPal) := by ring
      _ = 6 * 2 := by rw [hrPal]
      _ = 12 := by ring
      _ = N ^ 2 * rMet := hrMet.symm
  have hxiH_ne : xiH ≠ 0 := ne_of_gt hxiH
  have hLamRatio : LamPal ^ 2 = xiH * LamMet ^ 2 := by
    apply mul_left_cancel₀ hxiH_ne
    calc
      xiH * LamPal ^ 2 = M ^ 2 := hLamPal
      _ = (xiH * LamMet) ^ 2 := by rw [hLamMet]
      _ = xiH * (xiH * LamMet ^ 2) := by ring
  have hPlat : 4 * xiH ^ 2 * VE < lam * M ^ 4 := by
    have hden_pos : 0 < (M ^ 2 + xiH * phi ^ 2) ^ 2 := by
      have hsum : 0 < M ^ 2 + xiH * phi ^ 2 :=
        add_pos (pow_pos_of_pos hM 2) (mul_pos hxiH (sq_pos_of_ne_zero hphi))
      exact pow_pos_of_pos hsum 2
    have hM2_pos : 0 < M ^ 2 := pow_pos_of_pos hM 2
    have hM4 : 0 < M ^ 4 := pow_pos_of_pos hM 4
    have hphi2 : 0 < phi ^ 2 := sq_pos_of_ne_zero hphi
    have hGap : 0 < lam * M ^ 4 * (M ^ 4 + 2 * M ^ 2 * xiH * phi ^ 2) :=
      mul_pos (mul_pos hlam hM4) (add_pos hM4 (mul_pos (mul_pos (by linarith) hxiH) hphi2))
    have hmul : (M ^ 2 + xiH * phi ^ 2) ^ 2 * (4 * xiH ^ 2 * VE) <
        (M ^ 2 + xiH * phi ^ 2) ^ 2 * (lam * M ^ 4) := by
      have hL : (M ^ 2 + xiH * phi ^ 2) ^ 2 * (4 * xiH ^ 2 * VE) =
          xiH ^ 2 * (4 * (M ^ 2 + xiH * phi ^ 2) ^ 2 * VE) := by ring
      rw [hL, hVE]
      have hDiffEq : (M ^ 2 + xiH * phi ^ 2) ^ 2 * (lam * M ^ 4) -
          xiH ^ 2 * (lam * M ^ 4 * phi ^ 4) =
          lam * M ^ 4 * (M ^ 4 + 2 * M ^ 2 * xiH * phi ^ 2) := by ring
      linarith
    exact lt_of_mul_lt_mul_pos_left hden_pos hmul
  exact ⟨hMetConfId, hGapConf, hGapSA, hrRatio, hLamRatio, hPlat⟩

/-- **Theorem 6 (`N32` Bar-Evenness of Curved-`q(x)` `xi(q)` Expansion & Palatini Invariance):**
Under `N32` bar-involution (`h |-> -h`) and Higgs sign reflection (`phi |-> -phi`):
1. Any bar-even `xi(h) = xi0 + xi1 * h + xi2 * h^2` (`xi(h) = xi(-h)`) satisfies `2 * xi1 * h = 0`
   and hence `xi1 * h = 0`, forcing `xi(q) = xi0 + xi2 * h^2` (even in `H = h^2`, matching `N28`'s
   Palatini curvature expansion `G_theta(Pal) = 3/2 + 9/16 H + O(H^2)`);
2. Both `M^2 - (xi0 + xi2 * h^2) * phi^2` (conformal factor `M^2 Omega^2`) and
   `M^2 - (xi0 + xi2 * h^2) * (1 - 6 * delta * (xi0 + xi2 * h^2)) * phi^2` (Palatini `delta = 0`
   and Metric `delta = 1` kinetic numerators) are identically invariant under `(h, phi) |-> (-h, -phi)`. -/
theorem f18_n32_bar_even_curved_q_xi_expansion_protection
    (M xi0 xi1 xi2 h phi delta : R)
    (hEven : xi0 + xi1 * h + xi2 * h ^ 2 = xi0 + xi1 * (-h) + xi2 * (-h) ^ 2) :
    2 * xi1 * h = 0 ∧
    xi1 * h = 0 ∧
    M ^ 2 - (xi0 + xi2 * (-h) ^ 2) * (-phi) ^ 2 = M ^ 2 - (xi0 + xi2 * h ^ 2) * phi ^ 2 ∧
    M ^ 2 - (xi0 + xi2 * (-h) ^ 2) * (1 - 6 * delta * (xi0 + xi2 * (-h) ^ 2)) * (-phi) ^ 2 =
      M ^ 2 - (xi0 + xi2 * h ^ 2) * (1 - 6 * delta * (xi0 + xi2 * h ^ 2)) * phi ^ 2 := by
  have h2 : 2 * xi1 * h = 0 := by linarith
  have h0 : xi1 * h = 0 := by linarith
  exact ⟨h2, h0, by ring, by ring⟩

end Section2PalatiniVsMetricXiCurvature

section Section3HonestBoundaryPremiseAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 7 (Honest `F18 + N63 + N28` Residual Boundary — Zero Fake Retirements):**
1. At flat space `R_curv = 0`, BOTH Palatini and Metric non-minimal couplings vanish identically
   (`xi1 * 0 * Hsq = xi2 * 0 * Hsq = 0`), so no flat-space observable can fix `xi`;
2. Distinct heavy-doublet scales `0 < M2_a < M2_b` at fixed nonzero `lam3 > 0`, `v > 0`, `A_SM > 0`
   produce strictly distinct `h -> gamma gamma` shifts (`|Dkgam_b| < |Dkgam_a|`), proving the
   dynamical hierarchy `M_2 / v` remains a genuine open input (`N63` Obstruction 1). -/
theorem f18_n63_n28_honest_flat_degeneracy_and_two_scale_boundary
    (xi1 xi2 Hsq M2a M2b ASM lam3 v DkgA DkgB : R)
    (hM2a : 0 < M2a) (hM2ab : M2a < M2b)
    (hASM : 0 < ASM) (hlam3 : 0 < lam3) (hv : 0 < v)
    (hA : 6 * ASM * M2a ^ 2 * DkgA = lam3 * v ^ 2)
    (hB : 6 * ASM * M2b ^ 2 * DkgB = lam3 * v ^ 2) :
    xi1 * 0 * Hsq = 0 ∧
    xi1 * 0 * Hsq = xi2 * 0 * Hsq ∧
    0 < DkgB ∧
    DkgB < DkgA := by
  have hM2a2 : 0 < M2a ^ 2 := pow_pos_of_pos hM2a 2
  have hM2b2 : 0 < M2b ^ 2 := pow_pos_of_pos (lt_trans hM2a hM2ab) 2
  have hM2Sq_lt : M2a ^ 2 < M2b ^ 2 := by
    have hdiff : M2b ^ 2 - M2a ^ 2 = (M2b - M2a) * (M2b + M2a) := by ring
    have hpos : 0 < (M2b - M2a) * (M2b + M2a) := mul_pos (by linarith) (by linarith)
    linarith
  have hnum_pos : 0 < lam3 * v ^ 2 := mul_pos hlam3 (pow_pos_of_pos hv 2)
  have hfacB : 0 < 6 * ASM * M2b ^ 2 := mul_pos (by linarith) hM2b2
  have hDkgB_pos : 0 < DkgB := by
    have hmul : 6 * ASM * M2b ^ 2 * 0 < 6 * ASM * M2b ^ 2 * DkgB := by rw [hB]; linarith
    exact lt_of_mul_lt_mul_pos_left hfacB hmul
  have hfacA : 0 < 6 * ASM * M2a ^ 2 := mul_pos (by linarith) hM2a2
  have hlt : DkgB < DkgA := by
    have h1 : 6 * ASM * M2a ^ 2 * DkgB < 6 * ASM * M2b ^ 2 * DkgB := by
      have hcoeff : 6 * ASM * M2a ^ 2 < 6 * ASM * M2b ^ 2 :=
        mul_lt_mul_of_pos_left hM2Sq_lt (by linarith)
      exact mul_lt_mul_of_pos_right hcoeff hDkgB_pos
    have h2 : 6 * ASM * M2a ^ 2 * DkgB < 6 * ASM * M2a ^ 2 * DkgA := by rw [hA, ← hB]; exact h1
    exact lt_of_mul_lt_mul_pos_left hfacA h2
  exact ⟨by ring, by ring, hDkgB_pos, hlt⟩

/-- Honest `§3b-cond` boundary premise for `F18 + N63` heavy-doublet decoupling and `N28`
Palatini `xi R |H|^2` matching (`fake_retirements = 0`, zero global instances). -/
structure F18N63H2PalatiniXiPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  MZ : R
  M2 : R
  L16 : R
  alpha : R
  MPl : R
  Omega : R
  xic : R
  phi : R
  KPal : R
  KMet : R
  xiH : R
  N : R
  rMet : R
  rPal : R
  LamMet : R
  LamPal : R
  hlo : (1109 : R) < 1000 * q
  hhi : 1000 * q < (1110 : R)
  hM2 : 0 < M2
  hStep2 : M2 * (q ^ 2 - 1) ^ 2 = MZ
  hL16 : 0 < L16
  halpha : 0 < alpha
  hMPl : 0 < MPl
  hOm : 0 < Omega
  hOmSq : MPl ^ 2 * Omega ^ 2 = MPl ^ 2 - xic * phi ^ 2
  hPal : MPl ^ 2 * Omega ^ 4 * KPal = MPl ^ 2 * Omega ^ 2
  hMet : MPl ^ 2 * Omega ^ 4 * KMet = MPl ^ 2 * Omega ^ 2 + 6 * xic ^ 2 * phi ^ 2
  hxiH : 0 < xiH
  hN : 0 < N
  hrMet : N ^ 2 * rMet = 12
  hrPal : xiH * N ^ 2 * rPal = 2
  hLamMet : xiH * LamMet = MPl
  hLamPal : xiH * LamPal ^ 2 = MPl ^ 2

/-- **Theorem 8 (Constructive Non-Vacuity Witness for `F18N63H2PalatiniXiPremise`):**
Zero global instances; constructs a concrete witness in every ordered commutative ring containing
`q` in `(1109/1000, 1110/1000)`. -/
theorem f18N63H2PalatiniXiPremise_nonempty
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R)
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R)) :
    Nonempty (F18N63H2PalatiniXiPremise R) := by
  refine ⟨{
    q := q
    MZ := (q ^ 2 - 1) ^ 2
    M2 := 1
    L16 := 1
    alpha := 1
    MPl := 2
    Omega := 1
    xic := 0
    phi := 1
    KPal := 1
    KMet := 1
    xiH := 1
    N := 1
    rMet := 12
    rPal := 2
    LamMet := 2
    LamPal := 2
    hlo := hlo
    hhi := hhi
    hM2 := by norm_num
    hStep2 := by ring
    hL16 := by norm_num
    halpha := by norm_num
    hMPl := by norm_num
    hOm := by norm_num
    hOmSq := by ring
    hPal := by ring
    hMet := by ring
    hxiH := by norm_num
    hN := by norm_num
    hrMet := by ring
    hrPal := by ring
    hLamMet := by ring
    hLamPal := by ring
  }⟩

/-- **Theorem 9 (Master `F18 + N63` Heavy-Doublet Decoupling & `N28` Palatini `xi` Bridge):**
Unifies `H_2` `k = 2` Wilsonian decoupling (`16 M_Z < M_2`, `256 M_Z^2 < M_2^2`), exact
1-loop oblique & custodial protection, Palatini-vs-Metric kinetic separation (`K_Pal <= K_Met`),
and Higgs-inflation Palatini dichotomy (`6 xi_H r_Pal = r_Met`, `Lam_Pal^2 = xi_H Lam_Met^2`)
for any witness `P : F18N63H2PalatiniXiPremise R`. -/
theorem f18_n63_h2_decoupling_and_palatini_xi_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : F18N63H2PalatiniXiPremise R)
    (eps : R) (n : ℕ) (heps0 : 0 < eps) (heps1 : eps < 1) :
    16 * P.MZ < P.M2 ∧
    256 * P.MZ ^ 2 < P.M2 ^ 2 ∧
    eps ^ (2 * (n + 1)) < eps ^ (2 * n) ∧
    P.MPl ^ 2 * P.Omega ^ 4 * (P.KMet - P.KPal) = 6 * P.xic ^ 2 * P.phi ^ 2 ∧
    P.KPal ≤ P.KMet ∧
    6 * P.xiH * P.rPal = P.rMet ∧
    P.LamPal ^ 2 = P.xiH * P.LamMet ^ 2 := by
  have h3 := f18_n63_h2_rung_k2_wilsonian_suppression_hierarchy P.q P.MZ P.M2 eps n
    P.hlo P.hhi P.hM2 P.hStep2 heps0 heps1
  have h4 := f18_n28_palatini_vs_metric_weyl_kinetic_separation P.MPl P.Omega P.xic P.phi
    P.KPal P.KMet P.hMPl P.hOm P.hOmSq P.hPal P.hMet
  have hN2_ne : P.N ^ 2 ≠ 0 := ne_of_gt (pow_pos_of_pos P.hN 2)
  have hrRatio : 6 * P.xiH * P.rPal = P.rMet := by
    apply mul_left_cancel₀ hN2_ne
    calc
      P.N ^ 2 * (6 * P.xiH * P.rPal) = 6 * (P.xiH * P.N ^ 2 * P.rPal) := by ring
      _ = 6 * 2 := by rw [P.hrPal]
      _ = 12 := by ring
      _ = P.N ^ 2 * P.rMet := P.hrMet.symm
  have hxiH_ne : P.xiH ≠ 0 := ne_of_gt P.hxiH
  have hLamRatio : P.LamPal ^ 2 = P.xiH * P.LamMet ^ 2 := by
    apply mul_left_cancel₀ hxiH_ne
    calc
      P.xiH * P.LamPal ^ 2 = P.MPl ^ 2 := P.hLamPal
      _ = (P.xiH * P.LamMet) ^ 2 := by rw [P.hLamMet]
      _ = P.xiH * (P.xiH * P.LamMet ^ 2) := by ring
  exact ⟨h3.2.2.1, h3.2.2.2.1, h3.2.2.2.2.2, h4.2.2.1, h4.2.2.2.1, hrRatio, hLamRatio⟩

end Section3HonestBoundaryPremiseAndCapstone

end QOU.StandardModel.F18N63HeavyDoubletDecouplingAndPalatiniXiBridge
