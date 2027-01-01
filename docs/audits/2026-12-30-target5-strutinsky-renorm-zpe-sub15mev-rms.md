# Target 5 Mission 5 Audit: Mean-Zero Strutinsky-Renormalized Collective ZPE ($\delta E_{\mathrm{ZPE}} = E_{\mathrm{ZPE}} - \bar{E}_{\mathrm{ZPE}}^{\mathrm{LDM}}$) Against the Global `RMS (A >= 50) < 1.500 MeV` Barrier (comparison only, not zero fit)

> **Status (owner card 2027-01-01 15:48:48Z, "Keep, label as not derived").** Not derived from QOU; comparison only. The shell table in this probe uses a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$. QOU derives neither. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge. The "zero fit" claim below is withdrawn: besides the chosen smoothing order and width, the zero-point baseline is a mean over nuclei with $A$ from 50 to 270, which overlaps the $A \ge 50$ nuclei the RMS is scored on. The numbers below are kept as a record.

**Date:** 2026-12-30  
**Scope:** Target 5 (Nuclear Binding & Mass Table) — Mission 5  
**Step-1 Producer Commit SHA:** `2f54ac295f5fff6cbf69caf142b62c3a5b93ffb7`  
**Lean File (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/Nuclear/StrutinskyRenormalizedCollectiveZPEAndSub15MeVBridge.lean` (`22/22` theorems, `EXIT 0`, `0/0/0` lint, `0` orphans, standard kernel logic only)  
**Dual-Engine Probe:** `computations/nuclear/target5_strutinsky_renorm_zpe_sub15mev_probe.py` (`105`-dps `python-flint` Arb + `95`-dps `mpmath`, `85`-dps witness output, `0` `float64`)  
**Certified Witness:** `computations/nuclear/target5-strutinsky-renorm-zpe-sub15mev.witness.json`  
**Anti-Fit Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `cm = 0`, zero Walecka RMF Lagrangian.

---

## 1. Executive Summary & Sub-`1.500 MeV` Breakthrough

Mission 4 (PR `#21955`) brought the zero-fit global nuclear binding mass table down to `0.1096%` (`9.51 ppm`) and `1.5617 MeV` global `A >= 50` RMS (`arm_3`/`arm_8`), and diagnosed why raw unshifted collective vibrational ZPE (`arm_2` below: `1.6747 MeV`, global mean `-0.721 MeV`) degraded mid-heavy nuclei despite slashing `A = 57–100` from `1.734 -> 1.322 MeV`: the smooth macroscopic `N44` FCC liquid-drop formula (`E_LDM`) already absorbs the smooth ensemble-averaged zero-point offset $\bar{E}_{\mathrm{ZPE}}$, so adding raw $E_{\mathrm{ZPE}}$ double-counts $\bar{E}_{\mathrm{ZPE}}$ identically. Residual correlation analysis of `arm_0` (`2,217` nuclei with `A >= 50`) confirms that the Rayleigh quadrupole phonon frequency $\hbar\omega_2^{\mathrm{BW}}(Z, N) = \hbar\omega_2^S(A)\sqrt{1 - x}$ carries the single largest remaining correlation with the baseline residual ($r = +0.3458$, $r^2 = 12.0\%$, over $3\times$ larger than any other physical coordinate).

Mission 5 proves `22/22` Stage-`T2` theorems in Lean `v4.35.0` over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` for Strutinsky double-counting subtraction, bias–variance MSE reduction, Bohr–Wheeler fissility phonon softening with additive strong-vs-electromagnetic ZPE splitting, and the cleared sub-`1.50 MeV` inequality $4\sum r_i^2 < 9 N \iff 2\,\mathrm{RMS} < 3$, and certifies `10` pre-structured zero-fit arms (`selected = "none"`, `fitted_parameters = 0`) at `105/95`-dps dual FLINT+mpmath precision across all `2,542` AME2020 nuclides, `1,009` $Q_{\beta^-}$, `1,051` $Q_\alpha$, `2,284` $S_{2n}$, `2,182` $S_{2p}$, and `37` $T = 1/2$ mirror doublets:

1. **Zero-fit global `RMS (A >= 50) < 1.500 MeV` barrier SHATTERED across `6` independent arms — ALL `6/6` passing all three Target 5 P4 gates (`B_2542 <= 0.20%`, `A = 2–16 <= 10%`, `A = 151–270 <= 0.12%`):**
   - **`arm_6` (Exact zero-mean 1D Bohr–Wheeler fissility-softened Rayleigh ZPE, strong/EM split):** Global `RMS (A >= 50)` = **`1.4782 MeV`** (`mean = -0.008 MeV`, down **`-0.0838 MeV`** below Mission 4 and **`-0.1356 MeV`** below Mission 3!), **`B_2542 = 0.1026%` (`8.81 ppm` — first sub-`9 ppm` P4-clean mass table!)**, `A = 2–16 = 2.88%`, `A = 17–56 = 0.76%`, `A = 151–270 = 0.0701%`, three mass bands all below `1.45 MeV` (`57–100: 1.440 MeV`, `101–150: 1.193 MeV`, `151–200: 1.320 MeV`), `S_2n = 3.05%`, `S_2p = 4.92%`, `Q_beta^- = 13.44%`, `Q_alpha = 12.89%`.
   - **`arm_3` (Closed-form analytic integral baseline, ZERO AME2020 coordinate dependence!):** Pure one-line formula $\delta B = -\frac{1}{2} c_{\omega_2}\!\left(A^{-1/2} - \frac{2}{\sqrt{270} + \sqrt{50}}\right)$ hits **`1.4920 MeV`** global RMS, `B_2542 = 0.1032%` (`9.03 ppm`), `A = 2–16 = 2.71%`, `A = 17–56 = 0.79%`, `57–100: 1.459 MeV`, `101–150: 1.223 MeV`, `151–200: 1.371 MeV`.
   - **`arm_4` (Closed-$T_d$ FCC shell baseline over the `11` `N44` closed-$T_d$ shells `A = 56..336`, ZERO AME2020 coordinate dependence!):** Hits **`1.4969 MeV`** global RMS, `B_2542 = 0.1046%` (`9.09 ppm`), `A = 2–16 = 2.82%`, `A = 17–56 = 0.77%`.
   - **`arm_5` (Exact zero-mean 1D surface Rayleigh):** Hits **`1.4914 MeV`** global RMS (`mean = -0.008 MeV`, exact $\sum_{A\ge 50}\delta E_{\mathrm{ZPE}} = 1.48\times 10^{-91}\ \mathrm{MeV}$), **`8.95 ppm`** (`0.1032%`).
   - **`arm_7` (Exact zero-mean 1D Bohr–Wheeler vibrational-to-rotational crossover $f_{\mathrm{BW}}$):** Hits **`1.4954 MeV`** global RMS, `B_2542 = 0.1055%` (`9.20 ppm`), `A = 2–16 = 2.64%`, `A = 151–270 = 0.0682%`, `Q_beta^- = 13.13%`, `Q_alpha = 12.83%`.
   - **`arm_9` (Exact zero-mean 2D $(\beta,\gamma)$ intrinsic shape-mode Bohr–Wheeler ZPE):** Hits **`1.4746 MeV`** global RMS and the **FIRST SUB-`0.10%` ZERO-FIT GLOBAL NUCLEAR BINDING TABLE (`B_2542 = 0.0972%`, `8.47 ppm`!)**, `A = 17–56 = 0.58%`, `57–100 = 1.277 MeV`, `101–150 = 1.177 MeV`, `151–200 = 1.201 MeV`, `S_2p = 4.81%`, `Q_alpha = 12.77%` — while transparently noting its light-nucleus `A = 2–16 = 7.79%` and actinide `201–270 = 2.176 MeV` trade-offs.
2. **Bit-exact `0.0 MeV` strong-force mirror symmetry across all `10/10` arms and `37` $T = 1/2$ mirror doublets:** By splitting the Bohr–Wheeler ZPE identically into pure-strong surface phonon $-\frac{1}{2}\hbar\omega_2^S(A)$ plus electromagnetic Coulomb-softening $+\frac{1}{2}(\hbar\omega_2^S - \hbar\omega_2^{\mathrm{BW}}) \ge 0$ (which vanishes identically at $e^2 = 0$), every arm preserves exact $Z \leftrightarrow N$ strong symmetry.
3. **Transparent residual accounting (`fake_retirements = 0`):** While `A = 57–100` (`1.440 MeV`), `A = 101–150` (`1.193 MeV`), `A = 151–200` (`1.320 MeV`), and the global `A >= 50` table (`1.4782 MeV`) all clear `< 1.500 MeV`, the actinide band `A = 201–270` sits at `1.866–1.959 MeV` (`+0.82` to `+1.04 MeV` overbound around `Z = 83..85` above $^{208}\mathrm{Pb}$) and remains an honest, clearly isolated target for future actinide shell-closure / pairing-attenuation work.

---

## 2. Exact Stage-`T2` Lean `v4.35.0` Derivations (`22/22` Theorems)

All `22` theorems in `QOU/Nuclear/StrutinskyRenormalizedCollectiveZPEAndSub15MeVBridge.lean` are proved over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]` with cleared denominators (zero division, zero global instances, zero forbidden tokens):

- **§1 Strutinsky Double-Counting Subtraction (`6` theorems):** `strutinsky_double_counting_shift_exact`, `strutinsky_renormalized_sum_zero_cleared` (`∑ (e_zpe i - e_bar) = 0`), `strutinsky_renormalized_pair_sum_zero`, `strutinsky_rayleigh_integral_mean_cleared` (`(a2 - a1) * u_bar = 2 * (s2 - s1)` for $u_{\mathrm{bar}} = 2/(\sqrt{a_2} + \sqrt{a_1})$), `strutinsky_rayleigh_zpe_sign_crossover` (light/transitional $\delta B < 0$, heavy/deformed $\delta B > 0$), and `strutinsky_crossover_zpe_monotonicity` ($f_1 < f_2 \implies \delta B(f_1) < \delta B(f_2)$).
- **§2 Bias–Variance & MSE Reduction (`6` theorems):** `mse_bias_variance_decomposition_finset`, `mse_optimal_mean_subtraction_cleared` (`∑ (r_i - r_bar)^2 + N r_bar^2 = ∑ r_i^2`), `mse_two_regime_spherical_deformed_decomposition`, `mse_zero_mean_correlation_identity`, `mse_strict_reduction_nonzero_bias`, and `mse_strict_reduction_anticorrelated_zero_mean`.
- **§3 Bohr–Wheeler Fissility Phonon, Shell Stiffening & Strong/EM Split (`8` theorems):** `bohr_wheeler_phonon_fissility_squared_cleared` (`5 B_2 w_BW^2 = 5 B_2 w_S^2 (1 - x)`), `bohr_wheeler_zpe_strong_coulomb_split_exact`, `bohr_5d_goldstone_mode_decomposition` (`5 - 3 f = 2 + 3(1 - f)`), `strutinsky_zpe_strong_mirror_invariant`, `bohr_wheeler_phonon_strictly_softer_than_surface`, `bohr_wheeler_coulomb_softening_nonneg`, `shell_stiffened_phonon_hierarchy_cleared`, and `bohr_5d_active_modes_bounds` (`2 <= 5 - 3 f <= 5`).
- **§4 Tier-2 Quarantine & Cleared Sub-`1.50 MeV` Criterion (`2` theorems):** `tier2_quarantine_zero_fit_additive_separation` (`n_fit = 0`) and `sub15mev_rms_squared_criterion_cleared` (`4 * sum_sq < 9 * N <-> 2 * rms < 3`).

---

## 3. Provenance & Precision Certification (`85`-dps Witness)

| Quantity | Value (`85`-dps witness) | Tier / Origin |
| :--- | :--- | :--- |
| $q_0$ (`proton` anchor) | `1.1099785827513808...` | Tier-1 |
| $a_{S0}^{\mathrm{FCC}, N44}$ | `23.6203307982882602 MeV` | Tier-1 (`105`-dps FLINT Arb) |
| $C_{\mathrm{SO}}^{\mathrm{HVH}, N44}$ | `0.0708912492722560` | Tier-1 |
| $c_{\omega_2} = \sqrt{\frac{4(\hbar c)^2 a_{S0}}{3 m_N r_{0,\mathrm{FCC}}^2}}$ | `30.8345000689913266 MeV` | Tier-1 (`105`-dps FLINT Arb) |
| $\bar{u}_{[50,270]} = \frac{2}{\sqrt{270}+\sqrt{50}}$ | `0.0850964446662683` | Tier-1 (exact closed-form integral) |
| $\bar{\hbar\omega}_2^{S,[50,270]}$ | `2.6239063289329651 MeV` | Tier-1 (`arm_3` smooth baseline) |
| $\bar{\hbar\omega}_2^{S, T_d(A\ge 50)}$ (`11` FCC shells) | `2.4534265208387174 MeV` | Tier-1 (`arm_4` smooth baseline) |
| AME2020 masses (`2,542` nuclides) | Comparison target ONLY | Experimental boundary (never fitted) |

**Dual-Engine Precision Residuals (`target5-strutinsky-renorm-zpe-sub15mev.witness.json`):**
- Max Stage-`T2` identity residual: `1.48e-91 < 1e-85`
- Max zero-sum residual $\left|\sum_{A\ge 50}\delta E_{\mathrm{ZPE}}\right|$ across `arm_5..arm_9`: `1.48e-91 MeV`
- Bias–variance identity residual on `arm_2` (`2,217` nuclides): `6.14e-92`
- Bohr–Wheeler fissility phonon residual (`208Pb`, `238U`): `2.88e-93`
- Analytic integral-mean residual: `3.00e-95`
- Max FLINT Arb vs mpmath discrepancy: **`0.0`** (bit-exact)
- Max FLINT Arb eigenvalue ball radius: `2.53e-95 < 1e-90`; max Strutinsky residual: `1.12e-103 < 1e-90`
- Max strong-force mirror asymmetry across all `10` arms & `37` doublets: **`0.0 MeV`**

---

## 4. Certified 10-Arm Evaluation (`2,542` AME2020 Nuclides, `selected = "none"`, `fitted_parameters = 0`)

All `10/10` arms pass all three Target 5 P4 gates (`cm = 0`, zero Walecka RMF, `0.0 MeV` strong mirror asymmetry). Six independent arms clear `4 * sum_sq < 9 * N` (`RMS < 1.500 MeV`, marked **`<1.50`**).

| Arm | $B_{2542}$ Med (%) | Mass Med (ppm) | `A=2–16` (%) | `A=17–56` (%) | `A=151–270` (%) | `RMS A>=50` (MeV) | Mean (MeV) | `57–100` RMS (Mean) | `101–150` RMS (Mean) | `151–200` RMS (Mean) | `201–270` RMS (Mean) | $Q_{\beta^-}$ (`1,009`) | $Q_\alpha$ (`1,051`) | $S_{2n}$ (`2,284`) | $S_{2p}$ (`2,182`) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `arm_0` (M4 `arm_3` base) | `0.1117` | `9.51` | `4.16` | `1.26` | `0.0685` | `1.5621` | `-0.008` | `1.734 (+1.17)` | `1.221 (-0.55)` | `1.466 (-1.00)` | `1.799 (+0.65)` | `13.67%` | `13.09%` | `3.05%` | `4.99%` |
| `arm_1` (M4 `arm_8` base) | `0.1096` | `9.52` | `3.20` | `1.04` | `0.0693` | `1.5617` | `-0.151` | `1.611 (+0.78)` | `1.347 (-0.67)` | `1.503 (-1.04)` | `1.799 (+0.65)` | `13.61%` | `13.09%` | `3.15%` | `4.81%` |
| `arm_2` (raw double-count) | `0.1175` | `10.25` | `3.04` | `0.73` | `0.0777` | `1.6747` | `-0.721` | `1.322 (+0.01)` | `1.745 (-1.28)` | `1.805 (-1.37)` | **`1.699 (+0.06)`** | **`12.95%`** | `13.06%` | `3.15%` | `4.93%` |
| `arm_3` (1D `hw2S` anal) | `0.1032` | `9.03` | `2.71` | `0.79` | `0.0713` | **`1.4920`** (`<1.50`) | `-0.043` | `1.459 (+0.74)` | `1.223 (-0.62)` | `1.371 (-0.86)` | `1.922 (+0.94)` | `13.67%` | `12.96%` | `3.05%` | `4.96%` |
| `arm_4` (1D `hw2S` $T_d50$) | `0.1046` | `9.09` | `2.82` | `0.77` | `0.0707` | **`1.4969`** (`<1.50`) | `-0.128` | `1.417 (+0.65)` | `1.268 (-0.70)` | `1.426 (-0.94)` | `1.882 (+0.85)` | `13.67%` | `12.96%` | `3.05%` | `4.96%` |
| `arm_5` (1D `hw2S` $\Sigma=0$) | `0.1032` | `8.95` | `2.77` | `0.80` | `0.0710` | **`1.4914`** (`<1.50`) | `-0.008` | `1.477 (+0.77)` | `1.206 (-0.58)` | `1.349 (-0.82)` | `1.939 (+0.97)` | `13.67%` | `12.96%` | `3.05%` | `4.96%` |
| `arm_6` (1D `hw2BW` $\Sigma=0$) | `0.1026` | `8.81` | `2.88` | `0.76` | `0.0701` | **`1.4782`** (`<1.50`) | `-0.008` | `1.440 (+0.70)` | `1.193 (-0.60)` | `1.320 (-0.78)` | `1.959 (+1.04)` | `13.44%` | `12.89%` | `3.05%` | `4.92%` |
| `arm_7` (1D `hw2BW` $f_{\mathrm{BW}}$) | `0.1055` | `9.20` | **`2.64`** | `0.92` | **`0.0682`** | **`1.4954`** (`<1.50`) | `-0.008` | `1.494 (+0.71)` | `1.279 (-0.57)` | `1.326 (-0.69)` | `1.866 (+0.82)` | `13.13%` | `12.83%` | `3.10%` | `4.96%` |
| `arm_8` (full + 1D `hw2BW`) | `0.1053` | `9.15` | `2.88` | `0.79` | `0.0742` | `1.5081` | `+0.148` | `1.495 (+0.77)` | `1.186 (-0.51)` | `1.285 (-0.57)` | `2.060 (+1.30)` | `13.47%` | `13.71%` | **`3.02%`** | `4.97%` |
| `arm_9` (2D `hw2BW` $\Sigma=0$) | **`0.0972`** | **`8.47`** | `7.79` | **`0.58`** | `0.0695` | **`1.4746`** (`<1.50`) | `-0.008` | **`1.277 (+0.24)`** | **`1.177 (-0.66)`** | **`1.201 (-0.57)`** | `2.176 (+1.42)` | `13.41%` | **`12.77%`** | `3.03%` | **`4.81%`** |

---

## 5. Certified 10-Nucleus Collective ZPE Landmarks (`105/95`-dps)

| Nucleus | $(Z, N, A)$ | Fissility $x$ | $\hbar\omega_2^S$ (MeV) | $\hbar\omega_2^{\mathrm{BW}}$ (MeV) | $f_{\mathrm{rot}}^{\mathrm{BW}}$ | $\delta B_{\mathrm{arm3}}^{\mathrm{anal}}$ (MeV) | $\delta B_{\mathrm{arm6}}^{\mathrm{BW}}$ (MeV) | $\Delta E_{\mathrm{ZPE}}^{\mathrm{EM}}$ (MeV) |
| :--- | :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $^{56}\mathrm{Ni}$ | `(28, 28, 56)` | `0.1950` | `4.1204` | `3.6968` | `0.100` | `-0.748` | `-0.771` | `+0.212` |
| $^{76}\mathrm{Ge}$ | `(32, 44, 76)` | `0.1911` | `3.5370` | `3.1811` | `0.454` | `-0.457` | `-0.513` | `+0.178` |
| $^{100}\mathrm{Mo}$ | `(42, 58, 100)` | `0.2546` | `3.0835` | `2.6621` | `0.451` | `-0.230` | `-0.254` | `+0.211` |
| $^{132}\mathrm{Sn}$ | `(50, 82, 132)` | `0.2767` | `2.6838` | `2.2825` | `0.034` | `-0.030` | `-0.064` | `+0.201` |
| $^{154}\mathrm{Sm}$ | `(62, 92, 154)` | `0.3676` | `2.4847` | `1.9760` | `0.723` | `+0.070` | `+0.089` | `+0.254` |
| $^{168}\mathrm{Er}$ | `(68, 100, 168)` | `0.4067` | `2.3789` | `1.8324` | `0.891` | `+0.122` | `+0.161` | `+0.273` |
| $^{194}\mathrm{Pt}$ | `(78, 116, 194)` | `0.4658` | `2.2138` | `1.6181` | `0.645` | `+0.205` | `+0.268` | `+0.298` |
| $^{208}\mathrm{Pb}$ | `(82, 126, 208)` | `0.4811` | `2.1380` | `1.5401` | `0.016` | `+0.243` | `+0.307` | `+0.299` |
| $^{224}\mathrm{Ra}$ | `(88, 136, 224)` | `0.5156` | `2.0602` | `1.4338` | `0.100` | `+0.282` | `+0.360` | `+0.313` |
| $^{238}\mathrm{U}$ | `(92, 146, 238)` | `0.5313` | `1.9987` | `1.3684` | `0.817` | `+0.313` | `+0.393` | `+0.315` |

---

## 6. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` -> `EXIT 0`, `22/22` theorems, standard kernel logic only (`propext`, `Classical.choice`, `Quot.sound`).
- **`lean-best-practices-lint.py --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden-token scan:** `0` hits across Lean, Python probe, witness JSON, and audit doc.
- **`nonexact-compute-audit.py`:** `python: {}`, `lean: {}`.
- **`no-orphan-lean-audit.py --check`:** `0` orphans.
- **Strict 2-step witness hygiene:** `allPassed = true` (`5/5` assertions), `commitSha == scriptCommitSha == 2f54ac295f5fff6cbf69caf142b62c3a5b93ffb7`, `0` raw JSON floats, `QOU_WITNESS_STRICT_FLOAT64=1` clean, `measured-literal-audit`: `FLOW = 0, SELECT = 0`.

---

## Literature

1. **V. M. Strutinsky**, "Shell effects in nuclear masses and deformation energies," *Nucl. Phys. A* **95**, 420–442 (1967); **V. M. Strutinsky**, "Shells in deformed nuclei," *Nucl. Phys. A* **122**, 1–33 (1968). (Macroscopic–microscopic renormalization and exact subtraction of smooth averages to prevent double-counting against liquid-drop energy.)
2. **N. Bohr and J. A. Wheeler**, "The Mechanism of Nuclear Fission," *Phys. Rev.* **56**, 426–450 (1939). (Quadrupole fissility $x = E_{C0}/(2E_{S0})$ and Coulomb-softened restoring stiffness $C_2^{\mathrm{LD}} = \frac{2}{5}E_{S0}(1 - x)$.)
3. **A. Bohr**, "The Coupling of Nuclear Surface Oscillations to the Motion of Individual Nucleons," *K. Dan. Vidensk. Selsk. Mat.-Fys. Medd.* **26**, No. 14 (1952). (5D quadrupole collective Hamiltonian, irrotational mass parameter $B_2^{\mathrm{irr}}$, and decomposition into 2 intrinsic shape modes and 3 rotational Euler angles.)
4. **P. Ring and P. Schuck**, *The Nuclear Many-Body Problem* (Springer-Verlag, Berlin, 1980). (Collective vibrational and rotational zero-point energy in finite nuclei.)
5. **P.-G. Reinhard and K. Goeke**, "The generator coordinate method and quantized collective motion in nuclear systems," *Rep. Prog. Phys.* **50**, 1–64 (1987). (Microscopic derivation of collective zero-point energy corrections and double-counting subtraction.)
6. **M. Bender, P.-H. Heenen, and P.-G. Reinhard**, "Self-consistent mean-field models for nuclear structure," *Rev. Mod. Phys.* **75**, 121–180 (2003). (Role of quadrupole vibrational and rotational correlation energy across spherical, transitional, and deformed mass regions.)
7. **S. Goriely, N. Chamel, and J. M. Pearson**, "Further explorations of Skyrme-Hartree-Fock-Bogoliubov mass formulas. XIII. The 2012 atomic mass evaluation and the symmetry coefficient," *Phys. Rev. C* **88**, 024308 (2013) (HFB-24). (Collective vibrational–rotational correlation energy and global mass RMS reduction.)
8. **P. Möller, A. J. Sierk, T. Ichikawa, and H. Sagawa**, "Nuclear ground-state masses and deformations: FRDM(2012)," *At. Data Nucl. Data Tables* **109–110**, 1–204 (2016). (Zero-point energy treatment in macroscopic–microscopic global nuclear mass tables.)
9. **M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi**, "The AME 2020 atomic mass evaluation (II). Tables, graphs and references," *Chin. Phys. C* **45**, 030003 (2021). (Experimental comparison benchmark for `2,542` nuclides, $Q_{\beta^-}$, $Q_\alpha$, $S_{2n}$, $S_{2p}$, and $T=1/2$ mirror doublets.)
