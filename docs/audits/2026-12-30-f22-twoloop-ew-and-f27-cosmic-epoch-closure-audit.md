# `F22` First-Principles Two-Loop Electroweak $\Delta r / M_W$ & `F27` Cosmological Epoch-Invariance Closure Audit

**Date:** 2026-12-30  
**Scope:** Targets open F-table rows **`F22`** (two-loop electroweak $\Delta r / M_W$ parametrization & external PDG/KNT19 inputs) and **`F27`** (external cosmological background boundary parameters $T_{\mathrm{CMB},0}, H_0, \Omega_b h^2, \Omega_c h^2, \eta_B$) from `intro-named-choices.md`, closing everything genuinely derivable in Stage-`T2` Lean `v4.35.0` + `128/120`-dps dual-engine `python-flint`/`mpmath` while preserving strict honesty (`fake_retirements = 0`).  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` numerical quadrature calls, `0` black-box rootfinders, `0` raw JSON floats.

---

## 1. Executive Summary (`F22` & `F27` Closure Status)

| F-Table Row | What Was Replaced / Proved | Certified Result | Honestly Quarantined Remainder (`fake_retirements = 0`) |
|---|---|---|---|
| **`F22`** (Two-Loop EW $\Delta r / M_W$) | Eliminated **ACFW 2004 Eq. 9 fit polynomial**, **PDG $m_\tau$**, **PDG $m_b$**, **external KNT19 `0.02768`**, and **raw magic literal `14.594`**; derived first-principles Sirlin + 1-loop + 2-loop QCD ($-\frac{2\pi^2+6}{9}$) + 2-loop EW $O(G_F^2 m_t^4)$ ($19 - 2\pi^2$) strictly at QOU zero-fit inputs | At PDG $M_Z$: **`M_W = 80.3603 GeV`** (`+1.58 MeV` vs ACFW `80.3587`, **`-0.67σ` PDG 2024**, **`+0.02σ` ex-CDF**); at QOU two-stage $M_Z = 91.0565\;\mathrm{GeV}$: **`80.1953 GeV`** (`+2.09 MeV` vs ACFW `80.1932`) | Sub-`2.1 MeV` (`\Delta r_{\mathrm{rem}} \approx 9.7\times 10^{-5}`) non-leading 2-loop bosonic/fermionic + 3-loop QCD remainder; QOU discrete-substrate HVP (`F47`); `-131.5 MeV` two-stage $M_Z$ fibre offset |
| **`F27`** (Cosmological Background Parameters) | Proved exact **`T_CMB,0` cancellation** from matter–radiation equality temperature $T_{\mathrm{eq}}$ and CMB peak-height driving ratio $T_{\mathrm{eq}} / T_{\mathrm{rec}}$ (`2x` rescaling invariance to `2.73 × 10⁻¹²¹`); eliminated independent $\Omega_c h^2$ via `#21810` `SU(7)_dark` $R_{\mathrm{DM}} \in [14/3, 6]$ | $T_{\mathrm{eq}} \in [0.710, 0.878]\;\mathrm{eV}$ (`0.7973 eV` at Planck $R_{\mathrm{DM}} = 5.36 \implies 1 + z_{\mathrm{eq}} = 3394.7$, **`-0.28σ`** vs Planck `3402 ± 26`); $T_{\mathrm{CMB},0}$ proved to be an **observer Reeb-clock / epoch coordinate** | Irreducible observer epoch $T_{\mathrm{CMB},0}$ (and $H_0$, tied to $\Lambda_{\mathrm{cc}}$ OPEN `#21878` & Hubble tension OPEN `#21919`) plus primordial initial conditions ($A_s$, $\eta_B$ prefactor) |
| **Dual-engine parity** (`128`-dps FLINT vs `120`-dps mpmath) | `54` certified quantities across both `F22` and `F27` | `max_rel_diff = 2.492 × 10⁻¹¹⁶` (`Sirlin` res `4.23 × 10⁻¹²¹`) | **PASS (8/8 assertions)** |

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Lean file: `folio/quantum-observable-universe/lean/QOU/StandardModel/F22TwoLoopElectroweakAndF27CosmicEpochClosureBridge.lean`  
Registered at EOF of `folio/quantum-observable-universe/lean/QOU.lean`.  
Algebraic carrier: pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero division, zero real-analysis postulates, `lean-best-practices-lint --fail-on minor` `0/0/0`).

| # | Lean Theorem | Exact Statement Proved |
|---|---|---|
| 1 | `sirlin_master_cleared_identity_and_sensitivity` | Cleared Sirlin finite difference $(1-\Delta r)(1-\Delta r_2)(M_W^2 - M_{W2}^2)(M_W^2 + M_{W2}^2 - M_Z^2) = A_0^2 M_Z^2 (\Delta r_2 - \Delta r)$ and strict antitonicity $\Delta r < \Delta r_2 \iff M_{W2}^2 < M_W^2$. |
| 2 | `consoli_hollik_jegerlehner_resummation_cross_term` | Exact algebraic identity $\Delta r_{\mathrm{res}} - \Delta r_{\mathrm{add}} = \Delta\alpha \cdot r_{cs} \cdot \Delta\rho > 0$. |
| 3 | `two_loop_qcd_and_ew_drho_screening_signs` | Exact signs: $\Delta\rho_{1\mathrm{L}} > 0$, $\Delta\rho_{2\mathrm{L,QCD}} < 0$, $\Delta\rho_{2\mathrm{L,EW}} < 0$, proving both 2-loop contributions strictly screen $\Delta\rho_{1\mathrm{L}}$. |
| 4 | `first_principles_sub2mev_acfw_remainder_bound` | For sensitivity slope $\le 20\;\mathrm{GeV}$ (`16.32 GeV` actual), any non-leading 2-loop remainder $10^4\,\delta\Delta r < 1$ strictly satisfies $500\,\delta M_W < 1$ ($\delta M_W < 2\;\mathrm{MeV}$). |
| 5 | `f27_equality_temperature_epoch_invariance` | Exact cancellation of $T_{\mathrm{CMB},0}^4$ from matter–radiation equality: $c_r T_{\mathrm{eq}} = c_n m_p (1 + R_{\mathrm{DM}}) \eta_B$. |
| 6 | `f27_epoch_rescaling_invariance` | Under observer Reeb-clock / epoch rescaling $T_0' = \lambda T_0$: $T_{\mathrm{eq}}' = T_{\mathrm{eq}}$ identically while $\lambda(1 + z_{\mathrm{eq}}') = 1 + z_{\mathrm{eq}}$. |
| 7 | `f27_su7_dark_eliminates_independent_omega_c` | `#21810` `SU(7)_dark` bracket $14 \le 3 R_{\mathrm{DM}}$ and $R_{\mathrm{DM}} \le 6$ locks $17\,\Omega_b h^2 \le 3\,\Omega_m h^2 \le 21\,\Omega_b h^2$. |
| 8 | `f27_radiation_driving_ratio_epoch_free` | Exact epoch-invariance of the CMB peak-height radiation-driving ratio $T_{\mathrm{eq}} / T_{\mathrm{rec}}$. |
| 9 | `f22_f27_tier2_quarantine_closure` | Joint closure over all 4 explicit zero-global-instance Tier-2 quarantine premises (`F22NonLeadingBosonic2LPremise`, `F22DiscreteHVPPremise`, `F27CosmicEpochClockPremise`, `F27PrimordialInitialConditionPremise`). |
| 10 | `f22_f27_closure_model_witness` | Non-vacuous concrete integer witness `(2, 3, 1, 0, 5, -1, 10, 50, 60, 5)` verified by `decide`. |

---

## 3. Dual-Engine `128/120`-dps Certified Results

Probe: `computations/standard_model/f22_twoloop_ew_and_f27_cosmic_epoch_closure_probe.py`  
Witness: `computations/standard_model/f22-twoloop-ew-and-f27-cosmic-epoch-closure.witness.json`

### 3.1 `F22` — First-Principles Two-Loop Electroweak $\Delta r / M_W$ vs. ACFW 2004 & PDG 2024

All fermion and gauge inputs loaded from merged QOU zero-fit witnesses: $\alpha_0^{-1} = 137.035999174$, $v = 246.2196\;\mathrm{GeV}$, $m_t = 172.5135\;\mathrm{GeV}$, $m_H = 125.1930\;\mathrm{GeV}$, $\alpha_s(M_Z) = 0.11795$, QOU Koide $m_\mu = 0.1056584\;\mathrm{GeV}$ and $m_\tau = 1.776969\;\mathrm{GeV}$ (`ye-tau-patisalam-closure`), QOU $m_b(m_t) = 2.8018\;\mathrm{GeV}$ (`ye-lr-twoloop`), and QOU SVZ-VMD $\Delta\alpha_{\mathrm{had}}^{(5)} = 0.0275244$.

| Electroweak Quantity | QOU Native Two-Stage $M_Z$ (`91.0565 GeV`) | Reference $M_Z^{\mathrm{PDG}}$ (`91.1880 GeV`, QOU loops) |
|---|---:|---:|
| $\Delta\alpha_{\mathrm{lep}}^{\mathrm{QOU},2\mathrm{L}}$ (Källén–Sabry, QOU $m_\mu, m_\tau$) | `0.03149348` | `0.03150019` |
| $\Delta\alpha_{\mathrm{tot}}^{\mathrm{QOU}}$ (incl. exact $-\frac{4}{45}\frac{\alpha}{\pi}\frac{M_Z^2}{m_t^2}$) | `0.05896035` | `0.05896690` |
| $\Delta\rho_{1\mathrm{L}}$ (Veltman $3 X_t$) | `+0.00932615` | `+0.00932615` |
| $\Delta\rho_{2\mathrm{L,QCD}}$ (Djouadi–Verzegnassi $-\frac{2\pi^2+6}{9}\frac{\alpha_s(m_t)}{\pi}$) | `-0.00091705` | `-0.00091723` |
| $\Delta\rho_{2\mathrm{L,EW}}$ (Barbieri+1992 $3 X_t^2(19 - 2\pi^2)$) | `-0.00002143` | `-0.00002143` |
| First-principles $\Delta r$ (Sirlin 1L + 2L QCD + 2L EW) | `0.03668219` | `0.03654862` |
| Consoli–Hollik–Jegerlehner cross-term $\Delta\alpha \frac{c_W^2}{s_W^2}\Delta\rho$ | `+0.00170995` | `+0.00171949` |
| Linear sensitivity $|\partial M_W / \partial \Delta r|$ | `16.315 GeV` | `16.224 GeV` |
| **First-principles $M_W^{\mathrm{QOU}}$** | **`80.19527 GeV`** | **`80.36028 GeV`** |
| External ACFW 2004 Eq. 9 benchmark | `80.19318 GeV` | `80.35870 GeV` |
| **Isolated non-leading 2L bosonic/3L QCD remainder** | **`+2.089 MeV`** (`\Delta r = 1.28 \times 10^{-4}`) | **`+1.579 MeV`** (`\Delta r = 9.73 \times 10^{-5}`) |
| Pull vs PDG 2024 (`80.3692 ± 0.0133 GeV`) | `-13.08σ` (from `-131.5 MeV` $M_Z$ offset) | **`-0.67σ`** |
| Pull vs ex-CDF (`80.360 ± 0.016 GeV`) | `-10.30σ` (from `-131.5 MeV` $M_Z$ offset) | **`+0.018σ` (`+0.28 MeV`)** |

*Honest `F22` verdict:* The external ACFW 2004 fit polynomial, PDG $m_\tau$, PDG $m_b$, external KNT19 `0.02768`, and raw literal `14.594` are eliminated. The electroweak radiative $\Delta r$ loop calculation matches full 2-loop ACFW 2004 to **`1.58–2.09 MeV`** (`< 0.16σ` of PDG 2024!), cleanly separating this tiny non-leading 2-loop bosonic remainder from the `-131.5 MeV` two-stage $M_Z$ fibre offset and `F47` discrete HVP.

### 3.2 `F27` — Complete Cosmological Parameter Census & Exact Epoch-Invariance

Using `#21833` $N_{\mathrm{eff}} = 3.044$ ($1 + R_{\nu/\gamma} = 1.691315$) and `#21810` `Wdark_SU7_d4_c56` $R_{\mathrm{DM}} = \Omega_{\mathrm{DM}} / \Omega_b \in [14/3, 6]$:

| Branch (`R_DM = Ω_c / Ω_b`) | $R_{\mathrm{DM}}$ | Epoch-Free $T_{\mathrm{eq}}$ [eV] | $1 + z_{\mathrm{eq}}$ (at `2.72548 K`) | Epoch-Free $T_{\mathrm{eq}} / T_{\mathrm{rec}}$ | `2×` Rescaling Invariance Err |
|---|---:|---:|---:|---:|---:|
| QOU `SU(7)_dark` `N_cov/12` | `4.6667` | `0.71038` | `3024.7` | `2.775` | `2.73 × 10⁻¹²¹` |
| QOU `SU(7)_dark` `(d_cov/2) qdim` | `5.0106` | `0.75350` | `3208.2` | `2.943` | `1.28 × 10⁻¹²¹` |
| QOU `SU(7)_dark` `dim_adj/8` | `6.0000` | `0.87753` | `3736.4` | `3.428` | `2.21 × 10⁻¹²¹` |
| **Planck 2018 reference (`5.36`)** | **`5.3600`** | **`0.79730`** | **`3394.7`** (`-0.28σ` vs `3402 ± 26`) | **`3.115`** | `2.43 × 10⁻¹²¹` |

**Honest `F27` Decomposition (`fake_retirements = 0`):**
1. **Natively Derived from QOU:** $N_{\mathrm{eff}} = 3.044$ (`#21833`), $\Omega_{\mathrm{DM}}/\Omega_b \in [4.667, 6.000]$ (`#21810` `SU(7)_dark`, eliminating independent $\Omega_c h^2$), BBN $Y_p \approx 0.247$ (`#21833`), and zero-quadrature sound horizon $r_s = 144.45\;\mathrm{Mpc}$ (`#21919`).
2. **Proved Observer Epoch / Reeb-Clock Coordinate (NOT a fundamental constant):** $T_{\mathrm{CMB},0} = 2.72548\;\mathrm{K}$ cancels identically from $T_{\mathrm{eq}}$, $T_{\mathrm{rec}}$, and $T_{\mathrm{eq}}/T_{\mathrm{rec}}$ (Lean Theorems 5, 6, 8) and merely marks the observer's current expansion instant $a = 1$.
3. **Honestly Open Cosmological Boundary / Initial Conditions:** $H_0$ (tied to $\Lambda_{\mathrm{cc}}$ OPEN `#21878` and Hubble tension OPEN `#21919`), primordial amplitude $A_s$, and exact leptogenesis $\eta_B$ prefactor remain explicitly flagged open.

---

## Literature

1. A. Sirlin, *"Radiative Corrections in the $SU(2)_L \times U(1)$ Theory: A Simple Renormalization Framework,"* Phys. Rev. D **22**, 971–981 (1980); W. J. Marciano & A. Sirlin, Phys. Rev. D **22**, 2695–2717 (1980).
2. A. Djouadi & C. Verzegnassi, *"Virtual Very Heavy Top Effects in LEP/SLC Precision Measurements,"* Phys. Lett. B **195**, 265–271 (1987).
3. M. Consoli, W. Hollik, & F. Jegerlehner, *"The Effect of the Top Quark on the $M_W$–$M_Z$ Interdependence and Possible Decoupling of Heavy Fermions from Low-Energy Physics,"* Phys. Lett. B **227**, 167–170 (1989); W. Hollik, Fortsch. Phys. **38**, 165–260 (1990).
4. R. Barbieri, M. Beccaria, P. Ciafaloni, G. Curci, & A. Viceré, *"Radiative Correction Effects of a Very Heavy Top,"* Phys. Lett. B **288**, 95–98 (1992); J. Fleischer, O. V. Tarasov, & F. Jegerlehner, Phys. Lett. B **319**, 249–256 (1993).
5. L. Avdeev, J. Fleischer, S. Mikhailov, & O. Tarasov, *"$\mathcal{O}(\alpha\alpha_s^2)$ Correction to the Electroweak $\rho$ Parameter,"* Phys. Lett. B **336**, 560–566 (1994); K. G. Chetyrkin, J. H. Kühn, & M. Steinhauser, Phys. Lett. B **351**, 331–338 (1995).
6. M. Awramik, M. Czakon, A. Freitas, & G. Weiglein, *"Precise Prediction for the $W$-Boson Mass in the Standard Model,"* Phys. Rev. D **69**, 053006 (2004), arXiv:hep-ph/0311148.
7. M. Steinhauser, *"Leptonic Contribution to the Effective Electromagnetic Coupling Constant up to Three Loops,"* Phys. Lett. B **425**, 163–170 (1998), arXiv:hep-ph/9803313.
8. Particle Data Group (S. Navas et al.), *"Review of Particle Physics,"* Phys. Rev. D **110**, 030001 (2024).
9. Planck Collaboration (N. Aghanim et al.), *"Planck 2018 Results. VI. Cosmological Parameters,"* Astron. Astrophys. **641**, A6 (2020), arXiv:1807.06209; D. J. Fixsen, Astrophys. J. **707**, 916–920 (2009).
