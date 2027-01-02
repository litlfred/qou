# Preregistration: Unified Zero-Fit Beta-Decay Closure (`#18902` + `#18907` + `#18908`), Pure-QOU Cloudy-Bag $n\text{–}p$ EM Self-Energy, and First-Forbidden Unique ($1\mathrm{u}$) Quenching

**Date:** 2026-12-30  
**Status:** Preregistered BEFORE first execution of `beta_decay_unified_closure_cottingham_em_and_1u_quenching_probe.py`  
**Anti-fit invariant:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"` (`WORK_DPS = 110`, `OUT_DPS = 85`, dual `mpmath` + `python-flint` `arb` ball arithmetic, exact `SymPy` symbolic verification, zero raw float64).  
**Tracking context:** `docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md` (`#21587`), `docs/audits/2026-12-29-atomic-electron-binding-qbeta-ablation.md` (`#21595`), `ACCURACY.md` Table 3.4a–b.

---

## 1. Literature (Read First)

1. **Free-neutron phase space & radiative corrections:**
   - D. H. Wilkinson, *Analysis of neutron $\beta$-decay*, Nucl. Phys. A **377** (1982) 474–504 (`wilkinson1982`).
   - A. Sirlin, *General properties of the electromagnetic corrections to the proton $\beta$ decay*, Phys. Rev. **164** (1967) 1767 (`sirlin1967`); *Current algebra formulation of radiative corrections in gauge theories*, Rev. Mod. Phys. **50** (1978) 573 (`sirlin1978`).
   - W. J. Marciano & A. Sirlin, *Improved calculation of electroweak radiative corrections and the value of $V_{ud}$*, Phys. Rev. Lett. **96** (2006) 032002 (`marciano-sirlin2006`): $\Delta_R^V = 0.02361(38)$.
   - C.-Y. Seng, M. Gorchtein, H. H. Patel & M. J. Ramsey-Musolf, *Reduced hadronic uncertainty in the determination of $V_{ud}$*, Phys. Rev. Lett. **121** (2018) 241804 (`seng-et-al2018`): $\Delta_R^V = 0.02467(22)$.
   - V. Cirigliano, J. de Vries, L. Hayen, E. Mereghetti & A. Walker-Loud, *Pion-induced radiative corrections to neutron $\beta$ decay*, Phys. Rev. Lett. **129** (2022) 121801 (`cirigliano-et-al2022`); V. Cirigliano, W. Dekens, E. Mereghetti & O. Tomalak, Phys. Rev. D **108** (2023) 053003 (`\Delta_R^V = 0.02426(32)`).
   - P.-X. Ma et al., *Lattice QCD calculation of electroweak box contributions to superallowed nuclear and neutron beta decays*, Phys. Rev. Lett. **132** (2024) 191901: $\Delta_R^V = 0.02439(19)$.
   - J. C. Hardy & I. S. Towner, *Superallowed $0^+ \to 0^+$ nuclear $\beta$ decays: 2020 critical survey*, Phys. Rev. C **102** (2020) 045501 (`hardy-towner2020`): $\overline{\mathcal{F}t} = 3072.24(1.85)\;\mathrm{s}$.
   - S. Navas et al. (PDG 2024), Phys. Rev. D **110** (2024) 030001: $\tau_n^{\mathrm{bottle}} = 878.4(5)\;\mathrm{s}$, $\tau_n^{\mathrm{beam}} = 887.7(2.2)\;\mathrm{s}$, $\lambda = g_A/g_V = 1.2754(13)$; FLAG 2024 $N_f = 2+1+1$ QCD-only $g_A = 1.2630(100)$.
2. **Neutron–proton electromagnetic self-energy ($\Delta m_{np}^{\mathrm{EM}}$):**
   - W. N. Cottingham, *The neutron-proton mass difference and electron scattering experiments*, Ann. Phys. **25** (1963) 424 (`cottingham1963`).
   - J. Gasser & H. Leutwyler, Nucl. Phys. B **94** (1975) 269 (`gasser-leutwyler1975`); J. Gasser, H. Leutwyler & A. Rusetsky, *Sum rule for the Compton amplitude and implications for the proton-neutron mass difference*, Eur. Phys. J. C **80** (2020) 1121 (`gasser-leutwyler-rusetsky-2020-epjc`), Phys. Lett. B **814** (2021) 136087: $\Delta m_{np}^{\mathrm{EM,GLR}} = -0.58(16)\;\mathrm{MeV}$ (with $\bar m_S = -0.17(16)\;\mathrm{MeV}$).
   - A. Walker-Loud, C. E. Carlson & G. A. Miller, Phys. Rev. Lett. **108** (2012) 232301 (`walker-loud-carlson-miller2012`): $\Delta m_{np}^{\mathrm{EM,WLCM}} = -1.30(47)\;\mathrm{MeV}$.
   - S. Borsanyi et al. (BMW), *Ab initio calculation of the neutron-proton mass difference*, Science **347** (2015) 1452 (`borsanyi-et-al-2015`): $\Delta m_{np}^{\mathrm{EM,BMW}} = -1.00(16)\;\mathrm{MeV}$.
3. **First-forbidden unique ($1\mathrm{u}$) nuclear $\beta^-$ decay and spin-isospin quenching:**
   - H. Behrens & W. Bühring, *Electron Radial Wave Functions and Nuclear Beta-Decay* (Clarendon Press, Oxford, 1982).
   - A. Bohr & B. R. Mottelson, *Nuclear Structure*, Vol. I (§3D) & Vol. II (§6-5f, Eq. 6-399).
   - A. B. Migdal, *Theory of Finite Fermi Systems and Applications to Atomic Nuclei* (Interscience, 1967).
   - M. Ericson, A. Figureau & C. Thévenet, Phys. Lett. B **45** (1973) 19; E. Oset, H. Toki & W. Weise, Phys. Rep. **83** (1982) 281.
   - H. Ejiri & J. I. Fujita, *Effective coupling constants for beta and gamma transitions in medium and heavy nuclei*, Phys. Rep. **38** (1978) 85–131.
   - I. S. Towner, *Quenching of spin matrix elements in nuclei*, Phys. Rep. **155** (1987) 263–377.
   - E. K. Warburton, *First-forbidden beta decay in the lead region and mesonic enhancement of the weak axial current*, Phys. Rev. C **44** (1991) 233; J. Suhonen, *From Nucleons to Nucleus* (Springer, 2007), Ch. 7 & Ch. 9.
   - F. G. Kondev et al. (`NUBASE2020`), Chin. Phys. C **45** (2021) 030001; M. Wang et al. (`AME2020`), Chin. Phys. C **45** (2021) 030003.

---

## 2. Fixed Zero-Fit Inputs & Model Equations (Committed Before First Run)

All upstream quantities are read at full 85-dps from already-committed proton-pinned zero-fit witnesses (`q0Anchor = "proton"`, `0` fitted parameters, `selected = "none"`):
- `q_0 = q_at(WORK_DPS)`, Form-C $\alpha_{\mathrm{EM}}^{-1}$, custodial $\sigma=-1$ $v_{\mathrm{weak}}$ & $G_F^{\mathrm{QOU}}$ (`electroweak-vev-custodial-closure.witness.json`);
- Bring-curve zero-`N40` $|V_{ud}|$ arms `3A` (ribbon-framed) and `3B` (asymmetric Iwahori–Hecke) (`bring-curve-ckm-closure.witness.json`);
- `#18908` Borromean $1S_{1/2}$ Dirac-cavity axial coupling $g_A^{(0)}$ at $R_{\mathrm{Bor}} = 4 G_q(q_0)\bar\lambda_p$ with $m_q = M_p/3$ (`1.26562`) and $m_q = M_p/[3]_{q_0}$ (`1.26332`) (`nucleon-relativistic-dirac-quenching.witness.json`);
- `#18907` Low-$Q^2$ hadronic $F_3^{(0)}$ $\Delta_R^V$ arms `Weinberg V-A ln 3` (`0.024522`) and `Reeb dipole k=2` (`0.024577`) (`low-q2-f3-chiral-vmd-probe.witness.json`);
- Pure-QOU Cloudy-Bag magnetic moments $\mu_p^{\mathrm{QOU}}, \mu_n^{\mathrm{QOU}}$ (`nucleon-two-body-pion-cloud-moments.witness.json`, `R_Bor` and `R_4` arms under both `fpi_GT_cav` and `fpi_hbar_q`) and magnetic polarizabilities $\beta_{M1}^{p,\mathrm{QOU}}, \beta_{M1}^{n,\mathrm{QOU}}$ (`nucleon-polarizabilities-sigma-piN-gp.witness.json`);
- QOU nuclear continuum & RMF saturation scales $\hbar\omega_0^{\mathrm{QOU}} = \frac{5}{4}(3/2)^{1/3}\frac{(\hbar c)^2}{M_N r_{0,\mathrm{FCC}}^2} = 43.197\;\mathrm{MeV}$, $r_{0,\mathrm{FCC}}$, $a_{\mathrm{diff}}$, $\rho_0^{\mathrm{FCC}}$, $M^*/M_N$, $J_{\mathrm{kin}}^{\mathrm{RMF}}$, $J_\rho^{\mathrm{RMF}}$, $f_\pi^{\mathrm{QOU}}$, $\omega_\Delta^{\mathrm{QOU}}$ (`gamow-teller-ikeda-and-solar-capture.witness.json`).

### Track 1: Unified Zero-Fit Free-Neutron Beta Closure (`#18902` + `#18907` + `#18908` + Bring-Curve $|V_{ud}|$)
1. Retires ALL THREE legacy/selected/external shortcuts simultaneously:
   - Retires `Selected` `(3,4)` $3\times 3$ skew-Cayley $|V_{ud}^\star|$ in favor of Bring-curve zero-`N40` `3A` and `3B` $|V_{ud}|$;
   - Retires underived `[3]/[2]²` axial factor in favor of `#18908` Borromean Dirac-cavity $g_A^{(0)}$ ($m_q = M_p/3$ and $M_p/[3]_{q_0}$);
   - Retires old inner-box $\Delta_R^V = 0.023138$ and external SGPR `F25` in favor of `#18907` Weinberg $\ln 3$ and Reeb dipole $k=2$ $\Delta_R^V$;
   - Retires external Wilkinson `f_C = 1.6887` (`F25`) in favor of exact symbolic Coulomb phase space $f_{\mathrm{sym}}(W_0, \alpha_{\mathrm{FormC}})$ plus exact $O(1/M_n)$ kinematic recoil & Coulomb weak-magnetism correction (`f_eff_QOU` from `#18902` / `F20`).
2. Evaluates the full `2 × 2 × 2` zero-fit matrix (`3A/3B` $|V_{ud}|$ × `M_p/3, M_p/[3]` $g_A^{(0)}$ × `Weinberg ln 3, Reeb k=2` $\Delta_R^V$) for both $\overline{\mathcal{F}t} = K_\beta / (2 |V_{ud}|^2 (1 + \Delta_R^V))$ and $\tau_n = \frac{2\overline{\mathcal{F}t}}{\ln 2 \cdot f_{\mathrm{eff}} (1 + \delta_{\mathrm{out}}) (1 + 3\lambda^2)}$, verifying the exact `Option4FermiDensityOfStates.tau_n_ft_ratio_exact` lock to `< 1e-80`.
3. Quantifies transparently the `#21587` §3d pion-induced axial radiative correction $\delta_{\mathrm{RC}}^\lambda$: elastic Born alone (`+0.303%`), Cirigliano 2022 chiral band `[1.4%, 2.6%]`, QOU $Z_\pi = \frac{3}{2}\ln 2$ rescaled band `[1.85%, 3.22%]`, and the exact $\delta_{\mathrm{RC}}^{\lambda,\mathrm{req}}$ needed to match PDG $\lambda = 1.2754(13)$ and PDG bottle $\tau_n = 878.4(5)\;\mathrm{s}$.

### Track 2: Pure-QOU Cloudy-Bag + GLR Spin-2-Free $n\text{–}p$ EM Self-Energy (Closing `#21587` §3a)
Using ONLY QOU's own zero-fit Cloudy-Bag nucleon magnetic moments $(\mu_p^{\mathrm{QOU}}, \mu_n^{\mathrm{QOU}})$ and magnetic polarizabilities $(\beta_{M1}^{p,\mathrm{QOU}}, \beta_{M1}^{n,\mathrm{QOU}})$ with Form-C $\alpha_{\mathrm{EM}}$ and Reeb $\Lambda_D = m_p/q_0$ (plus 4-Compton $\Lambda_D^{(4)} = \sqrt{12}/(4\bar\lambda_p)$):
1. Elastic GL causal Born Cottingham integral:
   $$\Delta m_{\mathrm{EM}}^{\mathrm{GL,QOU}} = -\frac{\alpha_{\mathrm{EM}}}{2\pi} m_p \left[I_E^{\mathrm{GL}}(\kappa) + \left((\mu_p^{\mathrm{QOU}})^2 - (\mu_n^{\mathrm{QOU}})^2\right) I_M^{\mathrm{GL}}(\kappa)\right]$$
2. Unit-exact GLR dipole-4 inelastic magnetic-polarizability subtraction (`CottinghamInelasticAndBreitDarwin`):
   $$\Delta m_{\mathrm{pol}}^{(4),\mathrm{QOU}} = -\frac{\Lambda_D^4 \left(\beta_{M1}^{n,\mathrm{QOU}} - \beta_{M1}^{p,\mathrm{QOU}}\right)}{16\pi (\hbar c)^3}$$
3. Total pure-QOU GLR spin-2-free EM self-energy $\Delta m_{\mathrm{EM}}^{\mathrm{GLR,QOU}} = \Delta m_{\mathrm{EM}}^{\mathrm{GL,QOU}} + \Delta m_{\mathrm{pol}}^{(4),\mathrm{QOU}} + \Delta m_{\mathrm{OPE}}^{\mathrm{QOU}}$ (plus the WLCM once-subtracted elastic arm $\Delta m_{\mathrm{EM}}^{\mathrm{WL,QOU}}$ for full transparency, `selected = "none"`), compared strictly post-hoc against `#21587`'s lattice/dispersive band `[-1.30, -0.58] MeV` and BMW 2015 `-1.00(16) MeV`, GLR 2020 `-0.58(16) MeV`, WLCM 2012 `-1.30(47) MeV`.

### Track 3: First-Principles First-Forbidden Unique ($1\mathrm{u}$) Matrix Elements & Quenching (`137Cs`, `90Sr`, `90Y`, `89Sr`)
Replaces the legacy geometric placeholder `S_MJ = 1/((2j_n+1)(2j_p+1))` (`1/96` on `137Cs`, `1/12` on `90Sr`) with exact first-principles angular-momentum + 3D harmonic oscillator + Racah seniority + zero-fit QOU spin-isospin quenching:
1. Exact $1\mathrm{u}$ rate law (proved symbolically in SymPy with zero defects):
   $$t_{1/2} = \frac{K_\beta}{|V_{ud}|^2 \, (1 + \Delta_R^V) \, B(1\mathrm{u}) \, f_{1\mathrm{u}}^{\mathrm{dr}}}, \qquad f_{1\mathrm{u}}^{\mathrm{dr}} = \frac{1}{12} \int_1^{W_0} p W (W_0 - W)^2 \big[p^2 \lambda_2^{\mathrm{FNS}}(W) + (W_0 - W)^2\big] F_0(Z', W) L_0(Z', W) (1 + \delta_{\mathrm{out}}(W)) \, dW$$
   $$B_{\mathrm{bare}}(1\mathrm{u}) = \frac{4}{3} (g_A^{(0)})^2 \left(\frac{b_{\mathrm{osc}}}{\bar\lambda_e}\right)^2 (n_r + l_n + \tfrac{1}{2}) \cdot \frac{144 \binom{l_n+1}{3}}{(2 l_n - 1)(2 l_n + 1)} \cdot S_{\mathrm{occ}}$$
   where $b_{\mathrm{osc}}^2 = (\hbar c)^2 / (M_N \hbar\omega_0^{\mathrm{QOU}} A^{-1/3})$ and exact Racah seniority occupation factors $S_{\mathrm{occ}}$ are:
   - `${}^{137}\mathrm{Cs} (7/2^+) \to {}^{137}\mathrm{Ba}^* (11/2^-)$ (`1h_{11/2} -> 1g_{7/2}`, $l_n=5, n_r=0$, $Z=55 \to 56$, $N=82 \to 81$): $n_p = 5 \to 6$ in $1g_{7/2}$ ($v=1\to 0$ pair closure factor $\frac{n_p+1}{2j_p+1} = \frac{6}{8} = \frac{3}{4}$), full $1h_{11/2}$ ($v_n^2 = 1$), divided by $2 J_i + 1 = 8$: $S_{\mathrm{occ}} = \frac{3}{32}$.
   - `${}^{90}\mathrm{Sr} (0^+) \to {}^{90}\mathrm{Y} (2^-)$ (`2d_{5/2} -> 2p_{1/2}`, $l_n=2, n_r=1$, $Z=38 \to 39$, $N=52 \to 51$): $n_n = 2 \to 1$ in $2d_{5/2}$ ($\frac{2}{6} = \frac{1}{3}$), empty $2p_{1/2}$ ($u_p^2 = 1$), $2 J_i + 1 = 1$: $S_{\mathrm{occ}} = \frac{1}{3}$.
   - `${}^{90}\mathrm{Y} (2^-) \to {}^{90}\mathrm{Zr} (0^+)$ (`2d_{5/2} -> 2p_{1/2}`, $l_n=2, n_r=1$, $Z=39 \to 40$, $N=51 \to 50$): $n_n = 1 \to 0$ in $2d_{5/2}$, $n_p = 1 \to 2$ in $2p_{1/2}$ ($\frac{1+1}{2} = 1$), $2 J_i + 1 = 5$: $S_{\mathrm{occ}} = \frac{1}{5}$.
   - `${}^{89}\mathrm{Sr} (5/2^+) \to {}^{89}\mathrm{Y} (1/2^-)$ (`2d_{5/2} -> 2p_{1/2}`, $l_n=2, n_r=1$, $Z=38 \to 39$, $N=51 \to 50$): single neutron $2d_{5/2}^1 \to$ single proton $2p_{1/2}^1$, $2 J_i + 1 = 6$: $S_{\mathrm{occ}} = \frac{1}{6}$.
2. Transparent zero-fit quenching ladder (`selected = "none"`):
   - **Arm 0:** Legacy placeholder `S_MJ = 1/((2j_n+1)(2j_p+1))` (`fcc-gamow-teller-halflife-selection-probe`);
   - **Arm 1:** Bare exact Wigner-9j + HO + Racah seniority ($q_{\mathrm{eff}} = 1$);
   - **Arm 2:** + QOU Lorentz–Lorenz $\Delta(1232)$-hole quenching $q_\Delta(A) = (1 + \frac{1}{3}\chi_\Delta(A))^{-1}$;
   - **Arm 3a:** + QOU Landau–Migdal finite-Helm RPA core-polarization screening $q_{\mathrm{eff}}^{\mathrm{Helm}}(A) = q_\Delta(A) / (1 + G_0'^{\mathrm{QOU}} \langle\rho\rangle_{\mathrm{Helm}}(A)/\rho_0)$, where $G_0'^{\mathrm{QOU}} = \frac{1}{3} N_0^{\mathrm{QOU}} (g_A^{\mathrm{QOU}} / (2 f_\pi^{\mathrm{QOU}}))^2 (\hbar c)^3 + J_\rho^{\mathrm{RMF}} / J_{\mathrm{kin}}^{\mathrm{RMF}}$ with $N_0^{\mathrm{QOU}} = 2 k_{F,0} M^* / (\pi^2 (\hbar c)^3)$;
   - **Arm 3b:** + QOU Landau–Migdal bulk RPA screening $q_{\mathrm{eff}}^{\mathrm{bulk}}(A) = q_\Delta(A) / (1 + G_0'^{\mathrm{QOU}})$.
   - **Diagnostic:** Report exact required $q_{\mathrm{eff}}^{\mathrm{req}}$ for each of the 4 transitions against NUBASE2020 partial $1\mathrm{u}$ half-lives to test whether residual quenching beyond Landau–Migdal is nuclear-structure configuration mixing (e.g. $2p_{1/2}$–$1g_{9/2}$ proton-pair admixtures at $Z=38$–$40$ and $1g_{7/2}$–$2d_{5/2}$ admixtures at $Z=55$–$56$).

---

## 3. Preregistered Predictions & Falsification Rules

- **P1 (Zero-fit $\overline{\mathcal{F}t}$):** Combining custodial $G_F^{\mathrm{QOU}}$ + Bring-curve zero-`N40` $|V_{ud}|$ (`3A`/`3B`) + `#18907` Weinberg $\ln 3$ / Reeb $k=2$ $\Delta_R^V$ lands within `|pull| < 2.0σ` of Hardy–Towner 2020 (`3072.24 ± 1.85 s`) with ZERO `Selected` inputs and ZERO external `F25` $\Delta_R^V$.
- **P2 (Zero-fit $\tau_n$ & `#21587` axial RC audit):** Replacing underived `[3]/[2]²` with `#18908` Borromean Dirac-cavity $g_A^{(0)} = 1.26562$ (`M_p/3`) + `#18907` $\Delta_R^V$ + Bring-curve $|V_{ud}|$ + exact recoil $f_{\mathrm{eff}}^{\mathrm{QOU}}$ gives a transparent bottle-to-beam prediction matrix whose elastic-Born arm sits above bottle (`> 878.4 s`) and whose Cirigliano 2022 chiral pion-loop band shifts it across the bottle value — quantifying honestly the exact gap carried by $\delta_{\mathrm{RC}}^{\lambda,\pi}$.
- **P3 (Pure-QOU Cloudy-Bag GLR $n\text{–}p$ EM self-energy):** Using ONLY QOU's own Cloudy-Bag $(\mu_p^{\mathrm{QOU}}, \mu_n^{\mathrm{QOU}}, \Delta\beta_{M1}^{\mathrm{QOU}})$ and Reeb $\Lambda_D$, the GLR spin-2-free EM self-energy $\Delta m_{\mathrm{EM}}^{\mathrm{GLR,QOU}}$ lands strictly inside the `#21587` lattice/dispersive band `[-1.30, -0.58] MeV` AND within `< 1.0σ` of BMW 2015 Lattice QED (`-1.00 ± 0.16 MeV`). Falsified if it falls outside `[-1.30, -0.58] MeV`.
- **P4 (Structural diagnosis of legacy `137Cs` `+119%` miss):** Exact bare Wigner-9j + HO + Racah seniority (Arm 1) predicts strictly FASTER half-lives than experiment across all 4 $1\mathrm{u}$ transitions (`t_bare < t_exp`), proving that the legacy `+119.22%` overestimate on `137Cs` was an artifact of the ad-hoc `S_MJ = 1/96` placeholder rather than insufficient single-particle strength.
- **P5 (Zero-fit Landau–Migdal + $\Delta$-hole $1\mathrm{u}$ quenching):** Arm 3a/3b moves all 4 $1\mathrm{u}$ transitions monotonically from Arm 1 toward NUBASE2020 without fitting; we report exact `rel_err`, `dex_err`, and required configuration-mixing factor honestly whether Arm 3a/3b beats legacy `119.22%` or exposes remaining configuration-mixing quenching (expected residual `~0.1–0.6 dex` in pure single-$j$ BCS without multi-orbital QRPA).
- **P6 (Exactness):** `0` SymPy symbolic defects on all algebraic identities; `flint.arb` ball enclosure radius `< 1e-80` and `|flint - mpmath| < 1e-80`; `0` raw float64 in witness.
