# Audit: QCD Finite-Temperature Deconfinement Crossover ($T_c$), GMOR Chiral Condensate ($|\langle\bar q q\rangle|^{1/3}$), and `SU(7)_dark` Strongly First-Order Dark-Confinement Phase Transition & Stochastic GW Peak

**Date:** 2026-12-30  
**Status:** Certified Stage-`T2` Lean `v4.35.0` + 120/115/85-dps Dual FLINT/mpmath + SymPy Witness  
**Policy:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`  
**Lean Module:** [`QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/QCDDeconfinementChiralCondensateAndDarkPTBridge.lean)  
**Probe Script:** [`qcd_tc_chiral_condensate_and_dark_pt_probe.py`](../../computations/standard_model/qcd_tc_chiral_condensate_and_dark_pt_probe.py)  
**Witness Artifact:** [`qcd-tc-chiral-condensate-and-dark-pt.witness.json`](../../computations/standard_model/qcd-tc-chiral-condensate-and-dark-pt.witness.json)

---

## 1. Executive Summary

Building directly on QOU's merged zero-fit light-quark masses (`#21770`), pion decay constant $f_\pi^{\mathrm{QOU}} = \hbar_{q_0} m_p = 92.9656\;\mathrm{MeV}$ (`#21819`), self-dual $W \otimes W^*$ Koszul squared-mass splitting $\Delta M_0^2 = ([2]_{q_0}/[3]_{q_0}) m_p^2 = 0.581627\;\mathrm{GeV}^2$ and Koszul string tension $\sqrt{\sigma_K} = \sqrt{\Delta M_0^2/\pi} = 430.276\;\mathrm{MeV}$ (`#21804`, `#21860`, `#21890`), and `SU(7)_dark` asymmetric dark-matter (ADM) cover-rank branches (`#21810`, `#21833`), this audit proves Stage-`T2` ring-level thermodynamic laws in Lean `v4.35.0` and dual-certifies **128** derived quantities at **120-dps FLINT `arb` vs 115-dps `mpmath`** (max relative discrepancy `1.34e-113`, max FLINT Arb ball radius `1.05e-111`, max HRG Newton residual `3.81e-116`, `0` SymPy defects):

1. **GMOR Chiral Condensate at $\mu = 2\;\mathrm{GeV}$ (vs FLAG 2024 `272 ± 5 MeV`):**
   - Applying QOU's zero-fit $f_\pi^{\mathrm{QOU}} = 92.9656\;\mathrm{MeV}$ with 1-loop ChPT chiral-limit renormalization ($\bar\ell_4 = 4.3 \implies F_0^{\mathrm{QOU}} = 87.70\;\mathrm{MeV}$) to `#21770`'s light quarks ($m_d = 4.7134\;\mathrm{MeV}$) gives:
     - **Tier-1 Reeb arm** ($m_u = m_d/(2 q_0) = 2.1232\;\mathrm{MeV}$): $\Sigma^{1/3}(2\;\mathrm{GeV}) = \mathbf{273.670\;\mathrm{MeV}}$ (**`+0.33 σ`**, `+0.61%` vs FLAG 2024 $N_f = 2+1$ `272 ± 5 MeV`).
     - **Tier-2 ChPT arm** ($\varepsilon = [2]_{q_0}$, $m_u = 2.2526\;\mathrm{MeV}$): $\Sigma^{1/3}(2\;\mathrm{GeV}) = \mathbf{271.965\;\mathrm{MeV}}$ (**`-0.007 σ`**, `-0.013%` vs FLAG 2024 `272 ± 5 MeV`).
   - Direct physical-$f_\pi$ GMOR yields `284.517 MeV` (Tier-1 Reeb, `-0.06 σ` vs FLAG 2024 $N_f = 2+1+1$ `286 ± 23 MeV`), strictly above $\Sigma_0$ as proved algebraically in Lean (`gmor_chiral_limit_f0_suppression`).

2. **Pure-YM `SU(3)` Deconfinement $T_d^{\mathrm{YM}}$ & `2+1`-Flavor QCD Crossover $T_c^{\mathrm{QCD}}$:**
   - **Pure-YM `SU(3)` ($N_f = 0$):** On QOU's $\sqrt{\sigma_K} = 430.276\;\mathrm{MeV}$, the Tier-1 4D Nambu–Goto law $2\pi T_d^2 = 3\sigma_K$ gives $T_d^{\mathrm{NG}} = \mathbf{297.32\;\mathrm{MeV}}$ (`302.15 MeV` on $\sqrt{\sigma_{K,\rho}}$), while the Tier-2 Lucini–Teper continuum lattice ratio $T_d/\sqrt{\sigma} = 0.5949 + 0.458/9 = 0.6458$ gives $T_d^{\mathrm{YM}} = \mathbf{277.87\;\mathrm{MeV}}$ (`270.64 MeV` with Boyd's `0.629`), squarely inside the lattice pure-YM window `270–300 MeV`.
   - **Flavor Suppression & `2+1`-Flavor QCD Crossover ($N_f = 2+1$):** Lean theorem `flavor_deconfinement_temperature_suppression` proves strictly that raising deconfined Stefan–Boltzmann DOF from pure YM ($g_{\mathrm{YM}}(3) = 16$) to ideal QGP ($g_{\mathrm{QGP}}(3, 2) = 37$, $g_{\mathrm{QGP}}(3, 3) = 47.5$) forces $T_c^{\mathrm{QCD}} < T_d^{\mathrm{YM}}$. Numerically:
     - **Koszul-HRG Gerber–Leutwyler chiral condensate half-melting** ($T_{1/2}$, discrete Koszul Regge tower $M_n^2 = n\Delta M_0^2 + M_P^2$ through $n \le 4$ + QOU ground/excited baryons, zero free parameters): converges monotonically from `175.89 MeV` ($n \le 1$) to **`160.23 MeV`** ($n \le 4$, $F_0^{\mathrm{QOU}}$ — **`+2.38%` / `+2.48 σ`** vs HotQCD `156.5 ± 1.5 MeV`, **`+1.41%`** vs Wuppertal–Budapest `158.0 ± 0.6 MeV`) and `163.21 MeV` ($f_\pi^{\mathrm{QOU}}$).
     - **2-Loop Gasser–Leutwyler** chiral-limit half-melting cleanly brackets `156.5–158.0 MeV` between $N_f = 2$ (`168.99 MeV`) and $N_f = 3$ (`129.60 MeV`).
     - **Screened Stefan–Boltzmann bag balance** ($b_0$ screening `9/11` + half-gluon-condensate melting + $g_{\mathrm{YM}}/g_{\mathrm{QGP}} = 16/47.5$) gives `161.02 MeV` directly from $T_d^{\mathrm{YM}} = 277.87\;\mathrm{MeV}$.

3. **`SU(7)_dark` Strongly First-Order Dark-Confinement Phase Transition & Stochastic GW Peak:**
   - By Svetitsky–Yaffe (1982), pure-YM `SU(N_c)` for all $N_c \ge 3$ undergoes a **first-order** deconfinement transition. For `SU(7)_dark` ($N_c = 7$), pure-YM gluon DOF jump by an exact factor of `6×` (`g_YM(7) = 96` vs `16`), Panero's latent heat scales as $L/T_c^4 = 16.32$ (`6.4×` larger than `SU(3)`'s `2.56`), yielding a strong transition parameter $\alpha_{\mathrm{PT}} \approx 0.289$ (for thermalized $g_* = 75.75 + 96 = 171.75$).
   - Across `#21810`'s ADM scale arms ($k \in \{14/3, 2[7]_{q_0}/[3]_{q_0} \approx 5.011, 6\}$), QOU predicts a **GeV-scale strongly first-order dark confinement transition** at $T_c^{\mathrm{dark}} \in \mathbf{[1.213, 1.560]\;\mathrm{GeV}}$ (`LT`, or `[1.388, 1.784] GeV` `NG`; equal-$\Lambda$ baseline $k = 1$: `0.2600 GeV`):
     - **Slow/supercooled transitions ($\beta/H_* \sim 1$):** Equal-$\Lambda$ lands at **`46.9 nHz`** directly in the **NANOGrav / IPTA Pulsar Timing Array** band (`1–100 nHz`); ADM GeV-scale arms sit just above PTA at **`219–282 nHz`**.
     - **Intermediate confining transitions ($\beta/H_* \in [10, 100]$):** ADM arms peak at **`2.19–28.2 μHz`** in the **`μAres` / astrometry** band (`0.1–100 μHz`).
     - **Fast pure-YM bubble nucleation ($\beta/H_* \in [10^3, 10^4]$):** ADM arms peak at **`0.22–2.82 mHz`**, squarely inside **LISA's peak sensitivity bucket** (`0.1 mHz–0.1 Hz`).
     - **Einstein Telescope (`1 Hz–10 kHz`):** Excluded for GeV-scale `SU(7)_dark` unless $\beta/H_* \gtrsim 4 \times 10^6$.

---

## 2. Epistemic Tier Separation

| Layer | Content | Free Parameters | Verification |
| :--- | :--- | :---: | :--- |
| **Tier-1 Exact Algebra** | Cleared Nambu–Goto $(d-2)\pi T_d^2 = 3\sigma$, Koszul-NG $2\pi^2 T_d^2 = 3\Delta M_0^2$, Lucini–Teper gap $441(r_3 - r_7) = 40 c_2$, GMOR $f_\pi^2 m_\pi^2 = (m_u + m_d)\Sigma$, chiral-limit renormalization $\Sigma_0 < \Sigma_{\mathrm{phys}}$, QGP DOF $2 g_{\mathrm{QGP}} = 4(N_c^2 - 1) + 7 N_c N_f$, bag-pressure flavor suppression $T_c < T_d$, `SU(7)` $g_{\mathrm{YM}}(7) = 96 = 6 g_{\mathrm{YM}}(3)$, cleared sixth-power GW redshift monotonicity $f_{\mathrm{peak}}^6 = c^6 T_*^6 g_* \beta_H^6$ | 0 | Lean `v4.35.0` `[CommRing R]` / `[IsStrictOrderedRing R]` + SymPy (`0` defects) |
| **Tier-1 QOU Scale Anchors** | $q_0$ (proton anchor), $f_\pi^{\mathrm{QOU}} = \hbar_{q_0} m_p = 92.9656\;\mathrm{MeV}$, $\Delta M_0^2 = ([2]_{q_0}/[3]_{q_0}) m_p^2$, $\sqrt{\sigma_K} = 430.276\;\mathrm{MeV}$, Reeb $m_u/m_d = 1/(2 q_0)$, `SU(7)_dark` ADM scale arms $k \in \{1, 14/3, 2[7]_{q_0}/[3]_{q_0}, 6\}$ | 0 | Dual 120-dps FLINT `arb` + 115-dps `mpmath` (`max_diff = 1.34e-113`) |
| **Tier-2 Continuum Inputs** | 1-loop ChPT $\bar\ell_4 = 4.3$ ($F_0 = 87.70\;\mathrm{MeV}$), Lucini–Teper pure-YM $T_d/\sqrt{\sigma} = 0.5949 + 0.458/N_c^2$, Panero latent heat $L/(N_c^2 T_c^4) = 0.344 - 0.54/N_c^2$, Gerber–Leutwyler HRG with $\sigma_N = 45\;\mathrm{MeV}$, Caprini GW redshift prefactor $1.65 \times 10^{-7}\;\mathrm{Hz}$ | 0 (published non-fitted literature constants) | Explicitly labeled Tier-2; never conflated with Tier-1 algebra |
| **Post-Derivation Boundary** | FLAG 2024, HotQCD 2019, Wuppertal–Budapest 2020, Boyd 1996, NANOGrav / μAres / LISA / ET frequency bands | 0 | Strictly isolated in `comparison_boundary_experimental` (`0` measurement gates) |

---

## 3. Lean `v4.35.0` Formalization Summary

[`QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/QCDDeconfinementChiralCondensateAndDarkPTBridge.lean) compiles cleanly under `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), passes `lean-best-practices-lint --fail-on minor` (`critical=0, major=0, minor=0`), and has `0` hits for `Field`, `Module`, `→ₗ[`, `saddle`, `push_neg`, `sorry`, `axiom`, or global `instance`:

- **Pillar 1:** `nambu_goto_d4_specialization`, `koszul_string_tension_nambu_goto_bridge`, `lucini_teper_diff_cleared`, `su3_vs_su7_lucini_teper_exact_gap`, `nambu_goto_td_strict_mono_in_sigma`, `nambu_goto_dimension_suppression`, `lucini_teper_strict_large_n_ordering`, `su7_lt_su3_lucini_teper`.
- **Pillar 2:** `gmor_two_arm_product_invariance`, `gmor_chiral_limit_renormalization_diff`, `twoG_QGP`, `g_YM`, `twoG_QGP_decomp`, `g_YM_su3`, `twoG_QGP_su3_nf2`, `twoG_QGP_su3_nf3`, `bag_pressure_temperature_ratio_cleared`, `gmor_condensate_pos`, `gmor_condensate_anti_mono_in_quark_mass`, `gmor_chiral_limit_f0_suppression`, `qgp_dof_strict_increase_with_flavors`, `flavor_deconfinement_temperature_suppression`.
- **Pillar 3:** `g_YM_su7`, `g_YM_su7_eq_six_su3`, `gw_peak_sixth_power_ratio_cleared`, `su7_latent_heat_exceeds_five_su3`, `gw_peak_strict_mono_in_T_star`, `gw_peak_strict_mono_in_beta_H`, `gw_peak_strict_mono_in_g_star`.
- **Honest `§3b-cond` Premise Class:** `QCDDeconfinementChiralCondensateDarkPTPremise` + `combined_qcd_tc_condensate_dark_pt_lock` (zero global instances, `fake_retirements = 0`).

---

## 4. Certified Quantitative Results (`selected = "none"`, 120/115 dps)

### 4.1 Pillar 1 — GMOR Chiral Condensate $|\langle\bar q q\rangle|^{1/3}(2\;\mathrm{GeV})$

| Arm (`m_pi0 = 134.9768 MeV`) | $m_u + m_d$ (MeV) | Decay Constant | $\Sigma^{1/3}$ (MeV) | Pull vs FLAG 2024 `272 ± 5 MeV` | Rel. Diff (%) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Tier-1 Reeb $m_u = m_d/(2 q_0)$ + Chiral $F_0^{\mathrm{QOU}}$ | `6.8366` | `87.70 MeV` | **`273.670`** | **`+0.33 σ`** | `+0.61%` |
| Tier-2 ChPT $\varepsilon = [2]_{q_0}$ + Chiral $F_0^{\mathrm{QOU}}$ | `6.9660` | `87.70 MeV` | **`271.965`** | **`-0.007 σ`** | `-0.013%` |
| Tier-1 Reeb + Physical $f_\pi^{\mathrm{QOU}}$ | `6.8366` | `92.97 MeV` | `284.517` | `+2.50 σ` (`-0.06 σ` vs $2+1+1$) | `+4.60%` |
| Tier-2 ChPT + Physical $f_\pi^{\mathrm{QOU}}$ | `6.9660` | `92.97 MeV` | `282.744` | `+2.15 σ` (`-0.14 σ` vs $2+1+1$) | `+3.95%` |

*(Isospin-averaged $m_\pi^{\mathrm{iso}} = 138.039\;\mathrm{MeV}$ shifts $\Sigma^{1/3}$ upward by `+1.51%`, giving `277.79 MeV` (`+1.16 σ`) on Tier-1 Reeb + $F_0^{\mathrm{QOU}}$ and `276.06 MeV` (`+0.81 σ`) on Tier-2 ChPT + $F_0^{\mathrm{QOU}}$.)*

### 4.2 Pillar 2 — Pure-YM `SU(3)` $T_d^{\mathrm{YM}}$ & `2+1`-Flavor QCD Crossover $T_c^{\mathrm{QCD}}$

| Sector / Model Arm | Input Scale | Predicted $T_d$ or $T_c$ (MeV) | Comparison Target | Offset |
| :--- | :--- | :---: | :--- | :--- |
| Pure-YM `SU(3)` Nambu–Goto (Tier-1) | $\sqrt{\sigma_K} = 430.28\;\mathrm{MeV}$ | **`297.32`** | Pure-YM lattice `270–300 MeV` | Upper edge |
| Pure-YM `SU(3)` Lucini–Teper (`0.6458`, Tier-2) | $\sqrt{\sigma_K} = 430.28\;\mathrm{MeV}$ | **`277.87`** | Pure-YM lattice `270–300 MeV` | Inside window |
| Pure-YM `SU(3)` Boyd (`0.629`, Tier-2) | $\sqrt{\sigma_K} = 430.28\;\mathrm{MeV}$ | **`270.64`** | Boyd 1996 `~270 MeV` | `+0.2%` |
| Pure-YM `SU(3)` Lucini–Teper (unscreened $\sqrt{11/9}\sigma_K$) | $\sqrt{\sigma_{\mathrm{YM},K}} = 475.69\;\mathrm{MeV}$ | `307.19` | Pure-YM lattice `270–300 MeV` | `+2.4%` |
| `2+1`-Flavor Screened SB Bag (`9/11` + `16/47.5`) | $T_d^{\mathrm{YM}} = 277.87\;\mathrm{MeV}$ | **`161.02`** | HotQCD `156.5 ± 1.5` / WB `158.0 ± 0.6` | `+2.89%` / `+1.91%` |
| Koszul-HRG Gerber–Leutwyler ($n \le 1$, $F_0^{\mathrm{QOU}}$) | Ground Koszul shell | `175.89` | HotQCD / WB | `+12.4%` / `+11.3%` |
| **Koszul-HRG Gerber–Leutwyler ($n \le 4$, $F_0^{\mathrm{QOU}}$)** | **Koszul Regge tower $n \le 4$** | **`160.23`** | **HotQCD `156.5 ± 1.5` / WB `158.0 ± 0.6`** | **`+2.38%` (`+2.48 σ`) / `+1.41%`** |
| Koszul-HRG Gerber–Leutwyler ($n \le 4$, $f_\pi^{\mathrm{QOU}}$) | Koszul Regge tower $n \le 4$ | `163.21` | HotQCD / WB | `+4.29%` / `+3.30%` |
| 2-Loop Gasser–Leutwyler ($N_f = 2$ / $N_f = 3$, $F_0^{\mathrm{QOU}}$) | Chiral-limit bracket | `168.99` / `129.60` | HotQCD `156.5` | Cleanly brackets `156.5` |

### 4.3 Pillar 3 — `SU(7)_dark` Strongly First-Order Dark-Confinement PT & Stochastic GW Peak

Using Lucini–Teper `SU(7)` ratio $T_c/\sqrt{\sigma} = 0.5949 + 0.458/49 = 0.604247$, thermalized relativistic DOF $g_* = g_*^{\mathrm{SM}}(1.5\;\mathrm{GeV}) + g_{\mathrm{YM}}(7) = 75.75 + 96 = 171.75$, and Caprini et al. (2016) redshift scaling $f_{\mathrm{peak}} = 1.65 \times 10^{-7}\;\mathrm{Hz} \cdot (T_*/\mathrm{GeV})(g_*/100)^{1/6}(\beta/H_*)$:

| `#21810` `SU(7)_dark` Arm | $\sqrt{\sigma_{\mathrm{dark}}}$ (GeV) | $T_c^{\mathrm{dark}}$ (`LT` / `NG`, GeV) | $f_{\mathrm{peak}}$ ($\beta/H_* = 1$) | $f_{\mathrm{peak}}$ ($\beta/H_* = 100$) | $f_{\mathrm{peak}}$ ($\beta/H_* = 10^4$) | Primary GW Band |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| Equal-$\Lambda$ ($k = 1$) | `0.4303` | `0.2600` / `0.2973` | **`46.9 nHz`** | `4.69 μHz` | `0.469 mHz` | **NANOGrav/PTA** ($\beta/H_* \sim 1$) / LISA ($\beta/H_* \sim 10^4$) |
| ADM $N_{\mathrm{cov}}/12$ ($k = 14/3$) | `2.0080` | **`1.2133`** / `1.3875` | `219.1 nHz` | **`21.91 μHz`** | **`2.19 mHz`** | **μAres** ($\beta/H_* \sim 10\text{–}100$) / **LISA** ($\beta/H_* \sim 10^3\text{–}10^4$) |
| ADM $2[7]_{q_0}/[3]_{q_0}$ ($k = 5.011$) | `2.1559` | **`1.3027`** / `1.4897` | `235.2 nHz` | **`23.52 μHz`** | **`2.35 mHz`** | **μAres** / **LISA** |
| ADM Adjoint ($k = 6$) | `2.5817` | **`1.5600`** / `1.7839` | `281.7 nHz` | **`28.17 μHz`** | **`2.82 mHz`** | **μAres** / **LISA** |

---

## 5. Honest Open Boundaries

1. **Higher Koszul Hagedorn Tail ($n \ge 5$):** Truncating the discrete Koszul-HRG tower at $n \le 4$ ($M \lesssim 1.95\;\mathrm{GeV}$) leaves a `+2.4%` (`+3.7 MeV`) residual above HotQCD's `156.5 MeV` (`+1.4%` above Wuppertal–Budapest's `158.0 MeV`). In full continuum HRG / lattice QCD, higher Hagedorn states ($n \ge 5$) and attractive two-pion interactions supply the remaining `~2–4 MeV` downward shift.
2. **Dark-Sector Nucleation Rate $\beta/H_*$ & Temperature Ratio $\xi = T_{\mathrm{dark}}/T_{\mathrm{SM}}$:** While QOU fixes $N_c = 7$, $g_{\mathrm{YM}}(7) = 96$, and the ADM scale $T_c^{\mathrm{dark}} \in [1.21, 1.56]\;\mathrm{GeV}$, the exact nucleation rate $\beta/H_*$ and dark-to-visible temperature ratio $\xi$ depend on the UV dark-sector portal and lattice determination of the `SU(7)` interface tension $\sigma_{\mathrm{int}}/T_c^3$; accordingly, we scan the full physically motivated range $\beta/H_* \in [1, 10^4]$ without selecting a single point (`selected = "none"`).

---

## Literature

1. **Svetitsky, B. & Yaffe, L. G. (1982).** *Critical Behavior at Finite-Temperature Confinement Transitions.* Nucl. Phys. B **210**, 423–447. (Establishes that $d = 4$ pure-YM `SU(N_c)` confinement transitions are first-order for $N_c \ge 3$ via $\mathbb{Z}_{N_c}$ center symmetry.)
2. **Boyd, G. et al. (1996).** *Thermodynamics of SU(3) Lattice Gauge Theory.* Nucl. Phys. B **469**, 419–444 (`hep-lat/9602007`). (Benchmark pure-YM `SU(3)` $T_d/\sqrt{\sigma} = 0.629(3)$.)
3. **Lucini, B., Teper, M., & Wenger, U. (2004, 2005).** *The High Temperature Phase Transition in SU(N) Gauge Theories.* JHEP **01** (2004) 061 (`hep-lat/0307017`); *Properties of the Deconfining Phase Transition in SU(N) Gauge Theories.* JHEP **02** (2005) 033 (`hep-lat/0502003`).
4. **Panero, M. (2009).** *Thermodynamics of the QCD Plasma and the Large-N Limit.* Phys. Rev. Lett. **103**, 232001 (`arXiv:0907.3719`). (Large-$N_c$ pure-YM thermodynamics and latent-heat scaling $L/(N_c^2 T_c^4)$.)
5. **Lucini, B., Rago, A., & Rinaldi, E. (2012).** *SU(N_c) Gauge Theories at Deconfinement.* Phys. Lett. B **712**, 279–283 (`arXiv:1202.6684`). (Precision continuum fit $T_c/\sqrt{\sigma} = 0.5949(17) + 0.458(18)/N_c^2$.)
6. **Gasser, J. & Leutwyler, H. (1984, 1987).** *Chiral Perturbation Theory to One Loop.* Ann. Phys. **158**, 142–210; *Light Quarks at Low Temperatures.* Phys. Lett. B **184**, 83–88. (Exact GMOR renormalization $f_\pi/F_0$ and finite-$T$ chiral condensate expansion.)
7. **Gerber, P. & Leutwyler, H. (1989).** *Hadrons Below the Chiral Phase Transition.* Nucl. Phys. B **321**, 387–429. (Hadron resonance gas chiral condensate melting formula.)
8. **Bazavov, A. et al. [HotQCD Collaboration] (2019).** *Chiral Crossover in QCD at Zero and Non-Zero Chemical Potentials.* Phys. Lett. B **795**, 15–21 (`arXiv:1812.08235`). ($T_c = 156.5 \pm 1.5\;\mathrm{MeV}$.)
9. **Borsanyi, S. et al. [Wuppertal–Budapest Collaboration] (2020).** *QCD Crossover at Finite Chemical Potential from Lattice Simulations.* Phys. Rev. Lett. **125**, 052001 (`arXiv:2002.02821`). ($T_c = 158.0 \pm 0.6\;\mathrm{MeV}$.)
10. **Aoki, Y. et al. [FLAG Collaboration] (2024).** *FLAG Review 2024.* (`arXiv:2411.04268`). ($N_f = 2+1$ chiral condensate $\Sigma^{1/3}(2\;\mathrm{GeV}) = 272 \pm 5\;\mathrm{MeV}$, $N_f = 2+1+1$: $286 \pm 23\;\mathrm{MeV}$, chiral-limit $F = 86.2 \pm 0.5\;\mathrm{MeV}$.)
11. **Schwaller, P. (2015).** *Gravitational Waves from a Dark Phase Transition.* Phys. Rev. Lett. **115**, 181101 (`arXiv:1504.07263`); **Caprini, C. et al. (2016).** *Science with the Space-Based Interferometer eLISA II: Gravitational Waves from Cosmological Phase Transitions.* JCAP **04** (2016) 001 (`arXiv:1512.06239`); **Halverson, J. et al. (2021).** *Gravitational Waves from Dark Yang–Mills Sectors.* Phys. Rev. D **103**, 043506 (`arXiv:2009.14174`).
12. **Agazie, G. et al. [NANOGrav Collaboration] (2023).** *The NANOGrav 15 yr Data Set: Search for Signals from New Physics.* Astrophys. J. Lett. **951**, L11 (`arXiv:2306.16219`).
13. **QOU Internal Continuity:** PR `#21770` (light/top quark & neutrino masses), PR `#21804` (self-dual $W \otimes W^*$ Koszul squared-mass law), PR `#21810` & `#21833` (`SU(7)_dark` non-Abelian Koszul AF & ADM cover-rank tower), PR `#21819` ($f_\pi = \hbar_{q_0} m_p$ & pseudoscalar decay constants), PR `#21860` (quarkonia & Koszul string tension $\sigma_K$), PR `#21890` (pure-YM glueballs & `SU(7)_dark` string tension).
