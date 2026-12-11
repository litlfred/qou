# Wave-7A4 `qou-w7a4` — Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$ $D$-State + $\Delta(1232)$ Axial MEC Half-Life Closure & Zero-Fit Slater–Coulson $\mathrm{O\text{–}H}$ Bond Energy for $L_{\mathrm{vap}}(\mathrm{H_2O})$

- **Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean` (`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 classical`)
- **Precision & Anti-Fit:** `work_dps = 95`, `output_dps = 85`, `0` float64, `0` empirical bond literals, `selected = "none"` (`CAL-1/2/3` only)

## 1. Part A — Triton ${}^3\mathrm{H} \to {}^3\mathrm{He} + e^- + \bar\nu_e$ Half-Life Closure (`Q_exp = 18.59202 keV` Isolation + Derived-$Q_\beta$ Sensitivity Audit)

- **Exact `64`-State $K_3$ Spin–Isospin & Pauli Cancellation:**
  - $D$-wave ($L = 2, S = \frac{3}{2} \to J = \frac{1}{2}, J_z = +\frac{1}{2}$) Clebsch–Gordan squared weights $(1, 2, 3, 4)$ give $\langle 2 S_z \rangle = -1$ ($\langle D | \mathrm{GT}_z | D \rangle / \langle S | \mathrm{GT}_z | S \rangle = +\frac{1}{3}$); $[2, 1]_{\sigma\tau}$ $S'$ doublet gives $-\frac{1}{3}$, yielding $M_{\mathrm{GT}}^{\mathrm{IA}} / \sqrt{3} = 1 - \frac{4}{3} P_{S'} - \frac{2}{3} P_D$.
  - Central $Y_0$ crossed-$\Delta(1232)$ axial MEC cancels **identically** on $(0s)^3$ (`4 * (-12) - (-48) = 0`), whereas $S \leftrightarrow D$ tensor $Y_2$ $\Delta(1232)$ axial MEC constructively reinforces (`-1152 < 0` on pair `(0, 1)` along $\hat{z}$; `36` per axis on $\Lambda_{\mathrm{FCC}}$ $K_3$).
  - Sirlin (1967, eq. 20b) outer radiative correction: $\delta_R'(Z=2, W_0) = +1.8158\%$; exact hydrogenic sudden overlap $|\langle 1s_{\mathrm{He}^+} | 1s_{\mathrm{H}} \rangle|^2 = \frac{512}{729} = 70.233\%$.

| Arm (`selected = "none"`) | $P_D$ (`%`) | $P_{S'}$ (`%`) | $\delta_{\mathrm{GT}}^{D+S'}$ (`%`) | $\delta_{\mathrm{GT}}^{\Delta\text{-MEC}}$ (`%`) | $M_{\mathrm{GT}}/\sqrt{3}$ | $B_{\mathrm{eff}}$ | $\delta_R'$ (`%`) | $t_{1/2}^{\mathrm{pred}}$ (`10^8 s`) | Rel. Err vs `3.8878e8 s` | Pull ($\sigma$) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Bare $(0s)^3$ `Table 3.4a` baseline | `0` | `0` | `0` | `0` | `1.00000` | `5.72134` | `0` | `3.77119` | `-3.00%` | `-166.6σ` |
| **A1: $\Lambda_{\mathrm{FCC}}$ $K_3$ Hall–Post + $\Delta$-MEC ($\hbar_q$)** | `7.4426` | `0` | `-4.9617` | `+1.8603` | **`0.96899`** | **`5.43302`** | `+1.8158` | **`3.90049`** | **`+0.326%`** | **`+18.1σ`** |
| **A2: $\Lambda_{\mathrm{FCC}}$ $K_3$ Hall–Post + $\Delta$-MEC ($[9]_q$)** | `7.9688` | `0` | `-5.3125` | `+2.1434` | **`0.96831`** | **`5.42682`** | `+1.8158` | **`3.90497`** | **`+0.442%`** | **`+24.5σ`** |
| **A3: SL radial $\langle u|Y_2|w\rangle$ + $P_{S'}$ + Dirac + `#13285` box** | `7.4426` | `0.0026` | `-4.9652` | `+5.2237` | `0.98726` | `5.63010` | `+1.8158` | `3.67884` | `-5.375%` | `-298.5σ` |
| **A4: Superallowed $\mathcal{F}t_{0^+\to 0^+}$ comparative ratio (`A1` $B_{\mathrm{eff}}$)** | `7.4426` | `0` | `-4.9617` | `+1.8603` | `0.96899` | `5.43302` | `+1.8158` | **`3.84889`** | **`-1.001%`** | `-55.6σ` |

- **Derived-$Q_\beta({}^3\mathrm{H})$ End-to-End Sensitivity Audit:** Transfer-matrix `Table 3.4` $Q_\beta^{\mathrm{TM}} = 36.754\;\mathrm{keV}$ yields $t_{1/2} = 4.863 \times 10^7\;\mathrm{s}$; isobaric `#13302` Cottingham $\Delta m_{np} = 1.29337\;\mathrm{MeV}$ minus `#13296` Watson–FCC $\Delta E_C({}^3\mathrm{He} - {}^3\mathrm{H})$ (`757.77 keV` continuum / `773.60 keV` discrete, $41\times$ Coulomb leverage) plus Kellner $\Delta B_e = 0.064\;\mathrm{keV}$ yields **$24.75\;\mathrm{keV}$** (continuum) and **$8.92\;\mathrm{keV}$** (discrete), bracketing `AME2020` $18.592\;\mathrm{keV}$ with zero fitting.

## 2. Part B — Zero-Fit $\mathrm{O\text{–}H}$ Bond Energy & $L_{\mathrm{vap}}(\mathrm{H_2O}) = 2 h_A(q_0)^2 E_{\mathrm{OH}}$ (`0` Empirical Bond Literals)

- **Ab Initio $Z = 8$ (${}^3P$) Stationary Roothaan–Single-Zeta Verification:** $\zeta_{1s}^* = 7.657862$ (`CR 1963: 7.6579`), $\zeta_{2s}^* = 2.245883$ (`2.2458`), $\zeta_{2p}^* = 2.226629$ (`2.2266`), $E_{{}^3P}^* = -74.540365\;\mathrm{Ha}$ (`-74.54036 Ha`, $\|\nabla E\|_\infty = 2.40 \times 10^{-66}$).
- **`#13297` Coulson–Bent $\mathrm{H_2O}$ Hybridization:** $s_{\mathrm{bond}}(q_0) = 0.19956105$, $\eta_{\mathrm{hyb}}(q_0) = 0.99817043$, $2 h_A(q_0)^2 = 0.08741242$.

| Arm (`selected = "none"`, `0` empirical bond literals) | $E_{\mathrm{OH}}^{\mathrm{pred}}$ (`kJ/mol`) | vs `458.9 kJ/mol` | $L_{\mathrm{vap}}^{\mathrm{pred}}(\mathrm{H_2O})$ (`kJ/mol`) | vs `40.657` (`100°C`) | vs `43.990` (`25°C`) |
| :--- | ---: | ---: | ---: | ---: | ---: |
| **B1: $\mathcal{H}_3(q_0)$ Wedderburn $\times$ `#13297` Coulson–Bent Pauling** | **`458.090`** | **`-0.177%`** | **`40.043`** | **`-1.511%`** | `-8.973%` |
| **B2: Slater (1930) rational ($Z_{\mathrm{eff}} = \frac{91}{20}$, $I_1 = \frac{833}{800} E_{\mathrm{Ry}}$, $R_{\mathrm{OH}} = \frac{171}{91} a_0$) + Cusachs** | **`441.708`** | **`-3.746%`** | **`38.611`** | **`-5.033%`** | `-12.228%` |
| **B3a: Ab initio $Z=8$ Clementi–Raimondi + prolate-spheroidal $S_{\mathrm{OH}} = 0.5279$ + Cusachs** | **`443.382`** | **`-3.382%`** | **`38.757`** | **`-4.673%`** | `-11.896%` |
| **B3b: Ab initio $Z=8$ Clementi–Raimondi hybrid polar-covalent norm ($V_3 = 1.553\;\mathrm{eV}$)** | **`458.789`** | **`-0.024%`** | **`40.104`** | **`-1.360%`** | `-8.834%` |
