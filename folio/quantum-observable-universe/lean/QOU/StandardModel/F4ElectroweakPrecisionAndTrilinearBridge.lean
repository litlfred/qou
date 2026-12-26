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
# `F4` 1-Loop `δ_1 = h_0² / (6 π)`, Trilinear Higgs `λ_3` (`κ_λ`), Custodial `ρ_0 = 1` & Electroweak Precision (`m_W`, `Γ_Z`, `S, T, U`) Bridge

Pure ring-first Stage-`T2` algebraic formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms,
`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0 grind`, `fake_retirements = 0`) bridging
`F4`'s custodial Goldstone-triplet mass/quartic law (`m_H = [3]_q v / 6`, `λ_Pl = [3]_q² / 72`,
`δ_1 = h_0² / (6 π)`) to trilinear/quartic Higgs self-couplings (`λ_3, λ_4, κ_λ, κ_4`),
custodial `ρ_0 = 1` (`T_{tree} = 0`), Peskin–Takeuchi oblique `(S, T, U)` shifts, Sirlin `m_W`,
and the `Z`-boson total width `Γ_Z`:

1. **Part I (`F4` Unified `1/6 = 1/Tr_Φ(C_2^V)` Tree-to-1-Loop Bridge & Trilinear `λ_3` / Quartic `λ_4`):**
   - `f4_unified_six_tree_to_loop_proportionality`: Proves that the SAME custodial Casimir
     trace denominator `C_Φ = Tr_Φ(C_2^V) = 6` governs BOTH the tree-level quantum shift
     `(m_H^{(0)} - m_0) / v = h² / 6` and the 1-loop Bring–Goldstone shift `δ_1 = h² / (6 π)`,
     locking them by the exact single-circle proportionality `π v δ_1 = m_H^{(0)} - m_0`
     (`2 π m_0 δ_1 = m_H^{(0)} - m_0`), plus the exact cleared effective quartic shift
     `36 π² (λ_eff - λ_Pl) = λ_Pl h² (12 π + h²)`.
   - `f4_trilinear_and_quartic_self_coupling_identities`: Exact cleared SM & QOU `F4` identities
     for `λ_3 = 6 λ v = 3 m_H² / v` and `λ_4 = 6 λ = 3 m_H² / v²`: `12 λ_3^{(0)} = [3]_q² v`,
     `12 λ_4^{(0)} = [3]_q²`, `O(4)` excess `12 (λ_3^{(0)} - λ_3^{(cl)}) = h² (6 + h²) v`, and
     1-loop `δ_1` shift `432 π² λ_3^{(1)} = [3]_q² (6 π + h²)² v`.
   - `f4_dim6_qh_potential_six_to_one_lock`: Exact expansion of the unique custodial-preserving
     dimension-6 potential `V(H) = -μ² H†H + λ (H†H)² + c_6 (H†H)³` around the tadpole minimum
     `4 μ² = 4 λ v² + 3 c_6 v⁴`, proving `m_H² = 2 λ v² + 3 c_6 v⁴`, `λ_3 v - 3 m_H² = 6 c_6 v⁴`,
     `λ_4 v² - 3 m_H² = 36 c_6 v⁴`, and the exact universal **`6 : 1` lock `κ_4 - 1 = 6 (κ_λ - 1)`**
     (`c_6 = 0 ↔ κ_λ = 1 ↔ κ_4 = 1`).
   - `f4_kappa_lambda_candidate_strict_hierarchy`: Strict ordering across all five zero-fit `κ_λ`
     hypotheses (`9/[3]_q² < 1 < (1 + δ_1)² < [3]_q/3 < [3]_q²/9 < 1 + h²`) on `q > 1`, `h² < 3`,
     `π > 3`.

2. **Part II (Custodial `ρ_0 = 1` / Triplet No-Go, `m_W`–`M_Z`–`Δr`–`(S, T, U)` & Veltman/Higgs Screening):**
   - `f4_custodial_bidoublet_rho_zero_one_and_triplet_nogo`: Proves `M_W² = M_Z² c_W²` (`ρ_0 = 1`,
     `T_{tree} = 0`) identically for the custodial bidoublet `Φ = diag(v_1, v_2)`, and exact
     triplet defect `4 (M_Z² c_W² - M_W²) = 2 g_2² v_T²` (`ρ_0 = 1 ↔ v_T = 0`, `v_T ≠ 0 → ρ_0 < 1`).
   - `f4_ew_sirlin_f1_vev_and_oblique_dr_stu_bridge`: Couples `F1`'s `v_weak` (`A_0² = π α_0 v²`)
     to Sirlin's equation and proves the exact cleared Peskin–Takeuchi `Δr` shift
     `4 s_W⁴ dΔr_STU = α (2 s_W² S - 4 s_W² c_W² T - (c_W² - s_W²) U)` with certified signs
     (`T > 0, U > 0` raise `M_W`; `S > 0` lowers `M_W`).
   - `f4_veltman_top_rho_and_m_h_screening_signs`: Proves strict positivity and quadratic `m_t`
     monotonicity of `16 π² v² Δρ_t = 3 m_t²`, plus the exact Higgs logarithmic screening law
     `48 π (c_W² - s_W²) dMW2_H = -11 α L_H` (`L_H > 0` strictly lowers `M_W`).
   - `f4_ew_precision_noncircular_qou_mz_mw_consistency`: Proves non-circular algebraic closure
     of `(M_Z², M_W²)` purely from `(α_0, v, c_W, Δr)` without external `M_Z`.

3. **Part III (`Z`-Boson Width Polynomial `W_tot(s)`, Exact `s = 3/8` Minimum & `Γ_ν / Γ_ℓ ≤ 2` Law):**
   - `f4_z_boson_width_polynomial_and_three_eighths_minimum`: Proves `W_tot(s) = 6 (160 s² - 120 s + 63)`
     obeys `80 W_tot(s) = 1200 (8 s - 3)² + 19440 > 0`, achieving its **unique global minimum at
     `F5`/`N34`'s UV unification angle `s = 3/8`**, and is strictly antitone on `[0, 3/8]`.
   - `f4_z_width_n_nu_step_and_neutrino_lepton_ceiling`: Proves constant `N_ν` step `+18` and
     the exact universal ceiling `2 (8 s² - 4 s + 1) = 1 + (4 s - 1)² ≥ 1` (`Γ_ν / Γ_ℓ ≤ 2`,
     equality iff `s = 1/4`).

4. **Part IV (Honest `§3b-cond` Separation of Tree Custodial Algebra from 1-Loop Continuum Matching):**
   - `F4ElectroweakPrecisionContinuumPremise` (`0` global instances, `fake_retirements = 0`),
     `f4_ew_precision_and_trilinear_conditional_capstone`, and `f4_ew_precision_nonvacuity_witness_int`.
-/

namespace QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge

/-! ## Basic Ring-First Definitions (`[CommRing R]`) -/

section BasicDefs

variable {R : Type*} [CommRing R]

/-- Balanced skein parameter `h = q - q⁻¹`. -/
def hParam (q qi : R) : R := q - qi

/-- Spin-1 Goldstone-triplet quantum dimension `[3]_q = q² + 1 + q⁻²`. -/
def q3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Custodial `SU(2)_V` Casimir trace on `Φ = V_0 ⊕ V_1`: `Tr_Φ(C_2^V) = 1·0 + 3·2 = 6`. -/
def trPhiCasimir : R := 6

/-- Cleared 3-neutrino tree `Z`-width weight `36 ∑_{3ν} (g_V² + g_A²) = 54`. -/
def zWidthNu : R := 54

/-- Cleared 3-charged-lepton tree `Z`-width weight `36 ∑_{3ℓ} (g_V² + g_A²) = 432 s² - 216 s + 54`. -/
def zWidthLep (s : R) : R := 432 * s ^ 2 - 216 * s + 54

/-- Cleared 5-flavour quark (`u, c, d, s, b`) tree `Z`-width weight `528 s² - 504 s + 270`. -/
def zWidthHad (s : R) : R := 528 * s ^ 2 - 504 * s + 270

/-- Cleared total 5-flavour + 3-lepton + 3-neutrino tree `Z`-width weight
`W_tot(s) = 960 s² - 720 s + 378 = 6 (160 s² - 120 s + 63)`. -/
def zWidthTot (s : R) : R := zWidthNu + zWidthLep s + zWidthHad s

/-- Cleared total tree `Z`-width weight for arbitrary neutrino count `nNu : R`. -/
def zWidthTotWithNnu (nNu s : R) : R := 18 * nNu + zWidthLep s + zWidthHad s

end BasicDefs

/-! ## Part I: Unified `1/6 = 1/Tr_Φ(C_2^V)` Tree-to-1-Loop Bridge & Trilinear/Quartic Higgs `λ_3, λ_4` -/

section PartI_F4LoopAndTrilinear

/-- **Theorem 1 (Unified `1/6 = 1/Tr_Φ(C_2^V)` Tree-to-1-Loop Proportionality & Effective Quartic):**
Over every `[CommRing R]` with `q * qi = 1`, `2 m_0 = v`, `6 m_H0 = [3]_q v`, `6 π δ_1 = h²`,
`m_H1 = m_H0 * (1 + δ_1)`, `72 λ_Pl = [3]_q²`, and `72 λ_eff = [3]_q² * (1 + δ_1)²`:
1. `6 (m_H0 - m_0) = h² v = ([3]_q - 3) v`;
2. `π * v * δ_1 = m_H0 - m_0` and `2 * π * m_0 * δ_1 = m_H0 - m_0` (exact single-circle
   `1/(2π)` proportionality tying `F4`'s tree shift and 1-loop `δ_1 = h²/(6π)` to the SAME
   custodial Casimir trace `Tr_Φ(C_2^V) = 6`);
3. `36 * π * m_H1 = (3 + h²) * (6 * π + h²) * v`;
4. `36 * π² * (λ_eff - λ_Pl) = λ_Pl * h² * (12 * π + h²)`. -/
theorem f4_unified_six_tree_to_loop_proportionality
    {R : Type*} [CommRing R]
    (q qi piVal v m0 mH0 mH1 delta1 lamPl lamEff : R)
    (hq : q * qi = 1)
    (hm0 : 2 * m0 = v)
    (hmH0 : 6 * mH0 = q3 q qi * v)
    (hd1 : 6 * piVal * delta1 = (hParam q qi) ^ 2)
    (hmH1 : mH1 = mH0 * (1 + delta1))
    (hlPl : 72 * lamPl = (q3 q qi) ^ 2)
    (hlEff : 72 * lamEff = (q3 q qi) ^ 2 * (1 + delta1) ^ 2) :
    (6 * (mH0 - m0) = (hParam q qi) ^ 2 * v) ∧
    (6 * (piVal * v * delta1) = 6 * (mH0 - m0)) ∧
    (6 * (2 * piVal * m0 * delta1) = 6 * (mH0 - m0)) ∧
    (36 * piVal * mH1 = (3 + (hParam q qi) ^ 2) * (6 * piVal + (hParam q qi) ^ 2) * v) ∧
    (72 * (36 * piVal ^ 2 * (lamEff - lamPl)) =
      72 * (lamPl * (hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2))) := by
  have h3 : q3 q qi = 3 + (hParam q qi) ^ 2 := by
    unfold q3 hParam; linear_combination 2 * hq
  have hdiff : 6 * (mH0 - m0) = (hParam q qi) ^ 2 * v := by
    linear_combination hmH0 - 3 * hm0 + v * h3
  refine ⟨hdiff, ?_, ?_, ?_, ?_⟩
  · linear_combination v * hd1 - hdiff
  · linear_combination (6 * piVal * delta1) * hm0 + v * hd1 - hdiff
  · calc
      36 * piVal * mH1 = (6 * mH0) * (6 * piVal + 6 * piVal * delta1) := by rw [hmH1]; ring
      _ = (q3 q qi * v) * (6 * piVal + (hParam q qi) ^ 2) := by rw [hmH0, hd1]
      _ = ((3 + (hParam q qi) ^ 2) * v) * (6 * piVal + (hParam q qi) ^ 2) := by rw [h3]
      _ = (3 + (hParam q qi) ^ 2) * (6 * piVal + (hParam q qi) ^ 2) * v := by ring
  · calc
      72 * (36 * piVal ^ 2 * (lamEff - lamPl))
        = 36 * piVal ^ 2 * (72 * lamEff - 72 * lamPl) := by ring
      _ = 36 * piVal ^ 2 * ((q3 q qi) ^ 2 * (1 + delta1) ^ 2 - (q3 q qi) ^ 2) := by
          rw [hlEff, hlPl]
      _ = (q3 q qi) ^ 2 * ((6 * piVal * delta1) * (12 * piVal + 6 * piVal * delta1)) := by ring
      _ = (72 * lamPl) * ((hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2)) := by
          rw [← hlPl, hd1]
      _ = 72 * (lamPl * (hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2)) := by ring

/-- **Theorem 2 (Exact Trilinear `λ_3` & Quartic `λ_4` Higgs Self-Coupling Identities):**
Over every `[CommRing R]` with `q * qi = 1`:
1. Universal SM tree-level Higgs potential (`m_H² = 2 λ v²`, `λ_3 = 6 λ v`, `λ_4 = 6 λ`):
   `λ_3 v = 3 m_H²`, `λ_4 v² = 3 m_H²`, `λ_3 = λ_4 v`, `λ_3² = 3 λ_4 m_H²`;
2. QOU `F4` tree Plancherel specialization (`72 λ_Pl = [3]_q²`, `λ_3^{(0)} = 6 λ_Pl v`,
   `λ_4^{(0)} = 6 λ_Pl`, classical `O(4)` point `4 λ_3^{(cl)} = 3 v`, `4 λ_4^{(cl)} = 3`):
   `12 λ_3^{(0)} = [3]_q² v = (9 + 6 h² + h⁴) v`, `12 λ_4^{(0)} = [3]_q² = 9 + 6 h² + h⁴`,
   and exact `q`-deformation excess `12 (λ_3^{(0)} - λ_3^{(cl)}) = h² (6 + h²) v`;
3. Including 1-loop Bring–Goldstone `δ_1` (`6 π δ_1 = h²`, `λ_3^{(1)} = λ_3^{(0)} (1 + δ_1)²`):
   `432 π² λ_3^{(1)} = [3]_q² (6 π + h²)² v` and
   `36 π² (λ_3^{(1)} - λ_3^{(0)}) = λ_3^{(0)} h² (12 π + h²)`. -/
theorem f4_trilinear_and_quartic_self_coupling_identities
    {R : Type*} [CommRing R]
    (q qi piVal v mH lam lam3 lam4 lamPl lam3Pl lam4Pl lam3Cl delta1 lam3BG : R)
    (hq : q * qi = 1)
    (hmH : mH ^ 2 = 2 * lam * v ^ 2)
    (hl3 : lam3 = 6 * lam * v)
    (hl4 : lam4 = 6 * lam)
    (hlPl : 72 * lamPl = (q3 q qi) ^ 2)
    (hl3Pl : lam3Pl = 6 * lamPl * v)
    (hl4Pl : lam4Pl = 6 * lamPl)
    (hl3Cl : 4 * lam3Cl = 3 * v)
    (hd1 : 6 * piVal * delta1 = (hParam q qi) ^ 2)
    (hl3BG : lam3BG = lam3Pl * (1 + delta1) ^ 2) :
    (lam3 * v = 3 * mH ^ 2 ∧ lam4 * v ^ 2 = 3 * mH ^ 2 ∧
      lam3 = lam4 * v ∧ lam3 ^ 2 = 3 * lam4 * mH ^ 2) ∧
    (12 * lam3Pl = (q3 q qi) ^ 2 * v ∧
      12 * lam4Pl = (q3 q qi) ^ 2 ∧
      12 * (lam3Pl - lam3Cl) = (hParam q qi) ^ 2 * (6 + (hParam q qi) ^ 2) * v) ∧
    (432 * piVal ^ 2 * lam3BG = (q3 q qi) ^ 2 * (6 * piVal + (hParam q qi) ^ 2) ^ 2 * v ∧
      36 * piVal ^ 2 * (lam3BG - lam3Pl) =
        lam3Pl * (hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2)) := by
  have h3 : q3 q qi = 3 + (hParam q qi) ^ 2 := by
    unfold q3 hParam; linear_combination 2 * hq
  have h12l3 : 12 * lam3Pl = (q3 q qi) ^ 2 * v := by
    linear_combination 12 * hl3Pl + v * hlPl
  have h12l4 : 12 * lam4Pl = (q3 q qi) ^ 2 := by
    linear_combination 12 * hl4Pl + hlPl
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨h12l3, h12l4, ?_⟩, ⟨?_, ?_⟩⟩
  · linear_combination v * hl3 - 3 * hmH
  · linear_combination v ^ 2 * hl4 - 3 * hmH
  · linear_combination hl3 - v * hl4
  · rw [hl3, hl4, hmH]; ring
  · calc
      12 * (lam3Pl - lam3Cl) = 12 * lam3Pl - 3 * (4 * lam3Cl) := by ring
      _ = (q3 q qi) ^ 2 * v - 3 * (3 * v) := by rw [h12l3, hl3Cl]
      _ = (3 + (hParam q qi) ^ 2) ^ 2 * v - 9 * v := by rw [h3]; ring
      _ = (hParam q qi) ^ 2 * (6 + (hParam q qi) ^ 2) * v := by ring
  · calc
      432 * piVal ^ 2 * lam3BG = (12 * lam3Pl) * (6 * piVal + 6 * piVal * delta1) ^ 2 := by
        rw [hl3BG]; ring
      _ = ((q3 q qi) ^ 2 * v) * (6 * piVal + (hParam q qi) ^ 2) ^ 2 := by rw [h12l3, hd1]
      _ = (q3 q qi) ^ 2 * (6 * piVal + (hParam q qi) ^ 2) ^ 2 * v := by ring
  · calc
      36 * piVal ^ 2 * (lam3BG - lam3Pl)
        = lam3Pl * ((6 * piVal * delta1) * (12 * piVal + 6 * piVal * delta1)) := by
          rw [hl3BG]; ring
      _ = lam3Pl * (hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2) := by rw [hd1]; ring

/-- **Theorem 3 (Dimension-6 Custodial `Q_H = (H†H)³` Exact `6 : 1` Quartic-to-Trilinear Lock):**
Expanding the custodial-preserving dimension-6 Higgs potential
`V(H) = -μ² (H†H) + λ (H†H)² + c_6 (H†H)³` (`c_6 = c_H / Λ²`) around `H†H = (v + h)² / 2`
at the tadpole minimum `4 μ² = 4 λ v² + 3 c_6 v⁴`:
1. Exact mass, trilinear, and quartic formulas:
   `m_H² = 2 λ v² + 3 c_6 v⁴`, `λ_3 = 6 λ v + 15 c_6 v³`, `λ_4 = 6 λ + 45 c_6 v²`;
2. Exact SM deviations: `λ_3 v - 3 m_H² = 6 c_6 v⁴` and `λ_4 v² - 3 m_H² = 36 c_6 v⁴`;
3. **Exact universal `6 : 1` lock**: `λ_4 v² - 3 m_H² = 6 (λ_3 v - 3 m_H²)`;
4. Over any `[LinearOrder R] [IsStrictOrderedRing R]` with `m_H ≠ 0` and `v ≠ 0`:
   defining `κ_λ, κ_4` via `3 m_H² κ_λ = λ_3 v` and `3 m_H² κ_4 = λ_4 v²`,
   `κ_4 - 1 = 6 (κ_λ - 1)` AND `(c_6 = 0 ↔ κ_λ = 1) ∧ (κ_λ = 1 ↔ κ_4 = 1)`
   (plus `0 < c_6 ↔ 1 < κ_λ`!). -/
theorem f4_dim6_qh_potential_six_to_one_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (v lam c6 mH lam3 lam4 kapLam kap4 : R)
    (hmH2 : mH ^ 2 = 2 * lam * v ^ 2 + 3 * c6 * v ^ 4)
    (hl3 : lam3 = 6 * lam * v + 15 * c6 * v ^ 3)
    (hl4 : lam4 = 6 * lam + 45 * c6 * v ^ 2)
    (hkL : 3 * mH ^ 2 * kapLam = lam3 * v)
    (hk4 : 3 * mH ^ 2 * kap4 = lam4 * v ^ 2)
    (hmHne : mH ≠ 0) (hvne : v ≠ 0) :
    (lam3 * v - 3 * mH ^ 2 = 6 * c6 * v ^ 4) ∧
    (lam4 * v ^ 2 - 3 * mH ^ 2 = 36 * c6 * v ^ 4) ∧
    (lam4 * v ^ 2 - 3 * mH ^ 2 = 6 * (lam3 * v - 3 * mH ^ 2)) ∧
    (kap4 - 1 = 6 * (kapLam - 1)) ∧
    ((c6 = 0 ↔ kapLam = 1) ∧ (kapLam = 1 ↔ kap4 = 1) ∧ (0 < c6 ↔ 1 < kapLam)) := by
  have hd3 : lam3 * v - 3 * mH ^ 2 = 6 * c6 * v ^ 4 := by
    linear_combination v * hl3 - 3 * hmH2
  have hd4 : lam4 * v ^ 2 - 3 * mH ^ 2 = 36 * c6 * v ^ 4 := by
    linear_combination v ^ 2 * hl4 - 3 * hmH2
  have h61 : lam4 * v ^ 2 - 3 * mH ^ 2 = 6 * (lam3 * v - 3 * mH ^ 2) := by
    linear_combination hd4 - 6 * hd3
  have hmH2pos : (0 : R) < mH ^ 2 := sq_pos_of_ne_zero hmHne
  have h3mH2pos : (0 : R) < 3 * mH ^ 2 := by linarith only [hmH2pos]
  have hv4pos : (0 : R) < v ^ 4 := by
    have hv2 : (0 : R) < v ^ 2 := sq_pos_of_ne_zero hvne
    have hv4eq : v ^ 4 = (v ^ 2) ^ 2 := by ring
    rw [hv4eq]; exact sq_pos_of_pos hv2
  have h6v4pos : (0 : R) < 6 * v ^ 4 := by linarith only [hv4pos]
  have hk_mul : 3 * mH ^ 2 * ((kap4 - 1) - 6 * (kapLam - 1)) = 0 := by
    linear_combination hk4 - 6 * hkL + h61
  have hk_eq : kap4 - 1 = 6 * (kapLam - 1) := by
    have h0 : (kap4 - 1) - 6 * (kapLam - 1) = 0 := by
      rcases lt_trichotomy ((kap4 - 1) - 6 * (kapLam - 1)) 0 with hlt | heq | hgt
      · exfalso; have := mul_neg_of_pos_of_neg h3mH2pos hlt; linarith only [hk_mul, this]
      · exact heq
      · exfalso; have := mul_pos h3mH2pos hgt; linarith only [hk_mul, this]
    linarith only [h0]
  have hkc : 3 * mH ^ 2 * (kapLam - 1) = 6 * v ^ 4 * c6 := by
    linear_combination hkL + hd3
  refine ⟨hd3, hd4, h61, hk_eq, ?_, ?_, ?_⟩
  · constructor
    · intro hc0
      have h0 : 3 * mH ^ 2 * (kapLam - 1) = 0 := by rw [hc0] at hkc; linarith only [hkc]
      rcases lt_trichotomy (kapLam - 1) 0 with hlt | heq | hgt
      · exfalso; have := mul_neg_of_pos_of_neg h3mH2pos hlt; linarith only [h0, this]
      · linarith only [heq]
      · exfalso; have := mul_pos h3mH2pos hgt; linarith only [h0, this]
    · intro hk1
      have h0 : 6 * v ^ 4 * c6 = 0 := by
        have : kapLam - 1 = 0 := by linarith only [hk1]
        rw [this] at hkc; linarith only [hkc]
      rcases lt_trichotomy c6 0 with hlt | heq | hgt
      · exfalso; have := mul_neg_of_pos_of_neg h6v4pos hlt; linarith only [h0, this]
      · exact heq
      · exfalso; have := mul_pos h6v4pos hgt; linarith only [h0, this]
  · constructor
    · intro hk1; linarith only [hk_eq, hk1]
    · intro hk41; linarith only [hk_eq, hk41]
  · constructor
    · intro hcpos
      have hrhs : (0 : R) < 6 * v ^ 4 * c6 := mul_pos h6v4pos hcpos
      rcases lt_or_ge 0 (kapLam - 1) with hpos | hle
      · linarith only [hpos]
      · exfalso
        have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h3mH2pos) hle
        linarith only [hkc, hrhs, this]
    · intro hkgt
      have hlhs : (0 : R) < 3 * mH ^ 2 * (kapLam - 1) := mul_pos h3mH2pos (by linarith only [hkgt])
      rcases lt_or_ge 0 c6 with hpos | hle
      · exact hpos
      · exfalso
        have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h6v4pos) hle
        linarith only [hkc, hlhs, this]

/-- **Theorem 4 (Strict Ordering of All Five Zero-Fit `κ_λ` Trilinear Candidates):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1`, `1 < q`,
`h² < 3` (covering the entire physical QOU regime `q_0 ≈ 1.11`, `h_0² ≈ 0.0437`), and `3 < π`,
clearing denominators by `36 π²` gives the strict five-way hierarchy:
- `κ_λ^{(cl/Pl)} < 1` (classical `O(4)` below `F4`),
- `1 = κ_λ^{(QOU, d=4)} < (1 + δ_1)²` (1-loop Bring–Goldstone shift),
- `(1 + δ_1)² < μ_{V_1} = [3]_q / 3` (linear Goldstone-triplet shift),
- `μ_{V_1} < μ_{V_1}² = [3]_q² / 9` (squared Goldstone-triplet shift),
- `μ_{V_1}² < 1 + h²` (direct `O(h²)` skein shift). -/
theorem f4_kappa_lambda_candidate_strict_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi piVal : R) (hq : q * qi = 1) (hgt : 1 < q)
    (hh2lt : (hParam q qi) ^ 2 < 3) (hpi : 3 < piVal) :
    let h2 := (hParam q qi) ^ 2
    let kSM : R := 36 * piVal ^ 2
    let kBG : R := (6 * piVal + h2) ^ 2
    let kMu1 : R := 12 * piVal ^ 2 * q3 q qi
    let kMu2 : R := 4 * piVal ^ 2 * (q3 q qi) ^ 2
    let kH2 : R := 36 * piVal ^ 2 * (1 + h2)
    (9 < (q3 q qi) ^ 2) ∧
    (kSM < kBG ∧ kBG < kMu1 ∧ kMu1 < kMu2 ∧ kMu2 < kH2) := by
  have hqpos : (0 : R) < q := by linarith only [hgt]
  have hqipos : (0 : R) < qi := by
    by_contra hle
    have h0 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hqpos) (le_of_not_gt hle)
    linarith only [hq, h0]
  have hqilt : qi < 1 := by
    by_contra hge
    have h1 : 1 ≤ qi := le_of_not_gt hge
    have hmul : 1 < q * qi := by
      have := mul_lt_mul_of_pos_right hgt hqipos
      linarith only [this, h1]
    linarith only [hq, hmul]
  have hhpos : (0 : R) < hParam q qi := by unfold hParam; linarith only [hgt, hqilt]
  have hh2 : (0 : R) < (hParam q qi) ^ 2 := sq_pos_of_pos hhpos
  have h3 : q3 q qi = 3 + (hParam q qi) ^ 2 := by
    unfold q3 hParam; linear_combination 2 * hq
  have hpipos : (0 : R) < piVal := by linarith only [hpi]
  have hpi2 : (9 : R) < piVal ^ 2 := by
    have h1 : (3 : R) * 3 < piVal * piVal :=
      mul_lt_mul hpi (le_of_lt hpi) (by norm_num) (le_of_lt hpipos)
    have h2 : piVal ^ 2 = piVal * piVal := sq _
    linarith only [h1, h2]
  have hpi_sub : (2 : R) < piVal - 1 := by linarith only [hpi]
  have hpi_prod : (6 : R) < piVal * (piVal - 1) := by
    have h1 : (3 : R) * 2 < piVal * (piVal - 1) :=
      mul_lt_mul hpi (le_of_lt hpi_sub) (by norm_num) (le_of_lt hpipos)
    linarith only [h1]
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- 9 < [3]_q^2
    have hd : (q3 q qi) ^ 2 - 9 = (hParam q qi) ^ 2 * (6 + (hParam q qi) ^ 2) := by
      rw [h3]; ring
    have hp : (0 : R) < (hParam q qi) ^ 2 * (6 + (hParam q qi) ^ 2) := by positivity
    linarith only [hd, hp]
  · -- kSM < kBG
    have hd : (6 * piVal + (hParam q qi) ^ 2) ^ 2 - 36 * piVal ^ 2 =
        (hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2) := by ring
    have hp : (0 : R) < (hParam q qi) ^ 2 * (12 * piVal + (hParam q qi) ^ 2) := by positivity
    linarith only [hd, hp]
  · -- kBG < kMu1: 12 π² (3 + h²) - (6π + h²)² = h² (12 π (π - 1) - h²) > 0
    have hd : 12 * piVal ^ 2 * q3 q qi - (6 * piVal + (hParam q qi) ^ 2) ^ 2 =
        (hParam q qi) ^ 2 * (12 * (piVal * (piVal - 1)) - (hParam q qi) ^ 2) := by
      rw [h3]; ring
    have hinner : (0 : R) < 12 * (piVal * (piVal - 1)) - (hParam q qi) ^ 2 := by
      linarith only [hpi_prod, hh2lt]
    have hp : (0 : R) < (hParam q qi) ^ 2 * (12 * (piVal * (piVal - 1)) - (hParam q qi) ^ 2) :=
      mul_pos hh2 hinner
    linarith only [hd, hp]
  · -- kMu1 < kMu2: 4 π² [3]_q ([3]_q - 3) = 4 π² [3]_q h² > 0
    have hd : 4 * piVal ^ 2 * (q3 q qi) ^ 2 - 12 * piVal ^ 2 * q3 q qi =
        4 * piVal ^ 2 * (3 + (hParam q qi) ^ 2) * (hParam q qi) ^ 2 := by
      rw [h3]; ring
    have hp : (0 : R) < 4 * piVal ^ 2 * (3 + (hParam q qi) ^ 2) * (hParam q qi) ^ 2 := by positivity
    linarith only [hd, hp]
  · -- kMu2 < kH2: 36 π² (1 + h²) - 4 π² (3 + h²)² = 4 π² h² (3 - h²) > 0
    have hd : 36 * piVal ^ 2 * (1 + (hParam q qi) ^ 2) - 4 * piVal ^ 2 * (q3 q qi) ^ 2 =
        4 * piVal ^ 2 * (hParam q qi) ^ 2 * (3 - (hParam q qi) ^ 2) := by
      rw [h3]; ring
    have h3sub : (0 : R) < 3 - (hParam q qi) ^ 2 := by linarith only [hh2lt]
    have hp : (0 : R) < 4 * piVal ^ 2 * (hParam q qi) ^ 2 * (3 - (hParam q qi) ^ 2) := by positivity
    linarith only [hd, hp]

end PartI_F4LoopAndTrilinear

/-! ## Part II: Custodial `ρ_0 = 1`, Triplet No-Go, Sirlin–Oblique `(S, T, U)` & Top/Higgs Screening -/

section PartII_CustodialRhoAndObliqueSTU

/-- **Theorem 5 (Custodial Bidoublet `ρ_0 = 1` (`T_{tree} = 0`) & Triplet-VEV No-Go):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. For the custodial `SU(2)_L × SU(2)_R` bidoublet `Φ = diag(v_1, v_2)` (`v² = v_1² + v_2²`,
   `4 M_W² = g_2² v²`, `4 M_Z² = (g_2² + g_1²) v²`, `(g_2² + g_1²) c_W² = g_2²`),
   `M_W² = M_Z² c_W²` (`ρ_0 = 1`, `T_{tree} = 0`) holds identically for ALL `(v_1, v_2)`!
2. Adding a `Y = 1` `SU(2)_L` triplet VEV `v_T` (`4 M_W² = g_2² (v² + 2 v_T²)`,
   `4 M_Z² = (g_2² + g_1²)(v² + 4 v_T²)`) gives the exact cleared defect
   `4 (M_Z² c_W² - M_W²) = 2 g_2² v_T²`.
3. Whenever `g_2 ≠ 0`: `M_W² = M_Z² c_W² ↔ v_T = 0`, and `v_T ≠ 0 → M_W² < M_Z² c_W²`
   (`ρ_0 < 1`, `T_{tree} < 0` strictly). -/
theorem f4_custodial_bidoublet_rho_zero_one_and_triplet_nogo
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (g1 g2 cW2 v1 v2 vT MW2 MZ2 MW2T MZ2T : R)
    (hcW : (g2 ^ 2 + g1 ^ 2) * cW2 = g2 ^ 2)
    (hMW_bi : 4 * MW2 = g2 ^ 2 * (v1 ^ 2 + v2 ^ 2))
    (hMZ_bi : 4 * MZ2 = (g2 ^ 2 + g1 ^ 2) * (v1 ^ 2 + v2 ^ 2))
    (hMW_tr : 4 * MW2T = g2 ^ 2 * (v1 ^ 2 + v2 ^ 2 + 2 * vT ^ 2))
    (hMZ_tr : 4 * MZ2T = (g2 ^ 2 + g1 ^ 2) * (v1 ^ 2 + v2 ^ 2 + 4 * vT ^ 2))
    (hg2ne : g2 ≠ 0) :
    (4 * (MZ2 * cW2 - MW2) = 0 ∧ MW2 = MZ2 * cW2) ∧
    (4 * (MZ2T * cW2 - MW2T) = 2 * g2 ^ 2 * vT ^ 2) ∧
    (MW2T = MZ2T * cW2 ↔ vT = 0) ∧
    (vT ≠ 0 → MW2T < MZ2T * cW2) := by
  have hbi : 4 * (MZ2 * cW2 - MW2) = 0 := by
    linear_combination cW2 * hMZ_bi - hMW_bi + (v1 ^ 2 + v2 ^ 2) * hcW
  have hbi_eq : MW2 = MZ2 * cW2 := by linarith only [hbi]
  have htr : 4 * (MZ2T * cW2 - MW2T) = 2 * g2 ^ 2 * vT ^ 2 := by
    linear_combination cW2 * hMZ_tr - hMW_tr + (v1 ^ 2 + v2 ^ 2 + 4 * vT ^ 2) * hcW
  have hg2sq : (0 : R) < g2 ^ 2 := sq_pos_of_ne_zero hg2ne
  have h2g2sq : (0 : R) < 2 * g2 ^ 2 := by linarith only [hg2sq]
  refine ⟨⟨hbi, hbi_eq⟩, htr, ?_, ?_⟩
  · constructor
    · intro heq
      have h0 : 2 * g2 ^ 2 * vT ^ 2 = 0 := by
        have : MZ2T * cW2 - MW2T = 0 := by linarith only [heq]
        rw [this] at htr; linarith only [htr]
      by_contra hvne
      have hvsq : (0 : R) < vT ^ 2 := sq_pos_of_ne_zero hvne
      have hp : (0 : R) < 2 * g2 ^ 2 * vT ^ 2 := mul_pos h2g2sq hvsq
      linarith only [h0, hp]
    · intro hv0
      rw [hv0] at htr
      linarith only [htr]
  · intro hvne
    have hvsq : (0 : R) < vT ^ 2 := sq_pos_of_ne_zero hvne
    have hp : (0 : R) < 2 * g2 ^ 2 * vT ^ 2 := mul_pos h2g2sq hvsq
    linarith only [htr, hp]

/-- **Theorem 6 (Exact `F1`-VEV Sirlin Master Relation & Peskin–Takeuchi `Δr`–`(S, T, U)` Bridge):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Coupling `F1`'s `v_weak` (`A_0² = π α_0 v²`, from `A_0² = π α_0 / (√2 G_F)` and `√2 G_F v² = 1`)
   to Sirlin's on-shell equation `M_W² (M_Z² - M_W²) (1 - Δr) = A_0² M_Z²` gives
   `M_W² (M_Z² - M_W²) (1 - Δr) = π α_0 v² M_Z²`;
2. From the linearized Sirlin–Peskin–Takeuchi pair
   `(c_W² - s_W²) dMW2_rel = -s_W² dΔr_STU` and
   `4 s_W² (c_W² - s_W²) dMW2_rel = α (-2 s_W² S + 4 s_W² c_W² T + (c_W² - s_W²) U)`,
   proves the exact cleared `Δr` oblique identity:
   `4 s_W⁴ dΔr_STU = α (2 s_W² S - 4 s_W² c_W² T - (c_W² - s_W²) U)`;
3. For `0 < s_W²`, `2 s_W² < 1` (`c_W² + s_W² = 1`), `0 < α`:
   - `(S = 0 ∧ U = 0 ∧ 0 < T) → dΔr_STU < 0 ∧ 0 < dMW2_rel` (top Veltman `T > 0` raises `M_W`);
   - `(T = 0 ∧ U = 0 ∧ 0 < S) → 0 < dΔr_STU ∧ dMW2_rel < 0` (positive `S > 0` lowers `M_W`);
   - `(S = 0 ∧ T = 0 ∧ 0 < U) → dΔr_STU < 0 ∧ 0 < dMW2_rel` (positive `U > 0` raises `M_W`). -/
theorem f4_ew_sirlin_f1_vev_and_oblique_dr_stu_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (piVal alpha0 v A0sq MW2 MZ2 dr sW2 cW2 S T U dMW2rel dDrSTU : R)
    (hA0 : A0sq = piVal * alpha0 * v ^ 2)
    (hSir : MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2)
    (hsum : cW2 + sW2 = 1)
    (hspos : 0 < sW2) (hshi : 2 * sW2 < 1) (hal : 0 < alpha0)
    (hlin : (cW2 - sW2) * dMW2rel = -sW2 * dDrSTU)
    (hPT : 4 * sW2 * (cW2 - sW2) * dMW2rel =
      alpha0 * (-2 * sW2 * S + 4 * sW2 * cW2 * T + (cW2 - sW2) * U)) :
    (MW2 * (MZ2 - MW2) * (1 - dr) = piVal * alpha0 * v ^ 2 * MZ2) ∧
    (4 * sW2 ^ 2 * dDrSTU =
      alpha0 * (2 * sW2 * S - 4 * sW2 * cW2 * T - (cW2 - sW2) * U)) ∧
    ((S = 0 → U = 0 → 0 < T → dDrSTU < 0 ∧ 0 < dMW2rel) ∧
     (T = 0 → U = 0 → 0 < S → 0 < dDrSTU ∧ dMW2rel < 0) ∧
     (S = 0 → T = 0 → 0 < U → dDrSTU < 0 ∧ 0 < dMW2rel)) := by
  have hF1Sir : MW2 * (MZ2 - MW2) * (1 - dr) = piVal * alpha0 * v ^ 2 * MZ2 := by
    linear_combination hSir + MZ2 * hA0
  have hdr_eq : 4 * sW2 ^ 2 * dDrSTU =
      alpha0 * (2 * sW2 * S - 4 * sW2 * cW2 * T - (cW2 - sW2) * U) := by
    linear_combination 4 * sW2 * hlin - hPT
  have hcpos : (0 : R) < cW2 := by linarith only [hsum, hshi]
  have hcspos : (0 : R) < cW2 - sW2 := by linarith only [hsum, hshi]
  have h4s2 : (0 : R) < 4 * sW2 ^ 2 := by
    have : (0 : R) < sW2 ^ 2 := sq_pos_of_pos hspos
    linarith only [this]
  have h4scs : (0 : R) < 4 * sW2 * (cW2 - sW2) := by
    have := mul_pos hspos hcspos
    linarith only [this]
  refine ⟨hF1Sir, hdr_eq, ?_, ?_, ?_⟩
  · intro hS hU hT
    rw [hS, hU] at hdr_eq hPT
    have hrhs_dr : alpha0 * (2 * sW2 * 0 - 4 * sW2 * cW2 * T - (cW2 - sW2) * 0) < 0 := by
      have hp : (0 : R) < alpha0 * (4 * sW2 * cW2 * T) :=
        mul_pos hal (mul_pos (mul_pos (by linarith only [hspos]) hcpos) hT)
      linarith only [hp]
    have hdr_neg : dDrSTU < 0 := by
      rcases lt_or_ge dDrSTU 0 with h | h
      · exact h
      · exfalso; have := mul_nonneg (le_of_lt h4s2) h; linarith only [hdr_eq, hrhs_dr, this]
    have hmw_pos : 0 < dMW2rel := by
      have hrhs_mw : (0 : R) < alpha0 * (-2 * sW2 * 0 + 4 * sW2 * cW2 * T + (cW2 - sW2) * 0) := by
        have hp : (0 : R) < alpha0 * (4 * sW2 * cW2 * T) :=
          mul_pos hal (mul_pos (mul_pos (by linarith only [hspos]) hcpos) hT)
        linarith only [hp]
      rcases lt_or_ge 0 dMW2rel with h | h
      · exact h
      · exfalso; have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4scs) h
        linarith only [hPT, hrhs_mw, this]
    exact ⟨hdr_neg, hmw_pos⟩
  · intro hT hU hS
    rw [hT, hU] at hdr_eq hPT
    have hrhs_dr : (0 : R) < alpha0 * (2 * sW2 * S - 4 * sW2 * cW2 * 0 - (cW2 - sW2) * 0) := by
      have hp : (0 : R) < alpha0 * (2 * sW2 * S) :=
        mul_pos hal (mul_pos (by linarith only [hspos]) hS)
      linarith only [hp]
    have hdr_pos : 0 < dDrSTU := by
      rcases lt_or_ge 0 dDrSTU with h | h
      · exact h
      · exfalso; have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4s2) h
        linarith only [hdr_eq, hrhs_dr, this]
    have hmw_neg : dMW2rel < 0 := by
      have hrhs_mw : alpha0 * (-2 * sW2 * S + 4 * sW2 * cW2 * 0 + (cW2 - sW2) * 0) < 0 := by
        have hp : (0 : R) < alpha0 * (2 * sW2 * S) :=
          mul_pos hal (mul_pos (by linarith only [hspos]) hS)
        linarith only [hp]
      rcases lt_or_ge dMW2rel 0 with h | h
      · exact h
      · exfalso; have := mul_nonneg (le_of_lt h4scs) h
        linarith only [hPT, hrhs_mw, this]
    exact ⟨hdr_pos, hmw_neg⟩
  · intro hS hT hU
    rw [hS, hT] at hdr_eq hPT
    have hrhs_dr : alpha0 * (2 * sW2 * 0 - 4 * sW2 * cW2 * 0 - (cW2 - sW2) * U) < 0 := by
      have hp : (0 : R) < alpha0 * ((cW2 - sW2) * U) := mul_pos hal (mul_pos hcspos hU)
      linarith only [hp]
    have hdr_neg : dDrSTU < 0 := by
      rcases lt_or_ge dDrSTU 0 with h | h
      · exact h
      · exfalso; have := mul_nonneg (le_of_lt h4s2) h; linarith only [hdr_eq, hrhs_dr, this]
    have hmw_pos : 0 < dMW2rel := by
      have hrhs_mw : (0 : R) < alpha0 * (-2 * sW2 * 0 + 4 * sW2 * cW2 * 0 + (cW2 - sW2) * U) := by
        have hp : (0 : R) < alpha0 * ((cW2 - sW2) * U) := mul_pos hal (mul_pos hcspos hU)
        linarith only [hp]
      rcases lt_or_ge 0 dMW2rel with h | h
      · exact h
      · exfalso; have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4scs) h
        linarith only [hPT, hrhs_mw, this]
    exact ⟨hdr_neg, hmw_pos⟩

/-- **Theorem 7 (1-Loop Veltman Top Screening & Exact `-11 α L_H` Higgs Logarithmic `M_W` Screening):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. From `16 π² v² Δρ_t = 3 m_t²` and `α T_t = Δρ_t` (`π, v, α > 0`, `m_t ≠ 0`):
   `0 < Δρ_t` and `0 < T_t`, and for `0 < m_t1 < m_t2`, `Δρ_t1 < Δρ_t2`;
2. From the 1-loop Higgs logarithmic shifts `12 π ΔS_H = L_H`, `16 π c_W² ΔT_H = -3 L_H`, and
   `2 (c_W² - s_W²) dMW2_H = α (2 c_W² ΔT_H - ΔS_H)`:
   - Exact Quadrant-IV slope lock `4 c_W² ΔT_H + 9 ΔS_H = 0`;
   - Exact net `M_W` screening law `48 π (c_W² - s_W²) dMW2_H = -11 α L_H`;
   - Whenever `s_W² < c_W²` and `0 < L_H` (heavier Higgs, e.g. `m_H^{(0)} → m_H^{(1)}`),
     `dMW2_H < 0` strictly (heavier Higgs lowers `M_W`!). -/
theorem f4_veltman_top_rho_and_m_h_screening_signs
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (piVal alpha v mt mt1 mt2 drhoT drhoT1 drhoT2 Tt sW2 cW2 LH dSH dTH dMW2H : R)
    (hpi : 0 < piVal) (hal : 0 < alpha) (hv : 0 < v)
    (hmtne : mt ≠ 0) (hmt1 : 0 < mt1) (hmt12 : mt1 < mt2)
    (hcs : sW2 < cW2)
    (hrho : 16 * piVal ^ 2 * v ^ 2 * drhoT = 3 * mt ^ 2)
    (hrho1 : 16 * piVal ^ 2 * v ^ 2 * drhoT1 = 3 * mt1 ^ 2)
    (hrho2 : 16 * piVal ^ 2 * v ^ 2 * drhoT2 = 3 * mt2 ^ 2)
    (hTt : alpha * Tt = drhoT)
    (hSH : 12 * piVal * dSH = LH)
    (hTH : 16 * piVal * cW2 * dTH = -3 * LH)
    (hMWH : 2 * (cW2 - sW2) * dMW2H = alpha * (2 * cW2 * dTH - dSH)) :
    (0 < drhoT ∧ 0 < Tt ∧ drhoT1 < drhoT2) ∧
    (4 * cW2 * dTH + 9 * dSH = 0) ∧
    (48 * piVal * (cW2 - sW2) * dMW2H = -11 * alpha * LH) ∧
    (0 < LH → dMW2H < 0) := by
  have h16pos : (0 : R) < 16 * piVal ^ 2 * v ^ 2 := by positivity
  have h3mt2 : (0 : R) < 3 * mt ^ 2 := by
    have : (0 : R) < mt ^ 2 := sq_pos_of_ne_zero hmtne
    linarith only [this]
  have hdrho_pos : 0 < drhoT := by
    rcases lt_or_ge 0 drhoT with h | h
    · exact h
    · exfalso; have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h16pos) h
      linarith only [hrho, h3mt2, this]
  have hTt_pos : 0 < Tt := by
    rcases lt_or_ge 0 Tt with h | h
    · exact h
    · exfalso; have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hal) h
      linarith only [hTt, hdrho_pos, this]
  have hdrho12 : drhoT1 < drhoT2 := by
    have hdiff : 16 * piVal ^ 2 * v ^ 2 * (drhoT2 - drhoT1) = 3 * (mt2 - mt1) * (mt2 + mt1) := by
      linear_combination hrho2 - hrho1
    have hrhs : (0 : R) < 3 * (mt2 - mt1) * (mt2 + mt1) := by
      have h1 : (0 : R) < mt2 - mt1 := by linarith only [hmt12]
      have h2 : (0 : R) < mt2 + mt1 := by linarith only [hmt1, hmt12]
      have := mul_pos h1 h2
      linarith only [this]
    rcases lt_or_ge 0 (drhoT2 - drhoT1) with h | h
    · linarith only [h]
    · exfalso; have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h16pos) h
      linarith only [hdiff, hrhs, this]
  have hslope_mul : 4 * piVal * (4 * cW2 * dTH + 9 * dSH) = 0 := by
    linear_combination hTH + 3 * hSH
  have h4pi : (0 : R) < 4 * piVal := by linarith only [hpi]
  have hslope : 4 * cW2 * dTH + 9 * dSH = 0 := by
    rcases lt_trichotomy (4 * cW2 * dTH + 9 * dSH) 0 with hlt | heq | hgt
    · exfalso; have := mul_neg_of_pos_of_neg h4pi hlt; linarith only [hslope_mul, this]
    · exact heq
    · exfalso; have := mul_pos h4pi hgt; linarith only [hslope_mul, this]
  have hmwh_eq : 48 * piVal * (cW2 - sW2) * dMW2H = -11 * alpha * LH := by
    linear_combination 24 * piVal * hMWH + 3 * alpha * hTH - 2 * alpha * hSH
  refine ⟨⟨hdrho_pos, hTt_pos, hdrho12⟩, hslope, hmwh_eq, ?_⟩
  intro hLH
  have h48pos : (0 : R) < 48 * piVal * (cW2 - sW2) := by
    have hsub : (0 : R) < cW2 - sW2 := by linarith only [hcs]
    have := mul_pos hpi hsub
    linarith only [this]
  have hrhs_neg : -11 * alpha * LH < 0 := by
    have := mul_pos hal hLH
    linarith only [this]
  rcases lt_or_ge dMW2H 0 with h | h
  · exact h
  · exfalso; have := mul_nonneg (le_of_lt h48pos) h; linarith only [hmwh_eq, hrhs_neg, this]

/-- **Theorem 8 (Non-Circular Pure-QOU `(M_Z², M_W²)` Closure from `(α_0, v, c_W, Δr)`):**
Over every `[CommRing R]`, given QOU's own `(α_0, v_weak)` (`A_0² = π α_0 v²`), on-shell
angle (`c_W² + s_W² = 1`), custodial mass relation (`M_W² = M_Z² c_W²`), and Sirlin normalization
(`M_Z² c_W² s_W² (1 - Δr) = A_0²`), both `M_W²` and `M_Z²` close algebraically without any
external `M_Z` input:
1. `M_W² s_W² (1 - Δr) = π α_0 v²`;
2. `(M_Z² - M_W²) c_W² (1 - Δr) = π α_0 v²`;
3. `M_W² (M_Z² - M_W²) (1 - Δr) = A_0² M_Z²`. -/
theorem f4_ew_precision_noncircular_qou_mz_mw_consistency
    {R : Type*} [CommRing R]
    (piVal alpha0 v A0sq MW2 MZ2 cW2 sW2 dr : R)
    (hA0 : A0sq = piVal * alpha0 * v ^ 2)
    (hsum : cW2 + sW2 = 1)
    (hcust : MW2 = MZ2 * cW2)
    (hMZ : MZ2 * cW2 * sW2 * (1 - dr) = A0sq) :
    (MW2 * sW2 * (1 - dr) = piVal * alpha0 * v ^ 2) ∧
    ((MZ2 - MW2) * cW2 * (1 - dr) = piVal * alpha0 * v ^ 2) ∧
    (MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2) := by
  have hsW : MZ2 - MW2 = MZ2 * sW2 := by linear_combination -MZ2 * hsum - hcust
  refine ⟨?_, ?_, ?_⟩
  · linear_combination sW2 * (1 - dr) * hcust + hMZ + hA0
  · linear_combination cW2 * (1 - dr) * hsW + hMZ + hA0
  · calc
      MW2 * (MZ2 - MW2) * (1 - dr) = (MZ2 * cW2) * (MZ2 * sW2) * (1 - dr) := by rw [hsW, hcust]
      _ = (MZ2 * cW2 * sW2 * (1 - dr)) * MZ2 := by ring
      _ = A0sq * MZ2 := by rw [hMZ]

end PartII_CustodialRhoAndObliqueSTU

/-! ## Part III: `Z`-Boson Width Polynomial `W_tot(s)`, Exact `s = 3/8` Minimum & `Γ_ν / Γ_ℓ ≤ 2` Law -/

section PartIII_ZBosonWidthAlgebra

/-- **Theorem 9 (`Z`-Boson 5-Flavour + 3-Lepton Width Polynomial & Exact `s = 3/8` Minimum):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. `zWidthTot s = 6 * (160 * s² - 120 * s + 63)` and
   `80 * zWidthTot s = 1200 * (8 * s - 3)² + 19440`;
2. **Global strict positivity & `s = 3/8` unification minimum**: for EVERY `s : R`,
   `0 < zWidthTot s` and `19440 ≤ 80 * zWidthTot s`, with equality **IF AND ONLY IF `8 * s = 3`**
   (`s = 3/8 = sin²θ_W(M_U)`, retired `F5` / `N34`!);
3. **Strict antitonicity on `[0, 3/8]`**: for any `s_1 < s_2` with `4 * (s_1 + s_2) < 3`
   (in particular `0 ≤ s_1 < s_2 ≤ 3/8`),
   `zWidthTot s_1 - zWidthTot s_2 = 240 * (s_2 - s_1) * (3 - 4 * (s_1 + s_2)) > 0`,
   so downward RG running from `3/8` to `s_eff² ≈ 0.2315` strictly raises `Γ_Z`. -/
theorem f4_z_boson_width_polynomial_and_three_eighths_minimum
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ s : R, zWidthTot s = 6 * (160 * s ^ 2 - 120 * s + 63) ∧
      80 * zWidthTot s = 1200 * (8 * s - 3) ^ 2 + 19440) ∧
    (∀ s : R, 0 < zWidthTot s ∧ 19440 ≤ 80 * zWidthTot s ∧
      (80 * zWidthTot s = 19440 ↔ 8 * s = 3)) ∧
    (∀ s1 s2 : R, s1 < s2 → 4 * (s1 + s2) < 3 →
      zWidthTot s1 - zWidthTot s2 = 240 * (s2 - s1) * (3 - 4 * (s1 + s2)) ∧
      zWidthTot s2 < zWidthTot s1) := by
  have hform : ∀ s : R, zWidthTot s = 6 * (160 * s ^ 2 - 120 * s + 63) ∧
      80 * zWidthTot s = 1200 * (8 * s - 3) ^ 2 + 19440 := by
    intro s; unfold zWidthTot zWidthNu zWidthLep zWidthHad; exact ⟨by ring, by ring⟩
  refine ⟨hform, ?_, ?_⟩
  · intro s
    have hsq := (hform s).2
    have hnn : (0 : R) ≤ (8 * s - 3) ^ 2 := sq_nonneg _
    have hge : (19440 : R) ≤ 80 * zWidthTot s := by linarith only [hsq, hnn]
    have hpos : (0 : R) < zWidthTot s := by linarith only [hge]
    refine ⟨hpos, hge, ?_⟩
    constructor
    · intro heq
      have h0 : (8 * s - 3) ^ 2 = 0 := by linarith only [hsq, heq]
      by_contra hne
      have hne0 : 8 * s - 3 ≠ 0 := sub_ne_zero.mpr hne
      have hp : (0 : R) < (8 * s - 3) ^ 2 := sq_pos_of_ne_zero hne0
      linarith only [h0, hp]
    · intro h83
      have : 8 * s - 3 = 0 := by linarith only [h83]
      rw [this] at hsq; linarith only [hsq]
  · intro s1 s2 hlt hsum
    have h1 := (hform s1).1
    have h2 := (hform s2).1
    have hdiff : zWidthTot s1 - zWidthTot s2 = 240 * (s2 - s1) * (3 - 4 * (s1 + s2)) := by
      rw [h1, h2]; ring
    have hp : (0 : R) < 240 * (s2 - s1) * (3 - 4 * (s1 + s2)) := by
      have ha : (0 : R) < s2 - s1 := by linarith only [hlt]
      have hb : (0 : R) < 3 - 4 * (s1 + s2) := by linarith only [hsum]
      have := mul_pos ha hb
      linarith only [this]
    exact ⟨hdiff, by linarith only [hdiff, hp]⟩

/-- **Theorem 10 (`N_ν` Constant Step `+18` & Universal Neutrino-to-Lepton Ceiling `Γ_ν / Γ_ℓ ≤ 2`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Adding one light neutrino generation raises `W_tot` by the exact `s`-independent constant
   `zWidthTotWithNnu (nNu + 1) s - zWidthTotWithNnu nNu s = 18 > 0` (and `zWidthTotWithNnu 3 s = zWidthTot s`);
2. The single-lepton denominator `144 s² - 72 s + 18 = 18 (8 s² - 4 s + 1)` obeys
   `2 (8 s² - 4 s + 1) = 1 + (4 s - 1)² ≥ 1`, so for EVERY `s : R`,
   the tree-level single-neutrino-to-charged-lepton width ratio satisfies `Γ_ν / Γ_ℓ ≤ 2`
   (cleared: `r_ν * (8 s² - 4 s + 1) = 1 → r_ν ≤ 2`), with equality **IF AND ONLY IF `4 s = 1`**! -/
theorem f4_z_width_n_nu_step_and_neutrino_lepton_ceiling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ nNu s : R, zWidthTotWithNnu (nNu + 1) s - zWidthTotWithNnu nNu s = 18 ∧
      zWidthTotWithNnu 3 s = zWidthTot s) ∧
    (∀ s : R, 2 * (8 * s ^ 2 - 4 * s + 1) = 1 + (4 * s - 1) ^ 2 ∧
      0 < 8 * s ^ 2 - 4 * s + 1) ∧
    (∀ s rNu : R, rNu * (8 * s ^ 2 - 4 * s + 1) = 1 →
      rNu ≤ 2 ∧ (rNu = 2 ↔ 4 * s = 1)) := by
  have hstep : ∀ nNu s : R, zWidthTotWithNnu (nNu + 1) s - zWidthTotWithNnu nNu s = 18 ∧
      zWidthTotWithNnu 3 s = zWidthTot s := by
    intro nNu s; unfold zWidthTotWithNnu zWidthTot zWidthNu; exact ⟨by ring, by ring⟩
  have hden : ∀ s : R, 2 * (8 * s ^ 2 - 4 * s + 1) = 1 + (4 * s - 1) ^ 2 ∧
      0 < 8 * s ^ 2 - 4 * s + 1 := by
    intro s
    have heq : 2 * (8 * s ^ 2 - 4 * s + 1) = 1 + (4 * s - 1) ^ 2 := by ring
    have hnn : (0 : R) ≤ (4 * s - 1) ^ 2 := sq_nonneg _
    exact ⟨heq, by linarith only [heq, hnn]⟩
  refine ⟨hstep, hden, ?_⟩
  intro s rNu hr
  have ⟨heq, hdpos⟩ := hden s
  have hmul : (2 - rNu) * (2 * (8 * s ^ 2 - 4 * s + 1)) = 2 * (4 * s - 1) ^ 2 := by
    linear_combination 2 * heq - 2 * hr
  have h2dpos : (0 : R) < 2 * (8 * s ^ 2 - 4 * s + 1) := by linarith only [hdpos]
  have hrhs_nn : (0 : R) ≤ 2 * (4 * s - 1) ^ 2 := by
    have : (0 : R) ≤ (4 * s - 1) ^ 2 := sq_nonneg _
    linarith only [this]
  have hle : rNu ≤ 2 := by
    rcases le_or_gt rNu 2 with h | h
    · exact h
    · exfalso
      have hneg : 2 - rNu < 0 := by linarith only [h]
      have := mul_neg_of_neg_of_pos hneg h2dpos
      linarith only [hmul, hrhs_nn, this]
  refine ⟨hle, ?_⟩
  constructor
  · intro hr2
    have h0 : 2 * (4 * s - 1) ^ 2 = 0 := by
      have : 2 - rNu = 0 := by linarith only [hr2]
      rw [this] at hmul; linarith only [hmul]
    by_contra hne
    have hne0 : 4 * s - 1 ≠ 0 := sub_ne_zero.mpr hne
    have hp : (0 : R) < (4 * s - 1) ^ 2 := sq_pos_of_ne_zero hne0
    linarith only [h0, hp]
  · intro h41
    have h0 : (2 - rNu) * (2 * (8 * s ^ 2 - 4 * s + 1)) = 0 := by
      have : 4 * s - 1 = 0 := by linarith only [h41]
      rw [this] at hmul; linarith only [hmul]
    rcases lt_trichotomy (2 - rNu) 0 with hlt | heq0 | hgt
    · exfalso; have := mul_neg_of_neg_of_pos hlt h2dpos; linarith only [h0, this]
    · linarith only [heq0]
    · exfalso; have := mul_pos hgt h2dpos; linarith only [h0, this]

end PartIII_ZBosonWidthAlgebra

/-! ## Part IV: Honest `§3b-cond` Continuum 1-Loop Matching Separation & Constructive `ℤ` Witness -/

section PartIV_ConditionalBoundary

/-- **Honest `§3b-cond` Separation of Pure Tree Custodial Algebra from 1-Loop Continuum Matching
(ZERO global instances, `fake_retirements = 0`):**
While custodial `ρ_0 = 1` (`T_{tree} = 0`), triplet-VEV exclusion (`v_T = 0`), the dimension-6
`6 : 1` lock `κ_4 - 1 = 6 (κ_λ - 1)`, the `Z`-width `s = 3/8` minimum, and `Γ_ν / Γ_ℓ ≤ 2`
are UNCONDITIONAL pure-ring theorems, the continuum 1-loop top/Higgs matching equations
(`δ_1 = h² / (6 π)`, Veltman `16 π² v² Δρ_t = 3 m_t²`, and the Sirlin–Peskin–Takeuchi
matching of `(α_0, v, M_Z, m_t, m_H)` onto `(m_W, Γ_Z)`) remain explicitly conditional here. -/
structure F4ElectroweakPrecisionContinuumPremise
    {R : Type*} [CommRing R]
    (q qi piVal v m0 mH0 mH1 delta1 mt drhoT : R) : Prop where
  /-- Exact inverse relation `q * qi = 1`. -/
  q_inv : q * qi = 1
  /-- Classical `O(4)` reference Higgs mass `2 m_0 = v`. -/
  classical_o4_ref : 2 * m0 = v
  /-- `F4` tree-level custodial Casimir trace mass ratio `6 m_H^{(0)} = [3]_q v`. -/
  f4_tree_casimir_ratio : 6 * mH0 = q3 q qi * v
  /-- `F4` 1-loop Bring–Goldstone fractional shift `6 π δ_1 = h²`. -/
  f4_one_loop_delta1 : 6 * piVal * delta1 = (hParam q qi) ^ 2
  /-- 1-loop dressed Higgs mass `m_H^{(1)} = m_H^{(0)} (1 + δ_1)`. -/
  f4_dressed_mh : mH1 = mH0 * (1 + delta1)
  /-- 1-loop continuum Veltman top screening `16 π² v² Δρ_t = 3 m_t²`. -/
  continuum_veltman_top : 16 * piVal ^ 2 * v ^ 2 * drhoT = 3 * mt ^ 2

/-- **Theorem 11 (Conditional Capstone Under `F4ElectroweakPrecisionContinuumPremise`):**
Under `F4ElectroweakPrecisionContinuumPremise` (zero global instances, `fake_retirements = 0`),
discharges the unified `1/6` tree-to-loop proportionality, dressed 1-loop Higgs mass polynomial,
and Veltman top-screening identity simultaneously. -/
theorem f4_ew_precision_and_trilinear_conditional_capstone
    {R : Type*} [CommRing R]
    (q qi piVal v m0 mH0 mH1 delta1 mt drhoT : R)
    (hPrem : F4ElectroweakPrecisionContinuumPremise q qi piVal v m0 mH0 mH1 delta1 mt drhoT) :
    (6 * (mH0 - m0) = (hParam q qi) ^ 2 * v) ∧
    (6 * (piVal * v * delta1) = 6 * (mH0 - m0)) ∧
    (36 * piVal * mH1 = (3 + (hParam q qi) ^ 2) * (6 * piVal + (hParam q qi) ^ 2) * v) ∧
    (16 * piVal ^ 2 * v ^ 2 * drhoT = 3 * mt ^ 2) := by
  have h3 : q3 q qi = 3 + (hParam q qi) ^ 2 := by
    unfold q3 hParam; linear_combination 2 * hPrem.q_inv
  have hdiff : 6 * (mH0 - m0) = (hParam q qi) ^ 2 * v := by
    linear_combination hPrem.f4_tree_casimir_ratio - 3 * hPrem.classical_o4_ref + v * h3
  refine ⟨hdiff, ?_, ?_, hPrem.continuum_veltman_top⟩
  · linear_combination v * hPrem.f4_one_loop_delta1 - hdiff
  · calc
      36 * piVal * mH1 = (6 * mH0) * (6 * piVal + 6 * piVal * delta1) := by
        rw [hPrem.f4_dressed_mh]; ring
      _ = (q3 q qi * v) * (6 * piVal + (hParam q qi) ^ 2) := by
          rw [hPrem.f4_tree_casimir_ratio, hPrem.f4_one_loop_delta1]
      _ = ((3 + (hParam q qi) ^ 2) * v) * (6 * piVal + (hParam q qi) ^ 2) := by rw [h3]
      _ = (3 + (hParam q qi) ^ 2) * (6 * piVal + (hParam q qi) ^ 2) * v := by ring

/-- **Theorem 12 (Constructive `ℤ` Non-Vacuity Witness for `F4ElectroweakPrecisionContinuumPremise`):**
Directly inhabits `F4ElectroweakPrecisionContinuumPremise` over `ℤ` at
`(q, qi, π, v, m_0, m_H0, m_H1, δ_1, m_t, Δρ_t) = (1, 1, 1, 6, 3, 3, 3, 0, 24, 3)`
(`16 · 1² · 6² · 3 = 1728 = 3 · 24²`), proving non-vacuity with zero global instances. -/
theorem f4_ew_precision_nonvacuity_witness_int :
    F4ElectroweakPrecisionContinuumPremise (1 : ℤ) 1 1 6 3 3 3 0 24 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · norm_num
  · norm_num
  · unfold q3; norm_num
  · unfold hParam; norm_num
  · norm_num
  · norm_num

end PartIV_ConditionalBoundary

end QOU.StandardModel.F4ElectroweakPrecisionAndTrilinearBridge
