# Audit: Zero-Fit Neutron Star EOS, Relativistic TOV Structure, Direct-URCA Threshold & GW170817 Tidal Deformability from QOU `#21820` Nuclear Matter Parameters

- **Date:** 2026-12-30
- **Status:** Certified (`allPassed = true`, `8/8` assertions, `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarEOSTOVAndGW170817Bridge.lean` (`9` Stage-`T2` theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` `axiom`, `0` `Field`, `0` `Module`, `0` forbidden tokens)
- **Dual-Engine Probe:** `computations/nuclear/neutron_star_eos_tov_and_gw170817_probe.py` (`105`-dps `flint.arb` + `100`-dps `mpmath` + exact SymPy, `85`-dps output, `0` float literals, `nonexact-compute-audit {}`)
- **Witness:** `computations/nuclear/neutron-star-eos-tov-and-gw170817.witness.json` (strict 2-step `commitSha == scriptCommitSha`, `0` raw JSON floats, `0` float64 padding)

---

## 1. Executive Summary

This audit extends the zero-fit `#21820` (`Sh_n44` hinge-shared $\mathrm{FCC}$ lattice) and `#21864` nuclear matter saturation parameters ($\rho_0^{\mathrm{FCC}}$, $a_{\mathrm{vol}}^{N44}$, $J_{\mathrm{sym}}^{N44}$) directly into cold, catalyzed, beta-equilibrated neutron-star matter (`npeμ` and pure `npe`), the general-relativistic Tolman–Oppenheimer–Volkoff (TOV) stellar structure equations, Hinderer's quadrupolar tidal Love number $k_2$, and the LIGO/Virgo `GW170817` binary chirp-tidal combination $\tilde\Lambda$ — with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

### Headline Certified Findings

1. **`#21820` `Sh_n44` Zero-Fit Infinite Nuclear Matter Parameters (Tier-1, 0 free parameters):**
   - Saturation density from the $\mathrm{FCC}$ nucleon lattice spacing $d_{\mathrm{FCC}}$:
     $$\rho_0^{\mathrm{FCC}} = 0.148272867\;\mathrm{fm}^{-3}, \qquad k_{F0} = 256.450786\;\mathrm{MeV}.$$
   - Hinge-shared bulk volume binding energy (`#21820` $N_{44}$ geometry):
     $$a_{\mathrm{vol}}^{N44} = 15.818069\;\mathrm{MeV} \quad (\text{vs pre-\#21820 } 16.134511\;\mathrm{MeV}\text{ / }L_{10}\;16.624881\;\mathrm{MeV}; \text{ empirical } 15.75\text{–}16.0\;\mathrm{MeV}).$$
   - Hinge-shared symmetry energy ($a_{\mathrm{sym,bond}}^{N44} = 16.344077\;\mathrm{MeV}$ + kinetic $K_1 = 11.682291\;\mathrm{MeV}$):
     $$J_{\mathrm{sym}}^{N44} = 28.026368\;\mathrm{MeV} \quad (\text{vs pre-\#21820 } 29.292138\;\mathrm{MeV}; \text{ empirical } 28\text{–}32\;\mathrm{MeV}).$$
2. **Simultaneous Multi-Messenger Consistency (Zero-Fit Arms, `selected = "none"`):**
   - **`arm2_n44_exp_rmf_npeu`** (Exponential scalar-coupling RMF anchored strictly to `#21820` $\rho_0^{\mathrm{FCC}}, a_{\mathrm{vol}}^{N44}, J_{\mathrm{sym}}^{N44}$) simultaneously clears **all four** primary astrophysical benchmarks with zero fitted parameters:
     - **`PSR J0740+6620` ($2.08 \pm 0.07\,M_\odot$):** $M_{\max} = 2.0195\,M_\odot$ ($-0.86\sigma$, inside $1\sigma$),
     - **`NICER` ($R_{1.4} = 12.45 \pm 0.65\;\mathrm{km}$):** $R_{1.4} = 12.525\;\mathrm{km}$ ($+0.12\sigma$, inside $1\sigma$),
     - **`GW170817` $\Lambda_{1.4} = 190^{+390}_{-120}$ (`[70, 580]`):** $\Lambda_{1.4} = 536.75$ (inside $90\%$ CI),
     - **`GW170817` $\tilde\Lambda = 300^{+420}_{-230}$ (`[70, 720]`):** $\tilde\Lambda = 626.46$ (inside $90\%$ CI).
   - **`arm1_n44_qmc_bag_npeu`** (Touch-bag QMC scalar polarizability $\alpha_{\mathrm{QMC}} = 0.18\,R_B M_N / (\hbar c) = 0.908164$ derived strictly from $R_B = d_{\mathrm{FCC}}/2$) gives:
     - $M_{\max} = 2.0477\,M_\odot$ ($-0.46\sigma$ vs `PSR J0740+6620`),
     - $R_{1.4} = 12.597\;\mathrm{km}$ ($+0.23\sigma$ vs `NICER`),
     - $\Lambda_{1.4} = 602.86$ (narrowly $+22.9$ above the $580$ upper $90\%$ edge, improved from $617.8$ pre-`#21820`),
     - $\tilde\Lambda = 696.23$ (inside `GW170817` `[70, 720]` $90\%$ CI!).
   - **Clean Falsification of Over-Soft & Over-Stiff Controls:**
     - `arm3_n44_zm1_rmf_npeu` (Zimányi–Moszkowski ZM1): $K_\infty = 221.85\;\mathrm{MeV}$ yields $M_{\max} = 1.7847\,M_\odot$ ($-4.22\sigma$ below `PSR J0740+6620`), cleanly falsifying over-soft scalar saturation.
     - `arm5_n44_walecka_qhd1_npeu` (linear Walecka QHD-I): $K_\infty = 548.86\;\mathrm{MeV}$, $R_{1.4} = 13.805\;\mathrm{km}$, $\Lambda_{1.4} = 1531.0$, $\tilde\Lambda = 1542.9$, cleanly ruled out by both giant-monopole $K_\infty \approx 240 \pm 20\;\mathrm{MeV}$ and `GW170817`.
     - `arm4_n44_parabolic_causal_capped_npe` (pure Tier-1 parabolic expansion matched continuously to the causal ceiling $c_s^2 = 0.999$) certifies the causal upper envelope from `#21820` saturation: $M_{\max} = 2.5685\,M_\odot$, $R_{1.4} = 12.894\;\mathrm{km}$, $\Lambda_{1.4} = 701.56$.
3. **Direct-URCA Rapid Cooling Onset:**
   - Exact Lean-proved pure-`npe` threshold $x_p > 1/9 \approx 0.11111$ (shifted upward to $\sim 0.135\text{–}0.148$ by muon onset in `npeμ` matter) opens at $\rho_{\mathrm{dURCA}} = 2.546\,\rho_0$ for both QMC-Bag and Exp-RMF (and $2.659\,\rho_0$ for pure-`npe` parabolic), protecting canonical low-mass neutron stars ($M \lesssim 1.4\,M_\odot$, where central density $\lesssim 2.4\,\rho_0$) from premature rapid cooling while permitting direct-URCA cooling in heavy $\gtrsim 1.6\text{–}2.0\,M_\odot$ stars.
4. **Dual-Engine & Algebraic Precision:**
   - Hugenholtz–Van Hove saturation residual (105-dps `flint.arb`): $\le 1.44 \times 10^{-95}\;\mathrm{MeV}$.
   - Independent `105`-dps `flint.arb` vs `100`-dps `mpmath` cross-check: $1.49 \times 10^{-92}$.
   - Beta-equilibrium Euler thermodynamic identity $\varepsilon + P = \rho_B \mu_n$: $\le 7.21 \times 10^{-19}$.
   - Global causality $0 < c_s^2 < 1$ and Buchdahl bound $2GM/(Rc^2) < 8/9$: satisfied across all `5` arms (`max 2C = 0.6406 < 0.8889`).
   - All `5` SymPy symbolic polynomial identities (`parabolic_symmetry_taylor`, `direct_urca_one_ninth_cube`, `gw170817_weight_sum`, `gw170817_equal_mass`, `gw170817_symmetry`): exact `0` defect.

---

## 2. Explicit Tier-1 vs Tier-2 Boundary Ledger (`fake_retirements = 0`)

To maintain strict scientific honesty, we separate exact algebraic theorems and `#21820` saturation derivations from supra-nuclear dense-matter modeling:

| Layer | Status | Scope & Contents | Fitted Parameters |
| :--- | :--- | :--- | :---: |
| **Tier-1A: Formal Stage-`T2` Lean 4 Algebra** | Exact `[CommRing R]` / `[LinearOrder R]` | Buchdahl $2GM/(Rc^2) < 8/9$ & $R > \frac{9}{4}GM/c^2$; causal $0 \le c_s^2 \le c^2$; beta-equilibrium $\mu_e = 4S(1-2x_p)$; exact pure-`npe` direct-URCA $x_p > 1/9$ cube identity; TOV 3-factor relativistic steepening $> \text{Newtonian}$; tidal $\Lambda \propto C^{-5}$ & $32\times$ doubling law; exact `GW170817` $\tilde\Lambda$ weight-sum polynomial & monotonicity; `#21820` bulk softening | `0` |
| **Tier-1B: `#21820` `Sh_n44` Saturation & Symmetry** | Zero-fit QOU derivation | $\rho_0^{\mathrm{FCC}} = 0.148273\;\mathrm{fm}^{-3}$, $k_{F0} = 256.451\;\mathrm{MeV}$, $a_{\mathrm{vol}}^{N44} = 15.818\;\mathrm{MeV}$, $J_{\mathrm{sym}}^{N44} = 28.026\;\mathrm{MeV}$, touching bag radius $R_B = d_{\mathrm{FCC}}/2$, $\alpha_{\mathrm{QMC}} = 0.908164$ from $(\mathcal{C}_e, \mathcal{C}_q, \mathcal{C}_\pi)$ | `0` |
| **Tier-2A: Supra-Nuclear ($2\text{–}6\,\rho_0$) EOS Arms** | Model family (`selected = "none"`) | Five distinct dense-matter extrapolation arms anchored strictly at Tier-1B saturation: QMC-Bag (`arm1`), Exp-RMF (`arm2`), ZM1 (`arm3`), Parabolic Causal-Capped (`arm4`), and Linear Walecka QHD-I (`arm5`). None is elevated to a unique QOU theorem at $6\,\rho_0$. | `0` |
| **Tier-2B: Continuum GR Structure ODEs** | Certified high-precision ODE (`30`-dps Arb RK4) | Relativistic TOV hydrostatic ODE + Hinderer (2008) $y(r)$ tidal Riccati ODE for $k_2$, $\Lambda_{1.4}$, and `GW170817` $(m_1, m_2) = (1.48, 1.26)\,M_\odot$ chirp-tidal $\tilde\Lambda$. | `0` |

---

## 3. Formal Lean 4 Verification Ledger (`NeutronStarEOSTOVAndGW170817Bridge.lean`)

All `9` theorems compile under Lean `v4.35.0` with `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), pass `scripts/lean-best-practices-lint.py --fail-on minor` (`critical = 0, major = 0, minor = 0`), and contain zero forbidden tokens (`Module`, `→ₗ[`, `[Field]`, `sorry`, `axiom`, `push_neg`).

| # | Lean Theorem | Stage-`T2` Algebraic Statement |
| :-: | :--- | :--- |
| 1 | `buchdahl_compactness_and_radius_floor` | Cleared Buchdahl theorem: $9 \cdot 2GM < 8 R c^2 \iff 9GM < 4Rc^2$, plus strict Schwarzschild horizon separation $2GM < Rc^2$. |
| 2 | `causal_sound_speed_ceiling_and_stiff_limit` | Cleared causality $0 \le dP \le c^2 d\varepsilon$ ($d\varepsilon > 0$) and strict Zeldovich stiff-limit ceiling $P \le P_0 + c^2(\varepsilon - \varepsilon_0)$. |
| 3 | `beta_equilibrium_parabolic_chemical_potential` | Exact cleared Taylor identity $E(\rho, x_p) - E(\rho, 0) = -4 S x_p (1 - x_p)$ and chemical potential relation $\mu_n - \mu_p = \mu_e = 4 S (1 - 2x_p)$ with strict positivity for $x_p < 1/2$. |
| 4 | `direct_urca_one_ninth_threshold` | Exact cleared pure-`npe` Fermi-momentum threshold $k_{Fp} + k_{Fe} > k_{Fn} \iff 8 x_p > 1 - x_p \iff 9 x_p > 1$ via the exact cubic identity $(2k_{Fp})^3 - k_{Fn}^3 = c_k (9x_p - 1)$. |
| 5 | `tov_relativistic_steepening_over_newtonian` | Exact cleared proof that all three GR factors $(1 + P/\varepsilon)$, $(1 + 4\pi r^3 P/(mc^2))$, and $(1 - 2Gm/(rc^2))^{-1}$ strictly exceed $1$, proving $|\mathrm{d}P/\mathrm{d}r|_{\mathrm{TOV}} > |\mathrm{d}P/\mathrm{d}r|_{\mathrm{Newton}}$ everywhere inside a positive-pressure star. |
| 6 | `tidal_deformability_positivity_and_c5_antitone` | Cleared $\Lambda = \frac{2}{3} k_2 C^{-5}$ strict antitone compactness law ($C_1 < C_2 \implies \Lambda_1 > \Lambda_2$) and exact $32\times$ doubling sensitivity ($C_2 = 2C_1 \implies 32\Lambda_2 = \Lambda_1$). |
| 7 | `gw170817_binary_chirp_tidal_identity` | Exact cleared polynomial identity $w_1 + w_2 - 13(m_1 + m_2)^5 = (m_1 - m_2)^2 (m_1 + m_2)(3m_1^2 + 130m_1 m_2 + 3m_2^2) \ge 0$ (where $w_1 = 16(m_1 + 12m_2)m_1^4$, $w_2 = 16(m_2 + 12m_1)m_2^4$), proving $\tilde\Lambda = \Lambda$ for equal masses, exact $m_1 \leftrightarrow m_2$ symmetry, and strict monotonicity in $(\Lambda_1, \Lambda_2)$. |
| 8 | `qou_n44_hinge_sharing_bulk_softening` | Proves that `#21820` $N_{44}$ hinge-sharing reduction $\Delta a_{\mathrm{vol}} > 0$ and $\Delta J_{\mathrm{sym}} > 0$ strictly lowers pure-neutron energy per nucleon at saturation when $\Delta J_{\mathrm{sym}} > \Delta a_{\mathrm{vol}}$, matching the observed downward shift in $\Lambda_{1.4}$. |
| 9 | `direct_urca_cube_identity` (helper theorem) | Standalone `[CommRing R]` ring identity $(2k_p)^3 - k_n^3 = c_k (9x_p - 1)$ under $k_p^3 = c_k x_p$ and $k_n^3 = c_k(1 - x_p)$. |

---

## 4. Zero-Fit `#21820` `Sh_n44` Nuclear Matter Saturation Inputs

| Observable | Pre-`#21820` Wave-4 Baseline | Post-`#21820` `Sh_n44` (This Audit) | Empirical Nuclear Benchmark |
| :--- | :---: | :---: | :---: |
| $\rho_0^{\mathrm{FCC}}$ ($\mathrm{fm}^{-3}$) | $0.148273$ | $0.148273$ | $0.155 \pm 0.010$ |
| $k_{F0}$ ($\mathrm{MeV}$) | $256.451$ | $256.451$ | $260 \pm 6$ |
| Bulk volume binding $a_{\mathrm{vol}}$ ($\mathrm{MeV}$) | $16.1345$ ($L_{10}$: $16.6249$) | **$15.8181$** | $15.75\text{–}16.0$ |
| Symmetry energy $J_{\mathrm{sym}}$ ($\mathrm{MeV}$) | $29.2921$ | **$28.0264$** | $28\text{–}32$ |
| Touching bag radius $R_B = d_{\mathrm{FCC}}/2$ ($\mathrm{fm}$) | $1.0616$ | $1.0616$ | $\sim 0.8\text{–}1.1$ |
| QMC polarizability $\alpha_{\mathrm{QMC}}$ | $0.908164$ | $0.908164$ | — |

---

## 5. Certified Results Across All 5 Zero-Fit `#21820` EOS Arms (`selected = "none"`)

### 5.1 Nuclear Matter Saturation & Causality

| Arm | Scalar Model | $M^*/M_N$ | $K_\infty$ (MeV) | $J_{\mathrm{sym}}$ (MeV) | $L_{\mathrm{sym}}$ (MeV) | $\max c_s^2$ ($\le 8\rho_0$) | Causal? | HVH Resid (MeV) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `arm1_n44_qmc_bag_npeu` | QMC touching bag | $0.8073$ | $277.78$ | $28.03$ | $75.11$ | $0.6029$ | Yes | $1.44 \times 10^{-95}$ |
| `arm2_n44_exp_rmf_npeu` | Exponential RMF | $0.8041$ | $264.48$ | $28.03$ | $75.31$ | $0.6078$ | Yes | $1.40 \times 10^{-95}$ |
| `arm3_n44_zm1_rmf_npeu` | Zimányi–Moszkowski ZM1 | $0.8515$ | $221.85$ | $28.03$ | $73.77$ | $0.4832$ | Yes | $1.48 \times 10^{-95}$ |
| `arm4_n44_parabolic_causal_capped_npe` | Parabolic + causal cap | — | $277.78$ | $28.03$ | $75.11$ | $0.9990$ | Yes | — |
| `arm5_n44_walecka_qhd1_npeu` | Linear Walecka QHD-I | $0.5400$ | $548.86$ | $28.03$ | $94.72$ | $0.8737$ | Yes | $7.11 \times 10^{-96}$ |

### 5.2 Relativistic TOV Structure, Buchdahl Compactness, `PSR J0740+6620`, `NICER` & `GW170817`

| Arm | $M_{\max}$ ($M_\odot$) | $z_{\mathrm{J0740}}$ | $R(M_{\max})$ (km) | $2C(M_{\max})$ ($<\frac{8}{9}$) | $R_{1.4}$ (km) | $z_{\mathrm{NICER}}$ | $k_2(1.4)$ | $\Lambda_{1.4}$ | $\tilde\Lambda_{\mathrm{GW170817}}$ | dURCA ($\rho/\rho_0$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`arm1_n44_qmc_bag_npeu`** | **$2.0477$** | **$-0.46\sigma$** | $11.075$ | $0.5461$ | **$12.597$** | **$+0.23\sigma$** | $0.1077$ | $602.86$ | **$696.23$** | $2.546$ |
| **`arm2_n44_exp_rmf_npeu`** | **$2.0195$** | **$-0.86\sigma$** | $10.934$ | $0.5455$ | **$12.525$** | **$+0.12\sigma$** | $0.0986$ | **$536.75$** | **$626.46$** | $2.546$ |
| `arm3_n44_zm1_rmf_npeu` | $1.7847$ | $-4.22\sigma$ | $10.305$ | $0.5114$ | $11.996$ | $-0.70\sigma$ | $0.0831$ | $364.44$ | $441.11$ | $2.747$ |
| `arm4_n44_parabolic_causal_capped_npe` | $2.5685$ | $+6.98\sigma$ | $11.842$ | $0.6406$ | $12.894$ | $+0.68\sigma$ | $0.1115$ | $701.56$ | $797.77$ | $2.659$ |
| `arm5_n44_walecka_qhd1_npeu` | $2.9870$ | $+12.96\sigma$ | $13.938$ | $0.6329$ | $13.805$ | $+2.08\sigma$ | $0.1730$ | $1531.02$ | $1542.87$ | $2.027$ |
| **Observational Target** | **$2.08 \pm 0.07$** | — | — | $< 0.8889$ | **$12.45 \pm 0.65$** | — | — | **$190^{+390}_{-120}$** (`[70, 580]`) | **$300^{+420}_{-230}$** (`[70, 720]`) | — |

### 5.3 Impact of `#21820` `Sh_n44` Hinge-Sharing vs Pre-`#21820` Wave-4 Baseline

| Arm | Pre-`#21820` $M_{\max}$ ($M_\odot$) | Post-`#21820` $M_{\max}$ ($M_\odot$) | Pre-`#21820` $R_{1.4}$ (km) | Post-`#21820` $R_{1.4}$ (km) | Pre-`#21820` $\Lambda_{1.4}$ | Post-`#21820` $\Lambda_{1.4}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `qmc_bag_npeu` | $2.064$ | $2.048$ | $12.69$ | $12.60$ | $617.8$ | **$602.9$** |
| `exp_rmf_npeu` | $2.036$ | $2.020$ | $12.61$ | $12.53$ | $555.5$ | **$536.8$** |

Because `#21820` lowers $J_{\mathrm{sym}}$ by $1.266\;\mathrm{MeV}$ (more than the $0.316\text{–}0.807\;\mathrm{MeV}$ shift in $a_{\mathrm{vol}}$), the pure-neutron energy per nucleon at saturation softens strictly (as proved in `qou_n44_hinge_sharing_bulk_softening`), reducing $R_{1.4}$ by $\sim 0.09\;\mathrm{km}$ and $\Lambda_{1.4}$ by $\sim 15\text{–}19$ units toward the `NICER` and `GW170817` medians while preserving `PSR J0740+6620` $1\sigma$ support ($M_{\max} > 2.01\,M_\odot$).

### 5.4 Beta-Equilibrium Proton Fraction $Y_p(\rho)$ & Sound Speed $c_s^2(\rho)$ Checkpoints

| Arm | $Y_p(1\rho_0)$ | $Y_p(2\rho_0)$ | $Y_p(4\rho_0)$ | $Y_p(6\rho_0)$ | $c_s^2(1\rho_0)$ | $c_s^2(2\rho_0)$ | $c_s^2(4\rho_0)$ | $c_s^2(6\rho_0)$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `arm1_n44_qmc_bag_npeu` | $0.0391$ | $0.1068$ | $0.1889$ | $0.2338$ | $0.0713$ | $0.2003$ | $0.4055$ | $0.5275$ |
| `arm2_n44_exp_rmf_npeu` | $0.0391$ | $0.1076$ | $0.1916$ | $0.2374$ | $0.0701$ | $0.1921$ | $0.3964$ | $0.5259$ |
| `arm3_n44_zm1_rmf_npeu` | $0.0389$ | $0.1045$ | $0.1863$ | $0.2327$ | $0.0640$ | $0.1542$ | $0.3032$ | $0.4081$ |
| `arm4_n44_parabolic_causal_capped_npe` | $0.0338$ | $0.0825$ | $0.1615$ | — | — | — | — | — |
| `arm5_n44_walecka_qhd1_npeu` | $0.0409$ | $0.1351$ | $0.1994$ | $0.2247$ | $0.1193$ | $0.5382$ | $0.7946$ | $0.8485$ |

---

## 6. Verification & Reproducibility Checklist

- **Lean `v4.35.0` build:** `-DautoImplicit=false -DwarningAsError=true` with prebuilt Mathlib cache (`EXIT 0`).
- **Lean best-practices lint:** `python3 scripts/lean-best-practices-lint.py --fail-on minor` (`0` critical, `0` major, `0` minor).
- **Nonexact compute audit:** `scripts/nonexact-compute-audit.py` returns `{}` on the probe.
- **Float source & padding audits:** `mpf_float_source_audit` returns `[]`; `witness_float64_padding_audit` finds `0` padded strings; `0` raw JSON floats.
- **Strict 2-step witness stamp:** `commitSha == scriptCommitSha == HEAD` of the Step-1 commit; `allPassed = true` (`8/8` assertions).

---

## Literature

1. **R. C. Tolman**, "Static Solutions of Einstein's Field Equations for Spheres of Fluid," *Physical Review* **55**, 364–373 (1939).
2. **J. R. Oppenheimer and G. M. Volkoff**, "On Massive Neutron Cores," *Physical Review* **55**, 374–381 (1939).
3. **H. A. Buchdahl**, "General Relativistic Fluid Spheres," *Physical Review* **116**, 1027–1034 (1959).
4. **N. M. Hugenholtz and L. Van Hove**, "A Theorem on the Single Particle Energy in a Fermi Gas with Interaction," *Physica* **24**, 363–376 (1958).
5. **J. D. Walecka**, "A Theory of Highly Condensed Matter," *Annals of Physics* **83**, 491–529 (1974).
6. **P. A. M. Guichon**, "A Possible Quark Mechanism for the Saturation of Nuclear Matter," *Physics Letters B* **200**, 235–240 (1988); **K. Saito and A. W. Thomas**, *Physics Letters B* **327**, 9–16 (1994).
7. **J. Zimányi and S. A. Moszkowski**, "Nuclear Equation of State with Derivative Scalar Coupling," *Physical Review C* **42**, 1416–1421 (1990).
8. **J. M. Lattimer, C. J. Pethick, M. Prakash, and P. Haensel**, "Direct URCA Process in Neutron Stars," *Physical Review Letters* **66**, 2701–2704 (1991).
9. **J. M. Lattimer and M. Prakash**, "Neutron Star Structure and the Equation of State," *The Astrophysical Journal* **550**, 426–442 (2001).
10. **É. É. Flanagan and T. Hinderer**, "Constraining Neutron-Star Tidal Love Numbers with Gravitational-Wave Detectors," *Physical Review D* **77**, 021502(R) (2008); **T. Hinderer**, *The Astrophysical Journal* **677**, 1216–1220 (2008).
11. **B. P. Abbott et al. (LIGO Scientific Collaboration and Virgo Collaboration)**, "GW170817: Measurements of Neutron Star Radii and Equation of State," *Physical Review Letters* **121**, 161101 (2018); "Properties of the Binary Neutron Star Merger GW170817," *Physical Review X* **9**, 011001 (2019).
12. **E. Fonseca et al.**, "Refined Mass and Geometric Measurements of the High-Mass PSR J0740+6620," *The Astrophysical Journal Letters* **915**, L12 (2021).
13. **M. C. Miller et al.**, "The Radius of PSR J0740+6620 from NICER and XMM-Newton Data," *The Astrophysical Journal Letters* **918**, L28 (2021); **T. E. Riley et al.**, *The Astrophysical Journal Letters* **918**, L27 (2021).
