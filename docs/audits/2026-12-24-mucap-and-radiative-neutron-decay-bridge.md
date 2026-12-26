# Gap #9 Wave-8 Audit: Zero-Fit Ordinary Muon Capture on Hydrogen ($\Lambda_S$ MuCap) & Radiative Neutron Beta Decay ($\mathrm{BR}(n \to p e^- \bar{\nu}_e \gamma)$ NIST RDK-II)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap9-wave8-mucap-and-radiative-neutron-decay`  
**Anti-Fit Declaration:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`  
**Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/MuCapAndRadiativeNeutronDecayBridge.lean` (`20` declarations, pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` boundary hits)  
**High-Precision Producer & Witness:** `computations/standard_model/mucap_and_radiative_neutron_decay_bridge_probe.py` $\to$ `computations/standard_model/mucap-and-radiative-neutron-decay-bridge.witness.json` (`115/85-dps` `flint.arb` + `flint.acb.integral`, `14/14` assertions PASS, `0` `float64`)

---

## 1. Executive Summary

Wave 8 completes a simultaneous **eight-sector zero-fit precision test** uniting QOU's merged electroweak, chiral-hadronic, and neutron-proton derivations across two flagship low-energy weak-interaction measurements:

1. **Ordinary Muon Capture on the Proton ($\mu^- p \to n \nu_\mu$, PSI MuCap 2013):**
   Uniting QOU's `#18958` zero-fit induced pseudoscalar coupling $g_P(q_0^2) = 8.1085$, `#18924` Cloudy Bag $g_A = 1.26562$ and two-body pion-cloud magnetic moments $(\mu_p, \mu_n)$, `#18949` nucleon radii & axial dipole mass $(r_E^p = 0.8453\;\mathrm{fm},\; M_A = 1026.19\;\mathrm{MeV})$, `#18946` promoted custodial $\sigma = -1$ $G_F$, `#18921` Bring-curve $|V_{ud}|$, `#18907` Weinberg two-pole $\Delta_R^V$, `#18915` Pathway A1 $\Delta m_{np}$, and Form C $1/\alpha$ yields:
   - **100% Zero-Fit QOU (`CB g_A + #18958 g_P + #18924 μ + #18949 r_A/r_E + #18907 Δ_R^V`):**
     $$\Lambda_S = 712.714\;\mathrm{s}^{-1}\quad (-0.390\sigma,\; -0.403\%\text{ vs MuCap 2013 } 715.6 \pm 7.4\;\mathrm{s}^{-1}),$$
     matching Czarnecki–Marciano–Sirlin (2007) `712.7 s⁻¹` to **`+0.002%`**, with triplet capture rate $\Lambda_T = 11.996\;\mathrm{s}^{-1}$ and relativistic $V - A$ hyperfine suppression ratio $\Lambda_S / \Lambda_T = 59.414\times$!
   - **Pseudoscalar Ablation ($g_P \to 0$):** Setting $g_P = 0$ drives $\Lambda_S \to 843.307\;\mathrm{s}^{-1}$ (**`+17.26σ` excluded**), certifying that `#18958`'s zero-fit chiral-PCAC $g_P = 8.1085$ is required at **`17.3σ`** to reconcile the singlet capture rate with MuCap.
   - **Exact Weak-Coupling Invariance:** `flint.arb` certifies that $\Lambda_S / \Lambda_T$ is invariant across Stage 3A vs 3B $|V_{ud}|$ to **`9.76 × 10⁻¹¹²`**.

2. **Radiative Neutron Beta Decay ($n \to p e^- \bar{\nu}_e \gamma$, NIST RDK-II 2016):**
   Evaluating the exact Sirlin (1967) / Bernard–Gardner–Meissner–Zhang (2004) inner-bremsstrahlung double integral via exact closed-form $\omega$-antiderivative + 1D `flint.acb.integral` (max ball radius **`8.859 × 10⁻¹⁰³`** across all 4 windows) with Form C $1/\alpha$ and Pathway A1 $\Delta m_{np}$ yields:
   - **BGO window `[14.1–782 keV]`:**
     - Sirlin outer-RC normalized (`1 + δ_R' = 1.01505`): **`3.0930 × 10⁻³`** (`+0.42%` vs RDK-II QED theory `3.08 × 10⁻³`; `-1.61σ` vs RDK-II exp `3.35 ± 0.16 × 10⁻³`).
     - Exact $O(\alpha)$ Coulomb LO: `3.1395 × 10⁻³` (bare: `3.1483 × 10⁻³`).
     - **Pathway A1 vs pre-swarm `R2` Collapse:** **`486.32×` error collapse** relative to the CODATA-endpoint branching ratio (`3.0410 × 10⁻³` $\to$ `3.1395 × 10⁻³` vs `3.1397 × 10⁻³`).
   - **APD window `[0.4–14.1 keV]`:**
     - Sirlin outer-RC normalized: **`5.1965 × 10⁻³`** (`+0.90%` vs RDK-II QED theory `5.15 × 10⁻³`; `-0.99σ` vs RDK-II exp `5.82 ± 0.63 × 10⁻³`).
     - Exact $O(\alpha)$ Coulomb LO: `5.2747 × 10⁻³` (bare: `5.2963 × 10⁻³`).
   - **Exact Disjoint Window Additivity:** $\mathrm{BR}(0.4\text{--}14.1\;\mathrm{keV}) + \mathrm{BR}(14.1\text{--}782\;\mathrm{keV}) = \mathrm{BR}(0.4\text{--}782\;\mathrm{keV}) = 8.41425 \times 10^{-3}$ certified to **`2.19 × 10⁻¹⁰²`**.

---

## 2. Ordinary Muon Capture on Hydrogen ($\mu^- p \to n \nu_\mu$)

### 2.1 Relativistic Kinematics & Exact Dirac Helicity Amplitudes

From rest-frame four-momentum conservation ($p_\mu = (m_\mu, \mathbf{0})$, $p_p = (m_p, \mathbf{0})$, $S = m_\mu + m_p$, neglecting atomic binding $\varepsilon_{1s} \approx 2.53\;\mathrm{keV}$):
$$E_\nu = \frac{(m_\mu + m_p)^2 - m_n^2}{2(m_\mu + m_p)} = 99.148159\;\mathrm{MeV}, \qquad Q_0^2 = -q^2 = 2 m_\mu E_\nu - m_\mu^2 = 0.00978797\;\mathrm{GeV}^2 = 0.876769\,m_\mu^2.$$

With the standard hadronic charged-current matrix element ($q = p_n - p_p$, $M = (m_p + m_n)/2$):
$$\langle n(p_n) | J_{\mathrm{had}}^\alpha(0) | p(p_p) \rangle = \bar{u}_n(p_n) \left[ g_V(Q_0^2)\gamma^\alpha + i\frac{g_M(Q_0^2)}{2M}\sigma^{\alpha\beta}q_\beta - g_A(Q_0^2)\gamma^\alpha\gamma_5 - \frac{g_P(Q_0^2)}{m_\mu} q^\alpha \gamma_5 \right] u_p(p_p),$$
the exact relativistic singlet ($F = 0$) and triplet ($F = 1$, $m = 0, -1$) Dirac helicity amplitudes (cross-verified identically against the 4D covariant Dirac trace over $H_{\alpha\beta} L^{\alpha\beta}$) give:
$$\Lambda_S = (1 + \Delta_{\mathrm{RC}})\,\frac{|\psi_{1s}(0)|^2\,G_F^2 |V_{ud}|^2 E_\nu^2}{2\pi\,\hbar}\,\frac{E_n + m_n}{m_\mu + m_p}\,|F_S|^2, \qquad \Lambda_T = (1 + \Delta_{\mathrm{RC}})\,\frac{|\psi_{1s}(0)|^2\,G_F^2 |V_{ud}|^2 E_\nu^2}{6\pi\,\hbar}\,\frac{E_n + m_n}{m_\mu + m_p}\,\bigl(|F_{T0}|^2 + |F_{T-}|^2\bigr),$$
with exact Bohr wave-function density $|\psi_{1s}(0)|^2 = (\alpha \mu_{\mu p})^3 / \pi$ ($\mu_{\mu p} = m_\mu m_p / (m_\mu + m_p)$) and exact static limit ($E_\nu \to 0$, $E_n \to m_n$):
$$F_S \to g_V + 3 g_A, \qquad F_{T0} \to g_A - g_V, \qquad |F_{T-}|^2 \to 2(g_A - g_V)^2, \qquad \Lambda_S + 3\Lambda_T = 4\,\Lambda_{\mathrm{spin\text{-}avg}} \propto 4(g_V^2 + 3 g_A^2).$$

### 2.2 Multi-Arm Zero-Fit MuCap Comparison Table (`selected = "none"`)

| Arm | Inputs | $\Lambda_S$ ($\mathrm{s}^{-1}$) | $\Lambda_T$ ($\mathrm{s}^{-1}$) | $\Lambda_S / \Lambda_T$ | $\partial\Lambda_S/\partial g_P$ ($\mathrm{s}^{-1}$) | Pull vs MuCap 2013 (`715.6 ± 7.4`) |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| **`qou_full_zero_fit_CB_gP_q3_Stage3A`** | 100% zero-fit QOU (`CB g_A=1.26562`, `#18958 g_P=8.1085`, `#18924 μ`, `#18949 r_E/M_A`, `#18907 Δ_R^V + 0.35%`) | **`712.714`** | **`11.996`** | **`59.414`** | `-15.429` | **`-0.390σ`** |
| `qou_full_zero_fit_CB_gP_m3_Stage3A` | 100% zero-fit QOU (`#18958 g_P(m_3)=8.1237`, `#18949 r_E(GT)=0.8376 fm`) | `712.715` | `12.014` | `59.324` | `-15.429` | `-0.390σ` |
| `qou_full_zero_fit_CB_gP_dGT_Stage3A` | 100% zero-fit QOU (`#18958 g_P+CBM dGT=8.3812`) | `708.514` | `12.388` | `57.196` | `-15.383` | `-0.958σ` |
| `qou_gP_q3_PDG_gA_Stage3A` | QOU `#18958 g_P=8.1085` + PDG $g_A=1.2754$ | `721.333` | `12.143` | `59.404` | `-15.522` | `+0.775σ` |
| `cms2007_PDG_benchmark` | PDG $g_A, \kappa_V, r_E^p$, CMS $g_P=8.18$, $\Delta_{\mathrm{RC}}=2.80\%$ | `713.829` | `12.105` | `58.971` | `-15.440` | `-0.239σ` |
| `qou_gP_zero_pseudoscalar_ablation` | Zero-fit QOU with **$g_P = 0$** (PCAC ablation) | **`843.307`** | `6.020` | `140.088` | `-16.783` | **`+17.26σ`** (excluded) |

Notice the extraordinary consistency: QOU's `#18907` Weinberg two-pole inner radiative correction $\Delta_R^V = 0.024522$ plus the standard CMS outer/vacuum-polarization shift $+0.35\%$ gives $\Delta_{\mathrm{RC}} = 0.028022$ vs CMS (2007)'s `0.0280` (`+0.002%`!). And the pure zero-fit QOU prediction `712.714 s⁻¹` sits at **`-0.390σ`** from MuCap 2013 and **`+0.002%`** from CMS (2007) `712.7 s⁻¹`.

---

## 3. Radiative Neutron Beta Decay ($n \to p e^- \bar{\nu}_e \gamma$, NIST RDK-II)

### 3.1 Exact Inner-Bremsstrahlung Weak Cancellation & Closed-Form $\omega$-Antiderivative

In the Sirlin (1967) / Gaponov–Khafizov (1996) / Bernard–Gardner–Meissner–Zhang (2004) heavy-baryon inner-bremsstrahlung rate, the weak prefactor $G_F^2 |V_{ud}|^2 (1 + 3 g_A^2)$ cancels **identically** in the branching ratio:
$$\mathrm{BR}(\omega_{\mathrm{lo}}, \omega_{\mathrm{hi}}) = \frac{\Gamma(n \to p e^- \bar{\nu}_e \gamma;\, [\omega_{\mathrm{lo}}, \omega_{\mathrm{hi}}])}{\Gamma_{\mathrm{tot}}} = \frac{\alpha}{\pi}\,\frac{I_{\mathrm{rad}}(E_0; \omega_{\mathrm{lo}}, \omega_{\mathrm{hi}})}{f_0(E_0)\,(1 + \delta_R')},$$
leaving pure Form C $\alpha/\pi$ times a kinematic ratio controlled solely by the Pathway A1 endpoint $E_0 = \Delta m_{np}/m_e$:
$$I_{\mathrm{rad}}(E_0; \omega_{\mathrm{lo}}, \omega_{\mathrm{hi}}) = \int_1^{E_0 - \omega_{\mathrm{lo}}} dE\, F_C(E)\,\int_{\omega_{\mathrm{lo}}}^{\min(\omega_{\mathrm{hi}},\, E_0 - E)} \frac{d\omega}{\omega}\,(E_0 - E - \omega)^2 \Bigl[ \bigl(E^2 + (E+\omega)^2\bigr)\ln(E+p) - 2(E+\omega)p \Bigr],$$
where $F_C(E) = \frac{2\pi\alpha E/p}{1 - e^{-2\pi\alpha E/p}}$ is the attractive Sommerfeld–Fermi Coulomb factor. Because the inner $\omega$-integrand is a Laurent polynomial in $\omega$ of degrees $\omega^{-1}, \omega^0, \omega^1, \omega^2, \omega^3$, its inner antiderivative is exact in closed form, reducing each window to a smooth 1D `flint.acb.integral` (certified to `< 8.86 × 10⁻¹⁰³`!).

### 3.2 NIST RDK-II Branching-Ratio Comparison Table

| Photon Window | Bare LO (`10⁻³`) | Coulomb LO (`10⁻³`) | **Sirlin Outer-RC (`10⁻³`)** | RDK-II QED Theory (`10⁻³`) | NIST RDK-II Exp (`10⁻³`) | Pull ($\sigma$) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| **BGO `[14.1–782 keV]` (Pathway A1)** | `3.14828` | `3.13952` | **`3.09297`** | `3.08` (`+0.42%`) | `3.35 ± 0.16` | **`-1.61σ`** |
| BGO `[14.1–782 keV]` (pre-swarm `R2`) | — | `3.04097` | — | — | `486.32×` worse vs CODATA | — |
| **APD `[0.4–14.1 keV]` (Pathway A1)** | `5.29625` | `5.27473` | **`5.19653`** | `5.15` (`+0.90%`) | `5.82 ± 0.63` | **`-0.99σ`** |
| `[15.0–782 keV]` (Pathway A1) | — | `3.05276` | `3.00750` | — | — | — |
| Combined `[0.4–782 keV]` (additivity check) | — | `8.41425` | — | `|APD + BGO - TOT| <= 2.19e-102` | — | — |

---

## 4. Stage-T2 Lean 4.24.0 Formalization (`MuCapAndRadiativeNeutronDecayBridge.lean`)

All **20 declarations** compile cleanly over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` transcendental-boundary hits):

- **MuCap Kinematics & Relativistic Dirac Amplitudes:** `mucapNeutrinoEnergyNum`, `mucapQ2Num`, `mucap_neutrino_energy_cleared`, `mucap_Q2_cleared`, `mucap_Q2_less_than_mmu_sq`, `mucapSingletNum`, `mucapTripletZeroNum`, `mucapTripletMinusNum`, `mucap_static_limit_singlet_triplet`, `mucap_static_hyperfine_sum_rule`.
- **$V - A$ Hyperfine Suppression Hierarchy:** `mucap_VA_pure_triplet_vanishes` ($g_A = g_V \implies \Lambda_T = 0$), `mucap_VA_hyperfine_suppression_gt_49` ($3/5 < g_A/g_V < 2 \implies (g_V + 3g_A)^2 > 49(g_V - g_A)^2$), `mucap_VA_hyperfine_suppression_nucleon_gt_177` ($1 < g_A/g_V < 13/10 \implies (g_V + 3g_A)^2 > 177(g_V - g_A)^2$).
- **Pseudoscalar Slope & Weak-Coupling Invariance:** `mucap_singlet_gP_linear_decrease` ($F_S$ decreases strictly with $g_P$ at exact rate $-2 E_\nu M$), `mucap_hyperfine_ratio_weak_invariance` ($\Lambda_S / \Lambda_T$ independent of $G_F, |V_{ud}|, \Delta_{\mathrm{RC}}$).
- **Radiative Neutron Beta Decay (RDK-II):** `radiative_neutron_br_weak_cancellation` ($G_F^2 |V_{ud}|^2 (1 + 3 g_A^2)$ cancels identically, leaving $\pi f_0 \mathrm{BR} = \alpha I_{\mathrm{rad}}$), `radiative_neutron_br_window_additivity`, `radiative_neutron_br_window_positivity`, `sirlin_bernard_kernel_soft_limit` (exact Low-theorem $\omega \to 0$ limit $2 E (E L - p)$), `mucap_and_radiative_neutron_nonvacuous_Z` (concrete $\mathbb{Z}$ witness).

---

## 5. Literature & Benchmark References

1. **Andreev et al. (MuCap Collaboration)**, *Measurement of Muon Capture on the Proton to 1% Precision and Determination of the Pseudoscalar Coupling $g_P$*, Phys. Rev. Lett. **110**, 012504 (2013) [$\Lambda_S = 715.6 \pm 7.4\;\mathrm{s}^{-1}$, $g_P = 8.06 \pm 0.55$].
2. **Czarnecki, Marciano & Sirlin**, *Electroweak Radiative Corrections to Muon Capture*, Phys. Rev. Lett. **99**, 032003 (2007) [$\Lambda_S = 712.7\;\mathrm{s}^{-1}$, $\Lambda_T = 12.0\;\mathrm{s}^{-1}$, $\Delta_{\mathrm{RC}} = +2.80\%$].
3. **Gorringe & Fearing**, *Induced Pseudoscalar Coupling of the Proton Weak Interaction*, Rev. Mod. Phys. **76**, 31 (2004).
4. **Bernard, Elouadrhiri & Meissner**, *Axial Structure of the Nucleon*, J. Phys. G **28**, R1 (2002).
5. **Primakoff**, *Theory of Muon Capture*, Rev. Mod. Phys. **31**, 802 (1959).
6. **Bales et al. (RDK-II Collaboration)**, *Precision Measurement of the Radiative $\beta$ Decay of the Free Neutron*, Phys. Rev. Lett. **117**, 172501 (2016) [BGO `14.1–782 keV`: `3.35 ± 0.16 × 10⁻³` (QED `3.08 × 10⁻³`); APD `0.4–14.1 keV`: `5.82 ± 0.63 × 10⁻³` (QED `5.15 × 10⁻³`)].
7. **Nico et al. (RDK Collaboration)**, *Observation of the Radiative Decay Mode of the Free Neutron*, Nature **444**, 1059 (2006).
8. **Bernard, Gardner, Meissner & Zhang**, *Radiative Neutron $\beta$-Decay in Effective Field Theory*, Phys. Lett. B **593**, 105 (2004).
9. **Gaponov & Khafizov**, *Radiative $\beta$-Decay of the Free Neutron*, Phys. Lett. B **379**, 7 (1996).
10. **Sirlin**, *General Properties of the Electromagnetic Corrections to the Beta Decay of a Physical Nucleon*, Phys. Rev. **164**, 1767 (1967); **Wilkinson**, Nucl. Phys. A **377**, 474 (1982) [outer radiative correction $\delta_R' = 1.505\%$].
11. **Particle Data Group (Navas et al.)**, *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
