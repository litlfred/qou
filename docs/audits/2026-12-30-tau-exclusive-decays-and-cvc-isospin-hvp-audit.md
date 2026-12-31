# Exclusive Hadronic $\tau$ Decays ($\tau \to \pi\nu_\tau$, $\tau \to K\nu_\tau$, $\tau \to \pi^-\pi^0\nu_\tau$) & Exact CVC Isospin-Breaking HVP Audit

- **Date:** 2026-12-30
- **Branch:** `antigravity/w5-tau-exclusive-cvc-isospin-2026-12-30`
- **Lean Module (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/TauExclusiveDecaysAndCvcIsospinHvpBridge.lean`
- **Dual-Engine Probe:** `computations/standard_model/tau_exclusive_decays_and_cvc_isospin_hvp_probe.py`
- **Certified 85-dps Witness:** `computations/standard_model/tau-exclusive-decays-and-cvc-isospin-hvp.witness.json`
- **Anti-Fit Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `allPassed = true` (`5/5` mathematical/numerical certification assertions; zero empirical pass/fail gates)
- **Dual-Engine Certification:** `16` certified quantities across independent FLINT `arb` (`135` dps) and `mpmath` (`130` dps), max relative discrepancy `2.45e-125`, max FLINT ball radius `6.97e-128`, GL-48 vs GL-64 relative stability `1.52e-66` ($\tau \to \pi\pi\nu$) and `3.25e-58` ($a_\mu^{\mathrm{HVP},\pi\pi}$ with $\rho\text{–}\omega$ + `polylog(2)` sQED FSR), `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha == d472fdfe39de921cc4df39ff6ec2f10725b8bf86`.

---

## 1. Executive Summary

Building directly on QOU's proton-anchored decay constants (`#21819`), unimodular-cup CKM closure (`#21750`), Koszul vector-meson spectrum & RChT–GS HVP (`#21804`, `#21813`, `#21883`), and chiral-anomaly / HLbL closure (`#21904`), this audit formalizes and dual-engine certifies three pillars:

1. **Exclusive Two-Body $\tau \to P\nu_\tau$ ($P = \pi, K$), Universal $P \to \mu\nu_\mu$ LFU Cancellation, & $K/\pi$ CKM Cross-Check:**
   - Exact cleared Stage-`T2` Lean identities (`tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation`, `lfu_equal_couplings_pure_mass_ratio_law`, `tau_K_over_pi_universal_ckm_decay_constant_ratio`, `tau_K_pi_double_ratio_eliminating_fK_fPi_via_leptonic_Pmu`) eliminate $G_F^2 |V_{uq}|^2 f_P^2$ identically over `[CommRing R]` (certified numerically to `0e-134`).
   - Testing lepton-flavor universality purely from masses, lifetimes, and PDG 2024 branching ratios gives $(g_\tau/g_\mu)_\pi = 0.99724$ (LO) / `0.99645` (with Decker–Finkemeier $\delta R_{\tau/\pi} = +0.16\%$, matching HFLAV24 `0.9958 ± 0.0026`), $(g_\tau/g_\mu)_K = 0.99036$ (LO) / `0.98593` (with $\delta R_{\tau/K} = +0.90\%$, matching HFLAV24 `0.9855 ± 0.0075`), and double ratio $(g_\tau/g_\mu)_K/(g_\tau/g_\mu)_\pi = 0.98945$.
   - Across the four `#21750` framed unimodular-cup CKM arms (`stage4A–stage4D`), pure zero-fit QOU predicts:
     - `BR(τ → πν_τ) = 11.064–11.068%` (`+4.88` to `+4.96 σ` vs PDG `10.82 ± 0.05%`, transparently accounted for by `#21819`'s `+0.97%` $f_\pi = 92.966\;\mathrm{MeV}$ vs PDG `92.07 MeV` since $\Gamma \propto f_\pi^2$; Tier-2 PDG-$f_\pi$ diagnostic gives `10.862%`, `+0.8 σ`),
     - `BR(τ → Kν_τ) = 0.6870–0.6921%` (**`-0.39 σ` to `-0.90 σ`** vs PDG `0.696 ± 0.010%` with `#21819` 1-loop GL85 $f_K/f_\pi = 1.16634$),
     - `BR(τ → Kν)/BR(τ → πν) = 0.06164–0.06212` (`-2.42` to `-2.96 σ` with `#21819` GL85; **`0.06453–0.06504`**, **`+0.26` to `+0.82 σ`** with Tier-2 FLAG24 $f_K/f_\pi = 1.1934$ vs PDG `0.0643 ± 0.0009`).

2. **Exclusive $\tau^- \to \pi^- \pi^0 \nu_\tau$ via Koszul $m_\rho = 775.311\;\mathrm{MeV}$ `RχT–GS` Form Factor:**
   - Using QOU's exact Koszul $m_\rho = 775.311\;\mathrm{MeV}$ (`#21804`) and topological flux couplings $g_{\rho\gamma}$ (`#21813`) with zero fitted parameters (`GL-48 vs GL-64 = 1.52e-66`):
     - `K3_qDeformed` ($g_{\rho\gamma} = \sqrt{4\pi [2]_q}$): **`BR(τ → π⁻π⁰ν_τ) = 25.532%`** (**`+0.47 σ`**, `+0.17%` vs PDG 2024 `25.49 ± 0.09%`),
     - `K1_Sakurai` ($g_{\rho\gamma} = \sqrt{8\pi}$): **`BR(τ → π⁻π⁰ν_τ) = 25.676%`** (`+2.07 σ`, `+0.73%`),
     - `K2_qKoszul` ($g_{\rho\gamma} = \sqrt{12\pi [2]_q/[3]_q}$): **`BR(τ → π⁻π⁰ν_τ) = 25.917%`** (`+4.74 σ`, `+1.67%`),
     - Naive complete-VMD counterfactual `K5_PureGS_KSRF` ($r = g_{\rho\pi\pi}/g_{\rho\gamma} = 1$): `18.414%` (`-78.6 σ`, decisively falsified).
   - Thus QOU's non-KSRF RChT coupling ratio $r = g_{\rho\pi\pi}/g_{\rho\gamma} \approx 1.173\text{–}1.182$ is independently confirmed by the exclusive $\tau \to \pi^-\pi^0\nu_\tau$ branching fraction to `~0.2–1.7%` without fitting a single parameter.

3. **Exact CVC Isospin-Breaking Audit $\Delta a_\mu^{\mathrm{HVP,IB}}(\tau \to e^+e^-)$ & `CMD-3`/`BMW20` vs `BaBar`/`KLOE` Bridge:**
   - Stage-`T2` Lean theorems prove unconditionally that $s^2(\beta_{\pi^\pm\pi^0}^2 - \beta_{\pi^+\pi^-}^2) = (m_{\pi^+}^2 - m_{\pi^0}^2)(2s + m_{\pi^+}^2 - m_{\pi^0}^2) > 0$ (`cvc_phase_space_strict_inequality_mPip_gt_mPi0`), $(m_{\pi^+} + m_{\pi^0})^2 < 4 m_{\pi^+}^2$ (`cvc_threshold_strict_ordering`), short-distance $S_{\mathrm{EW}} > 1$ suppresses $\tau \to e^+e^-$ (`sew_short_distance_suppression_strict`), and lower-wing $\rho\text{–}\omega$ interference ($s < m_\omega^2$) is strictly constructive (`rho_omega_lower_wing_constructive_interference`).
   - Exact 7-stage telescoping IB budget (`telescoping_residual = 0e-125`, `GL-48 vs GL-64 = 3.25e-58`) for `K2` (and `K1`):
     - $\Delta(S_{\mathrm{EW}})$: `-9.70` (QOU LL `1.01918`) / `-11.88 × 10⁻¹⁰` (Marciano–Sirlin `1.0235`),
     - $\Delta(\mathrm{PS}\;\beta_0^3/\beta_-^3)$: **`-7.03 × 10⁻¹⁰`** (strictly negative; Davier 2010: `-7.45`),
     - $\Delta(\Gamma_{\rho,\mathrm{kin}}, +1.052\;\mathrm{MeV})$: **`+3.47 × 10⁻¹⁰`**,
     - $\Delta(\rho\text{–}\omega, \epsilon = 1.97 \times 10^{-3})$: **`+3.25 × 10⁻¹⁰`**,
     - $\Delta(\text{sQED FSR, exact } \mathrm{Li}_2)$: **`+4.35 × 10⁻¹⁰`** (Davier 2010: `+4.22`),
     - Mass-splitting sensitivity: $da_\mu^{\pi\pi}/dm_\rho = -0.889 \times 10^{-10}/\mathrm{MeV}$,
     - Bare-CVC IB (no FSR): `-10.00` (QOU $S_{\mathrm{EW}}$) / `-12.19 × 10⁻¹⁰` (MS $S_{\mathrm{EW}}$); full DHMZ-convention IB (adding FSR + Tier-2 CEN02 $G_{\mathrm{EM}} = -1.92$ + Flores-Baez $\Delta\Gamma_{\pi\pi\gamma} = -3.02$): `-10.59` (QOU $S_{\mathrm{EW}}$) / **`-12.77 × 10⁻¹⁰`** (MS $S_{\mathrm{EW}}$, `+0.97 σ` vs Bruno–Izubuchi–Lehner 2018 `-15.2 ± 2.5`, `+1.75 σ` vs Davier et al. `-16.1 ± 1.9`).
   - Resulting $e^+e^-$ + $\rho\text{–}\omega$ + FSR two-pion and total HVP predictions:
     - **`K1_Sakurai`:** $a_\mu^{\pi\pi} = 505.76 \times 10^{-10}$ (**`-0.07 σ`** vs WP20 `506.0 ± 3.4`, `+1.54 σ` vs KLOE, `-1.96 σ` vs BaBar); total $a_\mu^{\mathrm{HVP,LO}} = 711.39 \times 10^{-10}$ (**`+0.71 σ`** vs BMW20 `707.5 ± 5.5`, **`-0.30 σ`** vs WP25 `713.2 ± 6.1`).
     - **`K2_qKoszul`:** $a_\mu^{\pi\pi} = 509.67 \times 10^{-10}$ (`+1.08 σ` vs WP20, **`-0.93 σ`** vs BaBar `513.2 ± 3.8`, `-1.87 σ` vs DHMZ $\tau$, `-3.89 σ` vs CMD-3 `526.0 ± 4.2`); total $a_\mu^{\mathrm{HVP,LO}} = 715.66 \times 10^{-10}$ (`+1.48 σ` vs BMW20, **`+0.40 σ`** vs WP25 `713.2 ± 6.1`).
   - **Honest Status (`fake_retirements = 0`):** `qou-d0g7` (`F47`) remains **OPEN**; QOU's Koszul RChT–GS spectrum bridges WP20/BaBar/BMW20/WP25 within `~0.1–1.5 σ` while sitting `~16–20 × 10⁻¹⁰` below CMD-3 in the $\pi\pi$ channel.

---

## 2. Stage-`T2` Lean Formalization Summary

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/TauExclusiveDecaysAndCvcIsospinHvpBridge.lean` (imported in `folio/quantum-observable-universe/lean/QOU.lean`).

- Pure `[CommRing R]` (equalities) and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (strict inequalities).
- Verified with Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`; `lean-best-practices-lint --fail-on minor`: `critical=0, major=0, minor=0`; `0` forbidden tokens; `nonexact-compute-audit`: `scan_lean = {}`.
- All `14` polynomial identities independently certified to `0` symbolic defect via SymPy.

| Theorem | Algebraic Class | Statement Certified |
|---|---|---|
| `tau_to_P_vs_P_to_mu_universal_gf_vckm_fp_cancellation` | `[CommRing R]` | Eliminates $G_F^2 |V_{uq}|^2 f_P^2$ identically between $\tau \to P\nu$ and $P \to \mu\nu$ |
| `lfu_equal_couplings_pure_mass_ratio_law` | `[CommRing R]` | Pure mass-ratio LFU law when $g_\tau = g_\mu$ |
| `tau_K_over_pi_universal_ckm_decay_constant_ratio` | `[CommRing R]` | Isolates $|V_{us} f_K / (V_{ud} f_\pi)|^2$ in $\Gamma(\tau \to K\nu)/\Gamma(\tau \to \pi\nu)$ |
| `tau_K_pi_double_ratio_eliminating_fK_fPi_via_leptonic_Pmu` | `[CommRing R]` | Double ratio eliminating both $|V_{us}/V_{ud}|^2$ and $(f_K/f_\pi)^2$ |
| `cvc_exact_isospin_limit_spectral_identity` | `[CommRing R]` | Exact $I=1$ CVC identity $R_{e^+e^-} = 3 v_1^\tau$ when $\beta_0 = \beta_-$ and $|F_0|^2 = |F_-|^2$ |
| `cvc_kinematic_phase_space_beta_sq_exact_difference` | `[CommRing R]` | Exact identity $s^2(\beta_{\pi^\pm\pi^0}^2 - \beta_{\pi^+\pi^-}^2) = (m_{\pi^+}^2 - m_{\pi^0}^2)(2s + m_{\pi^+}^2 - m_{\pi^0}^2)$ |
| `cvc_threshold_shift_exact_factorization` | `[CommRing R]` | $4 m_{\pi^+}^2 - (m_{\pi^+} + m_{\pi^0})^2 = (m_{\pi^+} - m_{\pi^0})(3 m_{\pi^+} + m_{\pi^0})$ |
| `cvc_rho_omega_interference_modulus_sq_decomposition` | `[CommRing R]` | Complex $\rho\text{–}\omega$ interference linear + quadratic modulus-squared decomposition |
| `rcht_gs_form_factor_zero_normalization_and_onshell_scaling` | `[CommRing R]` | $F_\pi(0) = 1$ for any $r = g_{\rho\pi\pi}/g_{\rho\gamma}$ and on-shell $r^2 m^4 + m^2\Gamma^2$ scaling |
| `tau_kinematic_weight_polynomial_and_parton_normalization` | `[CommRing R]` | $(1-x)^2(1+2x) = 1 - 3x^2 + 2x^3$ and cleared integral normalization $\int_0^1 = 1/2$ |
| `cvc_isospin_breaking_telescoping_budget` | `[CommRing R]` | Exact 7-stage telescoping IB budget with zero algebraic remainder |
| `cvc_phase_space_strict_inequality_mPip_gt_mPi0` | `[IsStrictOrderedRing R]` | Unconditional $\beta_{\pi^+\pi^-}^2(s) < \beta_{\pi^\pm\pi^0}^2(s)$ for all $s > 0$, $0 < m_{\pi^0} < m_{\pi^+}$ |
| `cvc_threshold_strict_ordering` | `[IsStrictOrderedRing R]` | Strict threshold ordering $(m_{\pi^+} + m_{\pi^0})^2 < 4 m_{\pi^+}^2$ |
| `tau_phase_space_pion_gt_kaon_strict` | `[IsStrictOrderedRing R]` | Strict phase-space suppression $(m_\tau^2 - m_K^2)^2 < (m_\tau^2 - m_\pi^2)^2$ |
| `rho_omega_lower_wing_constructive_interference` | `[IsStrictOrderedRing R]` | Strictly constructive $\rho\text{–}\omega$ interference below $m_\omega$ ($D_r > 0$) |
| `sew_short_distance_suppression_strict` | `[IsStrictOrderedRing R]` | Strict suppression when dividing by $S_{\mathrm{EW}} > 1$ |
| `tau_exclusive_cvc_isospin_master_capstone` & `nonvacuity_int_witness` | `[CommRing R]` / `Int` | Unified capstone + explicit `Int` non-vacuity witness |

---

## 3. Pillar 1: Exclusive $\tau \to \pi\nu_\tau$, $\tau \to K\nu_\tau$, LFU $g_\tau/g_\mu$, & $K/\pi$ CKM Cross-Check

### 3.1 Pure-Kinematic Universal LFU Test (`g_τ / g_μ`)

| Channel | Kinematic Ratio (QOU $m_\tau^{\mathrm{Koide}}$) | $(g_\tau / g_\mu)_{\mathrm{LO}}$ | $(g_\tau / g_\mu)_{\mathrm{rad,DF94}}$ | HFLAV 2024 Benchmark | Algebraic Cancellation Defect |
|---|---:|---:|---:|---:|---:|
| $\tau \to \pi\nu_\tau / \pi \to \mu\nu_\mu$ | `9757.909271` | `0.997242` | **`0.996445`** | `0.9958 ± 0.0026` | `0e-134` |
| $\tau \to K\nu_\tau / K \to \mu\nu_\mu$ | `476.119696` | `0.990356` | **`0.985929`** | `0.9855 ± 0.0075` | `0e-134` |
| Double ratio $(g_\tau/g_\mu)_K / (g_\tau/g_\mu)_\pi$ | — | — | `0.989447` | `1.0000` (LFU) | `0` (exact) |

### 3.2 Exclusive $\tau \to \pi\nu_\tau$ & $\tau \to K\nu_\tau$ Across `#21750` CKM Arms (`selected = "none"`)

PDG 2024 benchmarks: `BR(τ → πν) = 10.82 ± 0.05%`, `BR(τ → Kν) = 0.696 ± 0.010%`, `BR(τ → Kν)/BR(τ → πν) = 0.0643 ± 0.0009`.

| `#21750` CKM Arm | $|V_{ud}|$ | $|V_{us}|$ | `BR(τ→πν)` QOU [%] ($\sigma$) | Tier-2 PDG $f_\pi$ [%] | `BR(τ→Kν)` QOU GL85 [%] ($\sigma$) | `K/π` QOU GL85+rad ($\sigma$) | `K/π` Tier-2 FLAG24+rad ($\sigma$) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `stage4A_unimodular_cup_ribbon_ad` | `0.974347` | `0.225020` | `11.064` (`+4.88 σ`) | `10.862` | **`0.6921`** (`-0.39 σ`) | `0.06212` (`-2.42 σ`) | **`0.06504`** (`+0.82 σ`) |
| `stage4B_unimodular_cup_asym_ih_ad` | `0.974410` | `0.224746` | `11.065` (`+4.91 σ`) | `10.863` | **`0.6904`** (`-0.56 σ`) | `0.06197` (`-2.59 σ`) | **`0.06487`** (`+0.64 σ`) |
| `stage4C_unimodular_cup_p7_non_n40` | `0.974354` | `0.224991` | `11.064` (`+4.88 σ`) | `10.862` | **`0.6919`** (`-0.41 σ`) | `0.06211` (`-2.44 σ`) | **`0.06502`** (`+0.80 σ`) |
| `stage4D_raw_cup_Es_plus_rib23` | `0.974540` | `0.224185` | `11.068` (`+4.96 σ`) | `10.866` | **`0.6870`** (`-0.90 σ`) | `0.06164` (`-2.96 σ`) | **`0.06453`** (`+0.26 σ`) |
| `stage2_wave14_unframed` | `0.976440` | `0.215758` | `11.111` (`+5.83 σ`) | `10.908` | `0.6363` (`-5.97 σ`) | `0.05687` (`-8.25 σ`) | `0.05954` (`-5.29 σ`) |

---

## 4. Pillar 2: Exclusive $\tau^- \to \pi^- \pi^0 \nu_\tau$ via Koszul $m_\rho = 775.311\;\mathrm{MeV}$ `RχT–GS`

Using `#21804` $m_\rho^{\mathrm{Koszul}} = 775.310925\;\mathrm{MeV}$, $g_{\rho\pi\pi} = m_\rho/(\sqrt{2} f_\pi) = 5.897101$, $\Gamma_{\rho^\pm} = 146.237\;\mathrm{MeV}$, `#21750` `stage4A` $|V_{ud}|$, QOU $S_{\mathrm{EW}}^{\mathrm{LL}} = 1.019176$, and $B_e^{\mathrm{QOU}} = 17.786\%$ (`GL-48 vs GL-64 = 1.52e-66`):

| `#21813` Coupling Arm | $r = g_{\rho\pi\pi}/g_{\rho\gamma}$ | $R_\tau^{\pi\pi}$ | `BR(τ → π⁻π⁰ν_τ)` [%] | Rel. Error vs PDG (`25.49 ± 0.09%`) | Pull ($\sigma$) |
|---|---:|---:|---:|---:|---:|
| `K3_qDeformed_4pi_q2` | `1.17311` | `1.43550` | **`25.532`** | **`+0.17%`** | **`+0.47 σ`** |
| `K1_Sakurai_8pi` | `1.17630` | `1.44358` | **`25.676`** | **`+0.73%`** | `+2.07 σ` |
| `K2_qKoszul_3_q2_over_q3` | `1.18162` | `1.45711` | **`25.917`** | **`+1.67%`** | `+4.74 σ` |
| `K5_PureGS_KSRF_r1` (counterfactual) | `1.00000` | `1.03530` | `18.414` | `-27.76%` | `-78.62 σ` |

---

## 5. Pillar 3: Exact CVC Isospin-Breaking Audit $\Delta a_\mu^{\mathrm{HVP,IB}}(\tau \to e^+e^-)$ & Experimental Bridge

All HVP integrals evaluated in $10^{-10}$ units (`GL-48 vs GL-64 = 3.25e-58`, `FLINT vs mpmath = 2.45e-125`, telescoping residual `0e-125`):

| Quantity [$10^{-10}$] | `K2_qKoszul` | `K1_Sakurai` | Literature Benchmark |
|---|---:|---:|---|
| $a_\mu^{\pi\pi}[\tau\text{ raw, QOU } S_{\mathrm{EW}}]$ | `515.32` | `511.38` | DHMZ $\tau$: `516.2 ± 3.5` |
| $a_\mu^{\pi\pi}[\tau\text{ raw, MS } S_{\mathrm{EW}}]$ | `517.50` | `513.55` | — |
| $\Delta_{\mathrm{IB}}[S_{\mathrm{EW}}]$ (QOU LL / MS) | `-9.70` / `-11.88` | `-9.62` / `-11.79` | DHMZ10: `-12.21` |
| $\Delta_{\mathrm{IB}}[\mathrm{PS}\;\beta_0^3/\beta_-^3]$ | **`-7.03`** | **`-6.99`** | DHMZ10: `-7.45` |
| $\Delta_{\mathrm{IB}}[\Delta\Gamma_{\rho,\mathrm{kin}} = +1.052\;\mathrm{MeV}]$ | `+3.47` | `+3.44` | DHMZ10 kin: `+4.09` |
| $\Delta_{\mathrm{IB}}[\rho\text{–}\omega, \epsilon = 1.97\times 10^{-3}]$ | `+3.25` | `+3.24` | DHMZ10 GS: `+2.80` |
| $\Delta_{\mathrm{IB}}[\text{sQED FSR, exact }\mathrm{Li}_2]$ | `+4.35` | `+4.32` | DHMZ10: `+4.22` |
| Sensitivity $da_\mu^{\pi\pi}/dm_\rho$ [per $+1\;\mathrm{MeV}$] | `-0.889` | `-0.881` | DHMZ10: `~ -1.0 / MeV` |
| **Bare-CVC IB** (no FSR; QOU / MS $S_{\mathrm{EW}}$) | `-10.00` / `-12.19` | `-9.94` / `-12.11` | — |
| **Full DHMZ-conv IB** (incl. FSR + Tier-2 $G_{\mathrm{EM}} = -1.92$ + $\Delta\Gamma_{\pi\pi\gamma} = -3.02$; MS $S_{\mathrm{EW}}$) | **`-12.77`** (`+0.97 σ` BIL18, `+1.75 σ` DHMZ) | **`-12.73`** (`+0.99 σ` BIL18, `+1.78 σ` DHMZ) | BIL18: `-15.2 ± 2.5`; DHMZ: `-16.1 ± 1.9` |
| $a_\mu^{\pi\pi}[e^+e^- + \rho\omega + \mathrm{FSR}]$ | **`509.67`** (`+1.08 σ` WP20, `-0.93 σ` BaBar, `-3.89 σ` CMD-3) | **`505.76`** (**`-0.07 σ`** WP20, `+1.54 σ` KLOE, `-1.96 σ` BaBar) | KLOE `499.6(4.0)`, WP20 `506.0(3.4)`, BaBar `513.2(3.8)`, CMD-3 `526.0(4.2)` |
| Total $a_\mu^{\mathrm{HVP,LO}}$ (`+ #21813` $\omega,\phi,\text{cont}$) | **`715.66`** (`+1.48 σ` BMW20, **`+0.40 σ`** WP25) | **`711.39`** (**`+0.71 σ`** BMW20, **`-0.30 σ`** WP25) | BMW20 `707.5(5.5)`, WP25 `713.2(6.1)` |

### Tier-1 vs Tier-2 Boundary & Open-Gap Accounting (`fake_retirements = 0`)
- **Tier-1 (zero-fit QOU):** $q_0$ (proton anchor), $m_\tau^{\mathrm{Koide}}$, $G_F$, $\alpha(0)^{-1}$ Form C, $S_{\mathrm{EW}}^{\mathrm{LL}}$, `#21819` $f_\pi$ & 1-loop GL85 $f_K/f_\pi$, `#21750` CKM arms, `#21804` $m_\rho^{\mathrm{Koszul}} = 775.311\;\mathrm{MeV}$, `#21813` $g_{\rho\gamma}$ arms (`K1`, `K2`, `K3`) and RChT–GS form factor, exact phase-space IB $\Delta_{\mathrm{PS}}$ and kinematic $\Delta\Gamma_{\rho,\mathrm{kin}}$, and exact Schwinger sQED FSR $\eta_{\mathrm{FSR}}(s)$.
- **Tier-2 (explicitly segregated external / diagnostic inputs):** PDG 2024 lifetimes/BRs/masses ($m_\omega, \Gamma_\omega$), FLAG24 $f_K/f_\pi = 1.1934$, Marciano–Sirlin $S_{\mathrm{EW}} = 1.0235$, Decker–Finkemeier 1994 $\delta R_{\tau/P}$ & $\delta_{\mathrm{EM}}^{K/\pi}$, Davier $\epsilon_{\rho\omega} = 1.97 \times 10^{-3}$, Cirigliano–Ecker–Neufeld 2002 $G_{\mathrm{EM}} = -1.92 \times 10^{-10}$, Flores-Baez et al. 2007 $\Delta\Gamma_{\pi\pi\gamma} = -3.02 \times 10^{-10}$, and experimental comparison benchmarks.
- **Honest Verdict:** `qou-d0g7` (`F47`) remains **OPEN** (`fake_retirements = 0`); full first-principles derivation of $g_{\rho\gamma}$, $\epsilon_{\rho\omega}$, $G_{\mathrm{EM}}(s)$, and the discrete-vs-continuum HVP remainder stays open.

---

## Literature

Prior art and corpus/external sources consulted before deriving and formalizing this audit:

1. **Alemany, R., Davier, M., & Höcker, A. (1998).** *Improved determination of the hadronic contribution to the muon $(g-2)$ and to $\alpha(M_Z^2)$ using new data from hadronic $\tau$ decays*, Eur. Phys. J. C **2**, 123–135 [arXiv:hep-ph/9703220]. (Foundational CVC $\tau \to e^+e^-$ mapping and isospin-breaking framework.)
2. **Cirigliano, V., Ecker, G., & Neufeld, H. (2002).** *Radiative $\tau$ decay and the magnetic moment of the muon*, JHEP **08**, 002 [arXiv:hep-ph/0207310]. (ChPT/RChT calculation of long-distance electromagnetic factor $G_{\mathrm{EM}}(s)$ in $\tau^- \to \pi^-\pi^0\nu_\tau(\gamma)$.)
3. **Davier, M., Hoecker, A., López Castro, G., Malaescu, B., Mo, X. H., Toledo Sánchez, G., Wang, P., Yuan, C. Z., & Zhang, Z. (2010).** *The discrepancy between $\tau$ and $e^+e^-$ spectral functions revisited and the consequences for the muon magnetic anomaly*, Eur. Phys. J. C **66**, 127–136 [arXiv:0906.5443]; **Davier, M., Hoecker, A., Malaescu, B., Yuan, C. Z., & Zhang, Z. (2014).** Eur. Phys. J. C **74**, 2803 [arXiv:1312.1501]; and **Davier et al. (2024)** update (`Δa_μ^{IB} = -16.1 ± 1.9 × 10⁻¹⁰`, `a_μ^{ππ}[τ] = 516.2 ± 3.5 × 10⁻¹⁰`).
4. **Bruno, M., Izubuchi, T., Lehner, C., & Meyer, A. S. (2018).** *On isospin breaking in $\tau$ decays for $(g-2)_\mu$ from Lattice QCD*, PoS LATTICE2018 **135** / Phys. Rev. D **98**, 094507 [arXiv:1811.00508]. (Lattice + phenomenology isospin-breaking shift `Δa_μ^{IB} = -15.2 ± 2.5 × 10⁻¹⁰`.)
5. **Decker, R., & Finkemeier, M. (1994).** *Short and long distance effects in the decay $\tau \to \pi\nu_\tau(\gamma)$*, Nucl. Phys. B **438**, 17–53 [arXiv:hep-ph/9403385]; and **Marciano, W. J., & Sirlin, A. (1988/1993).** Phys. Rev. Lett. **61**, 1815 / **71**, 3629. (Short-distance $S_{\mathrm{EW}}$ and exclusive $\delta R_{\tau/\pi}, \delta R_{\tau/K}, \delta_{\mathrm{EM}}^{K/\pi}$ radiative corrections.)
6. **Hoefer, A., Gluza, J., & Jegerlehner, F. (2002).** *Pion pair production with higher order radiative corrections in low energy $e^+e^-$ collisions*, Eur. Phys. J. C **24**, 51–69 [arXiv:hep-ph/0107154]; and **Flores-Baez, F., Flores-Tlalpa, A., López Castro, G., & Toledo Sánchez, G. (2007).** Phys. Rev. D **74**, 071301. (Exact sQED pointlike pion FSR factor $\eta_{\mathrm{FSR}}(s)$ and $\rho \to \pi\pi\gamma$ radiative width difference.)
7. **Particle Data Group — Navas, S. et al. (2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001; and **HFLAV Collaboration (2024).** (Exclusive $\tau$ branching fractions, lifetimes, and LFU $g_\tau/g_\mu$ averages.)
8. **CMD-3 Collaboration — Ignatov, F. V. et al. (2024).** Phys. Rev. D **109**, 112002; **BMW Collaboration — Borsanyi, S. et al. (2021).** Nature **593**, 51; **Aoyama, T. et al. [WP20] (2020).** Phys. Rep. **887**, 1; **Aliberti, R. et al. [WP25] (2025).** [arXiv:2505.21476].
9. **QOU Internal Corpus & Upstream Bridges Checked:** `computations/standard_model/leptonic_tau_mu_universality_and_lifetime_probe.py`, `hadronic_tau_decay_rtau_bridge_probe.py`, `pion_kaon_form_factors_and_amu_hvp_pipi_bridge_probe.py`, plus PRs `#21750` (unimodular-cup CKM), `#21804` (Koszul $m_\rho = 775.311\;\mathrm{MeV}$), `#21813` (RChT–GS HVP & $g_{\rho\gamma}$ arms), `#21819` ($f_\pi, f_K/f_\pi$), `#21883` (Poisson/Fricke $S$-duality HVP bridge `qou-d0g7`), and `#21904` (ABJ two-photon widths & Knecht–Nyffeler HLbL muon $g-2$ bridge).
