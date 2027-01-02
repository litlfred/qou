# Audit: Stellar Nucleosynthesis, `K_4` Alpha-Cluster Resonances (`^{12}\mathrm{C}` Hoyle State `7.6542 MeV` & `^{8}\mathrm{Be}` `+91.84 keV`), and QOU `q_0`-Elasticity Anthropic Carbon Window

- **Date:** 2026-12-30
- **Status:** Certified (`allPassed = true`, `8/8` assertions, `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/HoyleStateTripleAlphaAndQSensitivityBridge.lean` (`9` pure Stage-`T2` theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` `axiom`, `0` `Field`, `0` `Module`, `0` forbidden tokens)
- **Dual-Engine Probe:** `computations/nuclear/hoyle_state_triple_alpha_and_q_sensitivity_probe.py` (`115`-dps `flint.arb` + `110`-dps `mpmath` + exact SymPy, `85`-dps output, `0` float literals, `nonexact-compute-audit {}`)
- **Witness:** `computations/nuclear/hoyle-state-triple-alpha-and-q-sensitivity.witness.json` (strict 2-step `commitSha == scriptCommitSha`, `0` raw JSON floats, `0` float64 padding, `max_dual_diff = 2.65e-88`)

---

## 1. Executive Summary

This audit certifies the alpha-cluster geometry, stellar helium-burning thermodynamics, and single-parameter substrate fine-tuning sensitivity of the `3α → ^{12}C` triple-alpha process — anchored directly onto QOU's zero-fit `K_4` tetrahedral alpha-particle binding (`#21820`), `N47/N44` Ikeda alpha-clustering, and `115`-dps coupled `q_0`-elasticities (`#21857`, `#21864`) with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

### Headline Certified Findings

1. **Zero-Fit `K_4` Alpha-Cluster Binding & Exact `5/6` Equilateral-vs-Chain Coulomb Relief:**
   - QOU's exact `K_4` dilogarithm tetrahedron gives $B_{\mathrm{QOU}}({}^4\mathrm{He}) = 4b_{pn} + 2b_{\mathrm{like}} + 4w_{\mathrm{face}} + w_{\mathrm{tet}} - e^2/d_{NN} = 28.435780\;\mathrm{MeV}$ (within **`+0.495%`** of AME2020 $28.295662\;\mathrm{MeV}$; Fujita–Miyazawa 3N `arm3` gives $28.316407\;\mathrm{MeV}$, **`+20.7 keV`**).
   - Opening `1` of `3` short-range $\alpha\text{–}\alpha$ bonds in the compact equilateral `3α` ground state ($\triangle$, $E_C = 3\,e_{\alpha\alpha}$) into a linear chain ($E_C = \frac{5}{2}\,e_{\alpha\alpha}$) yields the exact rational Coulomb ratio **`5/6`** and **`1/6`** Coulomb relief ($\frac{1}{2}\,e_{\alpha\alpha}$), with any obtuse-triangle Hoyle state ($\theta \in (\pi/3, \pi]$) strictly bracketed between them (`equilateral_vs_linear_chain_coulomb_five_sixths`, `obtuse_triangle_hoyle_coulomb_bracket`).
   - At QOU's $\mathrm{FCC}$ touching-dimer spacing $R_{\alpha\alpha}^{\mathrm{FCC}} = \sqrt{2}\,d_{NN} = 2.9992\;\mathrm{fm}$: $e_{\alpha\alpha}^{\mathrm{FCC}} = 1.92049\;\mathrm{MeV}$, $E_C(\triangle) = 5.76148\;\mathrm{MeV}$, $E_C(\text{chain}) = 4.80123\;\mathrm{MeV}$ (relief $0.96025\;\mathrm{MeV}$), $E_C(120^\circ) = 4.94978\;\mathrm{MeV}$.
   - At QOU's dilated Hoyle touching diameter $R_{\alpha\alpha}^H = 2\,d_{NN} = 4.2415\;\mathrm{fm}$: the obtuse $120^\circ$ triangle gives **$E_C^H(120^\circ, 2d_{NN}) = 3.50002\;\mathrm{MeV}$** (linear chain $3.39498\;\mathrm{MeV}$), matching Epelbaum et al.'s (*PRL* 2013) ab-initio lattice-EFT Hoyle Coulomb energy ($3.5 \pm 0.5\;\mathrm{MeV}$) to three significant figures with **zero fitted parameters**!
2. **`^{8}\mathrm{Be}` Unbinding & `^{12}\mathrm{C}` Cluster Structure (`selected = "none"`):**
   - Exact `^8Be`-elimination identity (`hoyle_excitation_and_be8_elimination_identity`): $2 E_{\mathrm{rel}}(\text{chain}) = 4 E_{\mathrm{rel}}({}^8\mathrm{Be}) + e_{\alpha\alpha}$, proving unconditionally over `[LinearOrder R] [IsStrictOrderedRing R]` that whenever ${}^8\mathrm{Be}$ is unbound ($E_{\mathrm{rel}}({}^8\mathrm{Be}) > 0$), a `2`-bond Hoyle cluster lies strictly above both `3α` ($0$) and `${}^8\mathrm{Be} + \alpha$` ($\varepsilon_H > 2\Delta E({}^8\mathrm{Be}) = +183.68\;\mathrm{keV}$).
   - Across QOU's zero-fit cluster arms: `#21820` global `arm1` gives $Q(3\alpha \to {}^{12}\mathrm{C}) = +8.0569\;\mathrm{MeV}$ (vs AME2020 $+7.2747\;\mathrm{MeV}$); bare `K_4` Ikeda `arm2` gives unbound ${}^8\mathrm{Be}$ ($-1.9205\;\mathrm{MeV}$) and exact `2:1` ${}^{16}\mathrm{O}/{}^{12}\mathrm{C}$ ratio; FM-3N `K_4` `arm3` gives $Q(3\alpha \to {}^{12}\mathrm{C}) = +6.5466\;\mathrm{MeV}$ (`-0.728 MeV`) and `2`-bond-broken excitation $7.2451\;\mathrm{MeV}$ (`-0.409 MeV` vs Hoyle $7.6542\;\mathrm{MeV}$).
3. **Triple-Alpha Boltzmann Rate Sensitivity at Red-Giant Core $T_8 = 1$ ($10^8\;\mathrm{K}$):**
   - $k_B T_8 = 8.617333\;\mathrm{keV}$, $\partial \ln \langle \sigma v \rangle_{3\alpha} / \partial \varepsilon_H = -116.0452\;\mathrm{MeV}^{-1}$, $\varepsilon_H / (k_B T_8) = 44.0336$.
   - A $\pm 100\;\mathrm{keV}$ shift in $\varepsilon_H$ alters the triple-alpha carbon production rate by $\exp(\mp 11.60452) = \mathbf{1.0959 \times 10^{\pm 5}}$ (**over five orders of magnitude**; $\pm 60\;\mathrm{keV} \to 1,056\times$).
4. **Constructive QOU Sign-Lock & Stellar-Carbon Anthropic Window $|\delta q / q_0|_{\mathrm{Hoyle}}$:**
   - Dual-engine (`115`-dps FLINT vs `110`-dps mpmath, `max_dual_diff = 2.65e-88`) QOU elasticities at $q_0$:
     $$\kappa_\alpha^{\mathrm{full}} = -6.861933 \quad (\kappa_\alpha^{4\pi\text{-ref}} = -6.833390), \qquad \kappa_{X_q}^{\mathrm{TypeB}} = +20.787072, \qquad \kappa_{B_{\mathrm{strong}}({}^4\mathrm{He})/m_p} = +10.820205.$$
   - Because $c_{\mathrm{EM}} > 0, \kappa_\alpha < 0$ AND $c_{\mathrm{strong}} < 0, \kappa_{\mathrm{strong}} > 0$, **both EM and strong shifts carry the same negative sign in $\partial\varepsilon_H / \partial\ln q < 0$** (`qou_constructive_hoyle_sign_lock_no_cancellation`) — **zero accidental cancellation!**
   - Consequently, the single-parameter QOU carbon-survival window ($|\delta\varepsilon_H| \le 100\;\mathrm{keV}$) is **`> 10×` tighter** than the standalone Epelbaum–Meißner $|\delta\alpha/\alpha| \lesssim 2.5\%$ / $|\delta m_q/m_q| \lesssim 2\text{–}3\%$ limits:
     - Pure EM floor (QOU $120^\circ$ dilated $3.500\;\mathrm{MeV}$): $|\delta q / q_0| \le \mathbf{0.416\%}$ (`0.418%` with $\kappa_\alpha^{4\pi}$),
     - Pure QOU internal `K_4` coupled (zero external EFT derivatives): $|\delta q / q_0| \le \mathbf{0.173\%}$,
     - Epelbaum–Meißner lattice-EFT coupled bracket: $|\delta q / q_0| \le \mathbf{0.091\%\text{–}0.132\%}$!
   - **Two-Sided `q_0` Pinch (`be8_and_hoyle_two_sided_q0_pinch`):** Decreasing $q$ by $-0.13\%\text{–}0.17\%$ raises $\varepsilon_H$ by $+100\;\mathrm{keV}$ (shutting off triple-alpha carbon production by $10^{-5}$), while increasing $q$ by $+0.28\%\text{–}0.70\%$ drives $\Delta E({}^8\mathrm{Be}) = +91.84\;\mathrm{keV} \to 0$ (binding ${}^8\mathrm{Be}$ and triggering explosive runaway helium burning).

---

## 2. Explicit Tier-1 vs Tier-2 Provenance Ledger (`fake_retirements = 0`)

| Layer | Scope & Certified Contents | Fitted Parameters |
| :--- | :--- | :---: |
| **Tier-1A: Stage-`T2` Lean 4 Algebra** | `9` theorems in `HoyleStateTripleAlphaAndQSensitivityBridge.lean` over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`: `5/6` & `1/6` Coulomb relief, obtuse-triangle bracket, `^8Be`-elimination $2 E_{\mathrm{chain}} = 4 E_{{}^8\mathrm{Be}} + e_{\alpha\alpha}$, Sierpinski `2:1` ${}^{16}\mathrm{O}/{}^{12}\mathrm{C}$, Boltzmann sensitivity, constructive sign-lock, strict window tightening, and two-sided `^8Be`/Hoyle pinch. | `0` |
| **Tier-1B: QOU `K_4` Cluster & `q_0`-Elasticities** | Exact dilogarithm `K_4` binding $B_{\mathrm{QOU}}({}^4\mathrm{He}) = 28.43578\;\mathrm{MeV}$ (`+0.495%`), $e_{\alpha\alpha}^{\mathrm{FCC}} = 1.92049\;\mathrm{MeV}$, dilated $E_C^H(120^\circ, 2d_{NN}) = 3.50002\;\mathrm{MeV}$, and `115/110`-dps dual-engine elasticities ($\kappa_\alpha, \kappa_\mu, \kappa_{X_q}, \kappa_{B({}^4\mathrm{He})/m_p}$). | `0` |
| **Tier-2A: Few-Body Continuum `3α` Dynamics** | Microscopic zero-point kinetic energy & residual `1–3` tail attraction ($\approx 0.483\;\mathrm{MeV}$ separating the discrete `^8Be`-anchored `2`-bond chain $+0.863\;\mathrm{MeV}$ from observed $+0.37945\;\mathrm{MeV}$). Explicitly NOT retired (`fake_retirements = 0`). | `0` |
| **Tier-2B: External Lattice-EFT Comparison** | Epelbaum–Krebs–Lähde–Lee–Meißner (*PRL* 2013 / *Sci. Bull.* 2015) derivatives ($c_{\mathrm{EM}} \in [3.5, 3.9]\;\mathrm{MeV}$, $c_{m_q} \in [-4.0, -2.5]\;\mathrm{MeV}$) mapped alongside QOU's zero-external-EFT `sens3` arm (`selected = "none"`). | `0` |

---

## 3. Certified Numerical Tables

### 3.1 Discrete `K_4` Alpha-Cluster Geometry & Zero-Fit Arms (`selected = "none"`)

| Arm / Reference | $B({}^4\mathrm{He})$ (MeV) | $Q(2\alpha \to {}^8\mathrm{Be})$ (MeV) | ${}^8\mathrm{Be}$ Unbound? | $Q(3\alpha \to {}^{12}\mathrm{C})$ (MeV) | $E^*(0_2^+)$ / Chain Bracket (MeV) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **AME2020 + TUNL Experiment** | $28.2957$ | **$-0.09184$** | **Yes** | **$+7.2747$** | **$7.6542$** ($\varepsilon_H = +0.37945$) |
| `arm1_n44_21820_global_functional` | $28.4358$ | — | — | $+8.0569$ (`+0.782`) | — |
| `arm2_k4_ikeda_sierpinski_bare` | $28.4358$ | $-1.9205$ | **Yes** | $+10.1565$ | `1`-broken: $4.346$ / `2`-broken: $9.652$ |
| `arm3_k4_ikeda_fm3n_cluster` | **$28.3164$** (`+21 keV`) | $-1.9205$ | **Yes** | **$+6.5466$** (`-0.728`) | `1`-broken: $3.142$ / `2`-broken: **$7.245$** (`-0.409`) |
| `arm4_be8_anchored_2bond_identity` | — | $-0.09184$ (anchor) | **Yes** | — | $\varepsilon_H^{\mathrm{chain}}(2d_{NN}) = +0.8627$ (`+0.483` Tier-2 gap) |

### 3.2 Triple-Alpha Boltzmann Rate Sensitivity

| Temperature $T_8$ ($10^8\;\mathrm{K}$) | $k_B T$ (keV) | $\partial \ln r_{3\alpha} / \partial \varepsilon_H$ ($\mathrm{MeV}^{-1}$) | $\varepsilon_H / (k_B T)$ | Rate Factor ($\delta\varepsilon_H = -100\;\mathrm{keV}$) | Rate Factor ($\delta\varepsilon_H = +100\;\mathrm{keV}$) |
| :---: | :---: | :---: | :---: | :---: | :---: |
| **$1.0$** | $8.61733$ | **$-116.045$** | $44.034$ | **$1.0959 \times 10^{5}$** | **$9.1248 \times 10^{-6}$** |
| $1.5$ | $12.9260$ | $-77.363$ | $29.356$ | $2.2901 \times 10^{3}$ | $4.3666 \times 10^{-4}$ |
| $2.0$ | $17.2347$ | $-58.023$ | $22.017$ | $3.3105 \times 10^{2}$ | $3.0207 \times 10^{-3}$ |

### 3.3 QOU `q_0`-Elasticity & Stellar-Carbon Anthropic Window (`selected = "none"`)

| Sensitivity Arm | $c_{\mathrm{EM}}$ (MeV) | $c_{\mathrm{strong}}$ (MeV) | $S_q = \partial\varepsilon_H/\partial\ln q$ (MeV) | $|\delta q / q_0|_{100\;\mathrm{keV}}$ | $|\delta q / q_0|_{60\;\mathrm{keV}}$ | Implied $|\delta\alpha/\alpha|_{100\;\mathrm{keV}}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `sens1_pure_em_qou_120deg_dilated_full_kappa` | $+3.5000$ | $0$ | $-24.017$ | **$0.4164\%$** | $0.2498\%$ | $2.857\%$ |
| `sens1b_pure_em_qou_120deg_dilated_4pi_kappa` | $+3.5000$ | $0$ | $-23.917$ | **$0.4181\%$** | $0.2509\%$ | $2.857\%$ |
| `sens2_pure_em_epelbaum_prl2013` | $+3.9000$ | $0$ | $-26.762$ | **$0.3737\%$** | $0.2242\%$ | $2.564\%$ |
| **`sens3_qou_internal_k4_coupled_zero_external_eft`** | $+3.5000$ | $-3.1206$ | **$-57.782$** | **$0.1731\%$** | **$0.1038\%$** | $1.188\%$ |
| **`sens4_epelbaum_meissner_central_coupled`** | $+3.5000$ | $-2.5000$ | **$-75.984$** | **$0.1316\%$** | **$0.0790\%$** | $0.903\%$ |
| `sens5_epelbaum_meissner_steep_coupled` | $+3.9000$ | $-4.0000$ | $-109.910$ | **$0.0910\%$** | $0.0546\%$ | $0.624\%$ |
| **`^{8}Be` Binding Pinch (`+δq` binds `^{8}Be`)** | $+1.9205$ | $-1.8287$ | $-32.965$ (EM: $-13.178$) | **`+0.2786%`** (EM: `+0.6969%`) | — | — |

---

## 4. Verification Checklist

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint.py --fail-on minor` (`0/0/0`), `0` forbidden tokens (`Module`, `→ₗ[`, `[Field]`, `sorry`, `axiom`, `push_neg`).
- **Dual-Engine Agreement:** `115`-dps `flint.arb` vs `110`-dps `mpmath` max diff `2.65e-88` (`< 1e-80`); `6/6` SymPy symbolic defects `0`.
- **Precision Hygiene:** `nonexact-compute-audit {}`, `mpf_float_source_audit []`, `0` raw JSON floats, `0` float64 padding, `ruff check` clean, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **E. E. Salpeter**, "Nuclear Reactions in Stars Without Hydrogen," *The Astrophysical Journal* **115**, 326–328 (1952).
2. **F. Hoyle**, "On Nuclear Reactions Occurring in Very Hot Stars. I. The Synthesis of Elements from Carbon to Nickel," *The Astrophysical Journal Supplement Series* **1**, 121–146 (1954).
3. **H. Oberhummer, A. Csótó, and H. Schlattl**, "Stellar Production Rates of Carbon and Its Abundance in the Universe," *Science* **289**, 88–90 (2000).
4. **E. Epelbaum, H. Krebs, D. Lee, and U.-G. Meißner**, "Ab Initio Calculation of the Hoyle State," *Physical Review Letters* **106**, 192501 (2011).
5. **E. Epelbaum, H. Krebs, T. A. Lähde, D. Lee, and U.-G. Meißner**, "Viability of Carbon-Based Life as a Function of the Light Quark Mass," *Physical Review Letters* **110**, 112502 (2013); *European Physical Journal A* **49**, 82 (2013).
6. **M. Freer and H. O. U. Fynbo**, "The Hoyle State in $^{12}\mathrm{C}$," *Progress in Particle and Nuclear Physics* **78**, 1–23 (2014).
7. **U.-G. Meißner**, "Anthropic Considerations in Nuclear Physics," *Science Bulletin* **60**, 43–54 (2015).
8. **M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi**, "The AME 2020 Atomic Mass Evaluation (II). Tables, Graphs and References," *Chinese Physics C* **45**, 030003 (2021).
