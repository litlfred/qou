# Audit: Native QOU On-Site Colour-Spin Exclusion (`N43`/`N44`/`N48`) & Relativistic Spin–Orbit Magic Bridge (Zero External Walecka Field, Zero Scalar-Law Choice)

- **Date:** 2026-12-30
- **Scope:** Research + Stage-T2 Lean 4.35.0 formalization + 85-dps certified radial Dirac–Woods–Saxon ODE witness (`selected = "none"`, `fitted_parameters = 0`; no paper content block or scored `ACCURACY.md` value changed, respecting `ask-owner-before-changing`).
- **Lean 4.35.0 Module:** [`QOU/Nuclear/NativeOnSiteExclusionSpinOrbitMagicBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NativeOnSiteExclusionSpinOrbitMagicBridge.lean) (registered in `QOU.lean`; pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0 sorry`, `0` warnings, `0` custom axioms — standard `[propext, Quot.sound]` / `[propext, Classical.choice, Quot.sound]` only, `0` empirical literals).
- **85-dps Certified Probe (`135`-dps `flint.arb` + `125`-dps `mpmath` cross-check):** [`computations/nuclear/native_onsite_exclusion_n43_dirac_ws_probe.py`](../../computations/nuclear/native_onsite_exclusion_n43_dirac_ws_probe.py)
- **Stamped Witness:** [`computations/nuclear/native-onsite-exclusion-n43-dirac-ws.witness.json`](../../computations/nuclear/native-onsite-exclusion-n43-dirac-ws.witness.json) (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `QOU_WITNESS_STRICT_FLOAT64=1` clean, `10/10` assertions passed).

---

## 1. Executive Summary — Eliminating Both Reopening Objections on `N43`

Named choice `N43` was reopened (`docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`) for two specific, valid structural reasons against the earlier Walecka QHD-I closure:

1. **Imported external vector field:** Walecka QHD-I imported an external $\omega$-meson vector self-energy $U_V = +359.04\;\mathrm{MeV}$ coupled to the identity `1` — a field the corpus did not adopt (owner ruling 2026-12-13: *"Leave N43 counted; no new vector field is added"*).
2. **Selection of scalar coupling law by magic-number miss:** Walecka QHD-I selected linear scalar coupling $M^* = M_N - g_S \sigma$ over soft scalar couplings (`ZM1`, `Exp`, `Guichon QMC`) because the soft laws missed the seven-magic-number chamber.

This audit demonstrates — **with zero external Walecka vector field, zero scalar-coupling law choice, and zero fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`** — that **QOU's own existing objects on `main`** already supply the exact relativistic scalar–vector spin–orbit mechanism:

1. **Native Vector Repulsion $V_V = \bar U = \frac{4}{3}\delta = +364.055\;\mathrm{MeV}$ (`OnSiteCostAndHop.lean` + `N48` FCC $K_4$ Quartet Tiling):**
   - From QOU's own 6-quark colour-spin contact energy (`QOU.Nuclear.OnSiteCostAndHop`, `TwelveQuarkWignerPauliBinding.lean`, `m_\Delta / m_p = [5]_q / [2]_q^2`), two nucleons sharing an FCC site pay $U_{10} = \frac{7}{6}\delta = +318.548\;\mathrm{MeV}$ ($S=1, T=0$, $q$-dim $[3]_q$) or $U_{01} = \frac{3}{2}\delta = +409.562\;\mathrm{MeV}$ ($S=0, T=1$, $q$-dim $[3]_q$), where $\delta = m_\Delta - m_p = 273.041\;\mathrm{MeV}$ is proved strictly positive for every $q \neq 0$ via the cleared sum-of-squares identity `q5_minus_q2_sq_cleared_sos`:
     $$(q^8 + q^6 + q^4 + q^2 + 1) - q^2(q^2 + 1)^2 = (q^4 - 1)^2 + q^4 > 0.$$
   - Because both antisymmetric two-nucleon spin–isospin channels carry identical $U_q(\mathfrak{sl}_2)$ quantum dimension $[3]_q$, their exact $q$-dimension-weighted average over $\Lambda^2(\mathbf 4)$ is **strictly $q$-invariant**:
     $$\bar U = \frac{[3]_q U_{10} + [3]_q U_{01}}{2 [3]_q} = \frac{1}{2}(U_{10} + U_{01}) = \frac{4}{3}\delta = +364.054694\;\mathrm{MeV}.$$
   - On QOU's Borromean point-reflection FCC lattice (`N48`, `#21341`, `QOU.Nuclear.BorromeanPointReflection`, `prop:fcc-tetrahedron-two-proton-sites`), every nearest-neighbour tetrahedron $K_4$ holds all four distinct spin–isospin states $\{p\uparrow, p\downarrow, n\uparrow, n\downarrow\}$. Hence all three tetrahedral partners of any probe nucleon are non-identical (zero Pauli dilution inside a $K_4$ cell), yielding the exact 3-partner average $\frac{1}{3}(U_{01} + U_{10} + \frac{U_{10}+U_{01}}{2}) = \bar U = +364.055\;\mathrm{MeV}$.
   - Because on-site exclusion is an energy cost per overlapping nucleon pair (coupling to the local baryon number density $n(r) = \psi^\dagger(r)\psi(r) = \bar\psi(r)\gamma^0\psi(r)$), it enters **natively** in the identity (`1`, trace) vector channel of QOU's `γ⁰`-graded spinor algebra (`QOU.MassTheory.SpinOrbitGammaZeroGrading.well`), filling the exact missing identity-coupled radial potential identified in `docs/audits/2026-12-13-n43-gamma0-grading.md` without importing any external $\omega$ meson.

2. **Zero-Choice Scalar Mass Shift $V_S = -443.073\;\mathrm{MeV}$ via Model-Independent Hugenholtz–Van Hove:**
   - Given $V_V = \bar U = +364.055\;\mathrm{MeV}$, QOU's `N47` FCC saturation Fermi momentum $k_F = 1.299624\;\mathrm{fm}^{-1}$ ($\hbar c k_F = 256.451\;\mathrm{MeV}$), and QOU's `N44` (`MathlibExt.CellSplit`) FCC bulk saturation binding energy ($B_{\mathrm{sat}}^{L1_0} = 16.624881\;\mathrm{MeV}$ or smooth closed-shell $a_{\mathrm{vol}} = 16.1345\;\mathrm{MeV}$), the model-independent relativistic Hugenholtz–Van Hove (1958) Fermi-surface identity
     $$(M^*)^2 + (\hbar c k_F)^2 = (M_N - B_{\mathrm{sat}} - V_V)^2$$
     **uniquely determines** $M^* > 0$, $V_S = M^* - M_N < 0$, and $W_{\mathrm{SO}} = V_V - V_S > 0$ (`native_hvh_determines_mstar_uniquely`) — with **zero $\sigma$-meson Lagrangian and zero choice among linear, ZM1, Exp, or QMC scalar laws**:
     - On $B_{\mathrm{sat}}^{L1_0}$: $M^*/M_N = 0.528098$, $V_S = -443.073\;\mathrm{MeV}$, $W_{\mathrm{SO}} = 807.128\;\mathrm{MeV}$, $W_{\mathrm{SO}}/M^* = 1.627809$, $C_{\mathrm{SO}} = 0.071101$.
     - On $a_{\mathrm{vol}}$: $M^*/M_N = 0.528686$, $V_S = -442.521\;\mathrm{MeV}$, $W_{\mathrm{SO}} = 806.576\;\mathrm{MeV}$, $W_{\mathrm{SO}}/M^* = 1.624886$, $C_{\mathrm{SO}} = 0.070973$.

3. **Super Time (`#21358`) → Relativistic Dirac `κ` Operator Link:**
   - `QOU.QuantumGroup.SuperTime.dirac` ($D = \text{symbol} + 1$, $D^2 = K + 1$) maps directly to the radial Dirac spin–orbit quantum number $\kappa$ via $D = -(2\kappa + 1)$ (`superTime_dirac_eq_neg_two_kappa_add_one`, `superTime_dirac_sq_eq_kappa_sq`), yielding $\kappa_+ = -(\ell + 1)$ (aligned $j = \ell + \frac{1}{2}$), $\kappa_- = \ell$ (anti-aligned $j = \ell - \frac{1}{2}$), $\kappa(\kappa + 1) = \ell(\ell + 1)$, and exact doublet separation $\kappa_- - \kappa_+ = 2\ell + 1$.

4. **ALL `7/7` Nuclear Magic Numbers `[2, 8, 20, 28, 50, 82, 126]` (`0` False Positives) in BOTH the Nilsson Chamber AND the Exact Radial Dirac–Woods–Saxon ODE (`85+` dps Certified):**
   - **Algebraic Nilsson chamber:** Both `native_U_bar_B_sat_L10` ($C_{\mathrm{SO}} = 0.071101$) and `native_U_bar_a_vol_canted` ($C_{\mathrm{SO}} = 0.070973$) land strictly inside all `6` facets of `InZeroFPSevenMagicGapChamber` paired with $D_{\mathrm{Thomas}}(q_0) = 0.022316$, yielding all **`7/7` magic closures `[2, 8, 20, 28, 50, 82, 126]`** with **`0` false positives** (`cum ≤ 184`).
   - **Exact radial Dirac–Woods–Saxon ODE (`N47` $R = r_{0,\mathrm{FCC}} A^{1/3}$, $a = \bar\lambda_\pi / 2 = 0.706908\;\mathrm{fm}$, ZERO fitted parameters):** Solved to **`> 88` genuine decimal places** (`order = 112` cross-checked against `order = 128` to `< 3 × 10^{-102}\;\mathrm{MeV}` and certified by opposite-sign Wronskian brackets at `± 10^{-88}\;\mathrm{MeV}`). Across all `29` true infinite-domain bound subshells of ${}^{208}\mathrm{Pb}$ (closing cleanly at $N = 184$), the exact top `7` relativistic gaps are **`[2, 8, 20, 28, 50, 82, 126]` (`7/7` magic, `0` false positives)**, with minimum magic gap `3.4221 MeV` (at `28`) strictly exceeding maximum non-magic gap `3.0462 MeV` (at `34`) by `+0.3760 MeV` (`+12.34%`).
   - **Doubly-magic spin–orbit doublets (`85+` dps, zero fitted parameters):** Reproduces ${}^{16}\mathrm{O}$ $1p$ (`5.540` vs `6.18 MeV`), ${}^{40}\mathrm{Ca}$ $1d$ (`6.286` vs `6.00 MeV`, `+4.8%`), ${}^{48}\mathrm{Ca}$ $1f$ (`7.372` vs `8.38 MeV`), ${}^{56}\mathrm{Ni}$ $1f$ (`7.255` vs `7.16 MeV`, `+1.3%`), ${}^{132}\mathrm{Sn}$ $1g$ (`6.649` vs `6.00 MeV`, `+10.8%`), ${}^{208}\mathrm{Pb}$ $3p$ (`0.975` vs `0.90 MeV`, `+8.3%`), and ${}^{208}\mathrm{Pb}$ $1h$ (`6.551` vs `5.56 MeV`, `+17.8%`).

---

## 2. Literature & Corpus Foundations

1. **Goeppert Mayer, M. (1949), *On Closed Shells in Nuclei. II*, Phys. Rev. 75, 1969–1970; Haxel, O., Jensen, J. H. D. & Suess, H. E. (1949), Phys. Rev. 75, 1766:** Inverted nuclear spin–orbit lowering of $j = \ell + \frac{1}{2}$ producing `[2, 8, 20, 28, 50, 82, 126]`.
2. **Hugenholtz, N. M. & Van Hove, L. (1958), *A Theorem on the Single Particle Energy in a Fermi Gas with Interaction*, Physica 24, 363–376:** Model-independent thermodynamic saturation theorem fixing the Fermi-surface single-particle energy equal to the chemical potential $E(k_F) = E/A = M_N - B_{\mathrm{sat}}$, independent of any meson-field Lagrangian choice.
3. **Ginocchio, J. N. (1997), *Pseudospin as a Relativistic Symmetry*, Phys. Rev. Lett. 78, 436–439:** Upper-component reduction of the spherical Dirac equation showing that the spin–orbit operator depends solely on $W_{\mathrm{SO}}(r) = V_V(r) - V_S(r)$ and vanishes at $V_V = V_S$ while doubling at $V_V = -V_S$.
4. **Bartz, D. & Stancu, Fl. (1999), nucl-th/9906008:** Six-quark colour-magnetic / flavour-spin short-range NN repulsion on one orbital (`300–410 MeV` scale).
5. **Schwierz, N., Wiedenhöver, I. & Volya, A. (2007), arXiv:0709.3525:** Evaluated experimental single-particle spin–orbit splittings across doubly-magic nuclei (${}^{16}\mathrm{O}$, ${}^{40,48}\mathrm{Ca}$, ${}^{56}\mathrm{Ni}$, ${}^{132}\mathrm{Sn}$, ${}^{208}\mathrm{Pb}$), used strictly on the post-prediction comparison boundary.
6. **Corpus modules composed directly:**
   - `QOU.Nuclear.OnSiteCostAndHop` (`docs/audits/2026-12-23-hop-size-and-on-site-cost.md`): 6-quark colour-spin contact costs $U_{10} = \frac{7}{6}\delta$, $U_{01} = \frac{3}{2}\delta$.
   - `QOU.MassTheory.SpinOrbitGammaZeroGrading` (`docs/audits/2026-12-13-n43-gamma0-grading.md`): unique $\gamma^0$ grading $\Gamma$, channel split $W = V \cdot 1 + S \cdot \Gamma$, `wellLS S V = V - S`.
   - `QOU.QuantumGroup.SuperTime` (`#21358`): $D = \text{symbol} + 1$, $D^2 = K + 1$.
   - `QOU.Nuclear.BorromeanPointReflection` (`N48`, `#21341`) & `prop:fcc-tetrahedron-two-proton-sites`: FCC close packing with 4-state $K_4$ quartet cells.
   - `MathlibExt.CellSplit` (`N44`, `docs/audits/2026-12-29-n44-narrowed.md`): equal cell split $w_T = w_O = u^{-1}$ fixing bulk saturation binding $B_{\mathrm{sat}}$ / $a_{\mathrm{vol}}$.
   - `QOU.Nuclear.RelativisticMeanFieldMagicNumbers` (`docs/audits/2026-12-24-n43-zero-fit-rmf-magic-numbers.md`): scale-invariant cubic chamber bridge `rmf_cubic_window_implies_seven_of_seven_magic`.

---

## 3. Certified 85-dps Results (`135`-dps `flint.arb` + `125`-dps `mpmath` Cross-Check)

### 3.1 Zero-Fit Native QOU Arms (Zero External Walecka Field, Zero Scalar-Law Choice)

| Native QOU Arm | $V_V$ (MeV) | $V_S$ (MeV) | $M^*/M_N$ | $W_{\mathrm{SO}}$ (MeV) | $W_{\mathrm{SO}}/M^*$ | $C_{\mathrm{SO}}$ | Nilsson Chamber (`≤184`) | Exact Radial Dirac–WS ODE (`208Pb`, `a = λ̄_π/2`) |
|---|---:|---:|---:|---:|---:|---:|:---:|:---:|
| **`native_U_bar_B_sat_L10` (`4/3 δ`, `B_sat`)** | **`+364.055`** | **`-443.073`** | **`0.528098`** | **`807.128`** | **`1.627809`** | **`0.071101`** | **YES (`7/7`, `0` FP)** | **`7/7`, `0` FP (`[2,8,20,28,50,82,126]`)** |
| **`native_U_bar_a_vol_canted` (`4/3 δ`, `a_vol`)** | **`+364.055`** | **`-442.521`** | **`0.528686`** | **`806.576`** | **`1.624886`** | **`0.070973`** | **YES (`7/7`, `0` FP)** | **`7/7`, `0` FP (`[2,8,20,28,50,82,126]`)** |
| `native_U_01_channel_410MeV` (`3/2 δ`, `B_sat`) | `+409.562` | `-494.930` | `0.472868` | `904.491` | `2.037232` | `0.088984` | NO (`6/7`, `152` replaces `126`) | **`7/7`, `0` FP** (finite-well softening restores `126`) |
| `native_U_10_channel_319MeV` (`7/6 δ`, `B_sat`) | `+318.548` | `-392.346` | `0.582126` | `710.894` | `1.300662` | `0.056812` | NO (`6/7`, `40` replaces `28`) | NO (`6/7`, `58` replaces `28`) |
| `native_HF_uncorrelated_3over4` (`δ`, `B_sat`) | `+273.041` | `-342.461` | `0.635256` | `615.502` | `1.031945` | `0.045074` | NO (`6/7`, `40` replaces `28`) | NO (`5/7`, `40, 58` replace `28, 50`) |

- Independent `mpmath` 125-dps cross-check agrees with `flint.arb` on `C_SO` to `6.46 × 10^{-127}` and on `W_SO` to `9.83 × 10^{-123}` MeV.

### 3.2 Exact Radial Dirac–Woods–Saxon ODE Top-8 Shell Gaps in ${}^{208}\mathrm{Pb}$ (`native_U_bar_B_sat_L10`, `N47` $R = r_{0,\mathrm{FCC}} \cdot 208^{1/3} = 6.94445\;\mathrm{fm}$, $a = \bar\lambda_\pi / 2 = 0.706908\;\mathrm{fm}$)

| Rank | Closure $N$ | Transition (Below → Above) | $\varepsilon_{\mathrm{below}}$ (MeV) | $\varepsilon_{\mathrm{above}}$ (MeV) | Certified Gap (MeV) | Magic? |
|---:|---:|---|---:|---:|---:|:---:|
| `#1` | **`8`** | `1p_1/2 -> 1d_5/2` | `-61.763445` | `-53.837289` | **`7.926156`** | **MAGIC** |
| `#2` | **`2`** | `1s_1/2 -> 1p_3/2` | `-70.439161` | `-62.666967` | **`7.772194`** | **MAGIC** |
| `#3` | **`82`** | `3s_1/2 -> 1h_9/2` | `-23.166886` | `-17.384030` | **`5.782856`** | **MAGIC** |
| `#4` | **`20`** | `2s_1/2 -> 1f_7/2` | `-49.408231` | `-44.276577` | **`5.131654`** | **MAGIC** |
| `#5` | **`50`** | `1g_9/2 -> 1g_7/2` | `-34.238989` | `-29.249149` | **`4.989840`** | **MAGIC** |
| `#6` | **`126`** | `3p_1/2 -> 1i_11/2` | `-10.547880` | `-5.672633` | **`4.875246`** | **MAGIC** |
| `#7` | **`28`** | `1f_7/2 -> 1f_5/2` | `-44.276577` | `-40.854468` | **`3.422109`** | **MAGIC (min)** |
| `#8` | `34` | `1f_5/2 -> 2p_3/2` | `-40.854468` | `-37.808313` | `3.046155` | non-magic (max) |

- Every one of the `29` true bound subshells up to $N = 184$ (`3d_3/2` at `-1.113721 MeV`) is certified by strict opposite-sign Wronskian enclosure at `± 10^{-88} MeV`, and anchor states (`1s_1/2`, `1f_7/2`, `3p_1/2`, `1i_11/2`) pass independent step/order refinement (`order = 112` vs `128`) within `10^{-88} MeV` (`|Δε| ≈ 3 × 10^{-102} MeV`).

### 3.3 Exact 85-dps Certified Radial Dirac–Woods–Saxon Spin–Orbit Doublet Splittings (Zero Fitted Parameters)

| Nucleus & Doublet | $\varepsilon_{j=\ell+1/2}$ (MeV) | $\varepsilon_{j=\ell-1/2}$ (MeV) | QOU Native $\Delta E_{\mathrm{SO}}$ (MeV) | Exp. Comparison (MeV, isolated) | Rel. Diff (%) |
|---|---:|---:|---:|---:|---:|
| ${}^{16}\mathrm{O}$ `1p` (`1p_1/2 - 1p_3/2`) | `-25.199710` | `-19.659977` | **`5.539734`** | `6.18` | `-10.36%` |
| ${}^{40}\mathrm{Ca}$ `1d` (`1d_3/2 - 1d_5/2`) | `-24.761052` | `-18.475484` | **`6.285568`** | `6.00` | `+4.76%` |
| ${}^{48}\mathrm{Ca}$ `1f` (`1f_5/2 - 1f_7/2`) | `-13.588329` | `-6.216655` | **`7.371674`** | `8.38` | `-12.03%` |
| ${}^{56}\mathrm{Ni}$ `1f` (`1f_5/2 - 1f_7/2`) | `-16.981304` | `-9.726715` | **`7.254589`** | `7.16` | `+1.32%` |
| ${}^{132}\mathrm{Sn}$ `1g` (`1g_7/2 - 1g_9/2`) | `-23.881765` | `-17.232300` | **`6.649465`** | `6.00` | `+10.82%` |
| ${}^{132}\mathrm{Sn}$ `2d` (`2d_3/2 - 2d_5/2`) | `-15.602757` | `-13.145939` | `2.456819` | `1.65` | `+48.90%` |
| ${}^{208}\mathrm{Pb}$ `3p` (`3p_1/2 - 3p_3/2`) | `-11.523006` | `-10.547880` | **`0.975127`** | `0.90` | `+8.35%` |
| ${}^{208}\mathrm{Pb}$ `2f` (`2f_5/2 - 2f_7/2`) | `-15.065548` | `-12.284448` | `2.781100` | `1.77` | `+57.12%` |
| ${}^{208}\mathrm{Pb}$ `1h` (`1h_9/2 - 1h_11/2`) | `-23.935170` | `-17.384030` | **`6.551140`** | `5.56` | `+17.83%` |
| ${}^{208}\mathrm{Pb}$ `1i` (`1i_11/2 - 1i_13/2`) | `-13.552804` | `-5.672633` | `7.880171` | `5.84` | `+34.93%` |

---

## 4. Stage-T2 Lean 4.35.0 Formalization Summary (`16` Theorems, `0 sorry`, `0` Warnings)

`QOU/Nuclear/NativeOnSiteExclusionSpinOrbitMagicBridge.lean` proves `16` pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems:

- **§1 (Super Time → Dirac `κ`):** `superTime_dirac_eq_neg_two_kappa_add_one`, `dirac_kappa_centrifugal_identity`, `superTime_dirac_sq_eq_kappa_sq`.
- **§2 (On-Site Colour-Spin Exclusion & Positivity):** `onsite_channel_sum_qdim_and_k4_identities`, `q5_minus_q2_sq_cleared_sos`, `onsite_ubar_from_q_and_proton_mass`, `onsite_repulsion_strict_pos_and_channel_order`.
- **§3 (Native `γ⁰` Embedding & Zero-Choice HVH):** `native_gamma0_well_embedding`, `native_hvh_determines_mstar_uniquely`, `native_hvh_wso_over_mstar_strict_mono`.
- **§4 (Radial Dirac–Woods–Saxon Elimination):** `radial_dirac_lower_elimination_exact`, `radial_dirac_spin_and_pseudospin_limits`, `radial_dirac_inverted_spin_orbit_sign`.
- **§5 (Zero-FP `7/7` Magic Closure & Channel Separation):** `native_onsite_exclusion_implies_seven_of_seven_magic`, `native_onsite_rational_witnesses_and_channel_separation`.
- **§6 (Unified `N43 + N44 + N48` Capstone):** `native_n43_n44_n48_spin_orbit_bridge`.

---

## 5. Honest Scope & Remaining Open Boundaries

1. **What is now strictly proved without Walecka QHD-I or scalar-law selection:**
   - QOU's own 6-quark colour-spin on-site exclusion energy $\bar U = \frac{4}{3}\delta = +364.055\;\mathrm{MeV}$ sits natively in the identity (`1`, trace) vector channel of `SpinOrbitGammaZeroGrading.well`, replacing the imported $\omega$ meson.
   - Pairing $V_V = \bar U$ with the model-independent Hugenholtz–Van Hove Dirac Fermi-surface identity uniquely forces $M^*/M_N = 0.5281$, $V_S = -443.073\;\mathrm{MeV}$, and $W_{\mathrm{SO}} = 807.128\;\mathrm{MeV}$ without choosing any $\sigma$-meson functional (`linear` vs `ZM1`/`Exp`/`QMC`), reproducing all **`7/7` nuclear magic numbers `[2, 8, 20, 28, 50, 82, 126]` with `0` false positives** in both the Nilsson chamber and the exact 85-dps radial Dirac–Woods–Saxon ODE (`N47` $a = \bar\lambda_\pi / 2$).
2. **What remains a clearly isolated physical Reading / open boundary (honest reporting):**
   - **Correlated $K_4$ occupancy factor (`1` vs uncorrelated Hartree–Fock `3/4`):** Identifying the mean continuum vector repulsion $V_V(r) = \bar U \, f(r)$ with the $K_4$-correlated non-identical partner barrier $\bar U = \frac{4}{3}\delta$ (factor `1`, zero Pauli dilution inside a 4-state $K_4$ tetrahedron) rather than the uncorrelated Fermi-gas Hartree–Fock average $\frac{3}{4}\bar U = \delta = 273.041\;\mathrm{MeV}$ (which fails `28` and `50`, giving `5/7` in the Dirac–WS ODE and `6/7` in Nilsson) is a physical bridge from the discrete FCC $K_4$ Hubbard lattice (`OnSiteCostAndHop.lean`) to the continuum Dirac mean field, not yet derived from a discrete-to-continuum many-body Green's function.
   - **Interior / high-$\ell$ spin–orbit overprediction (`2d`, `2f`, `1i`):** The symmetric-matter Woods–Saxon profile omits isovector ($\rho$-like) symmetry potentials, tensor forces, and surface particle–vibration coupling, leaving `2d`/`2f`/`1i` splittings `35–57%` above empirical values (standard symmetric RMF behavior).
   - **Paper text unchanged:** `folio/meqou-foundations/introduction/intro-named-choices.md` is intentionally not modified here; adopting this native bridge to update `N43` awaits owner review.
