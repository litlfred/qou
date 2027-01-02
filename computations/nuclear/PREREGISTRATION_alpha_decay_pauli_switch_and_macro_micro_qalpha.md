# Preregistration: Zero-Fit Alpha-Decay $S_\alpha$ (45-Subshell BCS + Pauli-Switch Singlet-Cup Parity) & Wave-3 Strutinsky–LDM Macro-Micro $Q_\alpha$ Across 1,051 Emitters

Date: 2026-12-30. Scope (a): probe, certified 85-dps witness, and audit document; nothing wired into production `ACCURACY.md` or folio content blocks without owner approval.

**Disclosure on blindness:** Exploratory lower-precision diagnostics of the parity-resolved WKB residuals across NUBASE2020 and of the Wave-3 Strutinsky–LDM deformation on AME2020 were run prior to committing this file to verify feasibility and check for bugs in the spheroid $B_C(\lambda)$ formula. All arms below have **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, calibration inputs `(Cal_e, Cal_q, Cal_pi)` only, `q0Anchor = "proton"`), and the full 105-dps `flint.arb` / 95-dps `mpmath` certified run (`85`-dps output) has not yet been executed.

## Literature and Corpus First

### Literature
1. **Gamow–WKB barrier penetration & Fröman prolate deformation:** Gamow (Z. Phys. 51, 204, 1928); Gurney & Condon (Nature 122, 439, 1928); Rasmussen & Segall (Phys. Rev. 103, 1298, 1956); Fröman (Mat. Fys. Skr. Dan. Vid. Selsk. 1(3), 1, 1957).
2. **Microscopic $\alpha$-preformation, shell suppression at $N=126$, and odd-nucleon Pauli blocking:** Mang (Phys. Rev. 119, 1069, 1960); Soloviev (Phys. Lett. 1, 202, 1962); Poggenburg, Mang & Rasmussen (Phys. Rev. 181, 1697, 1969); Fliessbach & Mang (Nucl. Phys. A 263, 75, 1976); Delion (*Theory of Particle and Cluster Emission*, Springer LNP 819, 2010); Ni & Ren (Phys. Rev. C 86, 054608, 2012).
3. **Macroscopic–microscopic Strutinsky shell + spheroid liquid-drop deformation:** Strutinsky (Nucl. Phys. A 95, 420, 1967; A 122, 1, 1968); Möller, Nix, Myers & Swiatecki (FRDM, At. Data Nucl. Data Tables 59, 185, 1995).
4. **Ra–Rn octupole deformation island:** Butler & Nazarewicz (Rev. Mod. Phys. 68, 349, 1996); Gaffney et al. (Nature 497, 199, 2013).
5. **Atomic electron screening in $\alpha$-decay:** Huang et al. (At. Data Nucl. Data Tables 18, 243, 1976); Roberts, Dirac & Schwinger Thomas–Fermi–Scott–Dirac series.
6. **Comparison-boundary experimental datasets (strictly external, never fitted):** AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021) and NUBASE2020 (Kondev et al., Chin. Phys. C 45, 030001, 2021).

### Corpus Baseline
- `computations/probes/alpha_formation_budget/arm_levels_probe.py` & `docs/audits/2026-12-24-alpha-formation-norm.md`: Under QOU's weak Kramers gap ($\Delta \approx 0.35\;\mathrm{MeV}$), the uncoupled single-shell `AlphaNormOperator` concentrates onto a single subshell and yields $S(^{212}\mathrm{Po}) = 0.0061$ (`-1.29 dex`), $S(^{238}\mathrm{U}) = 0.0023$ (`-2.09 dex`), and $S(^{212}\mathrm{Po})/S(^{210}\mathrm{Po}) = 1.59$, failing predictions E2–E4.
- `computations/nuclear/alpha_spectrum_preformation_probe.py` (`#18911`): 30-subshell BCS $S_\alpha^{\mathrm{BCS}} = \max_m(4 u_m^2 v_m^2)_p \cdot \max_n(4 u_n^2 v_n^2)_n$ retires hardcoded $N=126 \to 1/20$ (`0.111 dex` med on Canonical 6, `0.386 dex` on `149` even-even emitters), but leaves the `358` odd-$A$ and odd-odd ground-state emitters at `0.879 dex` median (`0.674 dex` across all `507` NUBASE2020 emitters).
- `#21604` (`docs/audits/2026-12-29-pairing-pauli-switch.md`): Derives the Hecke/coframe spin-isospin Pauli switch weights $w_{S1} = \frac{[3]_{q_0}}{2[2]_{q_0}^2}$, $w_{S2} = \frac{1}{2[2]_{q_0}^2}$, and shared-$j$-subshell orbital-pair probability $g = \frac{2}{2j+1} = \frac{1}{\Omega_j}$, giving $w_{\mathrm{PS1}} = g w_{S1} + (1-g) w_{S2}$ (shared) or $w_{S2}$ (unshared).
- `#18947` (`wave2_cm_recoil_bohr_wheeler_2548_probe.py`): `0.1868%` binding (`2,542`), `14.73%` bare two-mass $Q_\alpha$ (`1,051`), using unsmoothed PN3 oscillator deformation.
- `#18988` (`wave3_quadrupole_be2_rotational_probe.py`): Replaces unsmoothed PN3 deformation with exact Strutinsky-smoothed Hermite-4 Nilsson + volume-conserving prolate/oblate spheroid macroscopic–microscopic minimization $(B_S(\varepsilon_2)-1)E_{\mathrm{surf}} + (B_C(\varepsilon_2)-1)E_{\mathrm{Coul}}$.
- `#21677` (`heavy_second_term_literature_probe.py`): Adds derived Slater Coulomb exchange $(c_1 Z - c_4 Z^{4/3}) A^{-1/3}$ on $r_{0,\mathrm{FCC}}$, uncovering `+28.9 MeV` heavy strong over-binding.
- `#21705` (`cell_overcounting_heavy_probe.py`): Tests hinge removal (`K1`, drops `Sh_tot`) on top of `#21677`, finding `~2×` over-correction (`-30.3 MeV` at $A \in [151, 270]$).

## Derived Mechanisms (Zero Fitted Parameters)

### Gap A: Preformation $S_\alpha(Z, N, A)$ and WKB Half-Lives (Retiring `1/20`)
1. **45-Subshell BCS Pair-Condensation Factor ($N_{\mathrm{osc}} = 0\dots 8$):**
   $$S_\alpha^{\mathrm{BCS}}(Z, N, A) = \max_m\!\big(4 u_m^2 v_m^2\big)_p \cdot \max_n\!\big(4 u_n^2 v_n^2\big)_n, \qquad \Delta(A) = \frac{3}{2} \frac{w_{\mathrm{tet}}^{\mathrm{BCS}}(q_0)}{\sqrt{A}},$$
   evaluated identically across all $(Z, N, A)$ (including $N = 126$) with `N43` RMF $C_{\mathrm{SO}}^{\mathrm{RMF}}$ (and cross-checked with Kenyon–Reeb $C_K(q_0)$).
2. **`#21604` Pauli-Switch Singlet-Cup Parity Factor $P_{\mathrm{PS1}}(Z, N)$:**
   In QOU's quantum-dimensional spin-isospin coframe (`#21572`, `#21593`, `#21604`), a spin-1/2 nucleon has quantum dimension $[2]_{q_0} = q_0 + q_0^{-1}$. An unpaired nucleon lacks a Kramers $J=0$ spin-singlet partner; its Temperley–Lieb cup projection onto the $S=0$ pair channel in $V_2 \otimes V_2$ carries exact weight $2 w_{S2} = 1/[2]_{q_0}^2 \approx 0.24730$ (`-0.6068 dex`):
   $$P_{\mathrm{PS1}}(Z, N) = \begin{cases} 1, & Z\text{ even},\; N\text{ even}, \\ 2 w_{S2} = [2]_{q_0}^{-2}, & Z+N\text{ odd}, \\ 2 w_{\mathrm{PS1}}(Z, N) / [2]_{q_0}^2 = \big(1 + g(Z, N)([3]_{q_0} - 1)\big) / [2]_{q_0}^4, & Z\text{ odd},\; N\text{ odd}, \end{cases}$$
   where $g(Z, N) = 1/\Omega_j$ when the odd proton and odd neutron share the same $j$-subshell and $0$ otherwise. Total preformation: $S_\alpha = S_\alpha^{\mathrm{BCS}} \cdot P_{\mathrm{PS1}}$.
3. **Closed-Form WKB + TFSD Screening + Wave-3 Prolate $\beta_2$:**
   All reduced masses $\mu_{\mathrm{QOU}}$ are computed purely from QOU nucleon masses and QOU binding energies (zero AME2020/CODATA mass inputs). Arms reported (`selected = "none"`):
   - `gapA_arm0_bare_spherical_wkb`: Spherical WKB, $S_\alpha = 1$.
   - `gapA_arm1_bcs45_rmf_spherical`: Spherical WKB + $S_\alpha^{\mathrm{BCS}}$ (`N43` RMF, no `1/20`).
   - `gapA_arm2_bcs45_tfsd_ps1_spherical`: Spherical WKB + $S_\alpha^{\mathrm{BCS}} \cdot P_{\mathrm{PS1}}$ + exact TFSD screening $\Delta B_e^{\mathrm{TFSD}}(Z)$.
   - `gapA_arm3_bcs45_tfsd_ps1_froman_prolate`: `gapA_arm2` + exact closed-form Fröman (1957) prolate WKB using Wave-3 macro-micro daughter deformation $\beta_2(Z_d, N_d)$.
   - `gapA_arm4_bcs45_ck_tfsd_ps1_spherical`: Sensitivity cross-check replacing $C_{\mathrm{SO}}^{\mathrm{RMF}}$ with Kenyon–Reeb $C_K(q_0)$.
   - `gapA_arm5_pure_qou_derived_qalpha_wkb`: End-to-end pure-QOU (zero experimental $Q_\alpha$ input) using `gapB_arm1` derived nuclear $Q_\alpha^{\mathrm{QOU}}$.

### Gap B: Derived $Q_\alpha = B(Z-2, N-2) + B(^4\mathrm{He}) - B(Z, N) + \Delta B_e^{\mathrm{TFSD}}$ Across 1,051 Emitters
All arms use QOU's closed-$T_d$ FCC simplicial projection + Walecka QHD-I RMF `C_SO^RMF` + Hermite-4 Strutinsky–LDM macro-micro quadrupole minimization ($\varepsilon_2 \in [-0.20, +0.36]$ step $0.02$, exact two-stage 105-dps `flint.arb` certification) + `#21604` Pauli-switch `PS1` odd-odd pairing (`selected = "none"`, `0` fit):
- `gapB_arm0_wave2_pn3_baseline`: Wave-2 (`#18947`) `arm_1` reference (unsmoothed PN3 deformation + HO CM recoil + TFSD).
- `gapB_arm1_w3_mm_cm_sph_ps1`: Wave-3 Strutinsky–LDM macro-micro deformation + HO CM recoil + `#21604` `PS1` pairing + TFSD.
- `gapB_arm2_w3_mm_norec_ps1`: Recoil-free (`L1`) variant of `gapB_arm1`.
- `gapB_arm3_w3_mm_cm_sph_e1_exch_ps1`: `gapB_arm1` + `#21677` derived Slater Coulomb exchange $(c_1 Z - c_4 Z^{4/3}) A^{-1/3}$.
- `gapB_arm4_w3_mm_cm_sph_e1_k1_nohinge_ps1`: `gapB_arm3` + `#21705` `K1` hinge removal (`Sh_tot = 0`).
- `gapB_arm5_w3_mm_2body_casimir_e1_ps1`: 2-body Casimir on `Se_inter` + classical $(N-Z)^2/A^2$ on clusters + $2 w_{\mathrm{tet}}/\sqrt{A}$ pairing + `#21677` Slater exchange + `#21604` `PS1`.

## Preregistered Predictions

- **A1:** `gapA_arm2` achieves `< 0.50 dex` median across ALL `507` measured NUBASE2020 ground-state $\alpha$-emitters (and `< 0.50 dex` across the `358` odd-$A$/odd-odd subset), with ZERO `1/20` branch.
- **A2:** `gapA_arm2` cuts the `110` odd-odd emitter WKB median by more than `0.50 dex` relative to bare spherical WKB (`1.35 dex -> < 0.65 dex`), and matches the `eo`, `oe`, and `oo` signed parity shifts within `0.10 dex`.
- **A3:** On Table 3.5a Bench-7 (`8Be, 210Po..238U`) and Canon-6 (`210Po..238U`), both `gapA_arm2` and `gapA_arm3` stay below `0.45 dex` median (and `gapA_arm3` stays below `0.25 dex` on Canon-6 with automatic `210Po` $N=126$ suppression $> 4\times$ below `212Po`).
- **A4:** Across all `507` emitters, `gapA_arm4` (Kenyon–Reeb $C_K$) agrees with `gapA_arm2` (`N43` RMF) within `0.03 dex` median.
- **B1:** `gapB_arm1` (Wave-3 Strutinsky–LDM + `#21604` `PS1`) beats `< 15%` median $Q_\alpha$ across all `1,051` emitters (`< 12.0%`), beating both Selected `lipkin_nogami` (`17.93%`) and Wave-2 (`14.73%`), while keeping `2,542`-nuclide binding median `< 0.15%`.
- **B2:** `gapB_arm2` (recoil-free) also achieves `< 12.0%` median $Q_\alpha$ across `1,051` emitters, confirming the gain comes from Strutinsky–LDM deformation rather than oscillator CM recoil.
- **B3:** Adding `#21677` Slater Coulomb exchange (`gapB_arm3`, `gapB_arm5`) stays `< 15.0%` on all `1,051` emitters and lowers actinide ($A \ge 217$) $Q_\alpha$ median below `10.5%`, while degrading total binding above `1.0%` due to the uncompensated heavy strong over-binding (`#21677`).
- **B4:** Dropping hinges (`gapB_arm4`, `#21705` `K1`) overshoots $Q_\alpha$ above `25%` (positive signed bias $> +1.0\;\mathrm{MeV}$), confirming `#21705` P1 on $Q_\alpha$.
- **P_cert:** `100`-dps `flint.arb` and `95`-dps `mpmath` cross-check agrees within `1e-80` across all 7 benchmark emitters, with zero raw `float64` values in the witness.

## Addendum 1 (2026-12-30, pre-final-run): Cross-Pollination with PR `#21776` (`Sh_n44`) & Tier-1 / Tier-2 Ledger

1. **Cross-Pollination Arm (`gapB_arm6_w1_sh_n44_all3_canted_ps1_cm0` and `gapA_arm6_pure_qou_w1_sh_n44_qalpha`):**
   - Evaluates the zero-recoil (`cm = 0`) uniform N44 edge-share hinge arm (`Sh_n44`, `s(e) = z_m q_0^{-k(e)/2}`, equal to `1/[2]_{q_0}` in bulk) + `#21677` Slater Coulomb exchange + 3-term closed-$T_d$ FCC projection (`all3`) + Canted AFM `(1 - I^2)` (`x2`) + Kramers odd-even shell deduplication + Wave-19 `3 w_tet / sqrt(A)` + `#21604` `PS1` + consistent `C_SO^RMF(15.818 MeV/A)` + `PN3` deformation (matching Worker 1 PR `#21776` `arm_5_all3_canted_afm_dedup_p3_ps1`), and feeds its zero-recoil derived $Q_\alpha$ directly into the zero-fit `BCS45 + TFSD + PS1` WKB engine (`gapA_arm6_pure_qou_w1_sh_n44_qalpha_spherical` and `_prolate`).
   - **Preregistered Prediction B5 (`B5_w1_sh_n44_cm0_qalpha_lt_13p5pct_heavy_abs_lt_2MeV`):** With zero CM recoil (`cm = 0`) and zero fitted parameters, `gapB_arm6` achieves `< 13.5%` median bare $Q_\alpha$ across all `1,051` emitters, `< 0.25%` median binding across `2,542` nuclides, and `|mean signed residual (A=151..270)| < 2.0 MeV` (confirming `> 95%` closure of `#21677`'s `+28.87 MeV` heavy over-binding alongside sub-13.5% bare $Q_\alpha$).
2. **Exact 17-Point Wave-3 $\varepsilon_2$ Grid & 100-dps Stage-3 Certification:**
   - Uses `k_vals = [-16, -12, -8, -4, 0, 4, 8, 10, 12, 14, 16, 18, 20, 22, 24, 28, 32]` (step `0.02` across the active quadrupole deformation well `[0.08, 0.24]`, step `0.04` outside) with 2-step `56`-dps Newton polish (`|dN| < 1e-50`) and single-pass `100`-dps exact Strutinsky variational evaluation (`O((dN)^2) < 1e-100 << 1e-85`).
3. **Explicit Tier-1 vs Tier-2 Formula Classification (`data["tier_classification"]`):**
   - Every algebraic/continuum ingredient in the witness is explicitly labeled as **Tier-1 (Exact QOU Algebra)** or **Tier-2 (Imported Continuum / Effective Model)** so conditional external formulas (Gamow–WKB & Fröman 1957 barrier, 45-subshell BCS, Slater Coulomb exchange, Walecka QHD-I RMF `C_SO`, Hermite-4 Strutinsky–Nilsson + LDM `(B_S, B_C)`, Roberts–Dirac–Schwinger TFSD screening, HO CM recoil) are transparently tracked alongside exact Tier-1 QOU invariants (`q_0`, `[2]_{q_0}`, `[3]_{q_0}`, `c_1(q_0)`, `#21604` `w_S1`/`w_S2`/`P_PS1`, `Sh_n44` N44 edge-gluing share `z_m q_0^{-k/2}`, FCC closed-$T_d$ simplicial weights, `D_Thomas(q_0)`, `C_K(q_0)`).

## Addendum 2 (2026-12-30, post-rebase onto `#21820` & `#21816`): Direct Landed-Main Benchmarks

1. **Direct Benchmark Against Landed `#21820` (`arm_4` / `arm_5`, `cm = 0`, Turaev–Viro `N44` Hinge Gluing + Capped $A \ge 16$ Zero-Mean Binomial Kramers):**
   - `gapB_arm7_21820_arm4_capped_a16_sym_binom_no_ps1_cm0` (matching `#21820` `arm_4`: `proj3(A>=16)`, `Sh_n44`, Canted AFM `x2`, `(1/4, 1/2, 1/4)` symmetric binomial Kramers, `3 w_tet / sqrt(A)`, no `PS1`, `cm = 0`) and `gapB_arm8_21820_arm5_capped_a16_sym_binom_ps1_cm0` (matching `#21820` `arm_5`: adding `#21604` `PS1`).
   - Direct end-to-end pure-QOU derived-$Q_\alpha$ WKB arms `gapA_arm7_pure_qou_21820_arm4_qalpha` and `gapA_arm8_pure_qou_21820_arm5_qalpha` across all `507` measured ground-state emitters and `Canon-6`, benchmarking directly against `gapB_arm1` (`W3_MM`, `11.7%`) and `gapB_arm6` (`#21776`, `12.90%`).
   - **Preregistered Prediction B6 (`B6_21820_arm4_arm5_cm0_qalpha_lt_13pct_binding_lt_0p15pct`):** Both `gapB_arm7` and `gapB_arm8` achieve `< 13.0%` median bare $Q_\alpha$ across all `1,051` emitters (`~12.59%` / `~12.66%`) and `< 0.15%` median binding across `2,542` nuclides with `cm = 0` and zero fitted parameters.
2. **Direct Benchmark Against Landed `#21816` (Tier-1 Native `N43/N48` On-Site Exclusion Spin-Orbit $C_{\mathrm{SO}}^{\mathrm{native}} = 0.071101$, ZERO Walecka Fields):**
   - `gapA_arm4b_bcs45_native_21816_tfsd_ps1_spherical`: replaces Tier-2 Walecka RMF `C_SO^N43` in `gapA_arm2` with `#21816`'s Tier-1 native $C_{\mathrm{SO}}^{\mathrm{native}}$ across Bench-7, Canon-6, Cohort-12, Flagship-17, and all `507` NUBASE2020 emitters.
   - **Preregistered Prediction A4b (`A4b_native_21816_below_0p45_dex`):** Using `#21816`'s Tier-1 native $C_{\mathrm{SO}}^{\mathrm{native}}$ with zero Walecka fields achieves `< 0.45 dex` median across all `507` measured ground-state $\alpha$-emitters and agrees with `gapA_arm2` within `0.03 dex`.


