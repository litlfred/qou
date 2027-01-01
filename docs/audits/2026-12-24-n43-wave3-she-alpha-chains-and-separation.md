# Zero-Fit `N43` Wave-3 Audit: Two-Nucleon Separation Energies ($S_{2n}, S_{2p}$), Magic Shell-Gap Jumps ($\Delta_{2n}$), Superheavy Alpha-Decay Chains (Fl/Mc/Lv/Ts/Og), & the $N = 184$ Island of Stability (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-24
- **Track:** Nuclear Structure & Superheavy Stability (`N43` Wave-3, zero fitted parameters)
- **Lean Module:** [`folio/quantum-observable-universe/lean/QOU/Nuclear/SuperheavyAlphaChainsAndSeparation.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/SuperheavyAlphaChainsAndSeparation.lean) (26 pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems; `0 ℝ/ℂ`, `0 [Field]`, `0 Classical`, `0 sorry`, `0` custom axioms)
- **Certified Probe & Witness:**
  - [`computations/nuclear/she_alpha_chains_and_separation_probe.py`](../../computations/nuclear/she_alpha_chains_and_separation_probe.py)
  - [`computations/nuclear/she-alpha-chains-and-separation.witness.json`](../../computations/nuclear/she-alpha-chains-and-separation.witness.json) (`105`-dps `python-flint` Arb + `95`-dps `mpmath` → `85`-dps output, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `15/15` assertions passing)

---

## 1. Executive Summary & Zero-Fit Protocol

This Wave-3 audit tests QOU's strictly zero-fit nuclear framework across **differential nuclear binding observables** — two-nucleon separation energies ($S_{2n}, S_{2p}$), magic two-neutron shell-gap drops ($\Delta_{2n}$), experimental superheavy alpha-decay chains ($Z = 114\text{--}118$: Fl, Mc, Lv, Ts, Og), and zero-fit $N = 184$ island-of-stability predictions ($Z = 114, 120, 126$) — by combining **only** previously derived, merged zero-fit QOU components with **zero new fitted parameters** (`fitted_parameters = 0`, `selected = "none"`):

1. **Smooth Closed-$T_d$ FCC Canted-Isovector + Casimir-$Y$ + Weyl Kinetic + QHD-I RMF Strutinsky–Nilsson PN3 Binding Engine** (merged PR `#18925`, `canted_isovector_rmf_2548_binding_collapse_probe.py`):
   - `a_vol_armc_inf = 16.134511 MeV`, `M*/M_N = 0.537692`, `W_SO = 790.5945 MeV`, `C_SO^QHD1 = 0.067044`, `C_SO^N43 = 0.068356`, `D_Thomas(q_0) = 0.022316`, `hw_bm_pref = 43.226636 MeV`, `r_0^FCC = 1.172060 fm`.
   - Independent `105`-dps `python-flint` Arb ball enclosure of the Walecka QHD-I saturation solution agrees with `95`-dps `mpmath` to `< 1.4e-94` (`< 1e-80`).
2. **45-Subshell (`N_osc = 0..8`, `cum = 330`) BCS Pair-Condensation Preformation `S_α^{BCS}`** (extending merged PR `#18911`'s 30-subshell solver to cover `N = 186`, with QOU Kramers pairing `(3/2) w_tet(q_0) = 5.926687 MeV / sqrt(A)` and **zero** hardcoded `1/20` magic overrides).
3. **Fröman Prolate WKB Alpha Half-Life Evaluator** (`froman_prolate_wkb_half_life`, using QOU's zero-fit PN3 daughter quadrupole deformation $\beta_2$ and $r_0^{\mathrm{FCC}}$).

---

## 2. Full AME2020 Two-Nucleon Separation Energies ($S_{2n}, S_{2p}$)

| Cohort & Observable | Pairs $n$ | `arm5_qhd1_rmf` Med $|e|$ (MeV) | `arm5_qhd1_rmf` RMS (MeV) | `arm5_qhd1_rmf` Med Rel ($>1\,$MeV) | `arm5_n43_rmf` Med $|e|$ (MeV) | `arm5_n43_rmf` Med Rel |
|---|---:|---:|---:|---:|---:|---:|
| **Measured AME2020 $S_{2n}$** | **2,300** | **0.5131** | 1.3040 | **3.296%** | 0.5304 | 3.357% |
| **Measured AME2020 $S_{2p}$** | **2,211** | **0.6695** | 1.4915 | **5.944%** | **0.6637** | **5.837%** |

Across all `2,300` measured two-neutron and `2,211` measured two-proton separation energies in AME2020 (`A = 2..270`), QOU achieves **~0.51 MeV (`3.3%`)** median accuracy on $S_{2n}$ and **~0.67 MeV (`5.8–5.9%`)** median accuracy on $S_{2p}$ with zero fitted nuclear parameters and near-zero signed bias (`-0.14 MeV` on $S_{2n}$, `+0.16 MeV` on $S_{2p}$).

---

## 3. Magic Two-Neutron Shell-Gap Drops $\Delta_{2n}(Z, N_m)$ at $N = 28, 50, 82, 126$

By Stage-T2 theorem `twoNeutronShellGap_eq_neg_second_diff`, $\Delta_{2n}(Z, N_m) = S_{2n}(Z, N_m) - S_{2n}(Z, N_m + 2) = 2 B(Z, N_m) - B(Z, N_m - 2) - B(Z, N_m + 2)$. Affine liquid-drop terms vanish identically (`twoNeutronShellGap_affine_vanishes`), leaving only the small smooth symmetry curvature (`~ 8 a_sym / A`, `twoNeutronShellGap_quadratic_symmetry`) plus the positive Strutinsky shell-peak curvature (`twoNeutronShellGap_pos_and_excess_of_peak`).

| Nuclide | $(Z, N_m)$ | Smooth Baseline (MeV) | Shell Excess (MeV) | QOU `qhd1` $\Delta_{2n}$ (MeV) | QOU `n43` $\Delta_{2n}$ (MeV) | AME2020 $\Delta_{2n}$ (MeV) | `qhd1` Err (MeV) | `n43` Err (MeV) |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| $^{48}\text{Ca}$ | $(20, 28)$ | 2.340 | +4.273 | 6.613 | 6.699 | 5.721 | +0.892 | +0.978 |
| $^{56}\text{Ni}$ | $(28, 28)$ | 4.580 | +2.419 | 6.999 | 7.353 | 8.308 | -1.309 | -0.955 |
| $^{78}\text{Ni}$ | $(28, 50)$ | 1.132 | +5.757 | 6.888 | 6.957 | 4.400 | +2.488 | +2.557 |
| $^{88}\text{Sr}$ | $(38, 50)$ | 1.494 | +4.940 | 6.434 | 6.489 | 5.369 | +1.064 | +1.120 |
| $^{90}\text{Zr}$ | $(40, 50)$ | 1.553 | +6.366 | 7.919 | 7.974 | 5.457 | +2.462 | +2.517 |
| $^{132}\text{Sn}$ | $(50, 82)$ | 0.795 | +7.411 | 8.205 | 8.256 | 6.527 | +1.678 | +1.729 |
| $^{138}\text{Ba}$ | $(56, 82)$ | 0.884 | +7.187 | 8.071 | 8.173 | 4.369 | +3.703 | +3.804 |
| $^{140}\text{Ce}$ | $(58, 82)$ | 0.912 | +5.357 | 6.269 | 6.327 | 4.050 | +2.219 | +2.278 |
| **$^{208}\text{Pb}$** | **$(82, 126)$** | 0.576 | +4.508 | **5.084** | **4.970** | **4.983** | **+0.101** | **-0.014** |
| **$^{210}\text{Po}$** | **$(84, 126)$** | 0.590 | +3.528 | **4.118** | **4.000** | **4.068** | **+0.051** | **-0.068** |

**Key Observations:**
- All `10/10` benchmark magic closures exhibit strongly positive shell-peak excess over the smooth baseline (`+2.4` to `+7.4 MeV`).
- At the benchmark heavy doubly-magic shell $N = 126$, zero-fit QOU hits $^{208}\text{Pb}$ to **`+0.101 MeV`** (`qhd1`) / **`-0.014 MeV` (`0.27%`, `n43`)** and $^{210}\text{Po}$ to **`+0.051 MeV`** (`qhd1`) / **`-0.068 MeV`** (`n43`).
- At $N = 50, 82$, the pure spherical harmonic-oscillator Strutinsky amplitude slightly overpredicts $\Delta_{2n}$ by `1.1–3.7 MeV` (an honest, recorded limitation of the zero-fit Nilsson spectrum without Woods–Saxon finite-well continuum softening).

---

## 4. Experimental Superheavy Alpha-Decay Chains ($Z = 114\text{--}118$: Fl, Mc, Lv, Ts, Og)

### 4.1 Single-Step $Q_\alpha$ and 45-Subshell BCS + Fröman WKB Half-Lives (`arm5_qhd1_rmf`)

| Emitter | $(Z, N)$ | Chain | $Q_\alpha^{\mathrm{pred}}$ (MeV) | $Q_\alpha^{\mathrm{AME}}$ (MeV) | $\Delta Q_\alpha$ (MeV) | $S_\alpha^{\mathrm{BCS}}$ | $\log_{10} T_{1/2}^{\mathrm{exp}}$ (s) | $\log_{10} T_{1/2}^{\mathrm{BCS}}(Q_{\mathrm{AME}})$ | $\Delta\text{dex}(Q_{\mathrm{AME}})$ | $\log_{10} T_{1/2}^{\mathrm{BCS}}(Q_{\mathrm{pred}})$ |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $^{286}\text{Fl}$ | $(114, 172)$ | $^{294}\text{Og}$ | 10.890 | 10.376 | +0.514 | 0.745 | -0.89 | -1.39 | -0.50 | -2.70 |
| $^{288}\text{Fl}$ | $(114, 174)$ | $^{292}\text{Lv}$ | 10.239 | 10.188 | **+0.051** | 0.972 | -0.19 | -1.03 | -0.84 | -1.17 |
| $^{289}\text{Fl}$ | $(114, 175)$ | $^{293}\text{Lv}$ | 10.255 | 9.960 | +0.296 | 0.933 | +0.32 | -0.39 | -0.71 | -1.21 |
| $^{288}\text{Mc}$ | $(115, 173)$ | $^{288}\text{Mc}$ | 10.765 | 10.548 | +0.217 | 0.927 | -0.75 | -1.63 | -0.88 | -2.19 |
| $^{289}\text{Mc}$ | $(115, 174)$ | $^{293}\text{Ts}$ | 10.451 | 10.301 | +0.150 | 0.993 | -0.39 | -1.02 | -0.64 | -1.43 |
| $^{290}\text{Mc}$ | $(115, 175)$ | $^{294}\text{Ts}$ | 10.606 | 10.354 | +0.252 | 0.954 | -0.08 | -1.15 | -1.08 | -1.82 |
| $^{290}\text{Lv}$ | $(116, 174)$ | $^{294}\text{Og}$ | 10.898 | 10.970 | **-0.072** | 0.878 | -2.05 | -2.38 | **-0.33** | **-2.20** |
| $^{292}\text{Lv}$ | $(116, 176)$ | $^{292}\text{Lv}$ | 11.195 | 10.776 | +0.419 | 0.720 | -1.80 | -1.84 | **-0.04** | -2.87 |
| $^{293}\text{Lv}$ | $(116, 177)$ | $^{293}\text{Lv}$ | 10.926 | 10.834 | **+0.092** | 0.525 | -1.15 | -1.86 | -0.71 | -2.09 |
| $^{293}\text{Ts}$ | $(117, 176)$ | $^{293}\text{Ts}$ | 11.384 | 11.476 | **-0.092** | 0.528 | -1.60 | -3.10 | -1.50 | -2.89 |
| $^{294}\text{Ts}$ | $(117, 177)$ | $^{294}\text{Ts}$ | 11.096 | 11.238 | -0.141 | 0.385 | -1.15 | -2.42 | -1.26 | -2.08 |
| $^{294}\text{Og}$ | $(118, 176)$ | $^{294}\text{Og}$ | 11.491 | 11.870 | -0.379 | 0.446 | -3.15 | -3.63 | **-0.48** | **-2.77** |

- **12-emitter Fl/Mc/Lv/Ts/Og $Q_\alpha$ median absolute error:** **`0.1835 MeV` (`1.76%`)** on `arm5_qhd1_rmf` and **`0.1960 MeV` (`1.93%`)** on `arm5_n43_rmf`!
- **Even–even SHE (5 emitters: $^{286,288}\text{Fl}, ^{290,292}\text{Lv}, ^{294}\text{Og}$) BCS+WKB half-life median scatter at $Q_{\mathrm{AME}}$:** **`0.475 dex`** (`qhd1`) / **`0.452 dex`** (`n43`), with $^{292}\text{Lv}$ at **`-0.04 dex`** and $^{294}\text{Og}$ at **`-0.48 dex`**. Odd-$A$/odd–odd emitters (`Mc`, `Ts`, $^{289}\text{Fl}$, $^{293}\text{Lv}$) sit systematically `0.6–1.5 dex` faster than experiment as expected from zero-fit unhindered WKB (no empirical odd-nucleon hindrance parameter added).

### 4.2 Multi-Step Alpha-Chain $Q_\alpha$ Telescoping (`alphaChainTotalQ_telescope`)

| Decay Chain | Steps | $\sum Q_\alpha^{\mathrm{pred}}$ (`qhd1`, MeV) | $\sum Q_\alpha^{\mathrm{pred}}$ (`n43`, MeV) | $\sum Q_\alpha^{\mathrm{AME}}$ (MeV) | `qhd1` Err (%) |
|---|---:|---:|---:|---:|---:|
| **$^{294}\text{Og} \to {}^{282}\text{Cn}$** | $3\alpha$ | **33.278** | 33.118 | **33.215** | **+0.190%** |
| **$^{288}\text{Mc} \to {}^{272}\text{Bh}$** | $4\alpha$ | **41.303** | 41.468 | **41.183** | **+0.293%** |
| $^{292}\text{Lv} \to {}^{284}\text{Cn}$ | $2\alpha$ | 21.434 | **21.123** | 20.963 | +2.244% (`n43`: +0.763%) |
| $^{294}\text{Ts} \to {}^{282}\text{Rg}$ | $3\alpha$ | 32.184 | 32.174 | 31.367 | +2.603% |
| $^{293}\text{Ts} \to {}^{281}\text{Rg}$ | $3\alpha$ | 32.645 | 32.619 | 31.781 | +2.719% |
| $^{293}\text{Lv} \to {}^{281}\text{Ds}$ | $3\alpha$ | 31.544 | 31.585 | 30.184 | +4.505% |

---

## 5. Zero-Fit $N = 184$ Island of Stability Predictions ($Z = 114\text{--}126$, `arm5_qhd1_rmf`)

| Nuclide | $(Z, N)$ | $S_{2n}$ (MeV) | $\Delta_{2n}(184)$ (MeV) | $\Delta_{2p}(Z)$ (MeV) | $Q_\alpha(184)$ (MeV) | $Q_\alpha(186)$ (MeV) | $Q_\alpha$ Jump | $S_\alpha^{\mathrm{BCS}}$ | $\log_{10} T_{1/2}(184)$ (s) | $\log_{10} T_{1/2}(186)$ (s) |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **$^{298}\text{Fl}$** | $(114, 184)$ | 11.052 | 0.570 | 1.161 | **9.465** | 9.282 | -0.183 | 0.819 | **+1.00** (`~10 s`) | +1.75 |
| $^{300}\text{Lv}$ | $(116, 184)$ | 11.555 | 0.471 | 1.117 | 9.873 | 9.841 | -0.032 | 0.741 | +0.49 (`~3.1 s`) | +0.76 |
| $^{302}\text{Og}$ | $(118, 184)$ | 12.142 | 0.520 | 1.040 | 10.487 | 10.419 | -0.068 | 0.457 | -0.38 (`~0.42 s`) | -0.02 |
| **$^{304}[120]$** | $(120, 184)$ | 12.775 | 0.501 | 3.034 | **10.939** | 10.808 | -0.131 | 0.813 | **-1.20** (`~63 ms`) | -0.68 |
| $^{306}[122]$ | $(122, 184)$ | 13.272 | 0.397 | 0.638 | 13.341 | 13.241 | -0.100 | 0.719 | -5.88 (`~1.3 µs`) | -5.51 |
| $^{308}[124]$ | $(124, 184)$ | 13.695 | 0.562 | 1.265 | 13.482 | 13.621 | +0.139 | 0.775 | -5.66 (`~2.2 µs`) | -5.74 |
| **$^{310}[126]$** | $(126, 184)$ | 14.372 | **1.329** | **5.467** | **14.324** | **14.977** | **+0.653** | **0.119** | **-5.87** (`~1.3 µs`) | -6.78 |

**Physical Interpretation (Transparent & Honest):**
1. **Strongest Spherical Proton Shell Closure at $Z = 126$:** $\Delta_{2p}(Z = 126, N = 184) = \mathbf{5.467\text{ MeV}}$ (`n43`: `5.367 MeV`), dominating both $Z = 120$ (`3.034 MeV`) and $Z = 114$ (`1.161 MeV`), consistent with Wave-2 (`#18936`). At $(Z = 126, N = 184)$, QOU predicts both a clean positive neutron-crossing $Q_\alpha$ surge (`+0.653 MeV`, `alphaQValue_neutron_magic_crossing_surge`) and strong closed-shell BCS pair suppression (`S_α^{BCS} = 0.119`, nearly $7\times$ below $^{298}\text{Fl}$), giving $^{310}[126]$ a `+0.91 dex` (`8×`) half-life advantage over $^{312}[126]$.
2. **Coulomb vs. Shell Trade-Off on the $N = 184$ Isotone Line:** Despite $Z = 126$ having the largest proton shell gap, quadratic Coulomb repulsion $Z(Z-1)/A^{1/3}$ raises $Q_\alpha$ from `9.465 MeV` at $^{298}\text{Fl}$ to `10.939 MeV` at $^{304}[120]$ and `14.324 MeV` at $^{310}[126]$. Consequently, **$^{298}\text{Fl}$ ($Z = 114, N = 184$)** has the longest predicted alpha half-life on the $N = 184$ line ($\log_{10} T_{1/2} \approx +1.00$, i.e. `~10 s`, vs `~63 ms` for $^{304}[120]$ and `~1.3 µs` for $^{310}[126]$), matching the superheavy island-of-stability trend across modern microscopic–macroscopic and RMF mass models (Sobiczewski & Litvinov 2014).
3. **Honest Caveat on $N = 184$ Nilsson Strutinsky Depth:** In the pure zero-fit Nilsson spectrum with $D_{\mathrm{Thomas}}(q_0) = 0.022316$, the spherical Strutinsky peak at $N = 184$ is weak (`-0.024 ħω_0` vs `+1.15 ħω_0` at $N = 126$), so for $Z = 114\text{--}120$ the smooth Coulomb slope slightly exceeds the $N = 184$ neutron shell curvature (`Q_α(186) < Q_α(184)` by `0.03–0.18 MeV`), whereas at $Z = 124\text{--}126$ the $N = 184$ closure turns the $Q_\alpha$ crossing jump strictly positive (`+0.14` to `+0.65 MeV`). Incorporating finite-well radial Woods–Saxon softening at $N_{\mathrm{osc}} = 7$ is the natural Wave-4 follow-up.

---

## 6. Stage-T2 Lean Formalization (`QOU.Nuclear.SuperheavyAlphaChainsAndSeparation`)

All **26 theorems** compile cleanly over pure `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ`, `0 [Field]`, `0 Classical`, `0 sorry`, `0` custom axioms):
- **§1 (8 theorems):** Path-independent $Q_\alpha$ separation decompositions (`alphaQValue_eq_sub_twoNeutronSep_twoProtonSep`, `alphaQValue_eq_sub_twoProtonSep_twoNeutronSep`), proton–neutron plaquette symmetry (`separation_plaquette_symmetry`), exact $k$-step alpha-chain telescoping (`alphaChainTotalQ_telescope`), parity-pairing cancellation in $S_{2n}, S_{2p}, Q_\alpha$, and exact mirror Coulomb reduction (`mirror_separation_diff_eq_coulomb`).
- **§2 (6 theorems):** Exact negative second-difference formulas for $\Delta_{2n}$ and $\Delta_{2p}$, affine bulk vanishing, exact quadratic symmetry floor $\Delta_{2n} = 8c$, and additive smooth+shell decomposition.
- **§3 (4 theorems):** Exact neutron- and proton-crossing $Q_\alpha$ jump identities and additive shell-correction isolation (proving exact cancellation of the spectator nucleon species' shell corrections).
- **§4 (8 theorems):** Ordered-ring strict shell-peak positivity (`twoNeutronShellGap_pos_and_excess_of_peak`), magic-crossing $Q_\alpha$ surge (`alphaQValue_neutron_magic_crossing_surge`), cleared Gamow–WKB monotonicity in $Q_\alpha$ and $K \propto Z_d\sqrt{\mu}$, cleared BCS half-life enhancement and magic-gap suppression, and the compound island-of-stability dominance theorem (`superheavy_island_compound_halfLife_dominance`).

---

## 7. Literature References

1. H. Geiger and J. M. Nuttall, *The ranges of the $\alpha$ particles from various radioactive substances and a relation between range and period of transformation*, Phil. Mag. **22** (1911) 613–621.
2. G. Gamow, *Zur Quantentheorie des Atomkernes*, Z. Phys. **51** (1928) 204–212.
3. P. O. Fröman, *Alpha decay of deformed nuclei*, Mat. Fys. Skr. Dan. Vid. Selsk. **1** (1957) No. 3.
4. V. M. Strutinsky, *Shell effects in nuclear masses and deformation energies*, Nucl. Phys. A **95** (1967) 420–442.
5. J. D. Walecka, *A theory of highly condensed matter*, Ann. Phys. (N.Y.) **83** (1974) 491–529.
6. Yu. Ts. Oganessian et al., *Synthesis of the isotopes of elements 118 and 116 in the $^{249}\text{Cf}$ and $^{245}\text{Cm} + {}^{48}\text{Ca}$ fusion reactions*, Phys. Rev. C **74** (2006) 044602; Yu. Ts. Oganessian and V. K. Utyonkova, *Super-heavy element research*, Rep. Prog. Phys. **78** (2015) 036301.
7. A. Sobiczewski and Yu. A. Litvinov, *Accuracy of theoretical descriptions of nuclear masses*, Phys. Rev. C **89** (2014) 024311.
8. M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *The AME 2020 atomic mass evaluation (II). Tables, graphs and references*, Chinese Phys. C **45** (2021) 030003.
9. F. G. Kondev, M. Wang, W. J. Huang, S. Naimi, and G. Audi, *The NUBASE2020 evaluation of nuclear physics properties*, Chinese Phys. C **45** (2021) 030001.
