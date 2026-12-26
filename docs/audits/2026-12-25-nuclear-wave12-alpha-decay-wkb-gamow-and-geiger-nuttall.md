# Nuclear Wave-12 Audit: Full-Chart Alpha-Decay WKB Gamow Tunneling (`24.2–29.8` Decades), Exact Geiger–Nuttall Law, `N = 126` Shell-Closure Collapse, and BCS Preformation Bridge

- **Date:** 2026-12-25
- **Lean Module:** `QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge` (`folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaDecayWKBGamowAndGeigerNuttallBridge.lean`, registered in `QOU.lean`)
- **Certified Probe:** `computations/nuclear/nuclear_wave12_alpha_decay_wkb_gamow_probe.py`
- **Certified Witness:** `computations/nuclear/nuclear-wave12-alpha-decay-wkb-gamow.witness.json`
- **Protocol:** `q0Anchor = "proton"`, calibration inputs `(Cal_e, Cal_q, Cal_pi)` only, `fitted_parameters = 0`, `selected = "none"`, `FLINT_DPS = 105` working / `MP_DPS = 95` independent `mpmath` cross-check / `OUT_DPS = 85` serialized output, zero numerical quadrature (`quadrature_calls = 0`), zero `float64`.

---

## 1. Executive Summary

We certify a pure Stage-`T2` Lean 4.24.0 algebraic kernel paired with a 105-dps `python-flint` (`flint.arb`) ball-arithmetic evaluator for zero-fit full-chart alpha-decay WKB Gamow barrier tunneling across **16 flagship even–even ground-state $\alpha$-emitters** spanning **`24.18` orders of magnitude** in half-life — from $^{212}\mathrm{Po}$ (`294.4 ns`) through $^{232}\mathrm{Th}$ (`14.0 Gyr`) to superheavy $^{294}\mathrm{Og}$ (`0.7 ms`) — plus an ultra-long 17th benchmark $^{148}\mathrm{Sm}$ (`6.30 \times 10^{15}\;\mathrm{yr} = 1.988 \times 10^{23}\;\mathrm{s}`) extending the certified dynamic range to **`29.83` orders of magnitude**.

Without fitting a single parameter (`fitted_parameters = 0`, `selected = "none"`), using exclusively QOU-derived scales (`r_{0,\mathrm{FCC}} = 1.172060\;\mathrm{fm}`, Form B/C $1/\alpha_{\mathrm{em}}(q_0) = 137.035935$, Walecka QHD-I RMF $C_{\mathrm{SO}}^{\mathrm{RMF}} = 0.067044$ / $W_{\mathrm{SO}} = 790.59\;\mathrm{MeV}$ and Kenyon–Reeb $C_K(q_0) = 0.067107$, Kramers pairing scale $\Delta_0 = \frac{3}{2} w_{\mathrm{tet}} = 5.9267\;\mathrm{MeV}$):

1. **Monotonic Zero-Fit RMS Collapse Across 24.18 Decades:**
   - **Arm A (Bare Spherical WKB, $S_\alpha = 1$, atomic AME2020 $Q_\alpha$):** median `0.2842 dex`, mean `0.3798 dex`, RMS **`0.4987 dex`** — with a single conspicuous outlier at the $N = 126$ magic closure $^{210}\mathrm{Po}$ (`-1.2573 dex`, `18.1×` too fast because $S_\alpha = 1$ ignores closed-shell pairing suppression).
   - **Arm B (+ 45-Subshell RMF BCS Preformation $S_\alpha^{\mathrm{BCS}}$):** median `0.3584 dex`, mean `0.3733 dex`, RMS **`0.4577 dex`** — immediately collapses the $N = 126$ magic $^{210}\mathrm{Po}$ residual from `-1.2573 dex` to `-0.2924 dex` (**`9.22×` half-life error collapse**, `4.30×` dex collapse) via the `3.555×` BCS magic-shell suppression ($S_\alpha({}^{210}\mathrm{Po}) = 0.1084$ vs $S_\alpha({}^{212}\mathrm{Po}) = 0.3855$).
   - **Arm C (+ Exact Closed-Form Coulomb-Cusp Thomas–Fermi–Scott Atomic Electron Screening):** median `0.3509 dex`, mean `0.3375 dex`, RMS **`0.4135 dex`** across all 16 flagship emitters (`24.18` decades), hitting $^{212}\mathrm{Po}$ (`294.4 ns`) to **`-0.0069 dex` (`-1.6%`)**, $^{218}\mathrm{Rn}$ to **`+0.0107 dex` (`+2.5%`)**, $^{150}\mathrm{Dy}$ to **`-0.0421 dex`**, $^{244}\mathrm{Pu}$ (`81.3 Myr`) to **`-0.0422 dex`**, and ultra-long $^{148}\mathrm{Sm}$ (`1.988 \times 10^{23}\;\mathrm{s}`) to **`+0.2124 dex` (`1.63×`)**.
   - **Arm D1 (Kenyon–Reeb $C_K(q_0)$ Sensitivity):** median `0.3515 dex`, mean `0.3373 dex`, RMS **`0.4134 dex`** (confirming `< 0.0001 dex` sensitivity between Walecka QHD-I RMF and Kenyon–Reeb spin–orbit couplings).
   - **Arm D2 (Fröman Prolate WKB + Wave-3 Macro–Micro $\beta_2(Z_d, N_d)$ Diagnostic):** improves deformed actinide rotors ($^{232}\mathrm{Th}$ `+0.927 -> +0.589 dex`, $^{238}\mathrm{U}$ `+0.681 -> +0.136 dex`), while honestly documenting why linearized sharp-surface Fröman barrier thinning over-enhances high-$\beta_2$ superheavy $^{288}\mathrm{Fl}$ (`-1.960 dex`, overall RMS `0.7382 dex`).
2. **Exact `N = 126` Magic Shell-Closure Collapse ($^{210}\mathrm{Po} \to {}^{212}\mathrm{Po}$):**
   - Crossing the $N = 126$ magic neutron gap increases $Q_\alpha$ by `+3.5467 MeV` (`5.4075 -> 8.9542 MeV`), collapsing experimental half-life by **`4.0610 × 10^{13}×`** (`13.609` decades, `138.4 d -> 294.4 ns`).
   - Bare WKB predicts `5.022 × 10^{12}×`; adding 45-subshell BCS preformation lifts the predicted collapse to **`1.786 × 10^{13}×`** (Arm B) / **`1.456 × 10^{13}×`** (Arm C).
3. **Universal WKB Geiger–Nuttall Linearity:**
   - Regressing $\log_{10} T_{1/2,\alpha}^{\mathrm{exp}}$ against the exact closed-form WKB barrier ordinate $X_{\mathrm{WKB}} = 2 G_{\mathrm{sph}} / \ln 10$ across all $Z = 62\text{--}118$ yields **`R^2 = 0.99768`** (16 flagship, `24.18` decades) and **`R^2 = 0.99830`** (17 emitters, `29.83` decades), matching Arm C (`R^2 = 0.99905 / 0.99924`, slope agreement `3.71%`).
   - By contrast, the single-variable $Z_d Q_\alpha^{-1/2}$ coordinate (strictly linear along fixed-$Z$ isotopic chains as proven in Lean) yields chart-wide `R^2 = 0.7926` because the touching-radius intercept $-\frac{4}{\ln 10}\sqrt{\frac{2\mu}{\hbar^2}\cdot 2 Z_d e^2 R_c}$ shifts with $Z_d$.
4. **Certification Precision:**
   - Maximum 105-dps `flint.arb` ball radius: **`6.662 × 10^{-102}`** (`< 10^{-90}`).
   - Maximum 105-dps `flint.arb` vs independent 95-dps `mpmath` difference: **`3.175 × 10^{-94}`** (`< 10^{-80}`).
   - Maximum Stage-`T2` cleared algebraic identity residual: **`0`** (`< 10^{-90}`), and closed-form $c_{\mathrm{TF}}^{\mathrm{cusp}}$ variational cross-check residual **`4.360 × 10^{-106}`**.

---

## 2. Exact Closed-Form Variational Coulomb-Cusp Thomas–Fermi–Scott Screening

In `ame2020.json`, tabulated $Q_\alpha^{\mathrm{AME}} = M_{\mathrm{at}}(Z, N) - M_{\mathrm{at}}(Z-2, N-2) - M_{\mathrm{at}}({}^4\mathrm{He})$ is the **atomic** mass difference. During nuclear barrier tunneling inside the atomic electron cloud, the emitted $\alpha$-particle traverses the nuclear Coulomb barrier with nuclear-frame energy $Q_\alpha^{\mathrm{nuc}} = Q_\alpha^{\mathrm{AME}} + \Delta B_e(Z)$ (Rasmussen 1959; Huang et al. 1976).

To avoid any empirical Hartree–Fock fit literals (`65.3 Z^{7/5} - 80 Z^{2/5}` eV), we evaluate the exact Thomas–Fermi functional on the normalized Coulomb-cusp trial density $\rho(r) = \frac{Z \kappa^{3/2}}{2\pi^{3/2}} r^{-3/2} e^{-\kappa r}$ (which matches the true Thomas–Fermi $r^{-3/2}$ nuclear cusp analytically). All three integrals close in elementary form:
$$V_{en} = -2 Z^2 e^2 \kappa, \qquad V_{ee} = \left(1 - \frac{2}{\pi}\right) Z^2 e^2 \kappa, \qquad T_{\mathrm{TF}} = a_T Z^{5/3} \frac{\hbar^2}{m_e} \kappa^2,$$
yielding at stationary $\kappa^\star$ the exact closed-form variational constant (zero fitted parameters, zero quadrature, exact to 105 dps in `flint.arb`):
$$c_{\mathrm{TF}}^{\mathrm{cusp}} = \frac{5^{3/2} (\pi + 2)^2}{2^{4/3} \, 3^{13/6} \, \pi^{7/3}} = 0.7507544645526672956\ldots$$
which recovers **`97.66%`** of the exact Baker–Milne Thomas–Fermi ODE constant (`0.768745124...`). Paired with the exact Scott inner-shell correction $-\frac{1}{2} Z^2 E_h$ ($E_h = \alpha_{\mathrm{em}}(q_0)^2 m_e c^2 = 27.211412\;\mathrm{eV}$), the atomic screening shift $\Delta E_{\mathrm{scr}}^{\mathrm{TFS}}(Z) = B_e^{\mathrm{TFS}}(Z) - B_e^{\mathrm{TFS}}(Z-2) - B_e^{\mathrm{TFS}}(2)$ spans `19.5 keV` ($Z=62$) to `48.1 keV` ($Z=118$) and collapses the 16-emitter RMS monotonically from `0.4577 dex` to **`0.4135 dex`**.

---

## 3. Full 17-Emitter Zero-Fit Benchmark Table (`selected = "none"`)

| Nuclide | $Z, N$ | $Q_\alpha^{\mathrm{AME}}$ (MeV) | $\Delta E_{\mathrm{scr}}^{\mathrm{TFS}}$ (keV) | $S_\alpha^{\mathrm{BCS}}$ | $\log_{10} T_{1/2,\alpha}^{\mathrm{exp}}$ (s) | Arm A (dex) | Arm B (dex) | Arm C (dex) | Arm D2 Prolate (dex) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{148}\mathrm{Gd}$ | 64, 84 | 3.2713 | 20.42 | 0.4588 | +9.352 | +0.086 | +0.424 | +0.247 | +0.414 |
| $^{150}\mathrm{Dy}$ | 66, 84 | 4.3513 | 21.33 | 0.6579 | +3.107 | -0.101 | +0.081 | **-0.042** | +0.081 |
| $^{210}\mathrm{Po}$ ($N=126$) | 84, 126 | 5.4075 | 29.95 | **0.1084** | +7.078 | -1.257 | **-0.292** | -0.452 | -0.292 |
| $^{212}\mathrm{Po}$ ($N=128$) | 84, 128 | 8.9542 | 29.95 | 0.3855 | -6.531 | -0.350 | +0.064 | **-0.007** | +0.064 |
| $^{218}\mathrm{Rn}$ | 86, 132 | 7.2625 | 30.96 | 0.9852 | -1.472 | +0.111 | +0.117 | **+0.011** | +0.117 |
| $^{222}\mathrm{Rn}$ | 86, 136 | 5.5904 | 30.96 | 0.4153 | +5.519 | +0.144 | +0.526 | +0.365 | +0.511 |
| $^{226}\mathrm{Ra}$ | 88, 138 | 4.8707 | 31.97 | 0.3715 | +10.703 | +0.189 | +0.619 | +0.408 | +0.616 |
| $^{232}\mathrm{Th}$ | 90, 142 | 4.0816 | 32.99 | 0.3000 | +17.645 | +0.404 | +0.927 | +0.634 | +0.589 |
| $^{238}\mathrm{U}$ | 92, 146 | 4.2699 | 34.02 | 0.5298 | +17.149 | +0.406 | +0.681 | +0.393 | **+0.136** |
| $^{244}\mathrm{Pu}$ | 94, 150 | 4.6656 | 35.06 | 0.6788 | +15.410 | +0.055 | +0.223 | **-0.042** | -0.500 |
| $^{252}\mathrm{Cf}$ | 98, 154 | 6.2169 | 37.16 | 0.8474 | +7.935 | -0.121 | **-0.049** | -0.238 | -0.805 |
| $^{260}\mathrm{Sg}$ | 106, 154 | 9.9006 | 41.46 | 0.9061 | -1.768 | -0.743 | -0.700 | -0.809 | -1.370 |
| $^{270}\mathrm{Hs}$ | 108, 162 | 9.0701 | 42.56 | 0.4598 | +0.954 | -0.543 | -0.206 | -0.337 | -0.769 |
| $^{288}\mathrm{Fl}$ | 114, 174 | 10.0771 | 45.88 | 0.9717 | -0.185 | -0.534 | -0.521 | -0.648 | -1.960 |
| $^{292}\mathrm{Lv}$ | 116, 176 | 10.7911 | 47.01 | 0.7201 | -1.796 | -0.219 | **-0.076** | -0.195 | -0.076 |
| $^{294}\mathrm{Og}$ | 118, 176 | 11.8671 | 48.14 | 0.4462 | -3.155 | -0.816 | -0.466 | -0.572 | -0.466 |
| **16-Emitter RMS** | — | — | — | — | **24.18 dec** | **0.499** | **0.458** | **0.414** | **0.738** |
| $^{148}\mathrm{Sm}$ *(17th)* | 62, 86 | 1.9870 | 19.52 | 0.8361 | +23.298 | +0.485 | +0.562 | **+0.212** | +0.515 |

---

## 4. Formal Lean Stage-`T2` Kernel Summary

`QOU.Nuclear.AlphaDecayWKBGamowAndGeigerNuttallBridge` proves 14 theorems (plus the canonical `AlphaDecayWKBGamowConditionalPackage` bundle) over arbitrary `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` with zero `sorry`, zero `Classical`, zero custom axioms, and `0/0/0` `lean-best-practices-lint` findings:

- `gamow_sommerfeld_cleared_identity`: $G_0^2 Q_\alpha = 32 \pi^2 \mu Z_d^2 \alpha_{\mathrm{em}}^2$
- `geiger_nuttall_cleared_difference` & `geiger_nuttall_isotopic_strict_antitone`: $0 < s_{Q1} < s_{Q2} \implies G_2 < G_1$ at fixed $Z_d > 0$
- `turning_point_contact_ratio_cleared`, `outer_turning_point_strict_antitone`, `barrier_contact_ratio_strict_monotone`, `sub_barrier_ratio_and_width_bounds`: $0 < Q_1 < Q_2 \implies R_{\mathrm{tp},2} < R_{\mathrm{tp},1}$ and $x_1 < x_2$, with $0 < x < 1$ and $R_c < R_{\mathrm{tp}}$ below the Coulomb barrier
- `q_alpha_mass_binding_equivalence`, `q_alpha_pos_iff_daughter_alpha_tighter_bound`, `shell_closure_q_alpha_jump_identity`: $M_p > M_d + M_\alpha \iff B_d + B_\alpha > B_p$ and $Q_\alpha(N_{\mathrm{mag}}+2) - Q_\alpha(N_{\mathrm{mag}}) = 2 B_{\mathrm{mag}} - B_{\mathrm{above}} - B_{\mathrm{below}}$
- `reduced_mass_cleared_difference`, `reduced_mass_pos_and_strictly_bounded`, `reduced_mass_strictly_increasing_in_daughter`: $0 < \mu < \min(m_\alpha, m_d)$ and strict monotonicity in $m_d$
- `bcs_pair_amplitude_cleared_bounds`, `bcs_pair_amplitude_eq_one_iff_resonance`, `bcs_preformation_increases_half_life`, `prolate_tunneling_shortens_half_life`: $0 < 4 P_m \le 1$ (attaining $1$ iff $\delta_m = 0$), $T_{\mathrm{WKB}} < T_{\mathrm{BCS}}$ for $0 < S_\alpha < 1$, and $T_{\mathrm{prol}} < T_{\mathrm{sph}}$ for $1 < F_{\mathrm{prol}}$.

---

## 5. Literature & Reference Benchmarks

1. **Geiger, H. & Nuttall, J. M. (1911).** *The ranges of the $\alpha$ particles from various radioactive substances and a relation between range and period of transformation.* Phil. Mag. **22**, 613–621.
2. **Gamow, G. (1928).** *Zur Quantentheorie des Atomkernes.* Z. Phys. **51**, 204–212.
3. **Gurney, R. W. & Condon, E. U. (1928).** *Wave mechanics and radioactive disintegration.* Nature **122**, 439; Phys. Rev. **33** (1929), 127–140.
4. **Fröman, P. O. (1957).** *Alpha decay of deformed nuclei.* Mat. Fys. Skr. Dan. Vid. Selsk. **1**, No. 3.
5. **Rasmussen, J. O. (1959).** *Alpha-decay barrier penetrabilities with an exponential nuclear potential: Even–even nuclei.* Phys. Rev. **113**, 1593–1598.
6. **Mang, H. J. (1960).** *Calculation of $\alpha$-transition probabilities.* Phys. Rev. **119**, 1069–1075; Annu. Rev. Nucl. Sci. **14** (1964), 1–26.
7. **Huang, K.-N., Aoyagi, M., Chen, M. H., Crasemann, B., & Mark, H. (1976).** *Neutral-atom electron binding energies from relaxed-orbital relativistic Hartree–Fock–Slater calculations $2 \le Z \le 106$.* At. Data Nucl. Data Tables **18**, 243–291.
8. **Schwinger, J. (1980).** *Thomas–Fermi model: The leading correction.* Phys. Rev. A **22**, 1827–1832.
9. **Qi, C., Xu, F. R., Liotta, R. J., & Wyss, R. (2009).** *Universal decay law in charged-particle emission and exotic cluster radioactivity.* Phys. Rev. Lett. **103**, 072501.
10. **Wang, M., Huang, W. J., Kondev, F. G., Audi, G., & Naimi, S. (2021).** *The AME 2020 atomic mass evaluation (II).* Chin. Phys. C **45**, 030003.
11. **Kondev, F. G., Wang, M., Huang, W. J., Naimi, S., & Audi, G. (2021).** *The NUBASE2020 evaluation of nuclear physics properties.* Chin. Phys. C **45**, 030001.
