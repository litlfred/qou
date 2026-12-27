# Gap #9 Wave-4 Audit: Zero-Fit Superallowed $0^+ \to 0^+$ Nuclear $\overline{\mathcal{F}t}$ Master Constant, First-Row CKM Unitarity & Solar $pp$-Fusion $S_{11}(0)$ Bridge

**Date:** 2026-12-24  
**Branch:** `antigravity/gap9-wave4-superallowed-ft-and-solar-pp`  
**Status:** Complete, zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), 115/85-dps `python-flint` Arb + `mpmath` certified, pure Stage-`T2` Lean 4.24.0 verified (`0 sorry`, `0` custom axioms, `0/0/0` lint).

---

## 1. Executive Summary

This Wave-4 study performs a simultaneous zero-fit precision test across nuclear weak decays, quark-mixing unitarity, and stellar astrophysics by uniting five merged QOU closures on the single proton-anchored deformation parameter $q_0$:

1. **Form C Bloch $B_3$ fine-structure constant** $1/\alpha_{\mathrm{EM}} = 137.0359991737$ (`master-atlas-80dps.witness.json`).
2. **Promoted custodial $\sigma = -1$ Higgs VEV & Fermi constant** $G_F = 1.166378768 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`#18946`, `+58.4 ppb`, `+0.114σ`).
3. **Bring-curve unitary CKM moduli** $|V_{ud}| = 0.97413275$ (Stage 3A ribbon-framed) / $0.97419594$ (Stage 3B asymmetric Iwahori) (`#18921`, exact `SU(3)` first-row unitarity $|\Delta_{\mathrm{CKM}}| < 10^{-84}$).
4. **Retired-`F8` $c_{\gamma W} = 4$ chiral-VMD inner radiative corrections $\Delta_R^V$** (`#18907`, Sector-5 sharp $0.023976$, Weinberg V–A two-pole $\ln 3$ $0.024522$, Reeb dipole $k=2$ $0.024577$).
5. **Two-sector Pathway A1 neutron–proton mass splitting** $\Delta m_{np} = 1.29336788\;\mathrm{MeV}$ (`+35.37 eV`, `#18915`/`#18935`), **Cloudy Bag nucleon axial charge** $g_A = 1.26562$ (`#18924`), and **zero-fit coupled-tensor deuteron binding** $B_d \in [2.1830, 2.2959]\;\mathrm{MeV}$ (`#18947`).

### Key Headline Results

| Observable | Pre-Swarm Baseline | QOU Wave-4 Zero-Fit Bridge | External Benchmark | Pull / Collapse |
|---|---|---|---|---|
| Superallowed $K/(\hbar c)^6$ | — | $8120.276182 \times 10^{-10}\;\mathrm{GeV}^{-4}\cdot\mathrm{s}$ | $8120.27648(26) \times 10^{-10}$ (Hardy–Towner 2020) | $-0.037\;\mathrm{ppm}$ |
| Superallowed $\overline{\mathcal{F}t}$ (Stage 3A + QOU Sector-5) | $3038.94\;\mathrm{s}$ (`-18.0σ`, Stage 0 `2×2`) | **`3071.39 s`** (`-0.0276%`) | $3072.24 \pm 1.85\;\mathrm{s}$ (HT 2020) | **`-0.46σ`** (`39.3×` collapse) |
| Superallowed $\overline{\mathcal{F}t}$ (Stage 3A + QOU Weinberg $\ln 3$) | $3038.94\;\mathrm{s}$ (`-18.0σ`) | **`3069.76 s`** (`-0.0808%`) | $3072.24 \pm 1.85\;\mathrm{s}$ (HT 2020) | **`-1.34σ`** (`13.4×` collapse) |
| Superallowed $\overline{\mathcal{F}t}$ (Stage 3A + Marciano–Sirlin) | $3041.67\;\mathrm{s}$ (`-16.5σ`) | **`3072.49 s`** (`+0.0082%`) | $3072.24 \pm 1.85\;\mathrm{s}$ (HT 2020) | **`+0.14σ`** |
| First-row CKM unitarity $\Delta_{\mathrm{CKM}}$ | $0$ (2×2 only) | **Exact $0$ (`< 10⁻⁸⁴`)** | $+0.00150 \pm 0.00069$ (CAA with Weinberg $\ln 3$ & PDG $|V_{us}|$) | Structurally unitary |
| Solar $pp$ phase space $f_{pp}(W_0^{pp})$ | $0.165582$ (`+16.53%`, `R2`) | **`0.142050`** (`-0.0320%`, Pathway A1) | $0.142096$ (CODATA $\Delta m_{np}$, AME $B_d$) | **`516.9×` collapse** |
| Solar $S_{11}(0)$ (Pathway A1 + PDG $g_A$ + KB $\Lambda^2 = 7.05$) | $4.6724 \times 10^{-25}$ (`+16.56σ`, `R2`) | **`4.0084 × 10⁻²⁵ MeV·b`** (`-0.041%`) | $4.01(4) \times 10^{-25}\;\mathrm{MeV}\cdot\mathrm{b}$ (Solar Fusion II) | **`-0.041σ`** (`407.3×` collapse) |
| Solar $S_{11}(0)$ (Pathway A1 + PDG $g_A$ + Analytic BL $\Lambda_{\mathrm{NLO}}^2$) | — | **`3.9720 × 10⁻²⁵ MeV·b`** (`-0.95%`) | $4.01(4) \times 10^{-25}\;\mathrm{MeV}\cdot\mathrm{b}$ | **`-0.95σ`** (`0` MEC) |
| Solar $S_{11}(0)$ (Pathway A1 + Cloudy Bag $g_A$ + KB $\Lambda^2$) | — | **`3.9471 × 10⁻²⁵ MeV·b`** (`-1.57%`) | $4.01(4) \times 10^{-25}\;\mathrm{MeV}\cdot\mathrm{b}$ | **`-1.57σ`** |
| End-to-end zero-fit QOU $B_d \in [2.1830, 2.2959]\;\mathrm{MeV}$ | — | **`[2.682, 6.915] × 10⁻²⁵ MeV·b`** | $4.01(4) \times 10^{-25}\;\mathrm{MeV}\cdot\mathrm{b}$ | Cleanly brackets SF-II |
| Weak-coupling-free product $\overline{\mathcal{F}t}\cdot S_{11}(0)$ | — | $1.21167585 \times 10^{-21}\;\mathrm{MeV}\cdot\mathrm{b}\cdot\mathrm{s}$ | Exact cancellation of $G_F, |V_{ud}|, \Delta_R^V$ | Certified to `< 2.2 × 10⁻¹³⁵` |

---

## 2. Superallowed $0^+ \to 0^+$ Master Constant $\overline{\mathcal{F}t}$ & First-Row CKM Unitarity

### 2.1 Master Formula & Custodial $\sigma = -1$ Precision
For superallowed Fermi $0^+ \to 0^+$ nuclear $\beta$-transitions, the CVC-protected master constant is:
$$\overline{\mathcal{F}t} = \frac{K}{2\,G_F^2\,|V_{ud}|^2\,(1 + \Delta_R^V)}, \qquad \frac{K}{(\hbar c)^6} = \frac{2\pi^3 \hbar \ln 2}{m_e^5} \times 10^{12} = 8120.276182 \times 10^{-10}\;\mathrm{GeV}^{-4}\cdot\mathrm{s}.$$

All arms are reported transparently with `selected = "none"` at QOU's promoted custodial $\sigma = -1$ $G_F = 1.166378768 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`#18946`) against Hardy & Towner (2020) combined $\overline{\mathcal{F}t} = 3072.24 \pm 1.85\;\mathrm{s}$:

| $\Delta_R^V$ Arm | $\Delta_R^V$ | Stage 3A $\overline{\mathcal{F}t}$ (s) | Pull (Stage 3A) | Stage 3B $\overline{\mathcal{F}t}$ (s) | Pull (Stage 3B) |
|---|---|---|---|---|---|
| QOU Sector-5 sharp (`arm0`, `F8` $c_{\gamma W}=4$) | `0.0239764` | **`3071.39`** | **`-0.46σ`** (`-0.028%`) | **`3070.99`** | **`-0.67σ`** (`-0.041%`) |
| QOU VMD monopole $k=1$ (`arm3`) | `0.0241783` | **`3070.79`** | **`-0.79σ`** (`-0.047%`) | `3070.39` | `-1.00σ` |
| QOU Weinberg V–A $\ln 3$ (`arm1`) | `0.0245223` | **`3069.76`** | **`-1.34σ`** (`-0.081%`) | **`3069.36`** | **`-1.56σ`** (`-0.094%`) |
| QOU Reeb dipole $k=2$ (`arm2`) | `0.0245770` | `3069.59` | `-1.43σ` (`-0.086%`) | `3069.19` | `-1.65σ` |
| External: Marciano–Sirlin (2006) | `0.02361` | **`3072.49`** | **`+0.14σ`** (`+0.008%`) | **`3072.09`** | **`-0.08σ`** (`-0.005%`) |
| External: Cirigliano et al. (2023) | `0.02426` | `3070.54` | `-0.92σ` | `3070.14` | `-1.13σ` |
| External: Ma et al. lattice (2024) | `0.02439` | `3070.15` | `-1.13σ` | `3069.75` | `-1.34σ` |
| External: Seng et al. dispersion (2018) | `0.02467` | `3069.31` | `-1.58σ` | `3068.92` | `-1.80σ` |

By contrast, the pre-Bring Stage 0 `2×2` baseline ($|V_{ud}| = 0.979060$) yields $\overline{\mathcal{F}t} = 3038.94\;\mathrm{s}$ (`-18.0σ` excluded). Bring-curve Stage 3A collapses the $\overline{\mathcal{F}t}$ residual by **`13.4×` (Weinberg $\ln 3$)** to **`39.3×` (Sector-5 sharp)**, placing every single QOU retired-`F8` arm strictly inside `±1.65σ` of Hardy–Towner 2020.

### 2.2 First-Row CKM Unitarity & the Cabibbo Angle Anomaly (CAA)
The Bring-curve CKM realizations (`#18921`) are structurally unitary over `SU(3)`:
$$\Delta_{\mathrm{CKM}} \equiv 1 - |V_{ud}|^2 - |V_{us}|^2 - |V_{ub}|^2 = 0 \quad (|\Delta_{\mathrm{CKM}}| < 10^{-84}).$$
Conversely, inverting Hardy–Towner $\overline{\mathcal{F}t} = 3072.24(1.85)\;\mathrm{s}$ at QOU custodial $G_F$ and combining with PDG 2024 $|V_{us}| = 0.22431(85)$ and $|V_{ub}| = 0.00382(20)$ reproduces the exact Cabibbo Angle Anomaly mechanism proved algebraically in `cabibbo_angle_anomaly_from_DeltaRV_shift`:
- At Marciano–Sirlin (`0.02361`): $|V_{ud}|_{\mathrm{ext}} = 0.974173$, $\Delta_{\mathrm{CKM}} = +0.000658$ (`0.96σ` — consistent with unitarity; note how close $0.974173$ is to QOU Stage 3A `0.974133` and Stage 3B `0.974196`!).
- At QOU Weinberg $\ln 3$ (`0.024522`): $|V_{ud}|_{\mathrm{ext}} = 0.973739$, $\Delta_{\mathrm{CKM}} = +0.001503$ (`2.19σ`).
- At Seng et al. dispersion (`0.02467`): $|V_{ud}|_{\mathrm{ext}} = 0.973669$, $\Delta_{\mathrm{CKM}} = +0.001640$ (`2.39σ`).

Thus QOU predicts exact first-row unitarity (`Δ_CKM = 0`) with $|V_{ud}| \approx 0.97413\text{–}0.97420$ and $|V_{us}| \approx 0.22567\text{–}0.22594$, aligning with the $K_{\ell 2}/K_{\ell 3}$ high-$|V_{us}|$ branch (`0.2253`) and cleanly diagnosing the CAA as the interplay of $\Delta_R^V$ (`+0.0009` shift from Marciano–Sirlin to dispersion) and nuclear-structure / $|V_{us}|$ tension.

---

## 3. Solar $pp$-Fusion Astrophysical $S$-Factor $S_{11}(0)$ (`p + p → d + e⁺ + ν_e`)

### 3.1 Exothermic Threshold & `516.9×` Pathway A1 Phase-Space Collapse
The solar $pp$-fusion reaction $p + p \to d + e^+ + \nu_e$ burns exothermically if and only if $B_d > \Delta m_{np} + m_e$ (proved in `solar_pp_exothermic_iff_deuteron_above_neutron_plus_electron`), with maximum kinetic energy release $Q_{pp} = B_d - \Delta m_{np} - m_e$ and dimensionless positron endpoint $W_0^{pp} = (B_d - \Delta m_{np})/m_e$:
- **CODATA/AME benchmark:** $Q_{pp} = 0.420235\;\mathrm{MeV}$, $W_0^{pp} = 1.822379$, repulsive Sommerfeld phase space $f_{pp} = 0.1420957$ (`f_bare = 0.148268`).
- **Pre-swarm `R2` ($\Delta m_{np} = 1.276089\;\mathrm{MeV}$):** $Q_{pp}^{\mathrm{R2}} = 0.437478\;\mathrm{MeV}$ (`+4.10%`), inflating $f_{pp}$ to `0.165582` (**`+16.53%` error**, driving $S_{11}(0)$ to `4.672 × 10⁻²⁵ MeV·b`, **`+16.56σ` excluded**!).
- **Pathway A1 ($\Delta m_{np} = 1.293368\;\mathrm{MeV}$, `+35.37 eV`):** $Q_{pp}^{\mathrm{A1}} = 0.420199\;\mathrm{MeV}$ (`-0.0084%`), giving $f_{pp}^{\mathrm{A1}} = 0.1420503$ (**`-0.0320%` error — a `516.9×` collapse in solar phase-space error**!).

### 3.2 Exact Bethe–Critchfield / Kamionkowski–Bahcall $S_{11}(0)$ & Analytic Bethe–Longmire $\Lambda_{\mathrm{NLO}}^2(0)$
With identical-proton $S$-wave statistical factor $2$ and triplet spin weight $3$ ($2 \times 3 = 6$), the zero-energy astrophysical $S$-factor is:
$$S_{11}(0) = \frac{6}{\pi}\,\alpha_{\mathrm{EM}}\,m_p\,(G_F\,|V_{ud}|\,g_A)^2\,(1 + \Delta_R^V)\,m_e^5\,f_{pp}(W_0^{pp})\,\frac{\Lambda^2(0)}{\gamma^3}\,\frac{(\hbar c)^2}{100}, \qquad \gamma = \sqrt{m_p B_d}.$$

Using the exact analytic Bethe–Longmire (1950) / Kong–Ravndal (2001) Coulomb-distorted effective-range overlap with Bohr radius $R_B = \hbar c / (\alpha_{\mathrm{EM}} m_p) = 28.8190\;\mathrm{fm}$ and $\chi = 1/(\gamma R_B) = 0.149867$:
$$\Lambda_{\mathrm{NLO}}(0) = \frac{e^{\chi} - \gamma a_{pp}\bigl(1 - \chi e^{\chi} E_1(\chi)\bigr) + \tfrac{1}{4}\gamma^2 a_{pp}(\rho_t + r_{pp})}{\sqrt{1 - \gamma\rho_t}} = 2.64312 \implies \Lambda_{\mathrm{NLO}}^2(0) = 6.9861$$
(and with the Bethe–Longmire effective-range relation $\rho_t^{\mathrm{BL}} = 2(1 - 1/(\gamma a_t))/\gamma = 1.7532\;\mathrm{fm}$, $\Lambda_{\mathrm{NLO}}^2(0) = 6.9625$, within $0.9\%\text{–}1.2\%$ of Kamionkowski & Bahcall's potential-model + 2-body axial MEC value $\Lambda_{\mathrm{KB}}^2(0) = 7.05$).

Evaluated across transparent combinations of QOU arms against Adelberger et al. (*Solar Fusion II*, 2011) $S_{11}(0) = (4.01 \pm 0.04) \times 10^{-25}\;\mathrm{MeV}\cdot\mathrm{b}$:

| Arm | $S_{11}(0)$ ($10^{-25}\;\mathrm{MeV}\cdot\mathrm{b}$) | Rel. Err. vs SF-II | Pull ($\sigma$) |
|---|---|---|---|
| Pre-swarm `R2` + PDG $g_A$ + KB $\Lambda^2 = 7.05$ | `4.6724` | `+16.52%` | **`+16.56σ`** (excluded) |
| **Pathway A1 + custodial $G_F$ + Stage 3A + Weinberg $\ln 3$ + PDG $g_A$ + KB $\Lambda^2$** | **`4.0084`** | **`-0.041%`** | **`-0.041σ`** (**`407.3×` collapse**) |
| **Pathway A1 + custodial $G_F$ + Stage 3A + Weinberg $\ln 3$ + PDG $g_A$ + Analytic BL $\Lambda_{\mathrm{NLO}}^2$** | **`3.9720`** | **`-0.947%`** | **`-0.95σ`** (`0` MEC) |
| **Pathway A1 + custodial $G_F$ + Stage 3A + Weinberg $\ln 3$ + Cloudy Bag $g_A$ + KB $\Lambda^2$** | **`3.9471`** | **`-1.568%`** | **`-1.57σ`** |
| Pathway A1 + custodial $G_F$ + Stage 3B + Weinberg $\ln 3$ + Cloudy Bag $g_A$ + KB $\Lambda^2$ | `3.9477` | `-1.555%` | `-1.56σ` |
| Pathway A1 + custodial $G_F$ + Stage 3A + Weinberg $\ln 3$ + Cloudy Bag $g_A$ + BL $\Lambda_{\mathrm{NLO}}^2$ | `3.9114` | `-2.460%` | `-2.47σ` |
| End-to-end zero-fit QOU $B_d = 2.1830\;\mathrm{MeV}$ (Reeb Coester core) + Cloudy Bag $g_A$ + BL | `2.6822` | `-33.11%` | Lower bracket |
| End-to-end zero-fit QOU $B_d = 2.2959\;\mathrm{MeV}$ (Reeb $q^9$ smooth) + Cloudy Bag $g_A$ + BL | `6.9148` | `+72.44%` | Upper bracket |

Notice the extraordinary astrophysical sensitivity of $S_{11}(0)$ to $B_d$ ($\partial \ln S_{11}/\partial \ln B_d \approx +18$, because $Q_{pp} \approx 0.42\;\mathrm{MeV}$ is a fine cancellation between $B_d \approx 2.225\;\mathrm{MeV}$ and $\Delta m_{np} + m_e \approx 1.804\;\mathrm{MeV}$!): QOU's $\pm 3\%$ coupled-tensor deuteron binding bracket `[2.1830, 2.2959] MeV` (`#18947`) cleanly brackets the Solar Fusion II value, and pinning $B_d$ to sub-`0.1%` in future nuclear-potential work will sharpen the fully end-to-end $S_{11}(0)$ prediction directly into the `1%` solar-neutrino band.

---

## 4. Weak-Coupling-Free Master Cancellation Identity $\overline{\mathcal{F}t}\cdot S_{11}(0)$

Eliminating $G_F^2 |V_{ud}|^2 (1 + \Delta_R^V)$ identically between $\overline{\mathcal{F}t}$ and $S_{11}(0)$ yields the exact weak-coupling-free identity proved in `superallowed_ft_solar_pp_master_product_reduced`:
$$\pi\,\gamma^3\,\overline{\mathcal{F}t}\,S_{11}(0) = 3\,\alpha_{\mathrm{EM}}\,m_p\,K\,m_e^5\,g_A^2\,f_{pp}(W_0^{pp})\,\Lambda^2(0).$$

Our 115-dps `python-flint` Arb ball verification certifies that $\overline{\mathcal{F}t}\cdot S_{11}(0) = 1.2116758512 \times 10^{-21}\;\mathrm{MeV}\cdot\mathrm{b}\cdot\mathrm{s}$ is strictly invariant across distinct $(G_F, |V_{ud}|, \Delta_R^V)$ arms (`custodial σ=-1 + Stage 3A + Weinberg ln 3` vs `legacy σ=+1 + Stage 3B + Sector-5 sharp`) with ball difference `[+/- 2.13e-135]`, tying solar luminosity directly to nuclear superallowed $\beta$-decay and the nucleon axial charge $g_A^2$ without any electroweak-coupling or $\gamma W$-box ambiguity.

---

## 5. Formal Verification & QA Summary

- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/SuperallowedFtAndSolarPPBridge.lean` (registered in `QOU.lean`).
  - **20 declarations** (4 cleared-denominator Stage-`T2` definitions + 16 proved theorems, including concrete $\mathbb{Z}$ non-vacuity witness).
  - Pure `[CommRing R]` / `[IsStrictOrderedRing R]`, targeted Mathlib imports only, `0 sorry`, `0` custom axioms, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` half-power hits, `0/0/0` lint.
- **High-Precision Probe & Witness:** `computations/standard_model/superallowed_ft_and_solar_pp_bridge_probe.py` $\to$ `computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json`.
  - `14/14` assertions passing, `115`-dps `flint.arb` + `95/85`-dps `mpmath` (`with mp.workdps(WORK_DPS):`), `0` float64 entry points, `0` `import math`, `0` non-exact compute hits, strict 2-step `producerSha` verified.

---

## 6. Literature References

1. **J. C. Hardy & I. S. Towner**, *Superallowed $0^+ \to 0^+$ nuclear $\beta$ decays: 2020 critical survey, with implications for $V_{ud}$ and CKM unitarity*, Phys. Rev. C **102**, 045501 (2020).
2. **C.-Y. Seng, M. Gorchtein, H. H. Patel & M. J. Ramsey-Musolf**, *Reduced Hadronic Uncertainty in the Determination of $V_{ud}$*, Phys. Rev. Lett. **121**, 241804 (2018).
3. **W. J. Marciano & A. Sirlin**, *Improved Calculation of Electroweak Radiative Corrections and the Value of $V_{ud}$*, Phys. Rev. Lett. **96**, 032002 (2006).
4. **V. Cirigliano, W. Dekens, E. Mereghetti & O. Tomalak**, *Effective field theory for radiative corrections to charged-current processes: Vector coupling*, Phys. Rev. D **108**, 053003 (2023).
5. **P.-X. Ma, X. Feng, M. Gorchtein, L.-C. Jin, K.-F. Liu, C.-Y. Seng, B.-G. Wang & Z.-L. Zhang**, *Lattice QCD Calculation of Electroweak Box Contributions to Superallowed Nuclear and Neutron Beta Decays*, Phys. Rev. Lett. **132**, 191901 (2024).
6. **H. A. Bethe & C. L. Critchfield**, *The Formation of Deuterons by Proton Combination*, Phys. Rev. **54**, 248 (1938).
7. **H. A. Bethe & C. Longmire**, *The Effective Range of Nuclear Forces II. Photo-Disintegration of the Deuteron*, Phys. Rev. **77**, 647 (1950).
8. **J. N. Bahcall & R. M. May**, *The Rate of the Proton-Proton Reaction and Some Related Reactions*, Astrophys. J. **155**, 501 (1969).
9. **M. Kamionkowski & J. N. Bahcall**, *The Rate of the Proton-Proton Reaction*, Astrophys. J. **420**, 884 (1994).
10. **X. Kong & F. Ravndal**, *Proton-Proton Fusion in Effective Field Theory*, Phys. Rev. C **64**, 044002 (2001).
11. **E. G. Adelberger et al.**, *Solar fusion cross sections. II. The $pp$ chain and CNO cycles*, Rev. Mod. Phys. **83**, 195 (2011).
12. **Particle Data Group (S. Navas et al.)**, *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
