# Nuclear Wave-18 Audit: One-Proton Centrifugal-Barrier WKB Radioactivity and Goldansky Two-Proton Pairing-Driven Drip-Line Radioactivity Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/nuclear-wave18-proton-and-two-proton-drip-line-radioactivity`
- **Protocol:** Strict zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `quadrature_calls = 0`, `105`-dps `flint.arb` ball arithmetic cross-checked at `95`-dps `mpmath`, `85`-dps witness output)
- **Lean Module:** [`ProtonAndTwoProtonDripLineRadioactivityBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ProtonAndTwoProtonDripLineRadioactivityBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Probe & Witness:**
  - [`computations/nuclear/nuclear_wave18_proton_and_two_proton_radioactivity_probe.py`](../../computations/nuclear/nuclear_wave18_proton_and_two_proton_radioactivity_probe.py)
  - [`computations/nuclear/nuclear-wave18-proton-and-two-proton-radioactivity.witness.json`](../../computations/nuclear/nuclear-wave18-proton-and-two-proton-radioactivity.witness.json)

---

## 1. Scientific Objective & Upstream QOU Connections

This wave completes the four-mode drip-line and heavy-nucleus quantum-tunneling quartet built purely from QOU's proton-pinned zero-fit nuclear scales (`r_{0,\mathrm{FCC}} = 1.172060\;\mathrm{fm}` from PR `#18936`, Form C $1/\alpha_{\mathrm{em}}(q_0) = 137.035935$, QHD-I RMF spin–orbit coupling $C_{\mathrm{SO}}^{\mathrm{RMF}} = 0.067044$ from PR `#18928`/`#18975`, QOU Kramers pairing gap scale $\Delta_{\mathrm{Kramers}} = \frac{3}{2} w_{\mathrm{tet}} = 5.926687\;\mathrm{MeV}$ from PR `#18911`/`#18947`, and Thomas–Fermi cusp screening $c_{\mathrm{TF}} = 3^{13/6}/12 = 0.750754$ from PR `#19066`/`#19095`):

- **Wave-12 (`#19066`):** $\alpha$-decay WKB Gamow tunneling across `29.83` decades (`0.4135 dex` RMS).
- **Wave-16 (`#19088`):** Bohr–Wheeler fissility & actinide/superheavy fission barriers (`0.3526 MeV` median).
- **Wave-17 (`#19095`):** Exotic heavy-cluster radioactivity ($^{14}\mathrm{C}\text{--}^{34}\mathrm{Si}$, `0.5943 dex` median) locked to doubly-magic $^{208}\mathrm{Pb}$.
- **Wave-18 (this work):** Proton drip-line radioactivity (extending PR `#19000`'s `4/4` exact proton drip lines) in both:
  1. **One-Proton (`1p`) Radioactivity ($\ell = 0, 2, 5$):** Exact closed-form Coulomb + Langer centrifugal-barrier WKB tunneling across 8 flagship spherical proton emitters ($^{147}\mathrm{Tm}$, $^{147m}\mathrm{Tm}$, $^{151}\mathrm{Lu}$, $^{161}\mathrm{Re}$, $^{161m}\mathrm{Re}$, $^{167}\mathrm{Ir}$, $^{167m}\mathrm{Ir}$, $^{185m}\mathrm{Bi}$), isolating the `3.65–3.92`-decade centrifugal hindrance of $0h_{11/2}$ ($\ell = 5$) orbitals relative to $2s_{1/2}$ ($\ell = 0$) and $1d_{3/2}$ ($\ell = 2$) isomers.
  2. **Ground-State Two-Proton (`2p`) Radioactivity (Goldansky 1960):** Certifying the pure BCS pairing window $S_{2p} < 0 < S_p$ from QOU's zero-fit Kramers pairing gap $\Delta_p^{\mathrm{QOU}} = \frac{3}{2} w_{\mathrm{tet}}/\sqrt{A}$ and evaluating closed-form diproton WKB + Poenaru inner overlap + exact rational Talmi–Moshinsky $jj \to LS$ spectroscopic factors for all three benchmark ground-state $2p$ emitters ($^{45}\mathrm{Fe}$, $^{48}\mathrm{Ni}$, $^{54}\mathrm{Zn}$).

---

## 2. Exact Closed-Form Coulomb + Langer Centrifugal WKB Integral (Zero Quadrature)

For an emitted cluster of charge $Z_c$ (proton $Z_c = 1$, diproton $Z_c = 2$), reduced mass $\mu = m_c m_d / (m_c + m_d)$, screened nuclear decay energy $Q = Q_{\mathrm{exp}} + \Delta E_{\mathrm{scr}}^{\mathrm{TFS}}$, touching radius $R_t = r_{0,\mathrm{FCC}}(A_d^{1/3} + A_c^{1/3})$, and Langer-modified orbital angular momentum $c = (\ell + 1/2)^2 = (2\ell + 1)^2/4$, define
$$a = \frac{2\mu Q}{\hbar^2}, \qquad b = \frac{2\mu Z_c Z_d e^2}{\hbar^2}, \qquad c = \frac{(2\ell + 1)^2}{4}.$$
The classical outer turning point $r_2 > R_t$ is the positive root of $a r_2^2 - b r_2 - c = 0$:
$$r_2 = \frac{b + \sqrt{b^2 + 4ac}}{2a} > r_C = \frac{b}{a}.$$
The radial WKB barrier action $G(\ell) = \int_{R_t}^{r_2} \frac{\sqrt{-a r^2 + b r + c}}{r}\,dr$ admits an **exact elementary closed-form antiderivative** requiring zero numerical quadrature:
$$G(\ell) = \frac{b}{2\sqrt{a}}\left[\frac{\pi}{2} - \arcsin\!\left(\frac{2a R_t - b}{\sqrt{b^2 + 4ac}}\right)\right] - \sqrt{-a R_t^2 + b R_t + c} + \sqrt{c}\,\operatorname{arcosh}\!\left(\frac{b R_t + 2c}{R_t\sqrt{b^2 + 4ac}}\right).$$
Evaluated in `105`-dps `flint.arb` ball arithmetic and cross-checked at `95`-dps `mpmath` (with independent quadrature spot-check agreeing to `2.80e-45`), the maximum certified Arb radius across the entire witness is **`2.935e-100`** and the maximum Arb-vs-`mpmath` difference is **`1.396e-94`**.

The nuclear assault frequency is derived purely from the internal kinetic velocity $\nu_0 = \frac{v_{\mathrm{in}}}{2 R_t}$ with $v_{\mathrm{in}} = \sqrt{2(V_0^{\mathrm{eff}} + Q)/\mu}$ (where $V_0^{\mathrm{eff}} = \hbar^2/(2\mu R_t^2) \cdot (\pi/2)^2$ or QOU Fermi kinetic scale $\varepsilon_F / A_c$), giving $T_{1/2}^{\mathrm{WKB}} = \frac{\ln 2}{\nu_0 S}\exp(2 G(\ell))$ with zero fitted parameters.

---

## 3. Pillar 1: Spherical One-Proton (`1p`) Emitters & $\ell = 0, 2, 5$ Centrifugal Collapse

### 3.1 Full 8-Emitter Benchmark Table (Zero Fit)

| Emitter | Orbital | $\ell$ | $(2\ell+1)^2$ | $Q_p$ (MeV) | $r_C$ (fm) | $r_2$ (fm) | $\Delta\log_{10} T_{\mathrm{cent}}$ | $\log_{10} T_{\mathrm{exp}}$ (s) | Arm A ($\ell=0$) | Arm B (Langer $\ell$) | $\Delta_A$ (dex) | $\Delta_B$ (dex) | $u_j^2$ (RMF-BCS) | $\Delta_C$ (dex) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{147}\mathrm{Tm}$ | $0h_{11/2}$ | 5 | 121 | 1.059 | 91.47 | 97.52 | +3.916 | +0.59 | -2.919 | +0.997 | -3.509 | **+0.407** | 0.901 | +0.453 |
| $^{147m}\mathrm{Tm}$ | $1d_{3/2}$ | 2 | 25 | 1.120 | 86.54 | 87.85 | +0.832 | -3.44 | -3.695 | -2.863 | -0.255 | **+0.577** | 0.645 | +0.768 |
| $^{151}\mathrm{Lu}$ | $0h_{11/2}$ | 5 | 121 | 1.241 | 80.45 | 86.29 | +3.820 | -0.89 | -4.483 | -0.664 | -3.593 | **+0.226** | 0.829 | +0.308 |
| $^{161}\mathrm{Re}$ | $2s_{1/2}$ | 0 | 1 | 1.197 | 88.07 | 88.12 | 0.000 | -3.43 | -2.823 | -2.823 | +0.607 | **+0.607** | 0.053 | +1.886 |
| $^{161m}\mathrm{Re}$ | $0h_{11/2}$ | 5 | 121 | 1.321 | 79.88 | 85.43 | +3.693 | -0.66 | -4.206 | -0.513 | -3.546 | **+0.147** | 0.593 | +0.374 |
| $^{167}\mathrm{Ir}$ | $2s_{1/2}$ | 0 | 1 | 1.070 | 101.01 | 101.06 | 0.000 | -0.96 | -0.542 | -0.542 | +0.418 | **+0.418** | 0.041 | +1.805 |
| $^{167m}\mathrm{Ir}$ | $0h_{11/2}$ | 5 | 121 | 1.245 | 86.97 | 92.40 | +3.653 | +0.88 | -2.817 | +0.836 | -3.697 | **-0.044** | 0.448 | +0.305 |
| $^{185m}\mathrm{Bi}$ | $2s_{1/2}$ | 0 | 1 | 1.607 | 72.80 | 72.85 | 0.000 | -4.16 | -4.845 | -4.845 | -0.685 | **-0.685** | 0.005 | +1.604 |

### 3.2 Summary Collapse & Isomer Centrifugal Ratios

- **All 8 spherical `1p` emitters:**
  - Bare $\ell = 0$ WKB (Arm A): median `2.0968 dex`, RMS `2.5626 dex`.
  - Exact Langer $\ell = 0, 2, 5$ + QOU TFS screening (Arm B): **median `0.4127 dex` (`5.081×` dex collapse)**, **RMS `0.4453 dex` (`5.755×` collapse)**.
- **Four $0h_{11/2}$ ($\ell = 5$) emitters ($^{147}\mathrm{Tm}, ^{151}\mathrm{Lu}, ^{161m}\mathrm{Re}, ^{167m}\mathrm{Ir}$):**
  - Bare $\ell = 0$ fails catastrophically by `-3.51` to `-3.70 dex` (median `3.5695 dex`, i.e., `~3,700×` too fast).
  - Langer $\ell = 5$ collapses the $h_{11/2}$ median error to **`0.1868 dex`** — a **`2,413.6×` half-life accuracy collapse**, hitting $^{167m}\mathrm{Ir}$ to **`-0.044 dex` (`10.7%`)** and $^{161m}\mathrm{Re}$ to **`+0.147 dex`**!
- **Same-nuclide centrifugal isomer ratios ($\log_{10}[T_{1/2}(h_{11/2}) / T_{1/2}(d_{3/2}\text{ or }s_{1/2})]$):**
  - $^{147}\mathrm{Tm}$ ($h_{11/2} / d_{3/2}$): predicted **`3.860`** vs experimental **`4.030`** decades (`-0.170 dex`).
  - $^{161}\mathrm{Re}$ ($h_{11/2} / s_{1/2}$): predicted **`2.311`** vs experimental **`2.770`** decades (`-0.459 dex`).
  - $^{167}\mathrm{Ir}$ ($h_{11/2} / s_{1/2}$): predicted **`1.378`** vs experimental **`1.840`** decades (`-0.462 dex`).
- **Transparent Arm C diagnostic (Spherical RMF-BCS $u_j^2$):**
  - For all four $0h_{11/2}$ emitters, spherical RMF-BCS yields $u_{h_{11/2}}^2 \in [0.448, 0.901]$ and keeps all errors within `0.305–0.453 dex`.
  - For the three $2s_{1/2}$ states ($^{161}\mathrm{Re}, ^{167}\mathrm{Ir}, ^{185m}\mathrm{Bi}$), the purely spherical Nilsson spectrum places $2s_{1/2}$ below the Fermi surface ($u_{2s_{1/2}}^2 = 0.005\text{--}0.053$), inflating Arm C to `1.60–1.89 dex` (`0.6103 dex` overall median, `1.1463 dex` RMS). Physically, $^{185m}\mathrm{Bi}$ is a well-known $Z=82$ intruder $2s_{1/2}$ oblate/prolate configuration and $^{161}\mathrm{Re}, ^{167}\mathrm{Ir}$ exhibit weak quadrupole $2s_{1/2}\text{–}1d_{3/2}$ mixing (Woods & Davids 1997; Delion, Liotta & Wyss 2006) that raises the empirical spectroscopic factor to $S_p \approx 0.3\text{--}0.6$.

---

## 4. Pillar 2: Goldansky True Ground-State Two-Proton (`2p`) Radioactivity

### 4.1 Zero-Fit Certification of the Goldansky Pairing Window ($S_{2p} < 0 < S_p$)

By the Lean theorem `goldansky_window_implies_pairing_gt_sp`, true ground-state `2p` radioactivity ($S_{2p} < 0 < S_p$) is strictly impossible without proton pairing and requires $\Delta_p > Q_{2p}/2$. Evaluating QOU's zero-fit Kramers pairing gap $\Delta_p^{\mathrm{QOU}} = \frac{3}{2} w_{\mathrm{tet}} / \sqrt{A}$ directly certifies the Goldansky window on **all 3 classic `2p` emitters**:

- $^{45}\mathrm{Fe}$: $\Delta_p^{\mathrm{QOU}} = 0.8835\;\mathrm{MeV} > Q_{2p}/2 = 0.5770\;\mathrm{MeV} \implies S_p^{\mathrm{QOU}} = +0.3065\;\mathrm{MeV} > 0 > S_{2p} = -1.154\;\mathrm{MeV}$.
- $^{48}\mathrm{Ni}$: $\Delta_p^{\mathrm{QOU}} = 0.8554\;\mathrm{MeV} > Q_{2p}/2 = 0.6550\;\mathrm{MeV} \implies S_p^{\mathrm{QOU}} = +0.2004\;\mathrm{MeV} > 0 > S_{2p} = -1.310\;\mathrm{MeV}$.
- $^{54}\mathrm{Zn}$: $\Delta_p^{\mathrm{QOU}} = 0.8065\;\mathrm{MeV} > Q_{2p}/2 = 0.7400\;\mathrm{MeV} \implies S_p^{\mathrm{QOU}} = +0.0665\;\mathrm{MeV} > 0 > S_{2p} = -1.480\;\mathrm{MeV}$.

### 4.2 Exact Rational Talmi–Moshinsky $jj \to LS$ Overlaps & Half-Life Collapse

For two valence protons in an $n\ell j$ shell coupled to $J^\pi = 0^+$, the exact harmonic-oscillator Talmi–Moshinsky spatial overlap into a relative $0s$ diproton ($\langle (n\ell)^2 L=0 \mid N_{\mathrm{cm}}, 0s \rangle^2$) multiplied by the exact $jj \to LS$ spin-singlet ($S=0$) recoupling coefficient $\frac{2j+1}{2(2\ell+1)}$ and the center-of-mass recoil factor $\left(\frac{A}{A-2}\right)^{2N_{\mathrm{cm}}}$ ($N_{\mathrm{cm}} = 2n + \ell = 3$ for the $pf$ shell, hence $\left(\frac{A}{A-2}\right)^6$) gives exact rational zero-fit spectroscopic factors (Brown 1991; Blank & Borge 2008):

- **$^{48}\mathrm{Ni}$ ($(0f_{7/2})^8$, closed $Z=28$ subshell, 1 active pair):** $\frac{1}{20} \times \frac{4}{7} = \mathbf{\frac{1}{35}}$, $S_{2p} = \frac{1}{35}\left(\frac{48}{46}\right)^6 = 0.03688$.
- **$^{45}\mathrm{Fe}$ ($(0f_{7/2})^6$, seniority-0 pair count $\frac{6(8-6)}{8} = \frac{3}{2}$):** $\frac{3}{2} \times \frac{1}{35} = \mathbf{\frac{3}{70}}$, $S_{2p} = \frac{3}{70}\left(\frac{45}{43}\right)^6 = 0.05630$.
- **$^{54}\mathrm{Zn}$ ($(1p_{3/2})^2$):** $\frac{21}{80} \times \frac{2}{3} = \mathbf{\frac{7}{40}}$, $S_{2p} = \frac{7}{40}\left(\frac{54}{52}\right)^6 = 0.21947$.

Combined with the closed-form Poenaru inner overlap action $2 G_{\mathrm{in}}(2p)$ inside $R_t$, the 3 Goldansky `2p` emitters collapse from bare diproton WKB (`2.1773 dex` median) to **`0.4066 dex` median / `0.3848 dex` RMS (`5.355×` dex collapse)**:

| Emitter | Shell | $Q_{2p}$ (MeV) | $P_{\mathrm{TM}}$ (exact) | $S_{2p}^{\mathrm{tot}}$ | $T_{1/2}^{\mathrm{exp}}$ (ms) | $\log_{10} T_{\mathrm{exp}}$ (s) | Arm A (bare) | Arm B (+Poenaru) | Arm C (+TM & recoil) | $\Delta_A$ (dex) | $\Delta_C$ (dex) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{45}\mathrm{Fe}$ | $(0f_{7/2})^6$ | 1.154 | $3/70$ | 0.05630 | 2.8 | -2.55 | -4.727 | -3.684 | **-2.434** | -2.177 | **+0.116** |
| $^{48}\mathrm{Ni}$ | $(0f_{7/2})^8$ | 1.310 | $1/35$ | 0.03688 | 2.1 | -2.68 | -4.771 | -3.707 | **-2.273** | -2.091 | **+0.407** |
| $^{54}\mathrm{Zn}$ | $(1p_{3/2})^2$ | 1.480 | $7/40$ | 0.21947 | 1.98 | -2.70 | -4.945 | -3.874 | **-3.215** | -2.245 | **-0.515** |

---

## 5. Formal Stage-T2 Lean 4.24.0 Certification

[`ProtonAndTwoProtonDripLineRadioactivityBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/ProtonAndTwoProtonDripLineRadioactivityBridge.lean) compiles cleanly (`scripts/lean-direct-cone.sh -j 1`, `ok=1`, `0 sorry`, `0` custom axioms, `lean-best-practices-lint`: `critical=0, major=0, minor=0`) over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` with zero `[Field]`, zero `Matrix`, zero `Classical`, zero `ℝ/ℂ/ℚ`, and zero transcendental boundary calls:

1. `langer_centrifugal_cleared_difference`: Exact cleared identity $8\mu r^2((V_C + V_2) - (V_C + V_1)) = 4(\ell_2 - \ell_1)(\ell_2 + \ell_1 + 1)\hbar^2$.
2. `langer_effective_barrier_strict_monotone` & `langer_s_d_h_barrier_hierarchy`: Strict monotonicity $V_{\mathrm{eff}}(\ell_1) < V_{\mathrm{eff}}(\ell_2)$ and exact odd-square $1 < 25 < 121$ hierarchy $V_{\mathrm{eff}}(0) < V_{\mathrm{eff}}(2) < V_{\mathrm{eff}}(5)$.
3. `goldansky_pairing_gap_identity`, `goldansky_impossible_without_pairing`, & `goldansky_window_implies_pairing_gt_sp`: Exact proof that without pairing ($\Delta_p = 0$), $S_p > 0 \implies S_{2p} > 0$ (`2p` emission forbidden), and that the Goldansky window $S_{2p} < 0 < S_p$ strictly forces $0 < S_p < \Delta_p$.
4. `turning_point_quadratic_difference`, `coulomb_centrifugal_turning_point_exceeds_pure_coulomb`, & `coulomb_centrifugal_turning_point_strict_monotone`: Exact proof that the Coulomb+centrifugal outer turning point strictly exceeds $r_C$ and widens strictly with $c(\ell)$.
5. `talmi_moshinsky_rational_products`, `talmi_moshinsky_diproton_hierarchy`, & `spectroscopic_factor_increases_half_life`: Exact rational certification of $0 < \frac{1}{35} < \frac{3}{70} < \frac{7}{40} < 1$ and strict half-life lengthening under $0 < S < 1$, packaged in `ProtonAndTwoProtonRadioactivityConditionalPackage`.

---

## 6. Literature References

1. V. I. Goldansky, *On neutron-deficient isotopes of light nuclei and the phenomena of proton and two-proton radioactivity*, Nucl. Phys. **19**, 482–495 (1960).
2. S. Hofmann, W. Reisdorf, G. Münzenberg, F. P. Heßberger, J. R. H. Schneider, and P. Armbruster, *Proton radioactivity of $^{151}\mathrm{Lu}$*, Z. Phys. A **305**, 111–123 (1982).
3. B. A. Brown, *Diproton decay of nuclei on the proton drip line*, Phys. Rev. C **43**, R1513–R1517 (1991).
4. P. J. Woods and C. N. Davids, *Nuclei beyond the proton drip-line*, Annu. Rev. Nucl. Part. Sci. **47**, 541–590 (1997).
5. J. Giovinazzo et al., *Two-proton radioactivity of $^{45}\mathrm{Fe}$*, Phys. Rev. Lett. **89**, 102501 (2002); M. Pfützner et al., Eur. Phys. J. A **14**, 279–285 (2002).
6. B. Blank et al., *First observation of $^{54}\mathrm{Zn}$ and its decay by two-proton emission*, Phys. Rev. Lett. **94**, 232501 (2005).
7. D. S. Delion, R. J. Liotta, and R. Wyss, *Theories of proton emission*, Phys. Rep. **424**, 113–174 (2006).
8. B. Blank and M. J. G. Borge, *Nuclear structure at the proton drip line: Advances with nuclear decay studies*, Prog. Part. Nucl. Phys. **60**, 403–483 (2008).
9. M. Pomorski et al., *First observation of two-proton radioactivity in $^{48}\mathrm{Ni}$*, Phys. Rev. C **83**, 061303(R) (2011).
10. M. Pfützner, M. Karny, L. V. Grigorenko, and K. Riisager, *Radioactive decays at limits of nuclear stability*, Rev. Mod. Phys. **84**, 567–619 (2012).
11. M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *The AME 2020 atomic mass evaluation (II)*, Chin. Phys. C **45**, 030003 (2021).
