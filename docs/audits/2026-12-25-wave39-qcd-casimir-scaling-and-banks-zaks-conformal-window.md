# Lean Wave 39 Audit — Zero-Fit $SU(N_c)$ Casimir Scaling ($C_A/C_F = 9/4$), 3NLO MLLA Gluon/Quark Jet Multiplicity Ratio & Caswell–Banks–Zaks Conformal Window

- **Date:** 2026-12-25
- **Branch:** `antigravity/lean-wave39-qcd-casimir-scaling-and-banks-zaks-conformal-window`
- **Lean Module (Stage `T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/QCDCasimirScalingAndBanksZaksWindowBridge.lean` (`14` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint, `TRANS_BOUNDARY_HITS: []`)
- **Producer & Certified Witness:**
  - `computations/standard_model/qcd_casimir_scaling_and_banks_zaks_window_probe.py`
  - `computations/standard_model/qcd-casimir-scaling-and-banks-zaks-window-bridge.witness.json`
- **Anti-Fit Accounting:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`. All experimental and lattice measurements are strictly isolated inside `comparison_boundary_experimental` and never enter any Lean proof or QOU parameter selection.

---

## 1. Formal Algebraic Structure (Stage `T2` Lean 4.24.0)

All 14 theorems in `QCDCasimirScalingAndBanksZaksWindowBridge.lean` are proved over abstract `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`):

1. **`su_nc_casimir_scaling_cleared`**: From `C_A = N_c` and `2 N_c C_F = N_c^2 - 1`, proves `(N_c^2 - 1) C_A = 2 N_c^2 C_F`.
2. **`su_nc_casimir_strict_excess_over_two`**: For every `N_c > 1`, proves `N_c (C_A - 2 C_F) = 1` and strictly `2 C_F < C_A` (exact planar `1/N_c` Casimir excess).
3. **`su3_casimir_nine_fourths_lock`**: At `N_c = 3` (`C_A = 3`, `3 C_F = 4`), proves `4 C_A = 9 C_F` (`C_A/C_F = 9/4`) and `4 (C_A - 2 C_F) = C_F`.
4. **`su_nc_casimir_ratio_strict_anti_monotone`**: Proves `C_A/C_F` is strictly decreasing in `N_c` (`SU(2): 8/3 > SU(3): 9/4 > SU(4): 32/15 > ... > 2`).
5. **`su_nc_beta0_beta1_cleared_identities`**: Derives `3 β_0 = 11 N_c - 2 n_f` and `3 N_c β_1 = 34 N_c^3 - (13 N_c^2 - 3) n_f` directly from `(C_A, C_F, T_F)`.
6. **`general_nc_banks_zaks_window_nonempty`**: Proves `11 N_c (13 N_c^2 - 3) - 68 N_c^3 = 3 N_c (25 N_c^2 - 11) > 0` for all `N_c ≥ 1`, establishing universal non-emptiness of the Caswell–Banks–Zaks conformal window (`n_f^{BZ}(N_c) < n_f^{AF}(N_c)`).
7. **`su3_beta_trichotomy_confinement` (`0 ≤ n_f ≤ 8`)**, **`su3_beta_trichotomy_banks_zaks_window` (`9 ≤ n_f ≤ 16`)**, **`su3_beta_trichotomy_ir_free` (`n_f ≥ 17`)**: Complete `SU(3)` 2-loop beta-function sign trichotomy proving physical QCD (`n_f = 3, 4, 5, 6`) sits strictly inside the confining regime with no perturbative 2-loop IR fixed point.
8. **`banks_zaks_two_loop_fp_positivity_and_monotonicity`**: Proves `0 < a_*(n_{f,2}) < a_*(n_{f,1})` for `9 ≤ n_{f,1} < n_{f,2} ≤ 16`.
9. **`su3_nf16_weakest_bz_fp_exact`**: Exact weakest perturbative IR fixed point `302 a_* = 1` (`α_s^* = 2π/151`).
10. **`mlla_gluon_quark_r1_suppression`**: Exact cleared Gaffney–Mueller / Capella–Dremin NLO coefficient `162 r_1 = 27 + n_f > 0`, proving `r_{\mathrm{NLO}} < 9/4` at finite jet energies.
11. **`wave39_nonvacuity_int_witness`** & **`wave39_qcd_casimir_banks_zaks_capstone`**: Non-vacuity `Int` witness and unified capstone package.

---

## 2. Certified 115/85-dps Numerical Results (`flint.arb` 390-bit vs `mpmath` 105-dps)

- **Cross-Engine Agreement:** `FLINT (390-bit) vs mpmath (105-dps) max rel diff = 4.47 × 10^{-105}` (`8/8` assertions passed).

### 2.1 $SU(3)$ Casimir Scaling ($C_A / C_F = 9/4 = 2.25$) vs Lattice QCD & LEP

| Observable / Hypothesis | Prediction | Experimental / Lattice Benchmark | Pull ($\sigma$) |
| :--- | :---: | :--- | :---: |
| **$SU(3)$ $C_A/C_F = 9/4$** | **`2.2500`** | **Bali (2000) Lattice $\sigma_8/\sigma_3 = 2.26 \pm 0.06$** | **`-0.167σ`** |
| **$SU(3)$ $C_A/C_F = 9/4$** | **`2.2500`** | **DELPHI (2005) LEP $C_A/C_F = 2.261 \pm 0.0764$** | **`-0.144σ`** |
| **$SU(3)$ $C_A/C_F = 9/4$** | **`2.2500`** | **OPAL (2002) LEP $C_A/C_F = 2.23 \pm 0.14$** | **`+0.143σ`** |
| Alternative $SU(2)$ ($8/3$) | `2.6667` | Bali (2000) / DELPHI (2005) | `+6.78σ` / `+5.30σ` (excluded) |
| Planar $N_c \to \infty$ (`2`) | `2.0000` | Bali (2000) / DELPHI (2005) | `-4.33σ` / `-3.41σ` (excluded) |

Higher $SU(3)$ representation Casimir ratios $d_R = C_2(R)/C_F$: $\mathbf{3}: 1$, $\mathbf{8}: 9/4 = 2.25$, $\mathbf{6}: 5/2 = 2.5$, $\mathbf{10}: 9/2 = 4.5$, $\mathbf{27}: 6$, $\mathbf{15'}: 7$.

### 2.2 Capella–Dremin–Gary 3NLO MLLA Gluon/Quark Jet Multiplicity Ratio at QOU $\alpha_s(M_Z)$

Using QOU's Wave-26 zero-fit $\alpha_s(M_Z) = 0.117702119321$ (`QOU_typeB_mid`, $n_f = 5$):
- Exact reproduction of Capella–Dremin–Gary (2000) Table 1 (`nf = 5`): `r_1 = 16/81 = 0.19753`, `r_2 = 0.510`, `r_3 = -0.041`, `a_1 = 0.314`, `a_2 = -0.301`, `a_3 = 0.112`.
- Progressive finite-energy suppression below asymptotic $9/4 = 2.25$:
  $$r_{\mathrm{LO}} = 2.2500 \;\longrightarrow\; r_{\mathrm{NLO}} = 2.0393 \;\longrightarrow\; r_{\mathrm{NNLO}} = 1.7811 \;\longrightarrow\; r_{\mathrm{3NLO}} = 1.7910.$$
- Slope ratio $r^{(1)}_{\mathrm{3NLO}}(M_Z) = 1.9069$ vs DELPHI (1999) $1.97 \pm 0.10$ (**`-0.631σ`**).

### 2.3 Exact $SU(3)$ 2L/3L/4L Caswell–Banks–Zaks Conformal Window & General $SU(N_c)$ Scaling

- **General $SU(N_c)$ Integer BZ Counts:** `SU(2): 5` (`6..10`), `SU(3): 8` (`9..16`), `SU(4): 11` (`11..21`), `SU(5): 14` (`14..27`), `SU(10): 28` (`27..54`); Veneziano limit $x_f^{\mathrm{BZ}} = 34/13 \approx 2.6154 < x_f^{\mathrm{AF}} = 11/2 = 5.5$, width $\Delta x_f = 75/26$.
- **Physical QCD (`n_f = 3, 4, 5, 6`):** All sit strictly inside Regime I (`0 ≤ n_f ≤ 8`, $\beta_0 > 0 \wedge \beta_1 > 0$, confining).
- **Weakest Perturbative `SU(3)` IR Fixed Point (`n_f = 16`, Ryttov–Shrock 2011):**
  - 2-Loop exact: $\alpha_s^{*(2\mathrm{L})} = 2\pi/151 = 0.04161050$,
  - 3-Loop $\overline{\mathrm{MS}}$: $\alpha_s^{*(3\mathrm{L})} = 0.03973288$,
  - 4-Loop $\overline{\mathrm{MS}}$: $\alpha_s^{*(4\mathrm{L})} = 0.03983439$ (`3L → 4L` shift only **`0.255%`**, exact match to Ryttov–Shrock 2011 Table I!).

---

## 3. Literature References

1. G. S. Bali, *Casimir scaling of $SU(3)$ static potentials*, Phys. Rev. D **62** (2000) 114503 [`hep-lat/0006022`].
2. DELPHI Collaboration (J. Abdallah et al.), *Charged particle multiplicity in three-jet events and two-gluon systems*, Eur. Phys. J. C **44** (2005) 311 [`hep-ex/0510025`].
3. OPAL Collaboration (G. Abbiendi et al.), *Particle multiplicity of unbiased gluon jets from $e^+e^-$ three-jet events*, Eur. Phys. J. C **23** (2002) 597 [`hep-ex/0111013`].
4. A. Capella, I. M. Dremin, J. W. Gary, V. A. Nechitailo, and J. Tran Thanh Van, *Evolution of average multiplicities of quark and gluon jets*, Phys. Rev. D **61** (2000) 074009 [`hep-ph/9910226`].
5. W. E. Caswell, *Asymptotic behavior of non-Abelian gauge theories to two-loop order*, Phys. Rev. Lett. **33** (1974) 244; T. Banks and A. Zaks, *On the phase structure of vector-like gauge theories with massless fermions*, Nucl. Phys. B **196** (1982) 189.
6. T. van Ritbergen, J. A. M. Vermaseren, and S. A. Larin, *The four-loop $\beta$-function in quantum chromodynamics*, Phys. Lett. B **400** (1997) 379 [`hep-ph/9701390`].
7. T. A. Ryttov and R. Shrock, *Higher-loop corrections to the infrared evolution of a gauge theory with fermions*, Phys. Rev. D **83** (2011) 056011 [`arXiv:1011.4542`].
