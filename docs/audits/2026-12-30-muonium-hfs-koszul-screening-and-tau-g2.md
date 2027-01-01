# Audit: Independent 11.4 ppb Muonium HFS Test of Koszul Muon Screening & Zero-Fit QOU Tau $g_\tau - 2$ Prediction

- **Date:** 2026-12-30
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/MuoniumHfsAndTauGMinus2Bridge.lean` (Stage `T2`, locally compiled with Lean `v4.35.0`: `0` errors, `0` warnings, `0 sorry`)
- **Witness Producer:** `computations/standard_model/muonium_hfs_koszul_screening_and_tau_g2_probe.py`
- **Witness Artifact:** `computations/standard_model/muonium-hfs-koszul-screening-and-tau-g2.witness.json`
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` measurement-based assertions, `0` raw `float64`.

---

## 1. Executive Summary

This bridge performs an independent `11.4 ppb` atomic-spectroscopy cross-sector test uniting QOU's Form-C fine-structure constant (`1/\alpha_0 = 137.0359991737`), PR `#21813`'s zero-fit quantum-Koszul hadronic vacuum polarization (`K1`/`K2` at PR `#21804`'s `m_\rho = 775.311 MeV`), PR `#21747`'s custodial electroweak VEV (`v_{\mathrm{weak}} = 246.21964 GeV`), PR `#21778`'s closed `\sin^2\theta_W(M_Z) = 0.2313156`, and PR `#21768`'s Dedekind `S`-duality Koszul muon screening (`E_\hbar = 210.793 ppb`, `E_{\mathrm{meta}} = 211.252 ppb`) + Koide `Q = 2/3` tau mass seam (`m_\tau/m_e = 3477.441638`):

1. **Muonium Ground-State Hyperfine Splitting $\Delta\nu_{\mathrm{HFS}}(\mathrm{Mu})$ (`4 463 302.776(51) kHz` LAMPF 1999):**
   - **Bare unscreened QOU (`Vol(4_1)/\hbar_q^2 = 206.76832637`, Arm `M0`):** `4 463 301.84109 kHz` — a **`-934.91 Hz` (`-209.5 ppb`, `-18.33\sigma`)** deficit against LAMPF.
   - **Koszul-screened QOU (`#21768` `E_\eta`, Arm `M1`, QOU `K2` HVP):** `4 463 302.76820 kHz` — **`-7.80 Hz` (`-1.75 ppb`, `-0.153\sigma`)**, a **`119.9\times` collapse** straight into `< 0.2\sigma` of LAMPF with zero fitted parameters.
   - **Metaplectic half-weight QOU (`#21768` `E_{\mathrm{meta}}`, Arm `M2`, QOU `K2` HVP):** `4 463 302.77022 kHz` — **`-5.78 Hz` (`-1.30 ppb`, `-0.113\sigma`)**, a **`161.7\times` collapse**!
   - **Zero-fit QOU Muonium Hadronic VP $\Delta\nu_{\mathrm{had}}(\mathrm{Mu})$ (ZERO external $e^+e^-$ data!):** `0.23573 kHz` (`K1`, `-0.82\sigma`) and **`0.23730 kHz` (`K2`, `-0.17\sigma` vs CEK 2002 `0.2377(24) kHz`)**.
   - **Zero-fit QOU Weak $Z$-Exchange Shift:** `-0.064883 kHz` directly from `v_{\mathrm{weak}} = 246.21964 GeV`.

2. **Tau Lepton Anomalous Magnetic Moment $a_\tau = (g_\tau - 2)/2$:**
   - **Exact 2-loop mass-dependent QED** cross-certified between Passera Eq. (1.13) dilogarithm closed form and Bernstein-ellipse dispersive `y = \operatorname{arccosh}(\sqrt{s}/(2 m_j))` quadrature to **`8.62 \times 10^{-110}`**:
     `A_2^{(4)}(m_\tau/m_e) = 2.02428003`, `A_2^{(4)}(m_\tau/m_\mu) = 0.36164874`.
   - **QOU Zero-Fit `a_\tau^{\mathrm{HVP,LO}}` (all-`s` Brodsky–de Rafael kernel on `#21813` `K1`/`K2`, ZERO external $e^+e^-$ data!):**
     - **`K1` (`#21804` `m_\rho`, Sakurai `\alpha_\rho = 2`):** **`338.42 \times 10^{-8}`** (`+0.25\sigma` vs Eidelman–Passera 2007 `337.5(3.7) \times 10^{-8}`, `+0.47\sigma` vs ETMC Lattice `335.3(6.7) \times 10^{-8}`).
     - **`K2` (`#21804` `m_\rho`, `q`-Koszul `\alpha_\rho^{(q)} = 3[2]_q/[3]_q`):** **`340.33 \times 10^{-8}`** (`+0.76\sigma` vs EP07, `+0.75\sigma` vs ETMC Lattice).
   - **QOU 1-loop EW + Tier-2 2-loop EW:** `a_\tau^{\mathrm{EW}} = (55.034 - 7.74) \times 10^{-8} = 47.29 \times 10^{-8}` (`-0.21\sigma` vs EP07 `47.4(5) \times 10^{-8}`).
   - **Total QOU Zero-Fit Prediction for $a_\tau$:**
     - **`K1`:** **`0.001 177 2198`** (`1177.220 \times 10^{-6}`, **`+0.20\sigma`** vs Eidelman–Passera `1177.21(5) \times 10^{-6}`).
     - **`K2`:** **`0.001 177 2389`** (`1177.239 \times 10^{-6}`, **`+0.58\sigma`** vs Eidelman–Passera `1177.21(5) \times 10^{-6}`).
   - Both predictions sit squarely inside LHC Pb–Pb UPC 95% CL bounds (`CMS 2024: [-0.0042, 0.0062]`, `ATLAS 2023: [-0.057, 0.024]`) and provide a sharp zero-fit target for Belle-II radiative `\tau` decays and HL-LHC UPC runs.

---

## 2. Tier-1 vs. Tier-2 Separation & Honest Open Boundaries

| Layer | Status | Contents |
| :--- | :--- | :--- |
| **Tier 1 (Exact QOU Algebra & Lean `v4.35.0`)** | Proved (`0 sorry`, `0` warnings) | `QOU.StandardModel.MuoniumHfsAndTauGMinus2Bridge`: exact cleared polynomial factorization `r_1^2(r_2+1)^3 - r_2^2(r_1+1)^3 = (r_2 - r_1)(r_1^2 r_2^2 - 3 r_1 r_2 - r_1 - r_2)`, shifted positivity at `r \ge 2` proving Koszul screening `r_{\mathrm{bare}} = r_{\mathrm{scr}}(1 + E_\hbar)` **strictly raises** `E_F` (`E_{\mathrm{bare}} < E_{\mathrm{scr}}`), strict reduced-mass cubic bounds `(1+x)^3(1 - 3x) < 1 < (1+x)^3(1 - 3x + 6x^2)` for all `x > 0`, elasticity bounds `0 < (1-2x)/(1+x) < 1`, weak `Z`-exchange sign `d_{\mathrm{weak}} < 0`, 1-loop EW `m_\ell^2` scaling, and universal charged-lepton ordering `a_e < a_\mu < a_\tau`. |
| **Tier 1 (115/85-dps Exact Computation)** | Ball-certified (`4/4` assertions) | Proton-pinned `q_0`, Dedekind `S`-duality `E_\hbar` / `E_{\mathrm{meta}}` (agreeing with 2800-term Euler product to `3.45 \times 10^{-118}`), Koide `Q = 2/3` `r_\tau`, Form-C `1/\alpha_0`, custodial `v_{\mathrm{weak}}`, 1L/2L/3L universal QED `A_1^{(2,4,6)}`, and exact 2L mass-dependent `A_2^{(4)}` (dilogarithm vs dispersive quadrature agreement `8.62 \times 10^{-110}`). |
| **Tier 2 (Continuum Bridges & Literature Inputs)** | Explicitly quarantined | (i) Continuum RChT–Gounaris–Sakurai + 3-loop pQCD hadronic spectral density (`K1`/`K2`, pure-QOU derivation remains tracked under `qou-d0g7` — NOT retired here); (ii) EGS (2001) / CODATA 2022 higher-order pure-QED Muonium radiative-recoil shift (`+4.819 kHz`); (iii) Aoyama–Kinoshita–Nio (2019) 4L/5L universal and `e/\mu` mass-dependent QED; (iv) Passera (2007) 3L mass-dependent `\tau` QED (`46.3921 + 7.01021 + 3.34797`); (v) Czarnecki–Krause–Marciano 2L EW (`-7.74 \times 10^{-8}`) and Krause (1997) / EP07 higher-order hadronic (`+7.6 \times 10^{-8}` HHO VP + `5.0 \times 10^{-8}` HLbL). |

---

## 3. Numerical Verification Table (Comparison Boundary)

### 3.1 Muonium Ground-State HFS vs. LAMPF 1999 (`4 463 302.776(51) kHz`)

| Arm | `m_\mu/m_e` | `\Delta\nu_{\mathrm{had}}` (kHz) | `\Delta\nu_{\mathrm{HFS}}` (kHz) | Residual (Hz) | Rel. Diff (ppb) | Tension (`\sigma`) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `M0` Bare unscreened (`Vol(4_1)/\hbar_q^2`, `K2`) | `206.76832637` | `0.23730` | `4 463 301.84109` | `-934.91` | `-209.47` | `-18.33\sigma` |
| `M1` Koszul-screened (`E_\eta`, `K2`, `cR_{\mathrm{FormC}}`) | `206.76828279` | `0.23730` | `4 463 302.76820` | `-7.80` | `-1.75` | `-0.15\sigma` |
| `M2` Metaplectic half-weight (`E_{\mathrm{meta}}`, `K2`) | `206.76828269` | `0.23730` | `4 463 302.77022` | `-5.78` | `-1.30` | `-0.11\sigma` |

### 3.2 Tau Anomalous Magnetic Moment $a_\tau = (g_\tau - 2)/2$

| Component | QOU `K1` (`\alpha_\rho = 2`) | QOU `K2` (`\alpha_\rho^{(q)}`) | Eidelman–Passera 2007 Ref |
| :--- | :--- | :--- | :--- |
| `a_\tau^{\mathrm{QED}}` (`\times 10^{-8}`) | `117 323.67` | `117 323.67` | `117 324(2)` |
| `a_\tau^{\mathrm{EW}}` (`\times 10^{-8}`) | `47.29` | `47.29` | `47.4(5)` |
| `a_\tau^{\mathrm{HVP,LO}}` (`\times 10^{-8}`) | `338.42` (`+0.25\sigma`) | `340.33` (`+0.76\sigma`) | `337.5(3.7)` |
| `a_\tau^{\mathrm{HHO+HLbL}}` (`\times 10^{-8}`, Tier 2) | `12.60` | `12.60` | `12.6(3.0)` |
| **Total `a_\tau` (`\times 10^{-6}`)** | **`1177.220` (`+0.20\sigma`)** | **`1177.239` (`+0.58\sigma`)** | **`1177.21(5)`** |

---

## Literature

1. W. Liu et al. (LAMPF Muonium HFS Collaboration), *High Precision Measurements of the Ground State Hyperfine Structure Interval of Muonium and of the Muon Magnetic Moment*, Phys. Rev. Lett. **82**, 711 (1999).
2. M. I. Eides, H. Grotch, and V. A. Shelyuto, *Theory of Light Hydrogenlike Atoms*, Phys. Rept. **342**, 63–261 (2001); M. I. Eides, Phys. Lett. B **795**, 113 (2019).
3. A. Czarnecki, S. I. Eidelman, and S. G. Karshenboim, *Muonium Hyperfine Structure and Hadronic Effects*, Phys. Rev. D **65**, 053004 (2002).
4. E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2018*, Rev. Mod. Phys. **93**, 025010 (2021); P. J. Mohr et al., *CODATA 2022* (2024).
5. M. Passera, *Precise Mass-Dependent QED Contributions to Leptonic $g - 2$ at Order $\alpha^2$ and $\alpha^3$*, Phys. Rev. D **75**, 013002 (2007) [arXiv:hep-ph/0610413]; arXiv:hep-ph/0702027.
6. S. Eidelman and M. Passera, *Theory of the $\tau$ Lepton Anomalous Magnetic Moment*, Mod. Phys. Lett. A **22**, 159–179 (2007) [arXiv:hep-ph/0701260]; S. Eidelman et al., arXiv:hep-ph/0702026.
7. S. Laporta and E. Remiddi, *The Analytical Value of the Electron $(g - 2)$ at Order $\alpha^3$ in QED*, Phys. Lett. B **379**, 283–291 (1996).
8. T. Aoyama, T. Kinoshita, and M. Nio, *Theory of the Anomalous Magnetic Moment of the Electron*, Atoms **7**, 28 (2019).
9. A. Czarnecki, B. Krause, and W. J. Marciano, *Electroweak Fermion Loop Contributions to the Muon Anomalous Magnetic Moment*, Phys. Rev. D **52**, R2619 (1995); Phys. Rev. Lett. **76**, 3267 (1996).
10. B. Krause, *Higher-Order Hadronic Contributions to the Anomalous Magnetic Moment of Leptons*, Phys. Lett. B **390**, 392–400 (1997).
11. A. Keshavarzi, D. Nomura, and T. Teubner, *$g - 2$ of Charged Leptons, $\alpha(M_Z^2)$, and the Hyperfine Splitting of Muonium*, Phys. Rev. D **101**, 014029 (2020).
12. D. Giusti and S. Simula (ETMC Collaboration), *Lepton Anomalous Magnetic Moments in Lattice QCD+QED*, PoS LATTICE2019, 104 (2019) [arXiv:1910.03874].
13. CMS Collaboration, *Observation of $\gamma\gamma \to \tau^+\tau^-$ in Proton-Proton Collisions and Limits on the Anomalous Electromagnetic Moments of the $\tau$ Lepton*, Phys. Rev. Lett. **133**, 181802 (2024); ATLAS Collaboration, Phys. Rev. Lett. **131**, 151802 (2023); DELPHI Collaboration, Eur. Phys. J. C **35**, 159 (2004).
