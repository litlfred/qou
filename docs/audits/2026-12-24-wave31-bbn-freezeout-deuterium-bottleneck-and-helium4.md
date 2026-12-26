# Wave-31 Audit: Zero-Fit Big Bang Nucleosynthesis (BBN) — Weak $n \leftrightarrow p$ Freeze-Out, Deuterium Bottleneck, Neutron-Decay Bridge & Primordial $^4\mathrm{He}$ Mass Fraction $Y_p$

**Date:** 2026-12-24
**Branch:** `antigravity/ew-wave31-bbn-freezeout-deuterium-bottleneck-and-helium4`
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge.lean`
**Probe & Witness:**
- `computations/standard_model/bbn_freezeout_deuterium_bottleneck_and_helium4_probe.py`
- `computations/standard_model/bbn-freezeout-deuterium-bottleneck-and-helium4-bridge.witness.json`

## 1. Executive Summary

Wave-31 establishes a zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) algebraic and 110/85-dps certified Big Bang Nucleosynthesis (BBN) bridge fusing QOU's Pathway A1 neutron–proton splitting $\Delta m_{np} = 1.293368\;\mathrm{MeV}$ and neutron lifetime $\tau_n = 878.261\;\mathrm{s}$, Fermi constant $G_F = 1.166379 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`#18946`), Planck mass $M_{\mathrm{Pl}} = 1.220890 \times 10^{19}\;\mathrm{GeV}$ (`#19004`), deuteron binding energy $B_d$ (both AME2020 `2.224566 MeV` and QOU Reeb–Coester `2.182995 MeV`), and $N_{\mathrm{eff}} = 3.044$ (`#19004`, `#19056`):

1. **Exact Weak $n \leftrightarrow p$ Freeze-Out & Bernstein–Brown–Feinberg Boltzmann ODE:**
   - Pre-$e^+e^-$-annihilation relativistic degrees of freedom $g_*(N_\nu) = \frac{11}{2} + \frac{7}{4} N_\nu$ evaluate exactly to $g_*(3) = \frac{43}{4} = 10.75$, $g_*(3.044) = 10.827$, and $g_*(4) = \frac{25}{2} = 12.5$.
   - The asymptotic freeze-out criterion $\Gamma_w(T_f) = H(T_f)$ obeys the cleared sextic scaling law $c_w^2 G_F^4 T_f^6 = c_H^2 g_* G_N$ (certified to `< 1e-105`), while solving the exact linear Bernstein–Brown–Feinberg (1989) Boltzmann freeze-out ODE via 2nd-order Crank–Nicolson in both 110-dps `mpmath` and 115-dps `flint.arb` yields non-instantaneous freeze-out $X_n^{\mathrm{fo}} = 0.1573$ ($r_{\mathrm{fo}} = 0.1866$, effective $T_f^{\mathrm{eff}} = 0.7705\;\mathrm{MeV}$) at $N_\nu = 3$.
2. **Exact Saha Deuterium Bottleneck & Radiation-Era Time–Temperature Invariant:**
   - Solving the exact Saha deuterium ignition criterion $X_D / (X_n X_p) = \frac{24\zeta(3)}{\sqrt{\pi}} \eta_B (T_D/m_N)^{3/2} e^{B_d/T_D} = 10^{-2}$ ($\eta_B = 6.104 \times 10^{-10}$) gives $T_D = 0.079785\;\mathrm{MeV}$ (AME2020 $B_d$) and $T_D = 0.078210\;\mathrm{MeV}$ (QOU Reeb–Coester $B_d$).
   - Post-$e^+e^-$-annihilation $g_*^{\mathrm{rad}}(3.044) = 3.382629$ (matching `#19004` to `< 1e-84`) and the exact cleared radiation-era invariant $16\pi^3 G_N g_* T_D^4 t_D^2 = 45$ yield cosmic bottleneck times $t_D = 206.7\text{–}215.1\;\mathrm{s}$.
3. **Neutron-Decay Attenuation, Primordial $^4\mathrm{He}$ $Y_p$, Hydrogen Survival $X_p$, and $N_\nu = 4$ Exclusion:**
   - Free neutron decay $e^{-t_D / \tau_n} \approx 0.783\text{–}0.790$ (with QOU Pathway A1 $\tau_n = 878.261\;\mathrm{s}$) attenuates the neutron-to-proton ratio from $r_{\mathrm{fo}} \approx 0.187$ down to $r_{\mathrm{BBN}} \approx 0.140\text{–}0.142 \approx 1/7$, giving:
     - **QOU Reeb–Coester $B_d$ ($N_{\mathrm{eff}} = 3.044$):** $Y_p = 0.24664$, $X_p = 0.75336$ (**`+0.55σ`** vs Aver–Olive–Skillman / PDG `0.245 ± 0.003`),
     - **AME2020 $B_d$ ($N_\nu = 3$ / $N_{\mathrm{eff}} = 3.044$):** $Y_p = 0.24841$ / $0.24901$ (`+1.14σ` / `+1.34σ` vs PDG; at $10\%$ Saha reference $t_D = 244\;\mathrm{s}$, $Y_p = 0.2407$),
     - **Sterile Neutrino $N_\nu = 4$ Exclusion:** Adding $\Delta N_\nu = +1$ shifts $Y_p$ by **`+0.01281`** (AME2020) / **`+0.01284`** (Reeb–Coester), pushing $Y_p(N_\nu = 4) = 0.2589\text{–}0.2612$ (**`+4.6σ` to `+5.4σ`** above PDG, cleanly ruling out a 4th thermal neutrino species!).

## 2. Stage-T2 Lean Formalization (`BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge.lean`)

All 6 theorems are formalized over an arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms, `0 Field`, `0 Matrix`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, and `0 deriv`:

| Theorem | Algebraic Content Proved |
| :--- | :--- |
| `primordial_helium4_fraction_benchmark_monotonicity_and_hydrogen_complement` | `0 < Y_p < 1`, exact `7 r = 1 ↔ 4 Y_p = 1` rational benchmark, `(1 + r) X_p = 1 - r` & `X_p + Y_p = 1`, exact monotonicity `(1 + r₁)(1 + r₂)(Y₂ - Y₁) = 2(r₂ - r₁)` |
| `radiation_era_gstar_nnu_sensitivity_and_hubble_monotonicity` | `N_ν = 3 → 4 g_* = 43`, `N_ν = 4 → 4 g_* = 50`, cleared Friedmann `45 H² = 4 π³ G_N g_* T⁴`, and strict `N₁ < N₂ → g₁ < g₂ ∧ H₁² < H₂²` |
| `weak_freezeout_sextic_scaling_and_nnu_temperature_rise` | Exact cleared sextic law `c_w² G_F⁴ T_f⁶ = c_H² g_* G_N` and strict `g₁ < g₂ → T_f1 < T_f2` (`dY_p/dN_ν > 0`) |
| `neutron_decay_bottleneck_attenuation_theorem` | Exact cleared drop `(1 + r_f)(1 + r_bbn)(Y_f - Y_bbn) = 2 r_f (1 - d)`, `0 < Y_bbn < Y_f`, and lifetime monotonicity `∂Y_p / ∂τ_n > 0` |
| `fine_tuning_proton_stability_and_hydrogen_survival_lock` | `Δm_np > 0 → 0 < r_f < 1 → X_p > 0` (stellar hydrogen survives BBN), whereas `r = 1 → X_p = 0` |
| `radiation_era_time_temperature_inverse_square_law` | Exact cleared invariant `16 π³ G_N g_* T⁴ t² = 45` and cooling delay `0 < T_D < T_f → t_f < t_D` |

## 3. Certified 110/85-dps Numerical Results (`selected = "none"`)

### 3.1 AME2020 $B_d = 2.224566\;\mathrm{MeV}$ ($T_D(1\%) = 0.079785\;\mathrm{MeV}$, $\Delta Y_p(4 - 3) = +0.012812$)

| Species Count | $g_*^{\mathrm{pre}}$ | $T_f^{\mathrm{eff}}$ (MeV) | $r_{\mathrm{fo}}$ | $t_D$ (s) | $r_{\mathrm{BBN}}$ | $Y_p$ | $X_p$ | Pull vs PDG (`0.245 ± 0.003`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $N_\nu = 2$ | `9.000` | `0.7475` | `0.1772` | `222.94` | `0.1322` | `0.23359` | `0.76641` | `-3.80σ` |
| $N_\nu = 3$ (SM) | `10.750` | `0.7705` | `0.1866` | `207.33` | `0.1418` | `0.24841` | `0.75159` | `+1.14σ` |
| $N_{\mathrm{eff}} = 3.044$ | `10.827` | `0.7714` | `0.1870` | `206.72` | `0.1422` | `0.24901` | `0.75099` | `+1.34σ` |
| $N_\nu = 4$ (sterile) | `12.500` | `0.7906` | `0.1948` | `194.61` | `0.1502` | `0.26122` | `0.73878` | **`+5.41σ`** (ruled out) |

### 3.2 Pure Zero-Fit QOU Reeb–Coester $B_d = 2.182995\;\mathrm{MeV}$ ($T_D(1\%) = 0.078210\;\mathrm{MeV}$, $\Delta Y_p(4 - 3) = +0.012842$)

| Species Count | $g_*^{\mathrm{pre}}$ | $T_f^{\mathrm{eff}}$ (MeV) | $r_{\mathrm{fo}}$ | $t_D$ (s) | $r_{\mathrm{BBN}}$ | $Y_p$ | $X_p$ | Pull vs PDG (`0.245 ± 0.003`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $N_\nu = 2$ | `9.000` | `0.7475` | `0.1772` | `232.01` | `0.1307` | `0.23119` | `0.76881` | `-4.60σ` |
| $N_\nu = 3$ (SM) | `10.750` | `0.7705` | `0.1866` | `215.77` | `0.1403` | `0.24604` | `0.75396` | **`+0.35σ`** |
| $N_{\mathrm{eff}} = 3.044$ | `10.827` | `0.7714` | `0.1870` | `215.13` | `0.1407` | `0.24664` | `0.75336` | **`+0.55σ`** |
| $N_\nu = 4$ (sterile) | `12.500` | `0.7906` | `0.1948` | `202.52` | `0.1487` | `0.25888` | `0.74112` | **`+4.63σ`** (ruled out) |

**Independent Verification Metrics:**
- `flint.arb` (115 dps) vs `mpmath` (110 dps) across all 41 observables: `max_rel_diff = 3.96 × 10⁻¹¹⁰`, `max_flint_rel_radius = 2.56 × 10⁻¹⁰⁷`.
- Crank–Nicolson BBF Boltzmann ODE convergence (`160 vs 320` steps): `4.91 × 10⁻⁵`.
- SymPy Stage-T2 polynomial defects: `0 / 9`.
- Probe runtime: `~1.1 s`, `6 / 6` assertions PASS.

## 4. References

1. **Bernstein, J., Brown, L. S., & Feinberg, G.** (1989), *Cosmological helium production simplified*, Rev. Mod. Phys. **61**, 25–39.
2. **Weinberg, S.** (2008), *Cosmology*, Oxford University Press, Ch. 3.2 (Big Bang Nucleosynthesis).
3. **Mukhanov, V.** (2004), *Nucleosynthesis without a computer*, Int. J. Theor. Phys. **43**, 669–693.
4. **Aver, E., Berg, D. A., Olive, K. A., Pogge, R. W., Salzer, J. J., & Skillman, E. D.** (2021), *Improving helium abundance determinations with Leo P as a case study*, JCAP **03**, 027 (`Y_p = 0.2453 ± 0.0034`).
5. **Fields, B. D., Olive, K. A., Yeh, T.-H., & Young, C.** (2020), *Big-Bang Nucleosynthesis after Planck*, JCAP **03**, 010; **PDG** (2024), *Big-Bang Nucleosynthesis Review*, Phys. Rev. D **110**, 030001 (`Y_p = 0.245 ± 0.003`).
6. **Mangano, G. et al.** (2005) & **Bennett, J. J. et al.** (2021), *Towards a precision calculation of $N_{\mathrm{eff}}$ in the Standard Model*, JCAP **04**, 073 (`N_eff = 3.044`).
