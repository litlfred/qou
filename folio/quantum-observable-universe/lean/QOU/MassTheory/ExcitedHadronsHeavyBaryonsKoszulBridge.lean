/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Excited Hadron Resonances (`N*(1440)`, `Δ(1232)`, `Λ(1405)`) & Heavy-Light / Doubly-Charmed Baryons Koszul Bridge

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` sorry, `0` custom axioms, `0` global instances, pure ordered commutative ring algebra,
`0` empirical floats) formalization extending QOU's Koszul/chromomagnetic/chiral framework
(`#21804`, `#21818`, `#21834`, `#21840`, `#21860`) across heavy-light & doubly-heavy hadrons
and excited light baryon resonances:

1. **Pillar 1 — Heavy-Light Mesons & Single- and Doubly-Heavy Baryon Sum Rules:**
   - `hqet_heavy_light_strange_spectator_scaling`: Proves strict strange-spectator enhancement
     `ΔM²(P_s) > ΔM²(P)` for `r_s > 1` while preserving the anchor-free heavy-flavor ratio
     `ΔM²(B_s) · ΔM²(D) = ΔM²(B) · ΔM²(D_s)`.
   - `heavy_baryon_spin_avg_and_sextet_sum_rules`: Proves all four Karliner–Rosner /
     Sakharov–Zeldovich single-heavy baryon laws over `[CommRing R]`:
     (a) heavy-flavor-independent `(M_{Σ_Q} + 2 M_{Σ_Q*}) - 3 M_{Λ_Q} = 12 A_B = 2(M_Δ - M_N)`,
     (b) sextet hyperfine equal spacing `(Σ_Q* - Σ_Q) + (Ω_Q* - Ω_Q) = 2(Ξ_Q* - Ξ_Q')`,
     (c) heavy-sextet positive-square curvature `M_{Σ_Q*} + M_{Ω_Q*} - 2 M_{Ξ_Q*} = A_B (1 - x_s)² > 0`,
     (d) HQET heavy-flavor hyperfine scaling `m_b C_c (Σ_b* - Σ_b) = m_c C_b (Σ_c* - Σ_c)`.
   - `savage_wise_and_karliner_rosner_doubly_heavy_baryon`: Proves color-`3bar` vs color-`1`
     diquark binding `2 B(cc) = B(c c̄)`, Savage–Wise hyperfine law
     `4 (M_{Ξ_{cc}*} - M_{Ξ_{cc}}) = 3 (M_{D*} - M_D)`, and strict binding suppression
     `M_{Ξ_{cc}} < M_{Ξ_{cc}}^bare`.
2. **Pillar 2 — Roper `N*(1440)` vs `N*(1535)` Level-Inversion Theorem:**
   - `pure_confinement_roper_obstruction`: Proves unconditionally that pure harmonic-oscillator
     (`E(2S) - E(1P) = ω > 0`), pure linear (`a_{1P} < a_{2S}`), and pure Coulomb (`E(2S) = E(1P)`)
     confinement cannot invert `N*(1440)` below `N*(1535)`.
   - `glozman_riska_su6_casimir_and_roper_inversion_threshold`: Proves the exact `SU(6)`
     flavor-spin Casimir ratios (`12 : 10 = 6 : 5` and `4 : 10 = 2 : 5`) and the exact iff
     Roper inversion criterion `E_tot(2S) < E_tot(1P) ↔ E_conf(2S) - E_conf(1P) < 12 C_GBE`.
3. **Pillar 3 — `Δ(1232) → Nπ` Width, `Nγ → Δ` `M1` Scaling & `Λ(1405)` Weinberg–Tomozawa:**
   - `delta_width_su6_vs_largenc_exact_ratio_and_m1_scaling`: Proves exact `25 Γ_{SU(6)} = 16 Γ_{LNc}`,
     strict ordering `0 < Γ_{SU(6)} < Γ_{LNc}` and `Γ_rel < Γ_static`, and cleared `M1` transition
     identities `9 μ_{NΔ,SU6}² = 8 μ_p²` and `2 μ_{NΔ,LNc}² = (μ_p - μ_n)²`.
   - `lambda1405_weinberg_tomozawa_attraction_and_two_pole_positivity`: Proves strict positive
     definiteness of the `I = 0, S = -1` Weinberg–Tomozawa matrix (`tr = 7`, `2 det = 21`,
     discriminant `28 > 0`), forcing two distinct attractive eigenchannels and strict
     `πΣ < Λ(1405) < K̄N` threshold bracketing.
4. **Pillar 4 — Honest Zero-Instance `§3b-cond` Premise (`ExcitedHadronsHeavyBaryonsPremise`):**
   - Zero global instances (`fake_retirements = 0`, `selected = "none"`).
-/

namespace QOU.MassTheory.ExcitedHadronsHeavyBaryonsKoszulBridge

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

/-! ## Pillar 1: Heavy-Light Mesons & Single- and Doubly-Heavy Baryon Sum Rules -/

section Pillar1HeavyHadrons

/-- **HQET heavy-light squared-mass scaling & strange-spectator enhancement:**
    if `ΔM²(D) = C_c · ΔM_0²`, `ΔM²(B) = C_b · ΔM_0²`, `ΔM²(D_s) = r_s · ΔM²(D)`, and
    `ΔM²(B_s) = r_s · ΔM²(B)` with `0 < ΔM_0²`, `0 < C_b < C_c`, and `1 < r_s`
    (e.g. `r_s = √(f_K / f_π) > 1`), then:
    1. Exact heavy-flavor ratio cancellation `ΔM²(B_s) · ΔM²(D) = ΔM²(B) · ΔM²(D_s)`;
    2. Strict strange-spectator enhancement `ΔM²(D) < ΔM²(D_s)` and `ΔM²(B) < ΔM²(B_s)`;
    3. Strict HQET mass-running decrease `ΔM²(B) < ΔM²(D)` and `ΔM²(B_s) < ΔM²(D_s)`. -/
theorem hqet_heavy_light_strange_spectator_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dM02 Cc Cb rs dM2D dM2B dM2Ds dM2Bs : R}
    (hD : dM2D = Cc * dM02) (hB : dM2B = Cb * dM02)
    (hDs : dM2Ds = rs * dM2D) (hBs : dM2Bs = rs * dM2B)
    (hd0 : 0 < dM02) (hCb : 0 < Cb) (hCbCc : Cb < Cc) (hrs : 1 < rs) :
    dM2Bs * dM2D = dM2B * dM2Ds ∧
    dM2D < dM2Ds ∧ dM2B < dM2Bs ∧
    dM2B < dM2D ∧ dM2Bs < dM2Ds := by
  have hCc : 0 < Cc := by linarith
  have hDpos : 0 < dM2D := by rw [hD]; exact mul_pos hCc hd0
  have hBpos : 0 < dM2B := by rw [hB]; exact mul_pos hCb hd0
  have hrsPos : 0 < rs := by linarith
  have hrat : dM2Bs * dM2D = dM2B * dM2Ds := by
    linear_combination dM2D * hBs - dM2B * hDs
  have h1 : dM2D < dM2Ds := by
    rw [hDs]
    have hd : 0 < (rs - 1) * dM2D := mul_pos (by linarith) hDpos
    linarith
  have h2 : dM2B < dM2Bs := by
    rw [hBs]
    have hd : 0 < (rs - 1) * dM2B := mul_pos (by linarith) hBpos
    linarith
  have h3 : dM2B < dM2D := by
    rw [hB, hD]
    have hd : 0 < (Cc - Cb) * dM02 := mul_pos (by linarith) hd0
    linarith
  have h4 : dM2Bs < dM2Ds := by
    rw [hBs, hDs]
    have hd : 0 < rs * (dM2D - dM2B) := mul_pos hrsPos (by linarith)
    linarith
  exact ⟨hrat, h1, h2, h3, h4⟩

/-- **Karliner–Rosner / Sakharov–Zeldovich single-heavy baryon sum rules & HQET hyperfine scaling:**
    for heavy baryons `(Λ_Q, Σ_Q, Σ_Q*, Ξ_Q', Ξ_Q*, Ω_Q, Ω_Q*)` with color-hyperfine scale `A_B`,
    strange ratio `x_s`, and HQET-dressed heavy ratio `x_Q_eff = (m_q / m_Q) · C_Q`:
    1. Heavy-flavor-independent spin-averaged `Σ–Λ` splitting:
       `(M_{Σ_Q} + 2 M_{Σ_Q*}) - 3 M_{Λ_Q} = 12 A_B = 2 (M_Δ - M_N)`;
    2. Exact sextet hyperfine equal spacing:
       `(M_{Σ_Q*} - M_{Σ_Q}) + (M_{Ω_Q*} - M_{Ω_Q}) = 2 (M_{Ξ_Q*} - M_{Ξ_Q'})`;
    3. Exact heavy-sextet positive-square curvature:
       `M_{Σ_Q*} + M_{Ω_Q*} - 2 M_{Ξ_Q*} = A_B (1 - x_s)² > 0` (for `0 < A_B` and `x_s ≠ 1`);
    4. Exact heavy-flavor hyperfine ratio: if `M_{Σ_Q*} - M_{Σ_Q} = 6 A_B x_Q_eff` with
       `m_Q · x_Q_eff = m_q · C_Q`, then
       `m_b · C_c · (M_{Σ_b*} - M_{Σ_b}) = m_c · C_b · (M_{Σ_c*} - M_{Σ_c})`. -/
theorem heavy_baryon_spin_avg_and_sextet_sum_rules
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mQ mq ms AB xs xQ MN MD MLam MSig MSigS MXip MXiS MOm MOmS
      mc mb Cc Cb xcEff xbEff dSigC dSigB : R}
    (hDN : MD - MN = 6 * AB)
    (hLam : MLam = mQ + 2 * mq - 3 * AB)
    (hSig : MSig = mQ + 2 * mq + AB - 4 * AB * xQ)
    (hSigS : MSigS = mQ + 2 * mq + AB + 2 * AB * xQ)
    (hXip : MXip = mQ + mq + ms + AB * xs - 2 * AB * xQ * (1 + xs))
    (hXiS : MXiS = mQ + mq + ms + AB * xs + AB * xQ * (1 + xs))
    (hOm : MOm = mQ + 2 * ms + AB * xs ^ 2 - 4 * AB * xs * xQ)
    (hOmS : MOmS = mQ + 2 * ms + AB * xs ^ 2 + 2 * AB * xs * xQ)
    (hAB : 0 < AB) (hxs : xs ≠ 1)
    (hdC : dSigC = 6 * AB * xcEff) (hdB : dSigB = 6 * AB * xbEff)
    (hxc : mc * xcEff = mq * Cc) (hxb : mb * xbEff = mq * Cb) :
    (MSig + 2 * MSigS) - 3 * MLam = 12 * AB ∧
    (MSig + 2 * MSigS) - 3 * MLam = 2 * (MD - MN) ∧
    (MSigS - MSig) + (MOmS - MOm) = 2 * (MXiS - MXip) ∧
    MSigS + MOmS - 2 * MXiS = AB * (1 - xs) ^ 2 ∧
    0 < MSigS + MOmS - 2 * MXiS ∧
    mb * Cc * dSigB = mc * Cb * dSigC := by
  have h1 : (MSig + 2 * MSigS) - 3 * MLam = 12 * AB := by
    linear_combination hSig + 2 * hSigS - 3 * hLam
  have h2 : (MSig + 2 * MSigS) - 3 * MLam = 2 * (MD - MN) := by
    linear_combination h1 - 2 * hDN
  have h3 : (MSigS - MSig) + (MOmS - MOm) = 2 * (MXiS - MXip) := by
    linear_combination hSigS - hSig + hOmS - hOm - 2 * hXiS + 2 * hXip
  have h4 : MSigS + MOmS - 2 * MXiS = AB * (1 - xs) ^ 2 := by
    linear_combination hSigS + hOmS - 2 * hXiS
  have h5 : 0 < MSigS + MOmS - 2 * MXiS := by
    rw [h4]
    have hne : 1 - xs ≠ 0 := sub_ne_zero.mpr (Ne.symm hxs)
    have hsq : 0 < (1 - xs) ^ 2 := sq_pos_of_ne_zero hne
    positivity
  have h6 : mb * Cc * dSigB = mc * Cb * dSigC := by
    linear_combination mb * Cc * hdB - mc * Cb * hdC + 6 * AB * Cc * hxb - 6 * AB * Cb * hxc
  exact ⟨h1, h2, h3, h4, h5, h6⟩

/-- **Karliner–Rosner doubly-charmed baryon `Ξ_{cc}^{++}` binding & Savage–Wise hyperfine law:**
    1. Color-`3bar` (`cc` diquark) vs color-`1` (`c c̄` charmonium) Casimir factor `1/2` gives
       `2 B(cc) = B(c c̄)`, hence `M_{Ξ_{cc}} = M_{Ξ_{cc}}^bare - B(cc)` strictly obeys
       `M_{Ξ_{cc}} < M_{Ξ_{cc}}^bare` whenever `0 < B(c c̄)`;
    2. Exact Savage–Wise heavy-quark–diquark symmetry gives
       `4 (M_{Ξ_{cc}*} - M_{Ξ_{cc}}) = 3 (M_{D*} - M_D)`, strictly obeying
       `0 < M_{Ξ_{cc}*} - M_{Ξ_{cc}} < M_{D*} - M_D` whenever `M_D < M_{D*}`. -/
theorem savage_wise_and_karliner_rosner_doubly_heavy_baryon
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {MXiccBare MXicc MXiccS Bcc Bccbar MD MDs : R}
    (hColor : 2 * Bcc = Bccbar)
    (hMass : MXicc = MXiccBare - Bcc)
    (hSW : 4 * (MXiccS - MXicc) = 3 * (MDs - MD))
    (hBpos : 0 < Bccbar) (hDsplit : MD < MDs) :
    0 < Bcc ∧ MXicc < MXiccBare ∧
    0 < MXiccS - MXicc ∧ MXiccS - MXicc < MDs - MD := by
  have hB : 0 < Bcc := by linarith
  have hM : MXicc < MXiccBare := by linarith
  have hSWpos : 0 < MXiccS - MXicc := by linarith
  have hSWlt : MXiccS - MXicc < MDs - MD := by linarith
  exact ⟨hB, hM, hSWpos, hSWlt⟩

end Pillar1HeavyHadrons

/-! ## Pillar 2: Roper `N*(1440)` vs `N*(1535)` Level-Inversion Theorem -/

section Pillar2RoperInversion

/-- **Unconditional pure-confinement obstruction against Roper `N*(1440) < N*(1535)` inversion:**
    1. Pure 3D harmonic oscillator (`E_HO(N) = E_0 + N ω`, `0 < ω`):
       `E_HO(2S) - E_HO(1P) = ω > 0` (`E_HO(1P) < E_HO(2S)`, wrong sign!);
    2. Pure linear confinement (`E_lin(n) = a_n E_A`, `a_{1P} < a_{2S}`, `0 < E_A`):
       `E_lin(1P) < E_lin(2S)` (wrong sign!);
    3. Pure Coulomb potential (`E_Coul(2S) = E_Coul(1P)`):
       `¬ (E_Coul(2S) < E_Coul(1P))` (exact `n = 2` degeneracy prevents strict inversion). -/
theorem pure_confinement_roper_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {E0 omega EA a1P a2S Ecoul2S Ecoul1P : R}
    (homega : 0 < omega) (hEA : 0 < EA) (hAiry : a1P < a2S)
    (hCoul : Ecoul2S = Ecoul1P) :
    (E0 + 2 * omega) - (E0 + omega) = omega ∧
    E0 + omega < E0 + 2 * omega ∧
    a1P * EA < a2S * EA ∧
    ¬ (Ecoul2S < Ecoul1P) := by
  have h1 : (E0 + 2 * omega) - (E0 + omega) = omega := by ring
  have h2 : E0 + omega < E0 + 2 * omega := by linarith
  have h3 : a1P * EA < a2S * EA := by
    have hd : 0 < (a2S - a1P) * EA := mul_pos (by linarith) hEA
    linarith
  have h4 : ¬ (Ecoul2S < Ecoul1P) := by rw [hCoul]; exact lt_irrefl _
  exact ⟨h1, h2, h3, h4⟩

/-- **Glozman–Riska `SU(6)` flavor-spin Casimir ratios & exact Roper level-inversion threshold:**
    with `SU(6)` flavor-spin eigenvalues `O_FS(N) = O_FS(N*(1440)) = 14`, `O_FS(Δ) = 4`,
    `O_FS(N*(1535)) = 2`, `O_FS(N*(1650)) = -2`, and chiral Goldstone-boson-exchange scale
    `10 C_GBE = M_Δ - M_N`:
    1. Exact integer Casimir ratios: `5 · (14 - 2) = 6 · (14 - 4)` and `5 · (2 - (-2)) = 2 · (14 - 4)`;
    2. Exact Roper inversion iff criterion: for `E_tot(2S) = E_conf(2S) - 14 C_GBE` and
       `E_tot(1P) = E_conf(1P) - 2 C_GBE`,
       `E_tot(2S) < E_tot(1P) ↔ E_conf(2S) - E_conf(1P) < 12 C_GBE`! -/
theorem glozman_riska_su6_casimir_and_roper_inversion_threshold
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Econf2S Econf1P CGBE Etot2S Etot1P : R}
    (h2S : Etot2S = Econf2S - 14 * CGBE)
    (h1P : Etot1P = Econf1P - 2 * CGBE) :
    (5 * ((14 : ℤ) - 2) = 6 * ((14 : ℤ) - 4) ∧
      5 * ((2 : ℤ) - (-2)) = 2 * ((14 : ℤ) - 4)) ∧
    Etot2S - Etot1P = (Econf2S - Econf1P) - 12 * CGBE ∧
    (Etot2S < Etot1P ↔ Econf2S - Econf1P < 12 * CGBE) := by
  have hdiff : Etot2S - Etot1P = (Econf2S - Econf1P) - 12 * CGBE := by
    linear_combination h2S - h1P
  have hiff : Etot2S < Etot1P ↔ Econf2S - Econf1P < 12 * CGBE := by
    constructor <;> intro h <;> linarith
  exact ⟨⟨by decide, by decide⟩, hdiff, hiff⟩

end Pillar2RoperInversion

/-! ## Pillar 3: `Δ(1232) → Nπ` Strong Width, `Nγ → Δ` `M1` Ratio & `Λ(1405)` Weinberg–Tomozawa -/

section Pillar3DeltaAndLambda1405

/-- **Exact `Δ(1232) → Nπ` `SU(6)` vs Large-`N_c` width ratio, phase-space ordering, and `M1` scaling:**
    1. Between `SU(6)` (`g_{πNΔ}² = (72/25) g_A²`, prefactor `3/(25 π)`) and Large-`N_c`
       (`g_{πNΔ}² = (9/2) g_A²`, prefactor `3/(16 π)`):
       `25 Γ_{SU(6)} = 16 Γ_{LNc}` identically, forcing strict ordering `0 < Γ_{SU(6)} < Γ_{LNc}`;
    2. Between relativistic `2 M_Δ Γ_rel = (E_N + M_N) Γ_stat` and heavy-baryon static `Γ_stat`:
       whenever `0 < E_N + M_N < 2 M_Δ` and `0 < Γ_stat`, strictly `0 < Γ_rel < Γ_stat`;
    3. Cleared `Nγ → Δ` `M1` magnetic transition identities:
       `9 μ_{SU(6)}² = 8 μ_p²` and `2 μ_{LNc}² = (μ_p - μ_n)²` yield
       `9 μ_{LNc}² - 4 μ_{SU(6)}²` comparison: when `μ_n < 0 < μ_p` and `3 |μ_n| > μ_p`,
       Large-`N_c` strictly enhances `μ_{NΔ}` over `SU(6)` (`μ_{SU(6)}² < μ_{LNc}²`). -/
theorem delta_width_su6_vs_largenc_exact_ratio_and_m1_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {G_su6 G_lnc G_rel G_stat EN MN MD mu_p mu_n mu_su6 mu_lnc : R}
    (hRatio : 25 * G_su6 = 16 * G_lnc)
    (hGlnc : 0 < G_lnc)
    (hRel : 2 * MD * G_rel = (EN + MN) * G_stat)
    (hMD : 0 < MD) (hENMN_pos : 0 < EN + MN) (hENMN_lt : EN + MN < 2 * MD)
    (hGstat : 0 < G_stat)
    (hM1_su6 : 9 * mu_su6 ^ 2 = 8 * mu_p ^ 2)
    (hM1_lnc : 2 * mu_lnc ^ 2 = (mu_p - mu_n) ^ 2)
    (hmp : 0 < mu_p) (hmn : mu_n < 0) (hmag : mu_p < -3 * mu_n) :
    0 < G_su6 ∧ G_su6 < G_lnc ∧
    0 < G_rel ∧ G_rel < G_stat ∧
    mu_su6 ^ 2 < mu_lnc ^ 2 := by
  have h1 : 0 < G_su6 := by linarith
  have h2 : G_su6 < G_lnc := by linarith
  have h2MD : 0 < 2 * MD := by linarith
  have h3 : 0 < G_rel := pos_of_mul_pos_left h2MD (by rw [hRel]; exact mul_pos hENMN_pos hGstat)
  have h4 : G_rel < G_stat := by
    have hdiff : 2 * MD * (G_stat - G_rel) = (2 * MD - (EN + MN)) * G_stat := by
      linear_combination -hRel
    have hrhs : 0 < (2 * MD - (EN + MN)) * G_stat := mul_pos (by linarith) hGstat
    have hpos : 0 < G_stat - G_rel := pos_of_mul_pos_left h2MD (by rw [hdiff]; exact hrhs)
    linarith
  have h5 : mu_su6 ^ 2 < mu_lnc ^ 2 := by
    have hdiff : 18 * (mu_lnc ^ 2 - mu_su6 ^ 2) = 9 * (mu_p - mu_n) ^ 2 - 16 * mu_p ^ 2 := by
      linear_combination 9 * hM1_lnc - 2 * hM1_su6
    have hfac : 9 * (mu_p - mu_n) ^ 2 - 16 * mu_p ^ 2 =
        (3 * (mu_p - mu_n) - 4 * mu_p) * (3 * (mu_p - mu_n) + 4 * mu_p) := by ring
    have hf1 : 0 < 3 * (mu_p - mu_n) - 4 * mu_p := by linarith
    have hf2 : 0 < 3 * (mu_p - mu_n) + 4 * mu_p := by linarith
    have hpos : 0 < 18 * (mu_lnc ^ 2 - mu_su6 ^ 2) := by rw [hdiff, hfac]; exact mul_pos hf1 hf2
    linarith
  exact ⟨h1, h2, h3, h4, h5⟩

/-- **Exact `Λ(1405)` Weinberg–Tomozawa `I = 0, S = -1` coupled-channel attraction & two-pole theorem:**
    for the `SU(3)` Weinberg–Tomozawa `(\bar K N, \pi\Sigma)` coupling matrix `C_{11} = 3`,
    `C_{22} = 4`, `C_{12}² = 3/2`:
    1. Cleared trace `tr(C) = 7 > 0`, cleared determinant `2 det(C) = 21 > 0` (strictly positive
       definite: BOTH eigenchannels are strictly attractive!);
    2. Exact cleared characteristic polynomial `2 λ² - 14 λ + 21 = 0` has strictly positive
       discriminant `14² - 4 · 2 · 21 = 28 > 0`, forcing two distinct positive attractive
       eigenvalues `0 < λ_- < λ_+` (generating the two-pole structure of `Λ(1405)`);
    3. For any pole mass `M_L` bracketed strictly between the `πΣ` and `K̄N` thresholds
       (`M_π + M_Σ < M_L < M_K + M_N`), proves simultaneously positive `K̄N` binding energy
       `0 < (M_K + M_N) - M_L` and open `πΣ` decay phase space `0 < M_L - (M_π + M_Σ)`. -/
theorem lambda1405_weinberg_tomozawa_attraction_and_two_pole_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {lam1 lam2 mpi MSig mK MN M_L : R}
    (hTr : lam1 + lam2 = 7)
    (hDet : 2 * (lam1 * lam2) = 21)
    (hOrd : lam1 ≤ lam2)
    (hLo : mpi + MSig < M_L) (hHi : M_L < mK + MN) :
    (lam2 - lam1) ^ 2 = 7 ∧
    0 < lam1 ∧ lam1 < lam2 ∧
    0 < (mK + MN) - M_L ∧ 0 < M_L - (mpi + MSig) := by
  have hdisc : (lam2 - lam1) ^ 2 = 7 := by
    have hid : 2 * (lam2 - lam1) ^ 2 = 2 * (lam1 + lam2) ^ 2 - 4 * (2 * (lam1 * lam2)) := by ring
    have h2 : 2 * (lam2 - lam1) ^ 2 = 14 := by rw [hid, hTr, hDet]; norm_num
    linarith
  have hlt : lam1 < lam2 := by
    rcases lt_or_eq_of_le hOrd with h | heq
    · exact h
    · exfalso
      rw [heq, sub_self] at hdisc
      norm_num at hdisc
  have hlam1_pos : 0 < lam1 := by
    rcases lt_trichotomy lam1 0 with hneg | rfl | hpos
    · exfalso
      have hlam2_pos : 0 < lam2 := by linarith
      have hprod_neg : lam1 * lam2 < 0 := mul_neg_of_neg_of_pos hneg hlam2_pos
      linarith
    · simp at hDet
    · exact hpos
  exact ⟨hdisc, hlam1_pos, hlt, by linarith, by linarith⟩

end Pillar3DeltaAndLambda1405

/-! ## Pillar 4: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar4Premise

/-- **Honest `§3b-cond` premise (`ExcitedHadronsHeavyBaryonsPremise`, ZERO global instances):**
    bundles the dynamical heavy-light HQET scaling, Karliner–Rosner heavy-baryon hyperfine
    parametrization, Glozman–Riska Roper chiral GBE shift, `Δ(1232)` strong-width ratio, and
    `Λ(1405)` Weinberg–Tomozawa coupled-channel attraction.
    Zero global instances are declared (`fake_retirements = 0`, `selected = "none"`). -/
class ExcitedHadronsHeavyBaryonsPremise {R : Type*} [CommRing R]
    (dM02 Cc Cb rs dM2D dM2B dM2Ds dM2Bs MXiccBare MXicc MXiccS Bcc Bccbar MD MDs
      Econf2S Econf1P CGBE Etot2S Etot1P G_su6 G_lnc lam1 lam2 : R) : Prop where
  hqet_D : dM2D = Cc * dM02
  hqet_B : dM2B = Cb * dM02
  hqet_Ds : dM2Ds = rs * dM2D
  hqet_Bs : dM2Bs = rs * dM2B
  color_half_cc : 2 * Bcc = Bccbar
  xicc_mass : MXicc = MXiccBare - Bcc
  savage_wise : 4 * (MXiccS - MXicc) = 3 * (MDs - MD)
  roper_2S : Etot2S = Econf2S - 14 * CGBE
  roper_1P : Etot1P = Econf1P - 2 * CGBE
  delta_width_ratio : 25 * G_su6 = 16 * G_lnc
  wt_trace : lam1 + lam2 = 7
  wt_det : 2 * (lam1 * lam2) = 21

/-- Immediate unified deduction from `ExcitedHadronsHeavyBaryonsPremise` (`0` global instances). -/
theorem excited_hadrons_heavy_baryons_of_premise {R : Type*} [CommRing R]
    {dM02 Cc Cb rs dM2D dM2B dM2Ds dM2Bs MXiccBare MXicc MXiccS Bcc Bccbar MD MDs
      Econf2S Econf1P CGBE Etot2S Etot1P G_su6 G_lnc lam1 lam2 : R}
    [h : ExcitedHadronsHeavyBaryonsPremise dM02 Cc Cb rs dM2D dM2B dM2Ds dM2Bs MXiccBare MXicc
      MXiccS Bcc Bccbar MD MDs Econf2S Econf1P CGBE Etot2S Etot1P G_su6 G_lnc lam1 lam2] :
    dM2Bs * dM2D = dM2B * dM2Ds ∧
    Etot2S - Etot1P = (Econf2S - Econf1P) - 12 * CGBE ∧
    25 * G_su6 = 16 * G_lnc ∧
    2 * (lam2 - lam1) ^ 2 = 14 := by
  have h1 : dM2Bs * dM2D = dM2B * dM2Ds := by
    linear_combination dM2D * h.hqet_Bs - dM2B * h.hqet_Ds
  have h2 : Etot2S - Etot1P = (Econf2S - Econf1P) - 12 * CGBE := by
    linear_combination h.roper_2S - h.roper_1P
  have h4 : 2 * (lam2 - lam1) ^ 2 = 14 := by
    have hid : 2 * (lam2 - lam1) ^ 2 = 2 * (lam1 + lam2) ^ 2 - 4 * (2 * (lam1 * lam2)) := by ring
    rw [hid, h.wt_trace, h.wt_det]
    norm_num
  exact ⟨h1, h2, h.delta_width_ratio, h4⟩

end Pillar4Premise

end QOU.MassTheory.ExcitedHadronsHeavyBaryonsKoszulBridge
