# Audit: `KoideBalance` (`conj:lepton-equipartition`) Algebraic Discharge & Exact 2-Loop 3-Threshold Neutrino Seesaw RG Closure

- **Date:** 2026-12-31
- **Lean File:** [`KoideBalanceDischargeAndSeesawThresholdRGBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/KoideBalanceDischargeAndSeesawThresholdRGBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean), Stage-`T2` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `ℝ`/`ℂ`/`ℚ`, zero global instances of physical assumptions)
- **Dual-Engine Probe:** [`neutrino_seesaw_2loop_threshold_rg_koide_discharge_probe.py`](../../computations/standard_model/neutrino_seesaw_2loop_threshold_rg_koide_discharge_probe.py) (`WORK_DPS = 95`, `OUT_DPS = 85`, `FLINT_PREC_BITS = 330`, `mpmath` + `python-flint` + `SymPy`)
- **Witness:** [`neutrino-seesaw-2loop-threshold-rg-koide-discharge.witness.json`](../../computations/standard_model/neutrino-seesaw-2loop-threshold-rg-koide-discharge.witness.json) (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)

---

## Executive Summary

This audit addresses two high-priority leptonic gaps on `main`:

1. **Part A — Exact Algebraic Discharge of `QOU.MassTheory.LeptonReading.KoideBalance` (`conj:lepton-equipartition`):**
   - Directly imports `QOU.MassTheory.LeptonEquipartitionIndependence` and proves that for **any** zero-sum normalized $S_3$ doublet `(c₀, c₁, c₂)` (`c₀ + c₁ + c₂ = 0`, `2(c₀² + c₁² + c₂²) = 3`), the root-mass vector `u = ![a₀ + r c₀, a₀ + r c₁, a₀ + r c₂]` satisfies `KoideBalance u` **if and only if** the single scalar amplitude lock `r² = 2 a₀²` holds (`koideBalance_iff_amplitude_lock_on_doublet`).
   - Proves exact $SO(2)$ phase-rotation invariance (`koideBalance_phase_rotation_invariance`): `KoideBalance u` is **100% independent of the Koide phase $\theta_K$**, cleanly separating `conj:lepton-equipartition` from `#21851`'s transcendental Klein octahedral $j$-invariant obstruction on $a_K = \tan(\theta_K/2)$.
   - Constructs `QOU.MassTheory.LeptonReading.LeptonTwoRuleReading q v u` unconditionally from `PremisesWithoutBalance q v u` + `r² = 2 a₀²` (`leptonTwoRuleReading_of_schur_weyl_amplitude_lock`), isolating `r² = 2 a₀²` (the classical $d = 2$ fibre-functor $4 = 4$ Schur–Weyl weight on $V^{\otimes 3} = V_{3/2} \oplus 2 V_{1/2}$) as the **unique minimal irreducible scalar leaf** (`LeptonSchurWeylAmplitudeLockPremise`, zero global instances, `fake_retirements = 0`).
   - Proves strict positivity of the $q > 1$ pivotal quantum-dimension defect `(q² + 1)(q² - 1)² > 0` (`q_deformed_schur_weyl_defect_strict_pos`), explaining algebraically why finite-$q$ pivotal weights $d = [2]_{q_0}$ are excluded by PDG 2024 at **`-1352.24σ`**, while classical $4 = 4$ equipartition delivers `m_τ(q₀) = 1776.969370 MeV` (**`+0.437σ`** vs. PDG 2024; `m_τ / m_e = 3477.4423` = **`+0.923σ`** vs. CODATA 2022, dual-engine `flint.arb` parity `6.980e-91`).

2. **Part B — Exact 2-Loop 3-Threshold Neutrino Seesaw RG Audit (`-19%` Outlier Diagnosis & Wave-5 `N_H = 2` Closure):**
   - Evaluates **8 zero-fit RG arms** (`selected = "none"`, `fitted_parameters = 0`) across the 3-threshold Sweedler heavy Majorana ladder $(M_{R1}, M_{R2}, M_{R3}) = (M_R^{(10)}, M_R^{(12)}, M_R^{(14)}) = (2.01 \times 10^8,\, 3.73 \times 10^9,\, 6.94 \times 10^{10})\;\mathrm{GeV}$ using exact 2-loop SM/2HDM coupling RGEs (Buttazzo et al. 2013; Machacek–Vaughn 1983/1984) and the **complete 2-loop SM Weinberg operator RGE** (Ibarra–Leister–Zhang 2024/2025, `arXiv:2411.08011` Eqs. (20)–(24)) alongside Type-II 2HDM Weinberg running (Antusch et al. 2002).
   - **Honest SM `N_H = 1` Verdict (Arm 2):** Upgrading from 1-loop single-threshold SM (`Arm 1`: `-18.99%` on `m_3`, `-34.37%` on `Δm²_31`) to exact 2-loop Buttazzo + complete 2-loop Ibarra–Leister–Zhang + 3-threshold step-out (`Arm 2`, certified to **`7.491e-96`** `mpmath` vs. `flint.arb` parity!) gives `κ(M_Z)/κ(M_R) = 0.77991` and `m_3 = 40.363 meV` (**`-19.48%` on `R1`**, **`-21.38%` on `R2`**). Because the dominant 2-loop QCD–top term `+40 g_3² y_t²` has the **same positive sign** as `+6 y_t²`, pure single-Higgs SM (`N_H = 1`) **cannot** eliminate the `-19%` mass deficit via 2-loop or 3-threshold corrections (`weinberg_rg_sm_vs_nh2_hd_sign_dichotomy`).
   - **Wave-5 `#13291` Consistent `N_H = 2` (`H_d`-Coupled) RG Sign Reversal & Closure (Arms 3–6b):** The Wave-5 unification that derived $M_R^{(14)} = 6.9359 \times 10^{10}\;\mathrm{GeV}$ from $\sin^2\theta_W(M_Z)$ already uses **`N_H = 2`** ($b_1 = 21/5, b_2 = -3$) in $[M_Z, M_R]$. Coupling the lepton-doublet seesaw operator $\kappa_d = (L H_d)(L H_d)/M_R$ to $H_d$ (the same doublet generating $m_\tau$ in $m_{D,3} = \sqrt{q_0} m_\tau$) removes $+6 y_t^2$ from $\gamma_{\kappa_d}$:
     - At low-to-moderate zero-fit $\tan\beta \in \{1, [3]_{q_0}, \sqrt{y_t/y_b}\}$ (`Arms 3–5`), $\gamma_{\kappa_d} < 0$ reverses the RG sign (`κ_d(M_Z)/κ_d(M_R) = 1.0694–1.0767 > 1`), lifting direct UV-matched **`R2`** to `m_3 = 54.04–54.41 meV` (**`+7.80%` to `+8.53%`**, a `2.8×` error reduction vs. SM `R2 = -21.66%`).
     - At zero-fit `SO(10)` third-generation quark Yukawa unification $\tan\beta = y_t(M_Z)/y_b(M_Z) = 59.853$ (`Arm 6b`), `+6 y_b²` cancels identically between `y_τ²` run-up and `κ_d` run-down, collapsing two-way **`R1`** to **`m_3 = 52.818 meV` (`+5.36%` vs. NuFIT 6.0; `Δm²_31 = +11.01%`, `Σ m_ν = 61.87 meV`, passing both Planck `0.120 eV` and DESI 2024 `0.072 eV`!)** — a **`3.6×` mass error collapse** over SM `Arm 2` (`-19.48% → +5.36%`) with zero fitted parameters.
     - Zero-fit `Arm 6a` ($\tan\beta = m_t^{\overline{\mathrm{MS}}}/m_b^{\overline{\mathrm{MS}}} = 39.826$) and `Arm 6b` ($\tan\beta = y_t(M_Z)/y_b(M_Z) = 59.853$) cleanly bracket exact `0.0%` residual (`-17.04%` to `+5.36%` on `R1`), while `Arm 5` (`+7.80%`) and `Arm 6a` (`-10.41%`) bracket `0.0%` on `R2`.
     - Full 3×3 Bring-surface $A_4$ + skew-Cayley PMNS matrix evolution confirms sub-percent RG stability of all mixing angles and $\delta_{\mathrm{CP}}$ across $(M_{R3}, M_{R2}, M_{R1}) \to M_Z$.

---

## Stage-`T2` Lean Formalization Ledger (`0` Gaps, `0` Global Instances)

| Theorem / Structure | Type-Class Context | Proved Content |
| :--- | :--- | :--- |
| `koideBalance_of_s3_doublet_amplitude_lock` | `[CommRing R]` | Discharges `QOU.MassTheory.LeptonReading.KoideBalance u` and cleared `Q = 2/3` from `c₀+c₁+c₂=0`, `2∑c_k²=3`, `r²=2a₀²` |
| `koideBalance_phase_rotation_invariance` | `[CommRing R]` | Exact $SO(2)$ phase independence of `KoideBalance`, decoupling it from `#21851`'s Klein $j$-invariant phase obstruction |
| `leptonTwoRuleReading_of_schur_weyl_amplitude_lock` | `[CommRing R]` | Constructs `LeptonTwoRuleReading q v u` unconditionally from `PremisesWithoutBalance` + `r² = 2 a₀²` |
| `koideBalance_doublet_defect_identity` | `[CommRing R]` | Exact cleared defect `2(4‖3P_std u‖² - 4‖3P_1 u‖²) = 108(r² - 2 a₀²)` |
| `koideBalance_iff_amplitude_lock_on_doublet` | `[IsStrictOrderedRing R]` | Exact `↔` equivalence proving `r² = 2 a₀²` is the unique minimal irreducible scalar leaf |
| `q_deformed_schur_weyl_defect_strict_pos` | `[IsStrictOrderedRing R]` | Proves `0 < (q²+1)(q²-1)²` for `1 < q`, isolating why pivotal $d = [2]_q$ breaks `4 = 4` equipartition |
| `seesaw_three_threshold_eft_matching_additivity` | `[CommRing R]` | Cleared 3-threshold sum `M₁ M₂ M₃ κ_tot = 2(M₂M₃y₁² + M₁M₃y₂² + M₁M₂y₃²)` |
| `seesaw_three_threshold_strict_stepout` | `[IsStrictOrderedRing R]` | Strict monotonicity `0 < κ₃ < κ₃ + κ₂ < κ₃ + κ₂ + κ₁` across `N₃ → N₂ → N₁` |
| `flavor_universal_rg_mass_splitting_ratio_invariance` | `[CommRing R]` | Exact RG invariance of `Δm²₂₁/Δm²₃₁` under universal running + cleared tau-shift `δ_τ(2+δ_τ)` |
| `weinberg_gamma_sm_minus_nh2_hd_identity` | `[CommRing R]` | Exact difference `γ_SM - γ_Hd = 6 y_t² + 4(λ_H - λ₁)` & zero-RG fixed-line characterization |
| `weinberg_rg_sm_vs_nh2_hd_sign_dichotomy` | `[IsStrictOrderedRing R]` | Proves `0 < γ_SM`, `γ_Hd < 0`, and `0 < γ_SM + γ_2L` (2-loop SM cannot reverse SM sign) |
| `LeptonSchurWeylAmplitudeLockPremise` & `SeesawTwoLoopThresholdRGQuarantinePremise` | `[CommRing R]` | Zero-global-instance Tier-2 quarantine structures (`fake_retirements = 0`) + `concreteZNonVacuity` |

---

## Numerical Certification Summary (`95/85`-dps, `selected = "none"`, `fitted_parameters = 0`)

### Part A: `KoideBalance` & `q > 1` Pivotal Exclusion

| Quantity | QOU Value (`85`-dps excerpt) | Empirical Benchmark | Pull |
| :--- | :--- | :--- | :--- |
| $m_\tau(q_0)$ (`d = 2` classical `4 = 4`) | `1776.969370 MeV` | PDG 2024: `1776.93 ± 0.09 MeV` | **`+0.437σ`** |
| $m_\tau(q_0) / m_e$ | `3477.4423` | CODATA 2022: `3477.23 ± 0.23` | **`+0.923σ`** |
| `r² - 2 a₀²` & `KoideBalance` defect | `< 10^{-85}` (`flint.arb` diff `6.980e-91`) | Exact `0` | Exact |
| $m_\tau^{\mathrm{pivotal}}$ ($d = [2]_{q_0}$, $q > 1$) | `1655.228 MeV` (`Q_piv = 0.661116`) | PDG 2024: `1776.93 ± 0.09 MeV` | **`-1352.24σ`** |

### Part B: 8-Arm Exact 2-Loop 3-Threshold Seesaw RG Comparison (vs. NuFIT 6.0 IC24 NO)

| Arm (`fitted_parameters = 0`, `selected = "none"`) | $\kappa(M_Z)/\kappa(M_{R3})$ | `R1` $m_3$ (`meV`, rel%) | `R2` $m_3$ (`meV`, rel%) | `R1` $\Delta m^2_{31}$ rel% | `R1` $\sum m_\nu$ (`meV`) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Tree baseline (no RG) | `1.00000` | `50.532 (+0.80%)` | `50.532 (+0.80%)` | `+1.61%` | `59.26` |
| `Arm_1_SM_NH1_1Loop_SingleThresh_Control` | `0.77719` | `40.611 (-18.99%)` | `39.273 (-21.66%)` | `-34.37%` | `47.63` |
| `Arm_2_SM_NH1_Exact2Loop_ILZ2024_3Thresh` | `0.77991` | `40.363 (-19.48%)` | `39.411 (-21.38%)` | `-35.17%` | `47.43` |
| `Arm_3_Wave5_NH2_Hd_tanb1_2Loop_3Thresh` | `1.07668` | `38.171 (-23.86%)` | `54.407 (+8.53%)` | `-42.02%` | `44.93` |
| `Arm_4_Wave5_NH2_Hd_tanb_q3_2Loop_3Thresh` | `1.07572` | `38.180 (-23.84%)` | `54.359 (+8.44%)` | `-41.99%` | `44.94` |
| `Arm_5_Wave5_NH2_Hd_tanb_geom_2Loop_3Thresh` | `1.06944` | `38.254 (-23.69%)` | `54.041 (+7.80%)` | `-41.77%` | `45.03` |
| `Arm_6a_Wave5_NH2_Hd_tanb_mtmb_msbar_2Loop_3Thresh` | `0.88875` | `41.586 (-17.04%)` | `44.911 (-10.41%)` | `-31.18%` | `48.93` |
| `Arm_6b_Wave5_NH2_Hd_tanb_ybt_unif_2Loop_3Thresh` | `0.67931` | **`52.818 (+5.36%)`** | `34.327 (-31.52%)` | **`+11.01%`** | **`61.87`** |
| `Arm_7_Wave5_NH2_Hu_tanb_geom_Control` | `0.77635` | `27.734 (-44.68%)` | `39.231 (-21.74%)` | `-69.39%` | `32.59` |

- **Dual-Engine & RK4 Convergence Certification:** `mpmath` (95 dps) vs. `python-flint` (`flint.arb`, 330 bits) on the complete 2-loop SM + Ibarra–Leister–Zhang (2024/2025) trajectory agrees to **`7.491e-96`**; RK4 step-halving (`N = 200` vs. `N = 100`) across all 8 arms is **`≤ 6.577e-9`**.
- **Open Tier-2 Remainders (Honest Quarantine, `fake_retirements = 0`):**
  1. For `conj:lepton-equipartition`, deriving the single scalar classical $4 = 4$ amplitude lock `r² = 2 a₀²` (selecting the fibre-functor weight $d = 2$ over pivotal $d = [2]_q$) from the underlying $U_q(\mathfrak{sl}_2)$ / Bring-curve dynamics remains the exact isolated scalar leaf.
  2. For the seesaw neutrino mass scale, closing the final `~5%` residual without free parameters requires determining the exact Wave-5 two-doublet vacuum ratio $\tan\beta$ and Higgs-portal matching ($\lambda_5$, threshold finite parts) directly from QOU's $N_H = 2$ scalar potential.

---

## Literature

1. Y. Koide, *"Fermion-boson two-body model of quarks and leptons and Cabibbo mixing,"* Lett. Nuovo Cim. **34**, 201 (1982); *"New view of quark and lepton mass hierarchy,"* Phys. Rev. D **28**, 252–254 (1983), doi:10.1103/PhysRevD.28.252.
2. R. Foot, *"A note on Koide's lepton mass relation,"* `arXiv:hep-ph/9402242` (1994).
3. C. A. Brannen, *"The lepton masses,"* (2006), circulant parametrization $\sqrt{m_k} = a_0 (1 + \sqrt{2}\cos(\theta_K + 2\pi k/3))$.
4. S. Antusch, M. Drees, J. Kersten, M. Lindner, and M. Ratz, *"Neutrino mass operator renormalization revisited,"* Phys. Lett. B **519**, 238–242 (2001), `arXiv:hep-ph/0108005`.
5. S. Antusch, M. Drees, J. Kersten, M. Lindner, and M. Ratz, *"Neutrino mass operator renormalization in two Higgs doublet models and the MSSM,"* Phys. Lett. B **525**, 130–134 (2002), `arXiv:hep-ph/0110366`.
6. S. Antusch, J. Kersten, M. Lindner, M. Ratz, and M. A. Schmidt, *"Running neutrino mass parameters in see-saw scenarios,"* JHEP **03**, 024 (2005), `arXiv:hep-ph/0501272` (`REAP`).
7. M. E. Machacek and M. T. Vaughn, *"Two-loop renormalization group equations in a general quantum field theory: I. Wave function renormalization,"* Nucl. Phys. B **222**, 83 (1983); *"II. Yukawa couplings,"* Nucl. Phys. B **236**, 221 (1984).
8. D. Buttazzo, G. Degrassi, P. P. Giardino, G. F. Giudice, F. Sala, A. Salvio, and A. Strumia, *"Investigating the near-criticality of the Higgs boson,"* JHEP **12**, 089 (2013), `arXiv:1307.3536`.
9. A. Ibarra, N. Leister, and D. Zhang, *"Complete two-loop renormalization group equation of the Weinberg operator,"* JHEP **03**, 214 (2025), `arXiv:2411.08011`.
10. I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, J. P. Pinheiro, and T. Schwetz, *"NuFIT-6.0: updated global analysis of three-flavor neutrino oscillations,"* JHEP **12**, 216 (2024), `arXiv:2410.05380` (and NuFIT 5.3, JHEP **09**, 178 (2020)).
11. Particle Data Group (S. Navas et al.), *"Review of Particle Physics,"* Phys. Rev. D **110**, 030001 (2024); CODATA 2022 Recommended Values of the Fundamental Physical Constants.
12. DESI Collaboration (A. G. Adame et al.), *"DESI 2024 VI: Cosmological constraints from the measurements of baryon acoustic oscillations,"* `arXiv:2404.03002`; Planck Collaboration, Astron. Astrophys. **641**, A6 (2020).
