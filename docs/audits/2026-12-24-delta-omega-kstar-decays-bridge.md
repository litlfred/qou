# Zero-Fit Resonance Strong & Radiative Hadron Decays Bridge: $\Delta(1232) \to N\pi$, $\Delta \to N\gamma$ M1, $K^* \to K\pi$, and $\omega \to \pi^0\gamma$ (Gap #8 — Wave 8)

**Date:** 2026-12-24  
**Branch:** `antigravity/gap8-wave8-delta-omega-kstar-decays-bridge`  
**Companion Lean 4 Module (Stage-T2):** [`QOU/StandardModel/DeltaOmegaKStarDecaysBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DeltaOmegaKStarDecaysBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))  
**Probe & Witness:**
- [`computations/standard_model/delta_omega_kstar_decays_bridge_probe.py`](../../computations/standard_model/delta_omega_kstar_decays_bridge_probe.py)
- [`computations/standard_model/delta-omega-kstar-decays-bridge.witness.json`](../../computations/standard_model/delta-omega-kstar-decays-bridge.witness.json)

---

## 1. Executive Summary & Anti-Fit Policy

Gap #8 — Wave 8 completes QOU's zero-fit chiral/Cloudy-Bag/VMD hadronic decay ladder (`#18924`, `#18931`, `#18949`, `#18958`, `#18963`, `#18968`, `#18973`) by evaluating four benchmark strong and radiative resonance decays — $\Delta(1232) \to N\pi$, $\Delta(1232) \to N\gamma$ (M1), $K^* \to K\pi$, and $\omega \to \pi^0\gamma$ — with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`), `FLINT_DPS = 110` certified `flint.arb` ball arithmetic (serialized at `OUT_DPS = 85`, max ball radius $< 10^{-90}$), zero IEEE-754 `float64` calls, and zero numeric quadrature.

All inputs are pulled directly from upstream proton-pinned QOU zero-fit witnesses (`q0Anchor = "proton"`):
- Form C all-orders Dyson fine-structure constant $\alpha_{\mathrm{EM}}^{-1} = 137.035999\dots$ (`alpha-em-tree-curl-s5-period-dyson-resummation.witness.json`),
- Cloudy Bag Borromean axial coupling $g_A = 1.265621$, dressed nucleon moments $\mu_p = 2.81145\;\mu_N$, $\mu_n = -1.92818\;\mu_N$ ($\mu_V = \mu_p - \mu_n = 4.73963\;\mu_N$), and bag radii $R_{\mathrm{Bor}}^{-1} = 255.878\;\mathrm{MeV}$, $R_4^{-1} = 234.568\;\mathrm{MeV}$ (`#18924`, `nucleon-two-body-pion-cloud-moments.witness.json`),
- Wave-19 zero-fit pseudoscalar and baryon masses $m_\pi^{\mathrm{Cal3}} = 139.57039\;\mathrm{MeV}$, $m_K^{\mathrm{QOU}} = 493.67703\;\mathrm{MeV}$, $M_N^{\mathrm{W19}} = 938.910\;\mathrm{MeV}$, $M_\Delta^{\mathrm{W19}} = 1218.156\;\mathrm{MeV}$ (`#18955`, `hadron-octet-decuplet-spectrum-bridge.witness.json`),
- Proton-pinned pion decay scales $f_\pi = \hbar_{q_0} M_p = 92.9656\;\mathrm{MeV}$ and $f_\pi^{\mathrm{GT}} = g_A^{(0)} M_p / (4\pi) = 94.4980\;\mathrm{MeV}$, plus KSRF $g_{\rho\pi\pi}^2 = 4\pi^2$ (`#18963`, `#18968`).

---

## 2. Pillars 1 & 2 — $\Delta(1232) \to N\pi$ and $\Delta(1232) \to N\gamma$ M1 Universal $5/4$ Bridge

### 2.1 Universal $25/16$ ($5/4$ Amplitude) $SU(6) \to$ Large-$N_c$ Scaling & Branching-Ratio Invariance

In exact Rarita–Schwinger kinematics ($f_{NN\pi} = g_A m_\pi / (2 f_\pi) = 0.9501$, $q_\pi = q_{\mathrm{CM}}(M_\Delta; M_N, m_\pi)$, $E_N = \sqrt{M_N^2 + q_\pi^2}$, Cloudy Bag surface form factor $u(x) = 3(\sin x - x\cos x)/x^3$) and M1 radiative kinematics ($k_\gamma = (M_\Delta^2 - M_N^2)/(2 M_\Delta)$):
$$\Gamma(\Delta \to N\pi) = \frac{f_{\Delta N\pi}^2}{12\pi m_\pi^2}\,q_\pi^3\,\frac{E_N + M_N}{M_\Delta}\,u(q_\pi R)^2, \qquad \Gamma_{\mathrm{M1}}(\Delta \to N\gamma) = \frac{\alpha k_\gamma^3}{2 M_p^2}\,\mu_{\Delta N}^2.$$
Comparing the static $SU(6)$ quark-bag limit against the large-$N_c$ / Skyrme / Chew–Low chiral pion-cloud soliton limit (Théberge–Thomas–Miller 1980; Adkins–Nappi–Witten 1983; Jenkins–Manohar 1994):
- Strong coupling: $f_{\Delta N\pi,\mathrm{SU(6)}}^2 = \frac{72}{25} f_{NN\pi}^2$ vs $f_{\Delta N\pi,\mathrm{LNc}}^2 = \frac{9}{2} f_{NN\pi}^2 \implies \frac{f_{\Delta N\pi,\mathrm{LNc}}^2}{f_{\Delta N\pi,\mathrm{SU(6)}}^2} = \frac{25}{16}$.
- M1 transition moment: $\mu_{\Delta N,\mathrm{SU(6)}}^2 = \frac{8}{25}(\mu_p - \mu_n)^2$ vs $\mu_{\Delta N,\mathrm{LNc}}^2 = \frac{1}{2}(\mu_p - \mu_n)^2 \implies \frac{\mu_{\Delta N,\mathrm{LNc}}^2}{\mu_{\Delta N,\mathrm{SU(6)}}^2} = \frac{25}{16}$.

In [`DeltaOmegaKStarDecaysBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/DeltaOmegaKStarDecaysBridge.lean), `delta_universal_five_fourths_su6_to_large_nc_bridge` and `delta_radiative_branching_ratio_invariance` prove purely in `[CommRing R]` that both widths share the exact universal $25/16$ factor, rendering the radiative branching ratio $\Gamma_{\mathrm{M1}}(\Delta \to N\gamma)/\Gamma(\Delta \to N\pi) = 0.806\%$ identically invariant across the $SU(6) \to \text{large-}N_c$ transition. Furthermore, `becchi_morpurgo_su6_isovector_equivalence` and `pion_cloud_isovector_m1_exceeds_proton_only` prove that an isovector pion-cloud shift $\delta_\pi > 0$ breaks $2\mu_p + 3\mu_n = 0$ and strictly increases $\mu_{\Delta N}^{\mathrm{IV}}$ above the proton-only Becchi–Morpurgo value $\frac{2\sqrt{2}}{3}\mu_p$.

| Observable | $SU(6)$ Bag Core | Large-$N_c$ Chiral Soliton | PDG 2024 |
|---|---:|---:|---:|
| $\Gamma(\Delta \to N\pi)$ (PDG $1232$, pt / $R_{\mathrm{Bor}}$ / $R_4$) | $63.67$ / $54.33$ / $52.69\;\mathrm{MeV}$ | **$99.48$** / $84.89$ / $82.34\;\mathrm{MeV}$ | $117(3)\;\mathrm{MeV}$ |
| $\Gamma_{\mathrm{M1}}(\Delta \to N\gamma)$ (Wave-19 $1218.2$) | $0.450\;\mathrm{MeV}$ (IV) | **$0.7035\;\mathrm{MeV}$ ($+0.72\sigma$)** | $0.66(6)\;\mathrm{MeV}$ |
| $\Gamma_{\mathrm{M1}}(\Delta \to N\gamma)$ (PDG $1232.0$) | $0.513\;\mathrm{MeV}$ (IV) / $0.501$ (BM) | $0.8015\;\mathrm{MeV}$ | $0.66(6)\;\mathrm{MeV}$ |
| $\mathrm{BR}_{\mathrm{M1}}(\Delta \to N\gamma)$ (pt-like, exact inv.) | $0.806\%$ | $0.806\%$ | $0.564\%$ |

Notice that PDG's $\Gamma_{\mathrm{M1}}(\Delta \to N\gamma) = 0.66(6)\;\mathrm{MeV}$ lies strictly inside the zero-fit `[SU(6) isovector, large-N_c soliton]` bracket (`[0.513, 0.801] MeV` at PDG $M_\Delta$, `[0.450, 0.704] MeV` on Wave-19 masses), while $\Delta \to N\pi$ reproduces both the classic bare $SU(6)$ quark-model shortfall ($63.7\;\mathrm{MeV}$) and the large-$N_c$ / Chew–Low enhancement toward $100\;\mathrm{MeV}$ ($-15.0\%$).

---

## 3. Pillar 3 — $K^* \to K\pi$ Exact $SU(3)$ $3/4$ & KSRF Strong Width

With exact $SU(3)$ Clebsch–Gordan weight $\sum C_{K^*K\pi}^2 = \frac{1}{2} + \frac{1}{4} = \frac{3}{4}$ relative to $\rho \to \pi\pi$ ($C_\rho^2 = 1$), `kstar_to_rho_exact_su3_three_fourths_bridge` proves:
$$\frac{\Gamma(K^* \to K\pi)}{\Gamma(\rho \to \pi\pi)} = \frac{3}{4}\,\left(\frac{q_K}{q_\pi}\right)^3\,\left(\frac{m_\rho}{m_{K^*}}\right)^2, \qquad \Gamma_{\mathrm{KSRF}}(K^* \to K\pi)\Big|_{g_{\rho\pi\pi}^2 = 4\pi^2} = \frac{\pi}{2}\,\frac{q_K^3}{m_{K^*}^2}.$$
Evaluating $\Gamma_{\mathrm{KSRF}}(K^* \to K\pi)$ with zero fitted parameters gives:
- Physical $K^{*\pm}$ kinematics ($m_{K^*} = 891.67\;\mathrm{MeV}$, $q_K = 288.24\;\mathrm{MeV}$): **$\Gamma(K^* \to K\pi) = 47.226\;\mathrm{MeV}$** vs PDG **$47.3 \pm 0.5\;\mathrm{MeV}$** (**$-0.16\%$, $-0.15\sigma$**!).
- Pure QOU KSRF+GMO vector mass $m_{K^*} = 952.17\;\mathrm{MeV}$: $62.28\;\mathrm{MeV}$ (reflecting the $q_K^3 / m_{K^*}^2$ kinematic sensitivity to $m_{K^*}$).

---

## 4. Pillar 4 — $\omega \to \pi^0\gamma$ Gell-Mann–Sharp–Wagner VMD + ABJ Anomaly Bridge

Matching the Wess–Zumino–Witten anomalous $\omega\rho\pi$ vertex $g_{\omega\rho\pi} = \frac{N_c g_\rho^2}{8\pi^2 f_\pi}$ onto ABJ $\pi^0 \to \gamma\gamma$ via Sakurai VMD ($\rho^0 \to \frac{e}{g_\rho} A$, $\omega \to \frac{e}{3 g_\rho} A$) gives $g_{\omega\pi\gamma} = \frac{N_c e g_\rho}{8\pi^2 f_\pi}$ and
$$\Gamma(\omega \to \pi^0\gamma) = \frac{\alpha N_c^2 g_\rho^2}{192\pi^4 f_\pi^2}\,k_\gamma^3 \xrightarrow[\text{KSRF-I } g_\rho^2 = m_\rho^2/(2 f_\pi^2)]{N_c = 3} \frac{3\alpha m_\rho^2}{128\pi^4 f_\pi^4}\,k_\gamma^3.$$
Eliminating $g_\rho^2$, $f_\pi^2$, and $N_c^2$ between Wave 5 ($\pi^0 \to \gamma\gamma$), Wave 6 ($\rho^0 \to e^+e^-$), and Wave 8 ($\omega \to \pi^0\gamma$), `omega_pi0_gamma_vmd_abj_universal_triangle_identity` proves the exact **cross-wave VMD–ABJ universal triangle identity**:
$$m_{\pi^0}^3\,\Gamma(\omega \to \pi^0\gamma)\,\Gamma(\rho^0 \to e^+e^-) = 4\alpha\,m_\rho\,k_\gamma^3\,\Gamma(\pi^0 \to \gamma\gamma).$$

| Scale / Colour Arm | $\Gamma(\omega \to \pi^0\gamma)$ (keV) | Pull vs PDG $713(20)\;\mathrm{keV}$ |
|---|---:|---:|
| KSRF-I at $f_\pi^{\mathrm{GT}} = 94.498\;\mathrm{MeV}$ ($N_c = 3$) | **$724.39\;\mathrm{keV}$** | **$+1.60\%$ ($+0.57\sigma$)** |
| KSRF-I at $f_\pi = \hbar_{q_0} M_p = 92.966\;\mathrm{MeV}$ ($N_c = 3$) | $773.35\;\mathrm{keV}$ | $+8.46\%$ ($+3.02\sigma$) |
| KSRF-II ($g_\rho = 2\pi$) at $f_\pi^{\mathrm{GT}}$ / $\hbar_{q_0} M_p$ | $849.79$ / $878.04\;\mathrm{keV}$ | $+19.2\%$ / $+23.1\%$ |
| Colour test ($f_\pi^{\mathrm{GT}}$, KSRF-I): $N_c = 2$ / $N_c = 4$ | $321.95$ / $1287.80\;\mathrm{keV}$ | **$-19.6\sigma$ / $+28.7\sigma$ excluded** |

---

## 5. Literature & Benchmark References

1. M. Gell-Mann, D. Sharp, & W. G. Wagner, *Decay Rates of Neutral Mesons*, Phys. Rev. Lett. **8**, 261 (1962).
2. C. Becchi & G. Morpurgo, *Vanishing of the $E2$ Part of the $N_{33}^* \to N + \gamma$ Amplitude in the Non-Relativistic Quark Model of Elementary Particles*, Phys. Lett. **17**, 352 (1965).
3. K. Kawarabayashi & M. Suzuki, Phys. Rev. Lett. **16**, 255 (1966); Riazuddin & Fayyazuddin, Phys. Rev. **147**, 1071 (1966).
4. J. J. Sakurai, *Currents and Mesons*, Univ. of Chicago Press (1969).
5. J. Wess & B. Zumino, *Consequences of Anomalous Ward Identities*, Phys. Lett. B **37**, 95 (1971); E. Witten, Nucl. Phys. B **223**, 422 (1983).
6. S. Théberge, A. W. Thomas, & G. A. Miller, *Pionic Corrections to the MIT Bag Model: The $(3,3)$ Resonance*, Phys. Rev. D **22**, 2838 (1980).
7. A. W. Thomas, *Chiral Symmetry and the Bag Model: A New Starting Point for Nuclear Physics*, Adv. Nucl. Phys. **13**, 1 (1983).
8. G. S. Adkins, C. R. Nappi, & E. Witten, *Static Properties of Nucleons in the Skyrme Model*, Nucl. Phys. B **228**, 552 (1983).
9. G. Kälbermann & J. M. Eisenberg, *Pion Photoproduction in the $\Delta(1232)$ Region and Chiral Bag Models*, Phys. Rev. D **28**, 71 (1983); K. Bermuth et al., Phys. Rev. D **37**, 89 (1988).
10. Ö. Kaymakcalan, S. Rajeev, & J. Schechter, *Non-Abelian Anomaly and Vector-Meson Decays*, Phys. Rev. D **30**, 594 (1984).
11. E. Jenkins & A. V. Manohar, *Baryon Magnetic Moments in the $1/N_c$ Expansion*, Phys. Lett. B **335**, 452 (1994).
12. V. Pascalutsa, M. Vanderhaeghen, & S. N. Yang, *Electromagnetic Excitation of the $\Delta(1232)$-Resonance*, Phys. Rep. **437**, 125 (2007).
13. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).

---

## 6. Verification & QA Summary

- **Lean 4.24.0 (`lean-direct-cone.sh -j 1 QOU.StandardModel.DeltaOmegaKStarDecaysBridge`):** `done: ok=1`, `8` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `lean-best-practices-lint.py` `critical=0, major=0, minor=0`, `transcendental-boundary-audit` `0` hits.
- **Python 110/85-dps `flint.arb` probe:** `10/10` symbolic identities verified with `0` defects, `10/10` quantitative assertions passed (`allPassed = true`), max `flint.arb` ball radius `< 10^{-90}`, `0` float64 calls (`probe-float64-guard.py --strict --diff`), `0` nonexact-compute-audit hits, `fsh-guts-deletion-guard.py` `OK`.
- **Strict 2-step SHA provenance:** `commitSha == scriptCommitSha == STEP1_SHA`, `q0Anchor = "proton"`, `engine = "flint.arb"`.
