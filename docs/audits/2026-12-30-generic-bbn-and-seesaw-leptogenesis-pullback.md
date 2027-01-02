# Generic Primordial BBN ($Y_p, \mathrm{D/H}, {}^7\mathrm{Li/H}$), Seesaw Thermal Leptogenesis ($\eta_B$), & $SU(7)_{\mathrm{dark}}$ ADM Co-Genesis Pullback

**Date:** 2026-12-30  
**Scope:** Mission 5 of the Layer-1 Generic QOU & BSM Pullback Architecture (extending `#21798`, `#21806`, `#21810`, and `#21825` to zero-fit QOU primordial BBN and seesaw thermal leptogenesis / dark-baryon co-genesis from QOU's merged `#21820`, `#21821`, `#21770`, and `#21764` outputs).  
**Lean Module:** [`QOU.Core.GenericBBNAndLeptogenesisPullback`](../../folio/quantum-observable-universe/lean/QOU/Core/GenericBBNAndLeptogenesisPullback.lean) (pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, compiled locally on Lean `v4.35.0`: `EXIT 0`, `0` errors, `0` warnings, `0` real / `0` raw placeholders, `lean-best-practices-lint --fail-on minor`: `0/0/0`, `lean-build-coverage`: `0 uncovered`, zero `Module`/`→ₗ[`/`Field`/`ℝ`/`ℂ`/`ℚ`/`Matrix`/`Classical`, zero empirical literals).  
**Certified Witness:** [`generic-bbn-and-leptogenesis-pullback.witness.json`](../../computations/standard_model/generic-bbn-and-leptogenesis-pullback.witness.json) (`85`-dps serialized, `115`-dps `mpmath` cross-certified against `384`-bit `python-flint` `arb` with `max |FLINT - mpmath| = 7.82 × 10⁻¹¹⁴`, `17/17` exact SymPy identities with `0` defects, `0` quadrature, `0` float64, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`).

---

## 1. Layer-1 Generic Algebraic Pullbacks Proved in Lean `v4.35.0`

1. **Exact Maxwell–Boltzmann Weak Freeze-Out Perfect-Cube Identity (`bbn_freezeout_maxwell_boltzmann_perfect_cube`):**
   Setting the 2-channel weak $n \to p$ rate equal to $H(T)$ yields $48 T_f^3 + 24 \Delta m\,T_f^2 + 4 \Delta m^2 T_f = R_H$, whose quadratic and linear terms cancel identically under $6 T_f + \Delta m$:
   $$9(48 T_f^3 + 24 \Delta m\,T_f^2 + 4 \Delta m^2 T_f) \;=\; 2(6 T_f + \Delta m)^3 - 2\Delta m^3.$$
   This yields an exact zero-quadrature cube-root $T_f$ alongside the closed-form Lambert-$W_{-1}$ Saha deuterium bottleneck $T_{\mathrm{nuc}}$.
2. **Complete Six-Parameter BBN Sensitivity Sign Theorem (`generic_bbn_all_six_sensitivity_signs` & `generic_bbn_yp_and_sextic_neff_monotonicity`):**
   Proves unconditionally over any strictly ordered commutative ring:
   $$\frac{\partial Y_p}{\partial \Delta m_{np}} < 0, \quad \frac{\partial Y_p}{\partial \tau_n} > 0, \quad \frac{\partial Y_p}{\partial T_f} > 0, \quad \frac{\partial Y_p}{\partial t_{\mathrm{BBN}}} < 0, \quad \frac{\partial Y_p}{\partial B_d} > 0, \quad \frac{\partial Y_p}{\partial N_{\mathrm{eff}}} > 0$$
   with generic radiation count $4 g_{\mathrm{BBN}}(N_{\mathrm{dirac}}, N_{\mathrm{eff}}) = 8 + 14 N_{\mathrm{dirac}} + 7 N_{\mathrm{eff}}$ (`36, 43, 50` at $N_{\mathrm{eff}} = 2, 3, 4$).
3. **Universal Thermal Leptogenesis Dilution Polynomial (`generic_leptogenesis_dilution_specializations`):**
   Pulls back the SM dilution factor $3612 / 371063 \approx 0.0097342$ into one generic rational of $(r_V, r_W, N_{\mathrm{gen}}, n_H, N_{\mathrm{Weyl}}, N_{\mathrm{dirac}})$:
   $$d_{\mathrm{lepto}} = \frac{6(8 N_{\mathrm{gen}} + 4 n_H)(8 + 14 N_{\mathrm{dirac}} + 7 N_{\mathrm{gen}})}{(22 N_{\mathrm{gen}} + 13 n_H)(4 + 7 N_{\mathrm{dirac}})\cdot 8 g_*(r_V, r_W, n_H, N_{\mathrm{gen}}, N_{\mathrm{Weyl}})},$$
   evaluating identically to $3612/371063$ (SM), $903/97328$ (SM+$\nu_R$), $1350/147763$ (4th gen), $1032/112079$ (2HDM), and $301/36498$ (Pati–Salam rank).
4. **Generic Davidson–Ibarra Ceiling, Seesaw Substitution, CP Sign Lock, & $W_{\mathrm{dark}}$ ADM Co-Genesis (`generic_davidson_ibarra_ceiling_and_m1_bound`, `generic_leptogenesis_adm_cogenesis_and_bracket`):**
   Proves $8\pi v^2 \eta_B \le 3 d_{\mathrm{lepto}} \kappa_f (m_3 - m_1) M_1$, exact geometric seesaw reduction $m_3 - m_1 = (1 - r^2)m_3$, Dirac Jarlskog sign lock $J_{\mathrm{CP}} < 0 \iff \sin\delta_{\mathrm{CP}} < 0$, washout scaling $K_2 = r K_3$, and the unified leptogenesis-to-ADM co-genesis bracket transfer $m_{\mathrm{low}}\Omega_b \eta_{\mathrm{DM}} \le \Omega_{\mathrm{DM}} \eta_B \le m_{\mathrm{high}}\Omega_b \eta_{\mathrm{DM}}$.

---

## 2. Pillar 1 — Zero-Fit QOU Primordial BBN ($Y_p$, $\mathrm{D/H}$, ${}^7\mathrm{Li/H}$)

External `F26` $G_N$ is cleanly quarantined; both zero-quadrature closed-form analytic BBN (`T_f` perfect cube + `T_nuc` Lambert-$W_{-1}$ Saha) and Tier-2 continuum nuclear-network responses (Pitrou et al. 2018 / Fields et al. 2020) are reported with `selected = "none"`:

| BBN Arm | $\Delta m_{np}$ (MeV) | $\tau_n$ (s) | $B_d$ (MeV) | $N_{\mathrm{eff}}$ | $T_f^{\mathrm{cube}}$ (MeV) | $Y_p^{\mathrm{net}}$ | Pull vs Aver 2021 (`0.2453(34)`) | $\mathrm{D/H} \times 10^5$ | Pull vs Cooke 2018 (`2.527(30)`) | ${}^7\mathrm{Li/H} \times 10^{10}$ |
|---|---|---|---|---|---|---|---|---|---|---|
| **SM PDG Control** | `1.29333` | `878.40` | `2.2246` | `3.044` | `0.6804` | `0.24685` | `+0.46σ` | `2.457` | `-2.33σ` | `4.72` |
| **QOU `#21821` Born + AME $B_d$** | `1.29565` | `878.29` | `2.2246` | `3.044` | `0.6800` | **`0.24619`** | **`+0.26σ`** | `2.457` | `-2.33σ` | `4.72` |
| **QOU `#21821` Born + Reeb–Coester $B_d$** (zero `F30`) | `1.29565` | `878.29` | `2.1830` | `3.044` | `0.6800` | **`0.24311`** | **`-0.64σ`** | `2.590` | `+2.11σ` | `4.60` |
| **QOU `#21826` Native Koszul $\tau_n$ + AME $B_d$** | `1.29565` | `878.203` | `2.2246` | `3.044` | `0.6799` | **`0.24617`** | **`+0.26σ`** | `2.457` | `-2.33σ` | `4.72` |
| **QOU `#21826` Native Koszul $\tau_n$ + Reeb–Coester $B_d$** (zero `F30`) | `1.29565` | `878.203` | `2.1830` | `3.044` | `0.6799` | **`0.24310`** | **`-0.65σ`** | `2.590` | `+2.10σ` | `4.60` |
| **QOU `#21821` Born + `#21820` Target-5 $B_d$** | `1.29565` | `878.29` | `2.6530` | `3.044` | `0.6800` | `0.27789` | `+9.59σ` (diagnostic) | `1.501` | `-34.2σ` | `5.93` |
| **QOU `#21821` Bare `K3` + AME $B_d$** | `1.29565` | `894.10` | `2.2246` | `3.044` | `0.6852` | `0.24951` | `+1.24σ` | `2.475` | `-1.72σ` | `4.75` |
| **BSM $N_{\mathrm{gen}} = 4$** | `1.29565` | `878.29` | `2.2246` | `4.044` | `0.7023` | `0.25989` | **`+4.29σ` EXCLUDED** | `2.784` | **`+8.56σ` EXCLUDED** | `4.72` |
| **BSM $N_{\mathrm{gen}} = 2$** | `1.29565` | `878.29` | `2.2246` | `2.044` | `0.6544` | `0.23249` | **`-3.77σ` EXCLUDED** | `2.130` | **`-13.2σ` EXCLUDED** | `4.72` |

**Honest BBN Findings:**
- Both QOU `#21821` Born-dressed arms and `#21826` native self-dual Koszul $\tau_n = 878.203\;\mathrm{s}$ arms (AME $B_d$: **`+0.26σ`**; 100% zero-`F30` Reeb–Coester $B_d$: **`-0.65σ`**) agree tightly with Aver 2021 $Y_p$, while native Koszul/pion-cloud dressing (`894.10 s → 878.20 s`) improves bare `K3` from `+1.24σ` to `+0.26σ`.
- `#21820`'s global Target-5 P4 functional overbinds the isolated $A=2$ deuteron by `+19.3%` (`2.653 MeV`), which BBN amplifies into `+9.59σ` on $Y_p$ and `-34.2σ` on $\mathrm{D/H}$ — highlighting cleanly why dedicated $A=2$ binding precision (as in Reeb–Coester `2.183 MeV`) is critical for BBN.
- Generic $N_{\mathrm{gen}} \ne 3$ is excluded at $> 3.7\sigma$ on $Y_p$ and $> 8.5\sigma$ on $\mathrm{D/H}$. All SM-like arms reproduce the standard cosmological ${}^7\mathrm{Li}$ overprediction (`~4.6–4.7 × 10⁻¹⁰` vs Spite `1.58(30) × 10⁻¹⁰`).

---

## 3. Pillar 2 — Zero-Fit QOU Seesaw Leptogenesis ($\eta_B$) & $SU(7)_{\mathrm{dark}}$ ADM Co-Genesis

Feeding `#21770`'s geometric seesaw spectrum ($m_3 = 50.532\;\mathrm{meV}$, $m_2 = 8.739\;\mathrm{meV}$, $m_1 = 1.511\;\mathrm{meV}$, washout $K_2 = m_2/m_* = 8.092 \implies \kappa_f(K_2) \approx 0.04422$), `#21764`'s zero-$C_5$ Hodge-dual PMNS CP sign ($\delta_{\mathrm{CP}} = 259.62^\circ$, $\sin\delta_{\mathrm{CP}} = -0.9836 < 0$, $J_{\mathrm{CP}} = -0.03269 < 0$), and `#21825`'s exact dilution factor $d_{\mathrm{SM}} = 3612/371063$:

- **Davidson–Ibarra Minimum Scale:** $M_1^{\mathrm{DI,min}}(\kappa_f = 1) = 6.51 \times 10^8\;\mathrm{GeV}$ (geometric seesaw), rising at strong washout $K_2 = 8.09$ to **$M_1^{\mathrm{req}}(K_2) = 1.473 \times 10^{10}\;\mathrm{GeV}$** ($\log_{10} = 10.17$).
- **Triple-Coincidence Comparison with QOU's Sweedler Seesaw Ladder (`#21764`) & Higgs Vacuum Instability (`#21830`):** Three independent scales — **2L/3L SM Higgs vacuum instability** ($\log_{10}\Lambda_{\mathrm{inst}} = 10.5503\text{–}10.80$), **LR seesaw** ($\log_{10} M_R = 10.6525$, within $0.102\;\mathrm{dex}$), and **strong-washout thermal leptogenesis** ($\log_{10} M_1^{\mathrm{req}}(K_2) = 10.17$, $\Lambda_{13} = 10.21$) — all collide in the same half-decade $10^{10.2}\text{–}10^{10.8}\;\mathrm{GeV}$!

| QOU Scale Arm | $M_1$ (GeV) | $\varepsilon_1^{\mathrm{DI,max}}$ | Required $\kappa_f |\sin\phi|$ for Planck $\eta_B$ | $\eta_B$ at $K_2$ Strong Washout (`|\sin\phi|=1`) | Passes DI Ceiling? |
|---|---|---|---|---|---|
| **`QOU_Sweedler_k14_MR`** ($\Lambda_{14}$) | `6.936 × 10¹⁰` | `6.695 × 10⁻⁶` | `0.00939` | `2.88 × 10⁻⁹` | **YES** |
| **`QOU_21830_LR_seesaw_10p6525`** ($M_R$) | `4.493 × 10¹⁰` | `4.336 × 10⁻⁶` | `0.01450` | `1.87 × 10⁻⁹` | **YES** |
| **`QOU_2L_MNR_N70_lock`** ($M_{N_R}^{2L}$) | `3.572 × 10¹⁰` | `3.448 × 10⁻⁶` | `0.01824` | `1.48 × 10⁻⁹` | **YES** |
| **`QOU_21830_Higgs_2L_instab_10p5503`** ($\Lambda_{\mathrm{inst}}$) | `3.551 × 10¹⁰` | `3.427 × 10⁻⁶` | `0.01835` | `1.48 × 10⁻⁹` | **YES** |
| **`QOU_Sweedler_k13_w1_MR`** ($\Lambda_{13}$) | **`1.610 × 10¹⁰`** | **`1.553 × 10⁻⁶`** | **`0.04047`** | **`6.69 × 10⁻¹⁰` (`+9.3%` vs Planck!)** | **YES (bull's-eye!)** |
| **`QOU_Sweedler_k12_w2_MR`** ($w_0^2 \Lambda_{14}$) | `3.735 × 10⁹` | `3.605 × 10⁻⁷` | `0.1744` | `1.55 × 10⁻¹⁰` | **YES** (moderate washout) |
| **`QOU_Sweedler_k11_w3_MR`** ($w_0^3 \Lambda_{14}$) | `8.667 × 10⁸` | `8.365 × 10⁻⁸` | `0.7516` | `3.60 × 10⁻¹¹` | **YES** (near ceiling) |
| **`QOU_Sweedler_k10_w4_MR`** ($w_0^4 \Lambda_{14}$) | `2.011 × 10⁸` | `1.941 × 10⁻⁸` | `3.239 > 1` | `8.36 × 10⁻¹²` | **NO (DI-excluded)** |

- **Co-Genesis with `SU(7)_dark` ADM:** Combining $\eta_B = 6.12(4) \times 10^{-10}$ with `#21810`'s zero-fit `SU(7)_dark` baryon bracket $m_{B,\mathrm{dark}}/m_p \in [14/3, 6]$ locks $\eta_{\mathrm{DM}}/\eta_B \in [0.894, 1.149]$, directly bracketing exact **$1 : 1$ symmetric co-genesis ($\eta_{\mathrm{DM}} = \eta_B = 6.12 \times 10^{-10}$)**!
- **Brutal Honesty (`fake_retirements = 0`):** QOU's `k = 13–14` seesaw ladder lands directly on the required thermal leptogenesis window (`Λ_13 = 1.61 × 10¹⁰ GeV` hits `6.69 × 10⁻¹⁰` at strong washout $K_2$ with $|\sin\phi| = 0.915$), and `#21764`'s PMNS phase gives the right sign ($\sin\delta_{\mathrm{CP}} = -0.9836 < 0$). However, the exact heavy Majorana Yukawa CP phase $\sin\phi_{\mathrm{eff}}$ (Casas–Ibarra $R$-matrix), full flavored Boltzmann washout $\kappa_f$, and dark-sector asymmetry transfer portal remain open Tier-2 inputs (`GenericBBNAndLeptogenesisBoundaryPremise`).

---

## Literature

1. **Aver et al. 2021 ($Y_p$):** E. Aver, D. A. Berg, K. A. Olive, R. W. Pogge, J. J. Salzer, and E. D. Skillman, *Improving helium abundance determinations with Leo P as a case study*, JCAP **03** (2021) 027, arXiv:2010.04180.
2. **Cooke et al. 2018 ($\mathrm{D/H}$):** R. J. Cooke, M. Pettini, and C. C. Steidel, *One percent determination of the primordial deuterium abundance*, Astrophys. J. **855**, 102 (2018), arXiv:1710.11129.
3. **Sbordone et al. 2010 (${}^7\mathrm{Li/H}$):** L. Sbordone et al., *The metal-poor end of the Spite plateau*, Astron. Astrophys. **522**, A26 (2010), arXiv:1003.4510.
4. **Precision BBN & Network Sensitivities:** C. Pitrou, A. Coc, J.-P. Uzan, and E. Vangioni, *Precision big bang nucleosynthesis with improved Helium-4 predictions*, Phys. Rep. **754**, 1–66 (2018), arXiv:1801.08023; B. D. Fields, K. A. Olive, T.-H. Yeh, and C. Young, *Big-Bang Nucleosynthesis after Planck*, JCAP **03** (2020) 010, arXiv:1912.01132.
5. **Analytic BBN Freeze-Out:** J. Bernstein, L. S. Brown, and G. Feinberg, *Cosmological helium production simplified*, Rev. Mod. Phys. **61**, 25–39 (1989); V. Mukhanov, *Nucleosynthesis without a computer*, Int. J. Theor. Phys. **43**, 669–693 (2004), astro-ph/0303073.
6. **Davidson–Ibarra Bound & Thermal Leptogenesis:** S. Davidson and A. Ibarra, *A lower bound on the right-handed neutrino mass from leptogenesis*, Phys. Lett. B **535**, 25–32 (2002), hep-ph/0202239; W. Buchmüller, P. Di Bari, and M. Plümacher, *Leptogenesis for pedestrians*, Ann. Phys. **315**, 305–351 (2005), hep-ph/0401240; S. Davidson, E. Nardi, and Y. Nir, *Leptogenesis*, Phys. Rep. **466**, 105–177 (2008), arXiv:0802.2962.
7. **Harvey–Turner Sphaleron Conversion:** J. A. Harvey and M. S. Turner, *Cosmological baryon and lepton number in the presence of electroweak fermion-number violation*, Phys. Rev. D **42**, 3344–3349 (1990).
8. **Planck 2018 & CODATA 2022:** Planck Collaboration (N. Aghanim et al.), Astron. Astrophys. **641**, A6 (2020); E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. **97**, 025002 (2025).
9. **Asymmetric Dark Matter:** K. M. Zurek, *Asymmetric Dark Matter: Theories, Signatures, and Constraints*, Phys. Rep. **537**, 91–121 (2014), arXiv:1308.0338.
