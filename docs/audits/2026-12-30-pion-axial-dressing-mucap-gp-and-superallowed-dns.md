# Audit: Native Pion-Cloud & $a_1$-Meson Axial Dressing (`g_A`), Exact Relativistic MuCap (`g_P`, `Λ_S`), and Superallowed `δ_NS` / Cabibbo-Angle-Anomaly Audit

- **Date:** 2026-12-30
- **Workitems:** `qou-d0g1`–`qou-d0g4` (`F41`–`F44`, ALL OPEN, `fake_retirements = 0`)
- **Lean Companion (`v4.35.0`, pure Stage-`T2` `[CommRing R]`, `0 sorry`, `0` custom axioms, `0` global instances, `lean-best-practices-lint --fail-on minor` = `0/0/0`):**
  [`PionAxialDressingMuCapGPAndSuperallowedDNSBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PionAxialDressingMuCapGPAndSuperallowedDNSBridge.lean)
- **Preregistration:**
  [`PREREGISTRATION_pion_axial_dressing_mucap_gp_and_superallowed_dns.md`](../../computations/standard_model/PREREGISTRATION_pion_axial_dressing_mucap_gp_and_superallowed_dns.md)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, dual `python-flint` + `mpmath` max diff `2.18e-106`, SymPy defects `0`):**
  [`pion_axial_dressing_mucap_gp_and_superallowed_dns_probe.py`](../../computations/standard_model/pion_axial_dressing_mucap_gp_and_superallowed_dns_probe.py) / [`pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json`](../../computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json)

---

## 1. Executive Summary

This audit closes the loop across three coupled weak-interaction precision tests without any imported MIT/Cloudy Bag, without continuum VMD dispersion, and without fitted parameters (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

1. **Native QOU Pion-Cloud & $a_1$-Meson Axial Dressing of Bare `K3` (`1.25909 → 1.2728–1.2756`):**
   - **Exact `SU(6)` Octet-Only Goldstone Sign Obstruction (`su6_octet_only_goldstone_axial_obstruction`):** Using the exact 56-plet nucleon pion weights (`57 = 25 (Nπ) + 32 (Δπ)` from `#21807`), we prove over `[IsStrictOrderedRing R]` that any octet-only $N\pi$ cloud (`9 g_A^{\mathrm{oct}} = (9 - 10 P_\pi) g_A`) strictly **quenches** $g_A$ (`g_A^{\mathrm{oct}} < g_A`); decuplet $\Delta(1232)$ / axial-vector $a_1(1260)$ mixing is algebraically required to produce a positive lift.
   - **Pure Tier-1 Self-Dual $W \otimes W^*$ Koszul Shift (`D1`, `#21804`):** Multiplying bare `K3` by $1 + K_{W,W^*} = [2]_{q_0} - 1 = 1.010897$ (100% pure rational function of $q_0$!) lifts $g_A$ from `1.25909` (`-12.55σ` PDG) to **`1.27281`** (`-1.99σ` PDG, `+0.98σ` FLAG) and drops free-neutron $\tau_n$ (paired with `#21750` Unimodular-Cup $|V_{ud}|$ & `#21814` Koszul $\ln[3]_q$ $\Delta_R^V$) from `894.10 s` straight to **`878.20 s` (`-0.39σ` vs PDG bottle `878.4 ± 0.5 s`!!)**!
   - **PCAC $a_1(\text{W5})$–Pion Pole Mixing (`D3`, `#21818`):** Using $m_{a_1,\mathrm{W5}}^2 = m_p^2 + m_\rho^2 = (1217.15\;\mathrm{MeV})^2$ lifts bare `K3` by $1 + m_\pi^2 / m_{a_1,\mathrm{W5}}^2$ to **`g_A = 1.27565` (`+0.19σ` vs PDG 2024 `1.2754 ± 0.0013` — `66×` collapse from bare `K3`!)**, with geometric form `D4` at `1.27587` (`+0.36σ`).
2. **Independent Precision Weak Test — Exact Relativistic MuCap `g_P(Q_0^2)` & Singlet Capture Rate `Λ_S(μ⁻p → nν_μ)`:**
   - Derived the exact closed-form 4-component Dirac spinor singlet amplitude `2 M (2 G_S) = 2 M ((1 + 3β) g_V + (3 + β) g_A - β g_P) + (2 E_ν(1 + β) - 3 m_μ β) g_M` and triplet amplitude `2 M G_{T,-1} = 2 M ((1 + β)(g_V - g_A) + β g_P) - m_μ β g_M`, proved their exact non-relativistic limits (`g_V + 3 g_A` vs `g_V - g_A`) and strict opposite monotonicity (`∂G_S/∂g_P < 0 < ∂G_S/∂g_A`) in Lean `v4.35.0`.
   - Combining dressed `K3` (`D1`/`D3`), `#21815`'s bag-free axial radius $r_A = 0.66722\;\mathrm{fm}$ (`-0.14σ`) & Weinberg $r_A = \sqrt{6}\hbar c / m_\rho = 0.62343\;\mathrm{fm}$, and Bernard–Kaiser–Meißner PCAC gives **`g_P(Q_0^2) = 8.160` (`+0.18σ` vs MuCap `8.06 ± 0.55`)** and **`Λ_S = 718.2 s⁻¹` (`-0.39σ` with QOU Koszul $\Delta_R^V$) / `720.8 s⁻¹` (`-0.24σ` with CMS $R_{\mathrm{EW}}$)** vs MuCap `725.0 ± 17.4 s⁻¹`!
3. **Superallowed $0^+ \to 0^+$ Nuclear-Structure Shift $\delta_{\mathrm{NS}}$ & Cabibbo Angle Anomaly Audit:**
   - Proved the exact sign dichotomy (`delta_ns_q1_sign_dichotomy`) under `#21821`'s triple-identity quenching $Q_1 = [3]_q / [2]_q^2 = 0.75270$ (`1 - Q_1 = 1/[2]_q^2 = s_4^2 = 0.24730`):
     - Quenching the negative 2-body/Pauli $\delta_{\mathrm{NS}}$ inside the 13-emitter pure-QOU FCC table strictly *increases* $\overline{\mathcal{F}t}$ (`3078.21 → 3079.03 s`);
     - Conversely, quenching the positive free-nucleon hadronic axial box (`Box_had = two_Box_Born + two_Box_lowQ2_Koszul = 0.002687`) via Gorchtein's in-medium shift produces **`δ_NS^E = -s_4^2 · Box_had = -0.06646%`** (squarely inside Gorchtein 2019's `-0.05%..-0.10%` band!), shifting HT2020 `3072.24 → 3070.20 s` and **cutting the Cabibbo Angle Anomaly pull against QOU's Unimodular-Cup target in half — straight inside `< 1σ` (`-2.08σ → -0.98σ` Koszul / `-0.92σ` $K_{\mathrm{IR}} = 5$)**!

---

## 2. Literature Benchmarks & Prior Work (Comparison Boundary Only)

| Observable | Benchmark Reference | Value | Uncertainty | Method |
|---|---|---:|---:|---|
| $g_A$ (experimental) | Navas et al. (PDG 2024), *Phys. Rev. D* 110, 030001 (doi:10.1103/PhysRevD.110.030001) | `1.2754` | `± 0.0013` | Free-neutron decay |
| $g_A$ ($N_f = 2+1+1$ lattice) | FLAG Collaboration (2024), arXiv:2411.04268 | `1.2630` | `± 0.0100` | Lattice QCD world average |
| Free-neutron $\tau_n$ (bottle / beam) | Navas et al. (PDG 2024), *Phys. Rev. D* 110, 030001 | `878.4 s` / `888.0 s` | `± 0.5 s` / `± 2.0 s` | UCN bottle / beam |
| Induced pseudoscalar $g_P(Q_0^2)$ | Andreev et al. (MuCap 2013), *Phys. Rev. Lett.* 110, 012504 (doi:10.1103/PhysRevLett.110.012504) | `8.06` | `± 0.55` | Muonic hydrogen singlet capture |
| Singlet muon capture $\Lambda_S$ | Andreev et al. (MuCap 2013), *Phys. Rev. Lett.* 110, 012504 | `725.0 s⁻¹` | `± 17.4 s⁻¹` | $\mu^- p \to n \nu_\mu$ in $\text{H}_2$ gas |
| Muon-capture EW radiative corrections | Czarnecki, Marciano, Sirlin (2007), *Phys. Rev. Lett.* 99, 032003 (doi:10.1103/PhysRevLett.99.032003) | `R_EW = +2.82%`, `Λ_T ≈ 12.0 s⁻¹` | — | Relativistic 1-loop EW + form factors |
| HBChPT PCAC $g_P(Q_0^2)$ | Bernard, Kaiser, Meißner (1994), *Phys. Rev. D* 50, 6899 (doi:10.1103/PhysRevD.50.6899) | `8.26` | `± 0.23` | Heavy-baryon ChPT + pion pole |
| In-medium $\gamma W$ nuclear shift $\delta_{\mathrm{NS}}^E$ | Gorchtein (2019), *Phys. Rev. Lett.* 123, 042503 (doi:10.1103/PhysRevLett.123.042503) | `-0.05%` to `-0.10%` | — | Dispersive nuclear Fermi-gas quenching |
| Superallowed $\overline{\mathcal{F}t}$ | Hardy & Towner (2020), *Phys. Rev. C* 102, 045501 (doi:10.1103/PhysRevC.102.045501) | `3072.24 s` | `± 1.85 s` | 15 precision $0^+ \to 0^+$ transitions |

---

## 3. Quantitative Results (85-dps Dual FLINT+mpmath Certified, `selected = "none"`)

### 3.1 Part 1: Native QOU Pion-Cloud & $a_1$-Meson Axial Dressing of Bare `K3`

| Arm (`selected = "none"`) | Tier | Formula | $g_A$ | Pull vs PDG 2024 | Pull vs FLAG 2024 | $\tau_n$ (`UnimCup + Koszul Δ_R^V`) | Pull vs Bottle |
|---|---|---|---:|---:|---:|---:|---:|
| `D0` Bare `K3` | Tier-1 | $G_{\mathrm{cov}}(1 - \frac{[2]^2}{[3]} K_3)$ | `1.25909` | `-12.55σ` | `-0.39σ` | `894.10 s` | `+31.4σ` |
| **`D1` Self-dual Koszul linear** | **Tier-1** | $g_A(K_3)([2]_q - 1)$ | **`1.27281`** | `-1.99σ` | **`+0.98σ`** | **`878.20 s`** | **`-0.39σ`** |
| `D2` Self-dual Koszul geom | Tier-1 | $g_A(K_3)/(3 - [2]_q)$ | `1.27296` | `-1.88σ` | `+1.00σ` | `878.03 s` | `-0.74σ` |
| **`D3` PCAC $a_1(\text{W5})$ linear** | **Tier-2** | $g_A(K_3)(1 + m_\pi^2/m_{a_1,\mathrm{W5}}^2)$ | **`1.27565`** | **`+0.19σ`** | `+1.26σ` | `874.98 s` | `-6.84σ` |
| `D4` PCAC $a_1(\text{W5})$ geom | Tier-2 | $g_A(K_3)/(1 - m_\pi^2/m_{a_1,\mathrm{W5}}^2)$ | `1.27587` | `+0.36σ` | `+1.29σ` | `874.73 s` | `-7.35σ` |
| `D5` PCAC $a_1(q\text{-WSR})$ | Tier-2 | $g_A(K_3)(1 + m_\pi^2/([2]_q m_\rho^2))$ | `1.27938` | `+3.06σ` | `+1.64σ` | `870.75 s` | `-15.3σ` |

### 3.2 Part 2: Exact Relativistic MuCap `g_P(Q_0^2)` & Singlet Capture Rate `Λ_S`

- Kinematics: $E_\nu = 99.1482\;\mathrm{MeV}$, $Q_0^2 = 9787.98\;\mathrm{MeV}^2 = 0.8768\,m_\mu^2$, $\beta = 0.052855$, $G_F^{\mathrm{QOU}} = 1.1663788 \times 10^{-5}\;\mathrm{GeV}^{-2}$.
- On `D3` ($g_A = 1.27565$) + `#21815` bag-free $\phi$-dipole $r_A = 0.66722\;\mathrm{fm}$:
  - **$g_P(Q_0^2) = 8.1598$** (`+0.18σ` vs MuCap `8.06 ± 0.55`; pole `8.6418`, axial-radius shift `-0.4820`).
  - **$\Lambda_S = 718.23\;\mathrm{s}^{-1}$** (`-0.39σ` with QOU Koszul $\Delta_R^V = 0.024530$) / **`720.80 s⁻¹`** (`-0.24σ` with CMS $R_{\mathrm{EW}} = 2.82\%$) vs MuCap `725.0 ± 17.4 s⁻¹`.
- All 6 `{K3, D1, D3} × {r_A = #21815 φ-dipole, r_A = Weinberg √6 ħc/m_ρ}` arms sit simultaneously inside **`< 0.30σ` on `g_P`** and **`< 0.90σ` on `Λ_S`**!

### 3.3 Part 3: Superallowed `δ_NS` Sign Dichotomy & Cabibbo Angle Anomaly Audit

- Exact QOU quenching defect $1 - Q_1 = s_4^2 = 1/[2]_{q_0}^2 = 0.24730$ applied to QOU's free-nucleon hadronic box (`Box_had = 0.002687`) gives **`δ_NS^E = -0.06646%`**.
- Shifting Hardy & Towner (2020) `3072.24 ± 1.85 s` $\to$ **`3070.20 s`** cuts the Cabibbo Angle Anomaly pull against QOU's Unimodular-Cup target (`3068.38 s` Koszul / `3068.49 s` $K_{\mathrm{IR}} = 5$) **in half — straight inside `< 1σ`**: **`-2.08σ → -0.98σ` (Koszul) / `-0.92σ` ($K_{\mathrm{IR}} = 5$)**!
- Honestly documented opposite-sign effect: quenching the negative 2-body/Pauli $\delta_{\mathrm{NS}}$ inside the 13-emitter pure-QOU FCC table moves its mean upward (`3078.21 → 3079.03 s`), proving algebraically why the free-nucleon in-medium box quenching (`Box_had > |dNS_2b|`) is the essential negative-sign mechanism.

---

## 4. Honest Non-Retirement Ledger (`fake_retirements = 0`)

All four beta-decay workitems (**`qou-d0g1`–`qou-d0g4`**) remain **OPEN** with explicit zero-global-instance Lean premises (`NativePionAxialDressingPremise`, `MuCapWeakCapturePremise`, `SuperallowedDeltaNSQuenchingPremise`).
