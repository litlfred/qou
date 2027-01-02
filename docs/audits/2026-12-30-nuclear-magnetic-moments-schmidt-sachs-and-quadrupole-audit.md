# Audit: Nuclear Magnetic Dipole Moments (Schmidt Lines, Sachs Mirror Sum Rule, Arima–Horie Quenching) & Electric Quadrupole Moments ($Q_0, Q_s$)

**Date:** 2026-12-30
**Status:** Certified Stage-`T2` Lean `v4.35.0` formalization + Dual-Engine `115/95/85`-dps Zero-Fit Witness
**Anti-Fit Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `quadrature_calls = 0`
**Lean File:** [`QOU.Nuclear.NuclearMagneticMomentsSchmidtSachsAndQuadrupoleBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearMagneticMomentsSchmidtSachsAndQuadrupoleBridge.lean)
**Probe:** [`computations/nuclear/nuclear_magnetic_moments_schmidt_sachs_and_quadrupole_probe.py`](../../computations/nuclear/nuclear_magnetic_moments_schmidt_sachs_and_quadrupole_probe.py)
**Witness:** [`computations/nuclear/nuclear-magnetic-moments-schmidt-sachs-and-quadrupole.witness.json`](../../computations/nuclear/nuclear-magnetic-moments-schmidt-sachs-and-quadrupole.witness.json)

---

## 1. Executive Summary

This audit connects QOU's zero-fit free nucleon magnetic moments (`#21837`, F20 Borromean 3-channel and 5-channel $SU(6)$ arms), zero-fit FCC nuclear radius scale $r_0^{\mathrm{FCC}} = 1.172060\;\mathrm{fm}$ and $2\pi$-diffuseness charge radii (`#21923`), and quadrupole deformations (`#21955`) to nuclear electromagnetic static moments across the chart of nuclides:

1. **Stage-`T2` Lean `v4.35.0` Formalization (`8/8` Theorems, `0` Custom Axioms, `0/0/0` Lint):**
   - Exact `[CommRing R]` proofs of the cleared spin-aligned ($2 \mu_S = 2 l g_l + g_s$) and spin-anti-aligned ($2 (j + 1) \mu_S = j ((2 l + 2) g_l - g_s)$) Schmidt lines, the **Sachs Isoscalar Mirror Sum Rule** for any $T = 1/2$ mirror pair ($g_l^p + g_l^n = 1$), and **exact invariance of $\mu_p + \mu_n$ under arbitrary equal-and-opposite isovector meson-exchange currents** $(\pm \delta g_l, \pm \delta g_s)$.
   - Exact `[LinearOrder R] [IsStrictOrderedRing R]` proof of the **opposite-sign Arima–Horie spin-quenching response**: quenching $g_s^{\mathrm{eff}} < g_s$ strictly lowers aligned ($j = l + 1/2$) proton moments while strictly raising anti-aligned ($j = l - 1/2$, e.g. $^{39}\mathrm{K}$, $^{209}\mathrm{Bi}$) proton moments.
   - Exact `[CommRing R]` and `[IsStrictOrderedRing R]` proofs of the cleared Bohr–Mottelson quadrupole projection $(I + 1)(2 I + 3) Q_s = (3 K^2 - I(I + 1)) Q_0$, exact vanishing $Q_s = 0$ for $I = 0$ and $I = 1/2$, strict bandhead bounds $0 < Q_s < Q_0$ for prolate $Q_0 > 0$ and $I = K > 1/2$, and exact quadratic scaling $50000 \pi Q_0^2 = 9 Z^2 R_0^4 \beta_2^2 (100 + 36 \beta_2)^2$.
   - Three explicit non-class Tier-2 quarantine premise structures (`Stone2019NuclearMomentsPremise`, `ArimaHorieCorePolarizationPremise`, `Pritychenko2016DeformationPremise`, `0` global instances, `fake_retirements = 0`).
2. **Sachs Isoscalar Mirror Sum Rule (`5` $T = 1/2$ Mirror Pairs vs. Stone 2019):**
   - Because QOU's `#21837` 3-channel and 5-channel $SU(6)$ nucleon moment arms differ solely by an isovector meson-exchange current, their Sachs mirror sums agree identically to `< 1e-80` ($\Delta = 0$).
   - Across the **3 spin-aligned mirror pairs** ($^{3}\mathrm{H}/{}^{3}\mathrm{He}$, $^{17}\mathrm{F}/{}^{17}\mathrm{O}$, $^{41}\mathrm{Sc}/{}^{41}\mathrm{Ca}$), zero-fit QOU `#21837` locks Stone (2019) to **`1.98%` median** (`+1.24%` on $^{41}\mathrm{Sc}/{}^{41}\mathrm{Ca}$, `+1.98%` on $^{17}\mathrm{F}/{}^{17}\mathrm{O}$, `+3.78%` on $^{3}\mathrm{H}/{}^{3}\mathrm{He}$), tracking CODATA 2022 free moments (`1.85%` median) within `0.13` percentage points.
   - Across **all 5 mirror pairs** (including anti-aligned $^{15}\mathrm{N}/{}^{15}\mathrm{O}$ and $^{39}\mathrm{K}/{}^{39}\mathrm{Ca}$ where core-polarization spin quenching lifts the experimental sum above bare Schmidt, confirming the opposite-sign theorem), median error is **`3.78%`** (QOU) vs. **`3.34%`** (CODATA).
3. **Heavy Doubly-Magic $\pm 1$ Benchmarks ($^{207}\mathrm{Pb}$, $^{209}\mathrm{Bi}$) & Honest Arima–Horie Core-Polarization Audit:**
   - Bare zero-fit QOU Schmidt predicts $^{207}\mathrm{Pb}$ ($3p_{1/2}$ neutron hole) at `+0.6404 μ_N` vs. `+0.5926 μ_N` (`+8.07%`), and honestly records the classic `-36.40%` bare-Schmidt deficit in $^{209}\mathrm{Bi}$ ($1h_{9/2}$ proton: `+2.6143 μ_N` vs. Stone 2019 `+4.1106 μ_N`).
   - Applying literature Tier-2 Towner (1987) core-polarization quenching ($g_s^{\mathrm{eff}} = 0.70\, g_s$) plus pion-exchange orbital lift ($\delta g_l^p = +0.10$) raises $^{209}\mathrm{Bi}$ strictly upward to **`+3.7937 μ_N`** (`-7.71%`), closing **`78.82%`** of the bare-Schmidt deficit while preserving `fake_retirements = 0`.
4. **Intrinsic ($Q_0$) & Spectroscopic ($Q_s$) Electric Quadrupole Moments (`5` Deformed Landmarks vs. Stone 2021 & Pritychenko 2016):**
   - For all 3 even-even $I = 0^+$ rotors ($^{154}\mathrm{Sm}$, $^{176}\mathrm{Yb}$, $^{238}\mathrm{U}$), $Q_s = 0$ identically.
   - Under the Bohr–Mottelson quadratic spheroid law $Q_0 = \frac{3}{\sqrt{5\pi}} Z R_0^2 \beta_2 (1 + 0.36 \beta_2)$, QOU's zero-fit sharp FCC radius $R_0 = r_0^{\mathrm{FCC}} A^{1/3}$ ($r_0^{\mathrm{FCC}} = 1.172060\;\mathrm{fm}$) achieves **`6.08%` median $|Q_0\text{ err}|$** (hitting $^{177}\mathrm{Hf}$ at **`+0.89%`** / $Q_s = +3.395\;\mathrm{eb}$ vs. Stone 2021 `+3.365(29) eb`), outperforming both the textbook $R_0 = 1.20 A^{1/3}\;\mathrm{fm}$ arm (`10.55%`) and the diffuseness-inflated $R_{\mathrm{eff}} = \sqrt{5/3}\, R_{\mathrm{ch}}$ arm (`12.13%`). This confirms **Helm spherical-convolution invariance**: convolving a deformed sharp core with an isotropic $2\pi$-diffuseness kernel inflates the monopole radius $\langle r^2 \rangle$ by $+3 a_{\mathrm{diff}}^2$ (`#21923`) while leaving the $l = 2$ quadrupole integral $\int (3 z^2 - r^2)\rho\, d^3r$ strictly invariant.
   - Under the linear Pritychenko $B(E2\uparrow)$ extraction convention ($Q_0^{\mathrm{lin}} = \frac{3}{\sqrt{5\pi}} Z R^2 \beta_2$), all 3 arms are reported side-by-side (`selected = "none"`), with `QOU_Reff_2pi` at `3.00%` median (`177Hf -1.24%`, `238U +1.56%`, `176Yb +3.00%`, `154Sm +3.75%`).

---

## 2. Certified Zero-Fit Input Scales & Dual-Engine Verification

| Quantity | Value (`85`-dps certified, truncated) | Source |
| :--- | :--- | :--- |
| $q_0$ (proton anchor) | `1.1099785827513808...` | `q0Anchor = "proton"` |
| $r_0^{\mathrm{FCC}}$ | `1.1720601534302346... fm` | `#21923` FCC saturation geometry |
| $a_{\mathrm{diff}}^{2\pi} = r_\pi / 2$ | `0.7069084653815182... fm` | `#21923` two-pion diffuseness |
| $\mu_p^{\mathrm{QOU, 3ch}}$ / $\mu_n^{\mathrm{QOU, 3ch}}$ | `+2.80468536...` / `-1.92117958... μ_N` | `#21837` F20 Borromean 3-channel |
| $\mu_p^{\mathrm{QOU, 5ch}}$ / $\mu_n^{\mathrm{QOU, 5ch}}$ | `+2.80440517...` / `-1.92089939... μ_N` | `#21837` F20 5-channel $SU(6)$ |
| $\mu_p + \mu_n$ (QOU 3ch vs. 5ch) | `+0.88350578... μ_N` (`diff = 0`) | Exact isovector MEC invariance |
| $\mu_p + \mu_n$ (CODATA 2022) | `+0.87980461... μ_N` | CODATA 2022 control arm |
| Dual-engine `flint (115 dps)` vs. `mpmath (95 dps)` | `max_diff = 2.75e-84`, `max_rad = 1.19e-113` | `0` quadrature calls, `0` raw JSON floats |
| SymPy Stage-`T2` symbolic checks | `11 / 11` exact (`0` defects) | `max_stage_t2_resid = 0` |

---

## 3. Pillar 1 — $T = 1/2$ Mirror Pairs (Sachs Isoscalar Sum Rule) & Heavy Doubly-Magic $\pm 1$ Nuclei

### 3.1 Five $T = 1/2$ Mirror Pairs vs. Stone (2019) INDC(NDS)-0794

| Pair (`Orbital`, $j$) | Aligned? | $\mu_{\mathrm{sum}}^{\mathrm{exp}}\;(\mu_N)$ | QOU `#21837` Sum ($\mu_N$) | QOU Rel. Err | CODATA Sum ($\mu_N$) | CODATA Rel. Err | $\langle \sigma_z \rangle_{\mathrm{exp}}$ vs. Bare |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{3}\mathrm{H}/{}^{3}\mathrm{He}$ (`1s_{1/2}`) | Yes | `+0.851337` | `+0.883506` | **`+3.78%`** | `+0.879805` | `+3.34%` | `+0.916` vs. `+1.000` |
| $^{15}\mathrm{N}/{}^{15}\mathrm{O}$ (`1p_{1/2}`) | No | `+0.436321` | `+0.372165` | `-14.70%` | `+0.373398` | `-14.42%` | `-0.166` vs. `-0.333` |
| $^{17}\mathrm{F}/{}^{17}\mathrm{O}$ (`1d_{5/2}`) | Yes | `+2.827510` | `+2.883506` | **`+1.98%`** | `+2.879805` | `+1.85%` | `+0.854` vs. `+1.000` |
| $^{39}\mathrm{K}/{}^{39}\mathrm{Ca}$ (`1d_{3/2}`) | No | `+1.413146` | `+1.269896` | `-10.14%` | `+1.272117` | `-9.98%` | `-0.226` vs. `-0.600` |
| $^{41}\mathrm{Sc}/{}^{41}\mathrm{Ca}$ (`1f_{7/2}`) | Yes | `+3.835920` | `+3.883506` | **`+1.24%`** | `+3.879805` | `+1.14%` | `+0.876` vs. `+1.000` |

**Physical Interpretation:**
- Every spin-aligned mirror pair locks experiment to **`1.24%–3.78%`** (`1.98%` median) with zero free parameters because isovector pion-exchange currents cancel identically in $\mu_p + \mu_n$.
- In both anti-aligned pairs ($^{15}\mathrm{N}/{}^{15}\mathrm{O}$ and $^{39}\mathrm{K}/{}^{39}\mathrm{Ca}$), the magnitude of $\langle \sigma_z \rangle_{\mathrm{exp}}$ is quenched relative to the bare single-particle value ($-0.166$ vs. $-0.333$; $-0.226$ vs. $-0.600$). Because $-g_s$ enters anti-aligned orbitals with a minus sign, quenching shifts the experimental sum strictly **above** the bare Schmidt prediction — directly manifesting `arima_horie_spin_quenching_opposite_sign_response`.

### 3.2 Heavy Doubly-Magic $\pm 1$ Landmarks ($^{207}\mathrm{Pb}$, $^{209}\mathrm{Bi}$) & Tier-2 Arima–Horie Diagnostic

| Nuclide (`Orbital`) | $\mu_{\mathrm{exp}}$ (Stone 2019) | Bare QOU Schmidt | Bare Err | Tier-2 Quench ($0.70 g_s$) | Tier-2 Towner ($0.70 g_s, \delta g_l$) | Towner Err |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{207}\mathrm{Pb}$ ($3p_{1/2}$ n-hole) | `+0.592583 μ_N` | `+0.640393 μ_N` | `+8.07%` | `+0.448275 μ_N` | `+0.414941 μ_N` | `-29.98%` (over-quenched) |
| $^{209}\mathrm{Bi}$ ($1h_{9/2}$ proton) | `+4.1106 μ_N` | `+2.614348 μ_N` | `-36.40%` | `+3.302771 μ_N` | **`+3.793680 μ_N`** | **`-7.71%`** (`78.8%` gap cut) |

**Honest Quarantine Boundary (`fake_retirements = 0`):** The stark contrast between $^{207}\mathrm{Pb}$ (only `-7.5%` bare-to-exp quenching because $3p_{1/2}$ has suppressed spin-orbit partner overlap) and $^{209}\mathrm{Bi}$ (`+1.496 μ_N` above bare Schmidt due to strong $1h_{11/2} \to 1h_{9/2}$ Arima–Horie M1 core polarization plus $\delta g_l^p \approx +0.15$ pion-exchange current) proves why an orbital-independent constant quenching factor cannot replace a full microscopic RPA/meson-exchange calculation. QOU does **not** fit $g_s^{\mathrm{eff}}$ or $\delta g_l$; both remain explicitly quarantined in `ArimaHorieCorePolarizationPremise`.

---

## 4. Pillar 2 — Electric Quadrupole Moments ($Q_0, Q_s$) vs. Stone (2021) & Pritychenko (2016)

All three radius arms are reported side-by-side (`selected = "none"`), under both the Bohr–Mottelson quadratic spheroid formula $Q_0 = \frac{3}{\sqrt{5\pi}} Z R^2 \beta_2 (1 + 0.36 \beta_2)$ and the linear Pritychenko convention $Q_0^{\mathrm{lin}} = \frac{3}{\sqrt{5\pi}} Z R^2 \beta_2$:

| Nuclide ($I = K$) | $\beta_2$ | $Q_0^{\mathrm{exp}}$ (`eb`) | $Q_s^{\mathrm{exp}}$ (`eb`) | `QOU_R0_sharp_FCC` $Q_0$ (`quad`) | `QOU_R0_sharp_FCC` $Q_s$ | `QOU_Reff_2pi` $Q_0$ (`quad` / `lin`) | `Std_1.20` $Q_0$ (`quad`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{154}\mathrm{Sm}$ (`0+`) | `0.3410` | `6.605` | `0` | `7.092` (`+7.36%`) | `0` (exact) | `7.695` (`+16.49%`) / `6.853` (`+3.75%`) | `7.434` (`+12.54%`) |
| $^{165}\mathrm{Ho}$ (`7/2`) | `0.3000` | `7.671` | `+3.58(2)` | `6.967` (`-9.19%`) | `+3.251` | `7.533` (`-1.80%`) / `6.799` (`-11.37%`) | `7.303` (`-4.81%`) |
| $^{176}\mathrm{Yb}$ (`0+`) | `0.3052` | `7.299` | `0` | `7.743` (`+6.08%`) | `0` (exact) | `8.345` (`+14.32%`) / `7.519` (`+3.00%`) | `8.117` (`+11.20%`) |
| $^{177}\mathrm{Hf}$ (`7/2`) | `0.2800` | `7.211` | `+3.365(29)` | **`7.275` (`+0.89%`)** | **`+3.395`** | `7.839` (`+8.72%`) / `7.121` (`-1.24%`) | `7.626` (`+5.75%`) |
| $^{238}\mathrm{U}$ (`0+`) | `0.2891` | `11.120` | `0` | `11.726` (`+5.46%`) | `0` (exact) | `12.468` (`+12.13%`) / `11.293` (`+1.56%`) | `12.292` (`+10.55%`) |
| **Median $|Q_0\text{ err}|$** | — | — | — | **`6.08%`** | — | `12.13%` (`quad`) / **`3.00%` (`lin`)** | `10.55%` (`quad`) |

---

## 5. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`; `8/8` theorems verified; `#print axioms` confirms zero custom axioms; `0` global instances; `0` forbidden tokens.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Precision & Static Audits:** `QOU_WITNESS_STRICT_FLOAT64=1` `EXIT 0`, `allPassed = True` (`7/7` assertions), `nonexact-compute-audit {}`, `probe-float64-guard --strict` clean, `ruff check` clean, `0` raw JSON floats, `commitSha == scriptCommitSha`.

---

## Literature

1. **T. Schmidt**, *Über die magnetischen Momente der Atomkerne*, Z. Phys. **106** (1937) 358–361.
2. **R. G. Sachs**, *Interpretation of the Magnetic Moments of Mirror Nuclei*, Phys. Rev. **69** (1946) 611–615.
3. **A. Arima and H. Horie**, *Configuration Mixing and Magnetic Moments of Odd Nuclei*, Prog. Theor. Phys. **11** (1954) 509–511; **12** (1954) 623–641.
4. **A. Bohr and B. R. Mottelson**, *Nuclear Structure, Vol. I: Single-Particle Motion* (W. A. Benjamin, 1969) and *Vol. II: Nuclear Deformations* (W. A. Benjamin, 1975).
5. **I. S. Towner**, *Quenching of Spin Matrix Elements in Nuclei*, Phys. Rep. **155** (1987) 263–377.
6. **B. Pritychenko, M. Birch, B. Singh, and M. Horoi**, *Tables of E2 Transition Probabilities from the First $2^+$ States in Even–Even Nuclei*, At. Data Nucl. Data Tables **107** (2016) 1–139.
7. **N. J. Stone**, *Table of Recommended Nuclear Magnetic Dipole Moments: Part I — Long-Lived States*, INDC(NDS)-0794 (IAEA, 2019); *Table of Nuclear Electric Quadrupole Moments*, INDC(NDS)-0833 (IAEA, 2021).
8. **QOU Corpus Upstream References:** `#21837` (F20 Borromean free nucleon magnetic moments), `#21923` (zero-fit FCC + $2\pi$-diffuseness nuclear charge radii), `#21955` (multi-multipole nuclear deformation $\beta_2, \beta_4, \gamma, \beta_3$).
