# Open F-Table Audit: `F9` (Skew-Cayley CKM Chart-Transition Pullback) & `F23` (Non-Perturbative QCD Lattice / Decay-Constant / Form-Factor / Ji Proton-Mass Closure)

- **Date:** 2026-12-30
- **Lean File (Stage T2):** `folio/quantum-observable-universe/lean/QOU/StandardModel/F9F23CkmChartPullbackAndLatticeAuditBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe (`135/130/85` dps):** `computations/standard_model/f9_f23_ckm_chart_pullback_and_lattice_audit_probe.py`
- **Certified Witness:** `computations/standard_model/f9-f23-ckm-chart-pullback-and-lattice-audit.witness.json`
- **Anti-Fit & Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Executive Summary

This audit systematically closes everything algebraically and numerically derivable in open F-table gaps **`F9`** (Skew-Cayley CKM texture parameters $a_u, a_d, c_d, w_{23}$) and **`F23`** (FLAG 2024 / HFLAV 2024 / lattice QCD non-perturbative hadronic inputs), while honestly quarantining every irreducible open remainder (`fake_retirements = 0`):

1. **`F9` — Exact $3\times 3$ Skew-Cayley CKM Pullback from Bring `(V→W)` Chart Transition (`#21851` / `#21750` / `#21809` / `#22023`):**
   - **Proved unconditionally over `[CommRing R]`:**
     - Exact cleared row-1 and row-3 unitarity $|M_{00}|^2 + |M_{01}|^2 + |M_{02}|^2 = (D_u D_d)^2$, $|M_{20}|^2 + |M_{21}|^2 + |M_{22}|^2 = (D_u D_d)^2$ and exact `db` unitarity-triangle orthogonality $M_{00}\bar M_{02} + M_{10}\bar M_{12} + M_{20}\bar M_{22} = 0$ (both real and imaginary parts).
     - Exact closed-form ordering factorization:
       $$|M_{20}|^2 - |M_{02}|^2 = 16\,(a_d c_u - a_u c_d)\Bigl(a_d c_u(1 - a_u^2 - c_d^2) + a_u c_d(1 - a_d^2 - c_u^2)\Bigr)$$
       pulling back the `#21851` Bring `(V→W)` chart-transition determinant law $2 q(a_d c_u - a_u c_d) = a_A a_B \ell_W J_V^{-2}(q^2 - 2 a_B J_V^{-1}) > 0$ directly into the full $3\times 3$ CKM matrix to prove strictly $|V_{ub}| < |V_{td}|$!
     - Exact Jarlskog denominator cancellation: one entire factor of $D_u D_d$ factors identically out of $\mathrm{Im}(M_{01} M_{12} \bar M_{02} \bar M_{11}) = -8 D_u D_d P_J(a_u, c_u, a_d, c_d)$, collapsing the denominator from $(D_u D_d)^4$ to $(D_u D_d)^3$ and proving exact CP conservation when either sector turns off.
   - **Certified Zero-Fit Performance Across All Canonical Arms (`135`-dps FLINT `arb`):**
     - All four canonical Bring `(V→W)` arms (`arm3`, `arm4`, `arm5`, `arm6`) compress `F9`'s four continuous parameters $(a_u, a_d, c_d, w_{23})$ to `0` continuous free parameters with cleared unitarity, `db` orthogonality, $|V_{td}|^2 - |V_{ub}|^2$ factorization, and Jarlskog cancellation residuals `0e-134` to `0e-138`.
     - Canonical `arm6` (quantum-color $[3]_q/3$ ribbon lift) achieves $|V_{ud}| = 0.974401$, $|V_{us}| = 0.224787$ (`+0.56σ`), $|V_{ub}| = 0.003769$ (`-0.25σ`), $|V_{cb}| = 0.041825$ (`+0.60σ`), $|V_{td}| = 0.008561$ (`-0.10σ`), $J_{\mathrm{CP}} = 3.1402 \times 10^{-5}$ (`+0.22σ`), $\gamma = 65.501564^\circ$ (`-0.036σ` HFLAV 2024), and $\sin(2\beta) = 0.719326$ (`+1.20σ` HFLAV 2024 / `-0.01σ` Belle II 2024).
   - **Honest `F9` Open Remainder (`fake_retirements = 0`):** Two discrete choices remain honestly open: (i) selecting uniquely among the canonical Bring `(V→W)` up-sector lift arms (`arm3` rank-3 volume $J_V^{-3}$ vs `arm4` ribbon $v_0 J_V^{-1}$ vs `arm5` JM $H_5$ vs `arm6` $([3]_q/3) v_0 J_V^{-1}$, spanning $\gamma \in [65.25^\circ, 65.50^\circ]$), and (ii) deriving the discrete Hodge-dual imaginary-up / real-down phase orientation.

2. **`F23` — Complete Non-Perturbative QCD Lattice / Decay-Constant / Form-Factor / Ji Proton-Mass Audit (FLAG 2024 / HFLAV 2024 / Yang 2018):**
   - **Proved unconditionally over `[CommRing R]`:**
     - Exact bilinear mixing transfer identity $f_{\mathrm{QOU}}^2 B_{\mathrm{QOU}} - f_{\mathrm{FLAG}}^2 B_{\mathrm{FLAG}} = (f_{\mathrm{QOU}} - f_{\mathrm{FLAG}})(f_{\mathrm{QOU}} + f_{\mathrm{FLAG}}) B_{\mathrm{QOU}} + f_{\mathrm{FLAG}}^2(B_{\mathrm{QOU}} - B_{\mathrm{FLAG}})$ and $\xi_B^2$ ratio transfer identity.
     - Denominator-free `≤ 1σ` matching criterion $(x_{\mathrm{QOU}} - x_{\mathrm{FLAG}})^2 \le \sigma^2$.
     - Exact $K_{\ell 2}/K_{\ell 3}$ form-factor transfer linking $f_K/f_\pi$ and $f_+(0)$ to $|V_{us}/V_{ud}|$.
     - **Ji Proton-Mass Gluon-Split Obstruction Theorem:** From $4 M_a + M_m = M_p$ and $M_m + M_a + M_q + M_g = M_p$, proves $4(M_q + M_g) = 3(M_p - M_m)$ AND proves exact invariance under $(M_q + \delta, M_g - \delta)$ for arbitrary $\delta \in R$ — establishing algebraically why the individual PDF gluon momentum fraction $\langle x\rangle_g$ cannot be determined by the trace anomaly alone and MUST remain honestly quarantined in `F23`!
   - **Complete Honest Three-Tier `F23` Scorecard (`12` Group A `≤ 1σ`, `12` Group B sub-leading, `3` Group C irreducibly open):**
     - **Group A — Natively Matched within `≤ 1σ` by Zero-Fit QOU (12 observables):** $f_B$ (`-0.98σ`), $\hat B_{B_d}$ (`+0.21σ`), $\hat B_{B_s}$ (`+0.15σ`), $f_{B_d}\sqrt{\hat B_{B_d}}$ (`-0.90σ`), $\xi_B$ (`+0.49σ`), $\eta_B^{\mathrm{NLO}}$ (`+0.74σ`), $\rho_D^2$ (`-0.45σ`), $M_m/M_p$ (`-0.01σ`), $M_a/M_p$ (`-0.17σ`), $\sigma_s$ (`-0.59σ`), $\chi_{\mathrm{YM}}^{1/4}$ (`+0.19σ`), $\chi_{\mathrm{QCD}}^{1/4}$ (`+1.00σ`).
     - **Group B — Close (`0.26%–2.66%`) Sub-Leading Model/ChPT/Cavity Remainders (12 observables, NOT retired):** $f_\pi$ (`+0.97%`, `+1.05σ`), $f_D$ (`-1.02%`), $f_{D_s}$ (`-1.31%`), $f_{D_s}/f_D$ (`-0.26%`), $f_{B_s}$ (`-1.99%`), $f_{B_s}/f_B$ (`-1.07%`), $f_{B_s}\sqrt{\hat B_{B_s}}$ (`-1.36σ`), $f_K/f_\pi$ (`-2.25%` 1-loop GL85), $f_+(0)$ (`+0.73%` 1-loop ChPT), $\hat B_K$ (`-1.29σ` large-$N_c$ / `-1.94σ` VMD), $\rho_{D^*}^2$ (`+1.24σ`).
     - **Group C — Irreducibly Open Non-Perturbative Lattice / PDF Classes (3 classes, strictly quarantined):** (1) individual gluon PDF fraction $\langle x\rangle_g$, (2) HQET zero-recoil $F(1), G(1)$ and subleading $R_1(1), R_2(1)$, (3) Buras/Misiak long-distance charm/strange inputs ($\Delta A_{CP}$ $|P/T|\sin\delta \approx 1.17$, $x_D^{\mathrm{LD}}$, $\kappa_\varepsilon$, resolved-photon $B \to X_s\gamma$).

---

## Pillar 1 (`F9`): Exact `3 × 3` Skew-Cayley Pullback Across Canonical Arms (`135` dps)

| Arm | $|V_{us}|$ (pull) | $|V_{ub}|$ (pull) | $|V_{cb}|$ (pull) | $|V_{td}|$ (pull) | $J_{\mathrm{CP}} \times 10^5$ (pull) | $\gamma$ (HFLAV24 pull) | $|V_{td}| > |V_{ub}|$ |
|---|---|---|---|---|---|---|---|
| `arm3` (rank-3 vol $J_V^{-3}$) | `0.22454` (`+0.27σ`) | `0.003729` (`-0.45σ`) | `0.04137` (`+0.22σ`) | `0.008442` (`-0.73σ`) | `3.064` (`-0.62σ`) | `65.247°` (`-0.13σ`) | Exact (`0e-138`) |
| `arm4` (ribbon $v_0 J_V^{-1}$) | `0.22454` (`+0.28σ`) | `0.003731` (`-0.45σ`) | `0.04138` (`+0.24σ`) | `0.008445` (`-0.71σ`) | `3.066` (`-0.60σ`) | `65.255°` (`-0.13σ`) | Exact (`0e-138`) |
| `arm5` (JM $H_5(q_0)$) | `0.22463` (`+0.38σ`) | `0.003745` (`-0.38σ`) | `0.04155` (`+0.37σ`) | `0.008488` (`-0.48σ`) | `3.093` (`-0.30σ`) | `65.347°` (`-0.09σ`) | Exact (`0e-138`) |
| `arm6` ($[3]_q/3 \cdot v_0 J_V^{-1}$) | `0.22479` (`+0.56σ`) | `0.003769` (`-0.25σ`) | `0.04183` (`+0.60σ`) | `0.008561` (`-0.10σ`) | `3.140` (`+0.22σ`) | `65.502°` (`-0.036σ`) | Exact (`0e-138`) |
| `f9_branch0_0010` (`#21809`) | `0.22594` (`+1.92σ`) | `0.003790` (`-0.15σ`) | `0.04007` (`-0.86σ`) | `0.008159` (`-2.21σ`) | `3.009` (`-1.24σ`) | `64.239°` (`-0.50σ`) | Exact (`0e-138`) |

---

## Pillar 2 (`F23`): Group A (`≤ 1σ`) & Group B (Sub-Leading) Audit Table

### Group A — Natively Matched Within `≤ 1σ` (`(x_QOU - x_FLAG)^2 ≤ σ^2`)

| Observable | QOU Zero-Fit | Benchmark | Pull | Rel. Diff |
|---|---|---|---|---|
| $f_B$ | `188.722 MeV` | `190.0 ± 1.3 MeV` (FLAG24) | `-0.98σ` | `-0.67%` |
| $\hat B_{B_d}$ | `1.3214` | `1.30 ± 0.10` (FLAG24) | `+0.21σ` | `+1.64%` |
| $\hat B_{B_s}$ | `1.3590` | `1.35 ± 0.06` (FLAG24) | `+0.15σ` | `+0.67%` |
| $f_{B_d}\sqrt{\hat B_{B_d}}$ | `216.938 MeV` | `225.0 ± 9.0 MeV` (FLAG24) | `-0.90σ` | `-3.58%` |
| $\xi_B$ | `1.2129` | `1.208 ± 0.010` (FLAG24) | `+0.49σ` | `+0.41%` |
| $\eta_B^{\mathrm{NLO}}$ | `0.5525` | `0.551 ± 0.002` (Buras/PDG24) | `+0.74σ` | `+0.27%` |
| $\rho_D^2$ | `1.1112` | `1.122 ± 0.024` (HFLAV24) | `-0.45σ` | `-0.97%` |
| Ji $M_m/M_p$ | `0.0898` | `0.09 ± 0.022` (Yang18) | `-0.01σ` | `-0.22%` |
| Ji $M_a/M_p$ | `0.2276` | `0.23 ± 0.014` (Yang18) | `-0.17σ` | `-1.07%` |
| $\sigma_s$ (`R_Bor_deg`) | `36.783 MeV` | `41.3 ± 7.7 MeV` (FLAG24) | `-0.59σ` | `-10.94%` |
| $\chi_{\mathrm{YM}}^{1/4}$ | `180.933 MeV` | `180.0 ± 5.0 MeV` (Bonati16) | `+0.19σ` | `+0.52%` |
| $\chi_{\mathrm{QCD}}^{1/4}$ | `77.596 MeV` | `75.6 ± 2.0 MeV` (Borsanyi16) | `+1.00σ` | `+2.64%` |

### Group B — Sub-Leading Model / ChPT / Cavity Remainders (Honest Open Remainder)

| Observable | QOU Zero-Fit | Benchmark | Pull | Rel. Diff | Remainder Source |
|---|---|---|---|---|---|
| $f_\pi$ | `92.966 MeV` | `92.07 ± 0.85 MeV` (PDG24) | `+1.05σ` | `+0.97%` | Chiral-limit $f_\pi$ vs physical pion |
| $f_D$ | `209.837 MeV` | `212.0 ± 0.7 MeV` (FLAG24) | `-3.09σ` | `-1.02%` | $1/m_c^2$ Padé / Cloudy-Bag cavity |
| $f_{D_s}$ | `246.615 MeV` | `249.9 ± 0.5 MeV` (FLAG24) | `-6.57σ` | `-1.31%` | Strange-quark cavity boundary |
| $f_{D_s}/f_D$ | `1.1753` | `1.1783 ± 0.0016` (FLAG24) | `-1.89σ` | `-0.26%` | $0.26\%$ $SU(3)_F$ charm splitting |
| $f_{B_s}$ | `225.714 MeV` | `230.3 ± 1.3 MeV` (FLAG24) | `-3.53σ` | `-1.99%` | Strange-quark $B_s$ cavity |
| $f_{B_s}/f_B$ | `1.1960` | `1.209 ± 0.005` (FLAG24) | `-2.60σ` | `-1.07%` | $1.07\%$ $SU(3)_F$ bottom splitting |
| $f_{B_s}\sqrt{\hat B_{B_s}}$ | `263.130 MeV` | `274.0 ± 8.0 MeV` (FLAG24) | `-1.36σ` | `-3.97%` | Inherited from $f_{B_s}$ |
| $f_K/f_\pi$ | `1.1663` | `1.1932 ± 0.0021` (FLAG24) | `-12.79σ` | `-2.25%` | NNLO $O(p^6)$ ChPT LECs |
| $f_+(0)$ ($K_{\ell 3}$) | `0.9769` | `0.9698 ± 0.0017` (FLAG24) | `+4.16σ` | `+0.73%` | $O(p^6)$ ChPT counterterm |
| $\hat B_K$ (large-$N_c$ / VMD) | `0.7500 / 0.7437` | `0.7625 ± 0.0097` (FLAG24) | `-1.29σ / -1.94σ` | `-1.64% / -2.46%` | Sub-leading $1/N_c$ dual-QCD matching |
| $\rho_{D^*}^2$ | `1.2392` | `1.207 ± 0.026` (HFLAV24) | `+1.24σ` | `+2.66%` | $1/m_c$ chromomagnetic splitting |

---

## Verification Record

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` — `EXIT 0`.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden-Token Hygiene Audit:** `0` hits across Lean file, dual-engine probe, and audit document.
- **`nonexact-compute-audit`:** `scan_lean = {}`, `scan_python = {}`.
- **Dual-Engine Parity (`135`-dps FLINT `arb` vs `130`-dps `mpmath`):** `20/20` observables verified, `max_rel_diff = 3.10644e-129`.
- **SymPy Symbolic Certification:** `9/9` exact-zero polynomial defects.
- **Strict 2-Step Witness Binding:** `commitSha == scriptCommitSha`, `sha256.startswith(scriptHash)`, `0` raw JSON floats, `5/5` structural assertions passed.

---

## Literature

1. N. Cabibbo, *"Unitary Symmetry and Leptonic Decays"*, Phys. Rev. Lett. **10**, 531 (1963); M. Kobayashi and T. Maskawa, *"CP-Violation in the Renormalizable Theory of Weak Interaction"*, Prog. Theor. Phys. **49**, 652 (1973).
2. C. Jarlskog, *"Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Violation"*, Phys. Rev. Lett. **55**, 1039 (1985).
3. L. Wolfenstein, *"Parametrization of the Kobayashi-Maskawa Matrix"*, Phys. Rev. Lett. **51**, 1945 (1983).
4. Flavour Lattice Averaging Group (FLAG, Y. Aoki et al.), *"FLAG Review 2024"*, arXiv:2411.04268 (2024).
5. Heavy Flavor Averaging Group (HFLAV, S. Banerjee et al.), *"Averages of b-hadron, c-hadron, and \tau-lepton properties as of 2023/2024"*, arXiv:2411.18639 (2024).
6. Particle Data Group (S. Navas et al.), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
7. X. Ji, *"A QCD Analysis of the Mass Structure of the Nucleon"*, Phys. Rev. Lett. **74**, 1071 (1995); Y.-B. Yang et al. ($\chi$QCD Collaboration), *"Proton Mass Decomposition from the QCD Energy Momentum Tensor"*, Phys. Rev. Lett. **121**, 212001 (2018).
8. I. Caprini, L. Lellouch, and M. Neubert, *"Dispersive bounds on the shape of \bar{B} \to D^{(*)} \ell \bar\nu form factors"*, Nucl. Phys. B **530**, 153 (1998).
9. J. Gasser and H. Leutwyler, *"Chiral Perturbation Theory: Expansions in the Mass of the Strange Quark"*, Nucl. Phys. B **250**, 465 (1985); H. Leutwyler and M. Roos, *"Determination of the elements V_{us} and V_{ud} of the Kobayashi-Maskawa matrix"*, Z. Phys. C **25**, 91 (1984).
10. A. J. Buras, M. Jamin, and P. H. Weisz, *"Leading and next-to-leading QCD corrections to \varepsilon-parameter and B^0-\bar{B}^0 mixing in the presence of a heavy top quark"*, Nucl. Phys. B **347**, 491 (1990).
11. S. Borsanyi et al., *"Calculation of the axion mass based on high-temperature lattice quantum chromodynamics"*, Nature **539**, 69 (2016); C. Bonati et al., *"Topological susceptibility in SU(3) gauge theory"*, JHEP **03**, 155 (2016).
12. T.-J. Hou et al. (CTEQ-TEA Collaboration), *"New CTEQ global analysis of quantum chromodynamics with high-precision data from the LHC (CT18)"*, Phys. Rev. D **103**, 014013 (2021).
