# Audit: N43 Wave-7 — Zero-Fit Nuclear Fission Barriers ($B_f$), Bohr–Wheeler Fissility Limit ($x_{\text{BW}}$), and Superheavy Shell-Stabilization Limit (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-24
- **Branch:** `antigravity/n43-wave7-fission-barriers-and-fissility-limit`
- **Lean 4.24.0 Module (Stage-T2 Pure `[CommRing R]` / `[IsStrictOrderedRing R]`):** [`folio/quantum-observable-universe/lean/QOU/Nuclear/FissionBarriersAndFissilityLimit.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/FissionBarriersAndFissilityLimit.lean) (`22` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Certified 105/95/85-dps Probe:** [`computations/nuclear/fission_barriers_and_fissility_limit_probe.py`](../../computations/nuclear/fission_barriers_and_fissility_limit_probe.py)
- **Certified Witness:** [`computations/nuclear/fission-barriers-and-fissility-limit.witness.json`](../../computations/nuclear/fission-barriers-and-fissility-limit.witness.json) (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)

---

## 1. Executive Summary

Wave 7 subjects QOU's upstream zero-fit macroscopic surface energy ($a_{S0}^{\text{FCC}} = 18.3646\,\text{MeV}$), Casimir-$Y$ + Weyl surface-asymmetry coefficient ($\kappa_s^{\text{QOU}} = 1.7057$, matching Myers–Świątecki 1966's empirical $1.7826$ to `-4.3%`), Coulomb energy ($a_C^{\text{cont}} = \frac{3}{5}\frac{e^2}{r_0^{\text{FCC}}} = 0.73715\,\text{MeV}$, FCC finite-size `coul_c0 = 0.73291 MeV`, `coul_c2 = 0.74034 MeV`), and Walecka QHD-I RMF Strutinsky + PN3 shell energies (`#18925`, `#18928`, `#18936`, `#18953`) to **nuclear fission stability and superheavy spontaneous-fission barriers with zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`)**:

1. **Zero-Fit Critical Bohr–Wheeler Fissility Parameter:**
   $$\left(\frac{Z^2}{A}\right)_{\text{crit}}^{\text{QOU}} = \frac{2 a_{S0}^{\text{FCC}}}{a_C^{\text{cont}}} = \mathbf{49.826}$$
   matching the canonical Bohr–Wheeler (1939) / Myers–Świątecki (1966) liquid-drop stability limit `49.8–50.9` with zero fitted parameters.

2. **Actinide Fission Barriers (`232Th`, `235U`, `238U`, `239Pu`, `240Pu`, `248Cm`, `252Cf` vs RIPL-3):**
   - All 7 actinides lie cleanly in the subcritical Bohr–Wheeler regime (`x_cont ∈ [0.766, 0.835]`, `x_fcc ∈ [0.733, 0.801]`), with strictly positive liquid-drop barriers decreasing monotonically from $^{232}\text{Th}$ to $^{252}\text{Cf}$.
   - Under QOU's closed-$T_d$ FCC finite-size Coulomb arm (`#18925`), Świątecki's fourth-order liquid-drop barrier $B_f^{\text{SW4}}$ tracks RIPL-3 (`5.30–6.20 MeV`) to **`0.93 MeV` (`15.4%`) median absolute error** (`235U: 6.28 vs 5.70`, `238U: 6.52 vs 6.00`, `239Pu: 5.12 vs 6.05`, `240Pu: 5.20 vs 5.95 MeV`).
   - Under continuum uniform-sphere Coulomb (`x_cont`), $B_f^{\text{SW4}}$ drops from `5.24 MeV` (`232Th`) to `2.02 MeV` (`252Cf`), directly quantifying the well-known `+0.96 to +3.28 MeV` prolate-deformed shell + double-humped saddle boost in heavy actinides (and transparently reporting where `#18925`'s intra-shell PN3 truncation omits $\Delta N = \pm 2$ mixing at $\beta_2 \approx 0.25$).

3. **Superheavy Island of Stability & Shell-Stabilization Limit (`294Og`, `298Fl`, `304[120]`, `310[126]`):**
   - **Heaviest synthesized element $^{294}\text{Og}$ (`Z = 118, N = 176`):** strictly supercritical (`x_cont = 1.0181 > 1`, `B_f^{LDM} = 0.00 MeV`), stabilized **exclusively** by negative quantum shell energy (`E_mic = -2.29 MeV` [`C_SO^N43`] / `-2.44 MeV` [`C_SO^QHD1`]) $\implies B_f(^{294}\text{Og}) = \mathbf{+2.29\text{--}2.44\,\text{MeV}} > 0$.
   - **Doubly magic $^{310}126$ (`Z = 126, N = 184` — QOU's Superheavy Island Center):** strictly supercritical under **BOTH** Coulomb arms (`x_cont = 1.0931 > 1`, `x_fcc = 1.0544 > 1`, `B_f^{LDM} = 0.00 MeV`), spherical doubly magic (`β_2 = 0.00`), stabilized by deep Strutinsky shell energy `E_shell = -6.48 MeV` (`C_SO^N43`) / `-7.20 MeV` (`C_SO^QHD1`) $\implies$ **$B_f(^{310}126) = \mathbf{+6.48\text{--}7.20\,\text{MeV}} > 5\,\text{MeV}$**, clearing the spontaneous-fission survival threshold solely through quantum shell closure!
   - **Sharp Falsifiable Hierarchy Along $N = 184$:**
     $$B_f(^{310}126) = 6.48\text{--}7.20\,\text{MeV} \;>\; B_f(^{304}120) = 3.58\text{--}3.65\,\text{MeV} \;>\; B_f(^{298}\text{Fl}) \le 0.1\text{ MeV},$$
     confirming Wave-2 (`#18936`) and Wave-3 (`#18953`) that QOU's zero-fit Walecka spin-orbit places the true island of stability at **$Z = 126, N = 184$** rather than $Z = 114$ or $Z = 120$.

---

## 2. Certified Benchmark Tables (105-dps `python-flint` Arb + 95-dps `mpmath` Cross-Check)

### 2.1 RIPL-3 Actinide Fission Barriers (`232Th`..`252Cf`, MeV)

| Nucleus | $x_{\text{BW}}^{\text{cont}}$ | $x_{\text{BW}}^{\text{FCC}}$ | $B_f^{\text{SW4,cont}}$ | $B_f^{\text{BW3,cont}}$ | $B_f^{\text{SW4,FCC}}$ | $B_f^{\text{BW3,FCC}}$ | Exp RIPL-3 $B_f$ | Implied Actinide Shell Boost ($B_f^{\text{exp}} - B_f^{\text{SW4,cont}}$) |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`232Th`** | 0.7664 | 0.7334 | 5.24 | 5.87 | 7.67 | 8.72 | `6.20` | +0.96 |
| **`235U`** | 0.7860 | 0.7525 | 4.13 | 4.58 | 6.28 | 7.08 | `5.70` | +1.57 |
| **`238U`** | 0.7824 | 0.7493 | 4.33 | 4.81 | 6.52 | 7.36 | `6.00` | +1.67 |
| **`239Pu`** | 0.8045 | 0.7706 | 3.22 | 3.54 | 5.12 | 5.72 | `6.05` | +2.83 |
| **`240Pu`** | 0.8032 | 0.7694 | 3.29 | 3.61 | 5.20 | 5.80 | `5.95` | +2.66 |
| **`248Cm`** | 0.8169 | 0.7831 | 2.71 | 2.95 | 4.42 | 4.90 | `5.70` | +2.99 |
| **`252Cf`** | 0.8352 | 0.8012 | 2.02 | 2.18 | 3.48 | 3.83 | `5.30` | +3.28 |

### 2.2 Superheavy Nuclei & $N = 184$ Island of Stability (`294Og`, `298Fl`, `304[120]`, `310[126]`, MeV)

| Nucleus | $x_{\text{BW}}^{\text{cont}}$ | $x_{\text{BW}}^{\text{FCC}}$ | $B_f^{\text{LDM,cont}}$ | $E_{\text{sh,sph}}^{\text{N43}}$ | $E_{\text{mic}}^{\text{N43}}$ | $E_{\text{mic}}^{\text{QHD1}}$ | $B_f^{\text{topo,N43}}$ | $B_f^{\text{topo,QHD1}}$ | Status vs `5 MeV` SF Survival |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | --- |
| **`294Og`** | **1.0181** | 0.9807 | **0.00** | -2.07 | -2.29 | -2.44 | **+2.29** | **+2.44** | Shell-stabilized (`> 0`, short-lived) |
| **`298Fl`** | 0.9662 | 0.9307 | 0.02 | +4.41 | +1.08 | +0.89 | -1.06 | -0.87 | Unfavorable in QOU (non-magic `Z=114`) |
| **`304[120]`** | **1.0284** | 0.9913 | **0.00** | -0.94 | -3.58 | -3.65 | **+3.58** | **+3.65** | Moderate (`< 5 MeV`; `Z=120` excluded) |
| **`310[126]`** | **1.0931** | **1.0544** | **0.00** | **-6.48** | **-6.48** | **-7.20** | **+6.48** | **+7.20** | **ISLAND CENTER (`> 5 MeV`, spherical doubly magic!)** |

### 2.3 Numerical Certification Residuals
- Bohr–Wheeler exact cubic saddle & Świątecki 4th-order cleared Lean identities: **`< 10^{-80}`**
- Topographic deformation decomposition identity: **`< 10^{-80}`**
- Independent 95-dps `mpmath` cross-check (`238U` fissility & `310[126]` shell barrier): **`< 10^{-80}`**

---

## 3. Formal Lean 4.24.0 Verification Summary (`QOU.Nuclear.FissionBarriersAndFissilityLimit`)

Pure Stage-T2 module over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0/0/0` lint):
- **Bohr–Wheeler Deformation & Saddle Algebra:** `bohrWheeler_surface_asymmetry_fissility_law`, `bohrWheeler_quadrupole_deformation_energy`, `bohrWheeler_quadrupole_derivative_factorization`, `bohrWheeler_exact_cubic_saddle_barrier`, `bohrWheeler_saddle_minus_asymptotic_identity`, `swiatecki_fourth_order_barrier_difference`, `bohrWheeler_critical_fissility_vanishing`, `bohrWheeler_critical_Z2_over_A_threshold`.
- **Topographic & Superheavy Shell Algebra:** `superheavy_supercritical_shell_barrier`, `deformation_ground_state_barrier_decomposition`, `superheavy_barrier_difference`.
- **Ordered-Ring Stability & Superheavy Existence Theorems:** `bohrWheeler_sphere_strictly_stable_iff`, `bohrWheeler_sphere_unstable_iff`, `bohrWheeler_cubic_barrier_strictly_positive`, `bohrWheeler_cubic_barrier_strictly_antitone`, `bohrWheeler_exact_saddle_gt_asymptotic`, `swiatecki_fourth_order_lt_cubic`, `swiatecki_fourth_order_strictly_positive`, `surface_asymmetry_strictly_raises_fissility`, `superheavy_shell_stabilization_iff`, `superheavy_island_clears_barrier_threshold`, `superheavy_deeper_shell_gives_higher_barrier`.

---

## 4. Literature Context & Citations

- **Bohr, N. & Wheeler, J. A. (1939)**, *The Mechanism of Nuclear Fission*, Phys. Rev. **56**, 426–450 — fissility parameter $x = E_C / (2 E_S)$, small-deformation stability criterion $x < 1$, and cubic barrier $\frac{98}{135} E_S (1 - x)^3$.
- **Świątecki, W. J. (1956)**, *Deformation Energy of a Charged Drop. II. Symmetric Saddle Point Shapes*, Phys. Rev. **104**, 993–1005 — exact fourth-order expansion in $(1 - x)$.
- **Cohen, S. & Świątecki, W. J. (1963)**, *The deformation energy of a charged drop. V. Results of electronic computer studies*, Ann. Phys. **22**, 406–437.
- **Myers, W. D. & Świątecki, W. J. (1966)**, *Nuclear masses and deformations*, Nucl. Phys. **81**, 1–60 ($a_{S0} = 18.56\,\text{MeV}$, $\kappa_s = 1.7826$) & **(1996)**, Nucl. Phys. A **601**, 141–167 (topographic theorem $B_f \approx B_f^{\text{LDM}} - E_{\text{shell}}(\text{g.s.})$).
- **Strutinsky, V. M. (1967, 1968)**, Nucl. Phys. A **95**, 420 & Nucl. Phys. A **122**, 1 — macroscopic-microscopic shell-correction method and double-humped fission barriers.
- **Bjørnholm, S. & Lynn, J. E. (1980)**, *The double-humped fission barrier*, Rev. Mod. Phys. **52**, 725–931.
- **Oganessian, Yu. Ts. et al. (2006)**, Phys. Rev. C **74**, 044602 (`294Og` discovery).
- **Capote, R. et al. (2009)**, *RIPL — Reference Input Parameter Library for Calculation of Nuclear Reactions and Nuclear Data Evaluations*, Nucl. Data Sheets **110**, 3107–3214 (empirical actinide fission barriers).
- **Möller, P., Sierk, A. J., Ichikawa, T., Iwamoto, A., Bengtsson, R., Uhrenholt, H. & Åberg, S. (2009)**, Phys. Rev. C **79**, 064304.
- **Kowal, M., Jachimowicz, P. & Sobiczewski, A. (2010)**, Phys. Rev. C **82**, 014303 (superheavy fission barriers).
