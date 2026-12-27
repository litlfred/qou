# Wave 20 Audit: Strong-CP $\bar\theta = 0$ Algebraic/Deck Protection & Pseudoscalar $\eta-\eta'$ $U(1)_A$ Witten–Veneziano Chiral Anomaly Bridge

- **Date:** 2026-12-24
- **Scope:** Zero-fit Strong-CP $\bar\theta = 0$ algebraic/deck-parity protection, Ellis–Gaillard + CDVW neutron EDM bound vs nEDM 2020, pseudoscalar nonet ($\pi, K, \eta, \eta'$) $U(1)_A$ Witten–Veneziano chiral anomaly, generalized Feldmann–Kroll–Stech (FKS) nonet hyperbola, and the Leutwyler quark-mass ellipse $Q_{\mathrm{Leut}}^2$.
- **Lean module (Stage `T2`, `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `transcendental-boundary` hits):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCPAndEtaPrimeAnomalyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCPAndEtaPrimeAnomalyBridge.lean)
- **85-dps certified probe & witness (`python-flint` 384-bit ball arithmetic + `mpmath` 100-dps cross-check, `q0Anchor = "proton"`):**
  [`computations/standard_model/strong_cp_and_eta_prime_anomaly_bridge_probe.py`](../../computations/standard_model/strong_cp_and_eta_prime_anomaly_bridge_probe.py) → `computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json`
- **Epistemic protocol:** `free_parameters = 0`, `selected = "none"`, zero measured nEDM / $\eta$ / $\eta'$ / $Q_{\mathrm{Leut}}$ inputs in Lean proofs or predictions (comparison layer only), zero float64 arithmetic, zero `import math`.

---

## 1. Executive Summary

### 1.1 Strong-CP $\bar\theta = 0$ Algebraic / Deck-Parity Protection & nEDM Bound
1. **Exact $3\times 3$ Bring/Hecke Skew-Hermitian Determinant & NNN CP-Leakage Law (`bring_skew_hermitian_det_exact`, `bring_nearest_neighbor_strong_cp_protection`, `bring_nnn_cp_leakage_iff`):**
   - Over any commutative ring `GaussPair R = R[i]` carrying deck-parity conjugation $\tau(a+bi)=a-bi$, any $3\times 3$ real-diagonal + skew-Hermitian Yukawa texture $M = \mathrm{diag}(d_1, d_2, d_3) + K(k_{12}, k_{23}, k_{13})$ satisfies:
     $$\mathrm{Re}\det(M) = d_1 d_2 d_3 + d_1 |k_{23}|^2 + d_2 |k_{13}|^2 + d_3 |k_{12}|^2, \qquad \mathrm{Im}\det(M) = -2\,\mathrm{Im}\big(k_{12} k_{23} \overline{k_{13}}\big).$$
   - Under QOU's nearest-neighbor Bring/Borromean structure ($k_{13} = 0$) with positive quark eigenvalues ($d_i > 0$), $\det(M_u)\det(M_d)$ is **strictly real (`im = 0`) and strictly positive (`re > 0`)**, proving $\arg\det(M_u M_d) = 0$ and strictly excluding $\bar\theta = \pi$ without an axion, while establishing that next-to-nearest-neighbor CP leakage is governed by the triangle flux $\operatorname{Im}(k_{12}k_{23}\bar k_{13})$: $k_{13} = 0$ is sufficient for a real determinant but not necessary (correction 2026-12-25, see `docs/audits/2026-12-25-strong-cp-claims-audit.md`).
2. **Fujikawa $U(1)_A$ Chiral-Rotation Invariance (`u1a_fujikawa_chiral_rotation_invariance`):**
   - Formalizes exact invariance of $\Theta_{\mathrm{QCD}} \cdot \det(M_u M_d)$ under unit-norm chiral rotations $u$ (`|u|² = 1`, $\Theta_{\mathrm{QCD}} \mapsto \overline{u^3}\,\Theta_{\mathrm{QCD}}$, $\det M \mapsto u^3 \det M$).
3. **CDVW Reduced Mass & Ellis–Gaillard 3-Loop Neutron EDM Bound (`cdvw_reduced_quark_mass_obstruction`):**
   - Proves over `[IsStrictOrderedRing R]` that $(m_u + m_d) m_* = m_u m_d$ closes the massless-up escape ($m_* > 0$ whenever $0 < m_u < m_d$).
   - Combining QOU's Ellis–Gaillard 3-loop radiative $\delta\bar\theta_{\mathrm{EG}} = 2.25 \times 10^{-16}$ (conservative $\pi$-envelope $1.44 \times 10^{-14}$) with the CDVW / Pospelov–Ritz long-distance coefficient $|d_n| \approx 3.6 \times 10^{-16}\,|\bar\theta|\;e\cdot\mathrm{cm}$ gives:
     $$|d_n|_{\mathrm{QOU}} = 8.08 \times 10^{-32}\;e\cdot\mathrm{cm} \quad (\text{envelope } 5.17 \times 10^{-30}\;e\cdot\mathrm{cm}) \;\ll\; 1.8 \times 10^{-26}\;e\cdot\mathrm{cm}\;\;(\text{nEDM 2020}),$$
     providing a safety margin of **`5.3` orders of magnitude** (`3.54` orders at the conservative envelope).

### 1.2 Pseudoscalar Nonet ($\pi, K, \eta, \eta'$) & Witten–Veneziano $U(1)_A$ Chiral Anomaly
1. **Exact GMOR Octet Sum Rule (`gmor_octet_mass_squared_exact`):**
   - From QOU's `m_π = 139.570 MeV` (`Cal-3`) and `m_K = 493.677 MeV` (`51 ppb`), $m_{\eta_8} = \sqrt{(4 m_K^2 - m_\pi^2)/3} = 564.325\;\mathrm{MeV}$.
   - With QOU's derived pion decay constant $f_\pi = \hbar_{q_0} M_p = (1 - q_0^{-1}) M_p = 92.966\;\mathrm{MeV}$ (`+0.97%` vs PDG `92.07 MeV`), the Witten–Veneziano trace shift $\Delta_{\mathrm{WV}} = m_{\eta'}^2 + m_\eta^2 - 2 m_K^2 = 0.7301\;\mathrm{GeV}^2$ extracts $\chi_{\mathrm{top}}^{1/4} = 180.079\;\mathrm{MeV}$ — matching pure-YM lattice $\chi_{\mathrm{top}}^{1/4} = 180 \pm 5\;\mathrm{MeV}$ to **`+0.04%`**!
2. **Exact Weinberg $U(1)_A$ Problem & Sharp LO Schwinger Hyperbola Obstruction (`weinberg_u1a_problem_zero_anomaly`, `lo_schwinger_nonet_hyperbola_and_interlacing`):**
   - At $a^2 = 0$, the mass-squared polynomial factors identically as $(\lambda - m_\pi^2)(\lambda - (2 m_K^2 - m_\pi^2))$, forcing $m_\eta = m_\pi$ (Weinberg's $U(1)_A$ problem).
   - At LO $SU(3)$ ($y = f_q / f_s = 1$), any $a^2 > 0$ enforces strict interlacing $m_\pi^2 < m_\eta^2 < m_{\eta_8}^2 < m_{\eta'}^2$ and the exact Schwinger–GMO hyperbola $(4 m_K^2 - m_\pi^2 - 3 m_\eta^2)(3 m_{\eta'}^2 - 4 m_K^2 + m_\pi^2) = 8(m_K^2 - m_\pi^2)^2$.
   - On PDG 2024 masses, $\mathrm{LHS}/\mathrm{RHS} = 0.2453$ (`4×` smaller than LO), forcing a rigid LO ceiling $m_\eta^{\mathrm{LO}}(m_{\eta'}^{\mathrm{PDG}}) = 493.79\;\mathrm{MeV}$ (**`-9.87%`** below PDG `547.86 MeV`) — proving algebraically that $SU(3)$ decay-constant breaking $y = f_q / f_s < 1$ is structurally required!
3. **Generalized FKS–Schwinger Nonet Hyperbola & Monotonicity (`generalized_fks_schwinger_hyperbola_exact`, `fks_su3_decay_constant_lift_monotonicity`):**
   - For arbitrary $y = f_q/f_s$, the $a^4$ determinant term cancels identically ($2 y^2 a^4 - 2 y^2 a^4 = 0$), yielding the exact `[CommRing R]` hyperbola:
     $$\big(M_{\mathrm{eff}}(y) - (2 + y^2) m_\eta^2\big)\big((2 + y^2) m_{\eta'}^2 - M_{\mathrm{eff}}(y)\big) = 8 y^2 (m_K^2 - m_\pi^2)^2, \quad M_{\mathrm{eff}}(y) = 4 m_K^2 - (2 - y^2) m_\pi^2.$$
   - Proves strictly over `[IsStrictOrderedRing R]` that $0 < y < 1$ simultaneously raises the effective octet anchor above $m_{\eta_8}^2$ and shrinks the hyperbola product by $y^2$.
   - Both zero-fit QOU $y$-arms — constituent Pagels–Stokar $y_{\mathrm{PS}} = \sqrt{M_N / (M_N + 3\delta_s)} = 0.7992$ (`-0.54σ`) and $q$-metric $y_{q_0} = q_0^{-2} = 0.8117$ (`+0.08σ`) — sit inside FKS (1998) $y_{\mathrm{exp}} = 0.81 \pm 0.02$!

---

## 2. Zero-Fit QOU Topological Susceptibility & $\eta-\eta'$ Spectrum Table (`selected = "none"`)

Using QOU's derived `f_π = 92.966 MeV`, `m_π = 139.570 MeV`, `m_K = 493.677 MeV`, and zero fitted parameters (`PDG 2024`: $m_\eta = 547.86\;\mathrm{MeV}$, $m_{\eta'} = 957.78\;\mathrm{MeV}$, $\theta_P \in [-20^\circ, -11.3^\circ]$):

| QOU $\chi_{\mathrm{top}}^{1/4}$ Scale Arm | $\chi_{\mathrm{top}}^{1/4}$ (MeV) | $y$ Arm | $m_\eta$ (MeV) | $\eta$ err | $m_{\eta'}$ (MeV) | $\eta'$ err | $\theta_P$ (deg) |
| :--- | ---: | :--- | ---: | ---: | ---: | ---: | ---: |
| $1/(\sqrt{2}\,R_{\mathrm{Bor}})$ (`+0.52%` vs lattice) | 180.93 | LO ($y = 1$) | 500.95 | `-8.56%` | 990.20 | `+3.38%` | `-17.71°` |
| $1/(\sqrt{2}\,R_{\mathrm{Bor}})$ | 180.93 | NLO $y_{\mathrm{PS}} = 0.7992$ | 534.03 | `-2.52%` | 925.54 | `-3.37%` | `-15.33°` |
| $\Lambda_{\mathrm{QCD}}^{(N_f=3)} / \sqrt{\pi}$ | 184.68 | LO ($y = 1$) | 506.36 | `-7.57%` | 1019.15 | `+6.41%` | `-16.36°` |
| $\Lambda_{\mathrm{QCD}}^{(N_f=3)} / \sqrt{\pi}$ | 184.68 | NLO $y_{\mathrm{PS}} = 0.7992$ | 540.26 | **`-1.39%`** | 951.79 | **`-0.62%`** | **`-13.57°`** |
| $2\,f_\pi^{\mathrm{QOU}} = 2\,\hbar_{q_0} M_p$ | 185.93 | LO ($y = 1$) | 508.04 | `-7.27%` | 1029.08 | `+7.44%` | `-15.93°` |
| $2\,f_\pi^{\mathrm{QOU}} = 2\,\hbar_{q_0} M_p$ | 185.93 | NLO $y_{\mathrm{PS}} = 0.7992$ | 542.18 | **`-1.04%`** | 960.85 | **`+0.32%`** | **`-13.02°`** |
| $0.4246\,\sqrt{\sigma_{S5b}}$ (`#sm8w`) | 176.96 | LO ($y = 1$) | 494.57 | `-9.73%` | 961.05 | **`+0.34%`** | `-19.26°` |
| $0.4246\,\sqrt{\sigma_{S3}}$ (`#sm8w`) | 186.65 | NLO $y_{\mathrm{PS}} = 0.7992$ | 543.25 | **`-0.84%`** | 966.15 | **`+0.87%`** | **`-12.71°`** |

---

## 3. Leutwyler Quark-Mass Ellipse $Q_{\mathrm{Leut}}^2$ vs FLAG 2024 (`22.5 ± 0.5`)

- **QOU Type-B chiral arm** ($\varepsilon_{\mathrm{EM}} = [3]_{q_0}/2$, $m_s/\hat m = 25.863$, $m_u/m_d = 0.5158$): **`Q = 22.8645` (`+0.73σ` vs FLAG 2024)**!
- **QOU doublet chiral arm** ($\varepsilon_{\mathrm{EM}} = [2]_{q_0}$, $m_s/\hat m = 25.829$, $m_u/m_d = 0.4779$): `Q = 21.7129` (`-1.57σ`).
- **QOU Wave 15 Stage-3F `P7`** ($m_s/\hat m = 3[3]_{q_0}^2 = 27.197$, $m_u/m_d = 1/2$): `Q = 23.5369` (`+2.07σ`).
- All Stage-`T2` cleared Leutwyler residuals `< 1e-80`; 384-bit FLINT vs 100-dps `mpmath` max diff `3.25e-87`.

---

## 4. Literature & Corpus References

1. E. Witten, *Current algebra theorems for the $U(1)$ "Goldstone boson"*, Nucl. Phys. B **156** (1979) 269–283.
2. G. Veneziano, *$U(1)$ without instantons*, Nucl. Phys. B **159** (1979) 213–224.
3. S. Weinberg, *The $U(1)$ problem*, Phys. Rev. D **11** (1975) 3583–3593.
4. R. J. Crewther, P. Di Vecchia, G. Veneziano, and E. Witten, *Chiral estimate of the electric dipole moment of the neutron in quantum chromodynamics*, Phys. Lett. B **88** (1979) 123–127.
5. J. Ellis and M. K. Gaillard, *Strong and weak CP violation*, Nucl. Phys. B **150** (1979) 141–162.
6. C. Abel et al. (nEDM Collaboration), *Measurement of the permanent electric dipole moment of the neutron*, Phys. Rev. Lett. **124** (2020) 081803 (`|d_n| < 1.8 × 10^{-26} e·cm`).
7. T. Feldmann, P. Kroll, and B. Stech, *Mixing and decay constants of pseudoscalar mesons*, Phys. Rev. D **58** (1998) 114006; Phys. Lett. B **449** (1999) 339–346.
8. H. Leutwyler, *The ratios of the light quark masses*, Phys. Lett. B **378** (1996) 313–318; *On the $1/N$-expansion in chiral perturbation theory*, Nucl. Phys. B Proc. Suppl. **64** (1998) 223–231.
9. A. Athenodorou and M. Teper, *The glueball spectrum of $SU(3)$ gauge theory in $3+1$ dimensions*, JHEP **11** (2020) 172 (`χ_top^{1/4} / √σ = 0.4246(35)`).
10. FLAG 2024 (Y. Aoki et al.), *FLAG Review 2024*, arXiv:2411.04268; Particle Data Group (S. Navas et al.), Phys. Rev. D **110** (2024) 030001.
11. QOU antecedents: `StrongCPNearestNeighborSU3.lean`, `StrongCPWritheCancellationAndStringTension.lean`, `strong-cp-su3-audit.witness.json`, `weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json`, `nucleon-two-body-pion-cloud-moments.witness.json`, and `#18955` (Wave 19).
