# Audit: Zero-Fit Alpha-Decay Preformation ($S_\alpha$), WKB Half-Lives ($T_{1/2}$), and Macro-Micro $Q_\alpha$ Accuracy Across 1,051 Emitters

- **Date:** 2026-12-30
- **Scope:** Scope (a) — preregistration, pure Stage-`T2` Lean formalization, certified 95/85-dps probe & witness, and audit document (no production `ACCURACY.md` or folio edits without owner sign-off).
- **Preregistration:** `computations/nuclear/PREREGISTRATION_alpha_decay_pauli_switch_and_macro_micro_qalpha.md` (committed prior to execution; Addendum 1 & Addendum 2 committed prior to final certified run).
- **Lean Formalization:** `folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaDecayPauliSwitchAndMacroMicroQAlphaBridge.lean` (`QOU.Nuclear.AlphaDecayPauliSwitchAndMacroMicroQAlphaBridge`, imported in `folio/quantum-observable-universe/lean/QOU.lean`; pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`, verified locally under Lean `v4.35.0` with `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` `Module`/`→ₗ[`/`[Field]`/`saddle`/`sorry` hits).
- **Certified Probe:** `computations/nuclear/alpha_decay_pauli_switch_and_macro_micro_qalpha_probe.py` (`95`-dps `flint.arb` + `95`-dps `mpmath` cross-check, `85`-dps serialized output, `0` raw `float64`, `0` fitted parameters, `selected = "none"`, `q0Anchor = "proton"`, `nonexact-compute-audit = {}`).
- **Certified Witness:** `computations/nuclear/alpha-decay-pauli-switch-and-macro-micro-qalpha.witness.json` (`15/15` assertions passed, `allPassed = true`, strict 2-step `commitSha == scriptCommitSha`, bit-for-bit deterministic).

---

## 1. Literature & Domain Baseline

1. **Quantum Tunneling & Deformed Barriers:** Gamow (1928) and Gurney–Condon (1928) established the exponential WKB Coulomb-barrier penetration law for $\alpha$-decay; Fröman (1957, *Mat. Fys. Skr. Dan. Vid. Selsk.* **1**, No. 3) derived the closed-form prolate spheroidal quadrupole barrier enhancement factor $\exp(-2\delta G_{\mathrm{vol}} - B_2^{\mathrm{net}})\,{}_1F_1\!\left(\tfrac{1}{2}; \tfrac{3}{2}; 3 B_2^{\mathrm{net}}\right)$ that reduces actinide rotor half-lives by $\sim 0.4\text{--}0.6\;\mathrm{dex}$ relative to spherical barriers.
2. **Microscopic Alpha Preformation & Pairing Hindrance:** Mang (1960, 1964) and Poggenburg, Mang, and Rasmussen (1969, *Phys. Rev.* **181**, 1697) showed that the reduced $\alpha$-width (preformation probability $S_\alpha$) is governed by proton and neutron two-nucleon pair-condensation amplitudes $u_m v_m$ near the Fermi surface, producing a sharp dip at the $N = 126$ closed shell (${}^{210}\mathrm{Po}$ vs ${}^{212}\mathrm{Po}$). Soloviev (1962, *Phys. Lett.* **1**, 202) and Delion (2010, *Theory of Particle and Cluster Emission*, Springer) established that unpaired nucleons in odd-$A$ and odd-odd nuclei block pair-scattering orbitals and introduce systematic hindrance factors of $\sim 4\times$ per unpaired nucleon ($\sim 0.6\;\mathrm{dex}$ for odd-$A$, $\sim 1.2\;\mathrm{dex}$ for odd-odd ground-state-to-ground-state transitions). Fliessbach and Mang (1976, *Nucl. Phys. A* **263**, 75) demonstrated why antisymmetrization normalization raises absolute $S_\alpha$ by $\sim 10\text{--}100\times$ relative to bare single-shell overlaps.
3. **Macro-Micro Binding, $Q_\alpha$, and Octupole Islands:** Strutinsky (1967, *Nucl. Phys. A* **95**, 420; 1968, *Nucl. Phys. A* **122**, 1) formulated the shell-correction decomposition $E(Z,N;\varepsilon) = E_{\mathrm{LDM}}(\varepsilon) + \delta E_{\mathrm{shell}}(\varepsilon)$, realized globally in the Finite-Range Droplet Model (FRDM; Möller, Nix, Myers, and Swiatecki 1995/2016), where quadrupole minimization lowers $Q_\alpha$ errors across deformed lanthanide and actinide chains. Butler and Nazarewicz (1996, *Rev. Mod. Phys.* **68**, 349) and Gaffney et al. (2013, *Nature* **497**, 199) established strong static pear-shaped $Y_{30}$ octupole deformation in the Ra–Rn island ($Z \approx 88, N \approx 134\text{--}138$, notably ${}^{222}\mathrm{Rn}$ and ${}^{226}\mathrm{Ra}$), which purely quadrupole ($\varepsilon_2$) models omit.
4. **Atomic Electron Screening & Reference Nuclear Data:** Nuclear $\alpha$-decay energy inside the Coulomb barrier exceeds the atomic mass difference by the atomic electron binding shift $\Delta B_e(Z) = B_e(Z) - B_e(Z-2) - B_e(2)$ ($\sim 30\text{--}45\;\mathrm{keV}$ in heavy actinides, shifting $\log_{10} T_{1/2}$ by $\sim 0.15\text{--}0.25\;\mathrm{dex}$). Experimental comparison benchmarks are isolated at the comparison boundary using AME2020 (Wang et al. 2021, *Chin. Phys. C* **45**, 030003: `2,548` nuclides / `2,542` in mass table, `1,051` exothermic $Q_\alpha > 0.5\;\mathrm{MeV}$ emitters) and NUBASE2020 (Kondev et al. 2021, *Chin. Phys. C* **45**, 030001: `507` measured ground-state $\alpha$-emitters with partial half-life $T_{1/2}/\mathrm{BR}_\alpha$, of which `414` lie in the `1,051` AME2020 cohort).

---

## 2. Explicit Tier-1 vs Tier-2 Formula Classification

Per the Tier-1 / Tier-2 audit mandate, every ingredient in the probe and witness JSON (`data["tier_classification"]`) is explicitly tagged with **zero fitted parameters** across both tiers (only `(Cal_e, Cal_q, Cal_pi)`):

| Component | Tier | Exact Formula / Provenance | Role in This Audit |
| :--- | :---: | :--- | :--- |
| Proton-pinned $q_0$ & $[n]_{q_0}$ | **Tier-1** | `q0Anchor = "proton"`, $[2]_{q_0} = q_0 + q_0^{-1}$, $[3]_{q_0}$, $[4]_{q_0}$ | Universal QOU coupling algebra |
| `#21604` Pauli-switch weights & singlet-cup parity $P_{\mathrm{PS1}}(Z,N)$ | **Tier-1** | $c_1(q_0) = 1 - 1/[2]_{q_0}^2$, $w_{S1} = [3]_{q_0}/(2[2]_{q_0}^2)$, $w_{S2} = 1/(2[2]_{q_0}^2)$; $P_{\mathrm{PS1}} = 1$ (`ee`), $1/[2]_{q_0}^2$ (`eo`/`oe`), $2 w_{\mathrm{PS1}}/[2]_{q_0}^2$ (`oo`) | Closes odd-$A$ / odd-odd WKB hindrance (`-0.6068` / `-1.2136 dex`) & odd-odd $Q_\alpha$ pairing (`r/\Delta`) |
| Closed-$T_d$ FCC simplicial sums & Turaev–Viro `Sh_n44` (`#21776`/`#21820`) | **Tier-1** | Exact integer-multiplicity `(Se_tot, Se_inter, Sf_tot, St_tot, Sh_tot, Sh_n44, So_tot)`, edge share $z_m q_0^{-k/2}$ ($1/[2]_{q_0}$ in bulk), 2-term/3-term geometric projections | Macroscopic strong binding & zero-recoil heavy-$A$ closure |
| $q$-dilogarithm tower couplings, $D_{\mathrm{Thomas}}(q_0)$, $C_K(q_0)$, $\alpha_{\mathrm{em}}(q_0)$, $r_0^{\mathrm{FCC}}$ | **Tier-1** | `b_pn, b_like, w_face, w_tet, w_hinge, w_oct`, Kramers BCS scale $(3/2) w_{\mathrm{tet}}^{\mathrm{BCS}}(q_0)$, $m_p, m_n$ (Pathway A1) | Zero-fit nuclear coupling & length scales; Kenyon–Reeb cross-check (`gapA_arm4`) |
| `#21816` Native `N43/N48` on-site exclusion spin-orbit $C_{\mathrm{SO}}^{\mathrm{native}}$ | **Tier-1** | $C_{\mathrm{SO}}^{\mathrm{native}} = 0.071101$ (`ZERO Walecka fields`, landed `#21816`) | Replaces Tier-2 Walecka RMF in `gapA_arm4b` (`0.4155` vs `0.4152 dex`) |
| Gamow–WKB & Fröman (1957) prolate barrier | **Tier-2** | 1D spherical WKB integral + closed-form ${}_1F_1(1/2; 3/2; 3 B_2^{\mathrm{net}})$ | Translates $(Q_\alpha, S_\alpha, \beta_2)$ into $T_{1/2}$ |
| 45-subshell spherical BCS pair-condensation $S_\alpha^{\mathrm{BCS}}$ | **Tier-2** | $S_\alpha^{\mathrm{BCS}} = \max_m(4 u_m^2 v_m^2)_p \cdot \max_n(4 u_n^2 v_n^2)_n$ ($N_{\mathrm{osc}} = 0..8$) | Retires hardcoded `1/20`, captures $N = 126$ closure (`212Po/210Po = 4.396x`) |
| Walecka QHD-I RMF $C_{\mathrm{SO}}^{\mathrm{RMF}}$ | **Tier-2** | Relativistic mean-field fixed point at $a_{\mathrm{vol}}$ (`16.135` / `15.818 MeV/A`) | Baseline spin-orbit; cross-checked within `0.0003 dex` by Tier-1 `#21816` & `0.0096 dex` by Tier-1 $C_K$ |
| Hermite-4 Strutinsky–Nilsson + LDM $(B_S, B_C)$ (`W3_MM`) & `PN3` | **Tier-2** | Deformed Nilsson eigenvalues + Hermite-4 smoothing + sharp-surface spheroid $(B_S, B_C)$ | Quadrupole deformation energy (`W3_MM` in `gapB_arm1..5`, `PN3` in `#21776`/`#21820` `gapB_arm6..8`) |
| Hartree–Fock Slater Coulomb exchange (`#21677`) | **Tier-2** | $E_C^{\mathrm{ex}} = (c_1 Z - c_4 Z^{4/3}) A^{-1/3}$ on $r_0^{\mathrm{FCC}}$ | Restores HF Coulomb exchange (`gapB_arm3..8`) |
| Roberts–Dirac–Schwinger TFSD atomic binding | **Tier-2** | $\Delta B_e^{\mathrm{TFSD}}(Z)$ ($Z^{7/3}, Z^2, Z^{5/3}$) | Atomic electron screening in WKB & $Q_\alpha$ |
| Harmonic-oscillator CM kinetic recoil | **Tier-2** | $-(3/4)\hbar\omega_0 A^{-1/3}$ | Present in `gapB_arm1,3,4,5`; **absent (`cm = 0`)** in `gapB_arm2,6,7,8` |

---

## 3. Gap A Results: Zero-Fit Preformation $S_\alpha$ & WKB $T_{1/2}$ (Retiring Hardcoded `1/20`)

### 3.1 Why `arm_levels_probe.py` on `main` Fell Short
On `main`, `computations/probes/alpha_formation_budget/arm_levels_probe.py` evaluated a single-shell `AlphaNormOperator` under the weak Kramers gap $\Delta \approx 0.35\;\mathrm{MeV}$. Because pairing was confined to a narrow window, probability collapsed onto a single subshell (`S(212Po) = 0.0061`, `-1.29 dex`; `238U = -2.09 dex`; `S(212Po)/S(210Po) = 1.59`), failing criteria E2–E4. Meanwhile, the earlier 30-subshell BCS witness (`alpha-spectrum-preformation.witness.json`) stopped at `N_osc = 0..7` (`0.674 dex` median across the full chart) and omitted odd-nucleon singlet-cup hindrance.

### 3.2 Exact Tier-1 `#21604` Singlet-Cup Parity Discovery Across All 507 Measured Emitters
After 45-subshell (`N_osc = 0..8`) BCS pair-condensation $S_\alpha^{\mathrm{BCS}}$ and exact TFSD atomic electron screening, the empirical signed medians $\log_{10}(T_{\mathrm{pred}}/T_{\mathrm{exp}})$ across all **507** measured NUBASE2020 ground-state $\alpha$-emitters (`149 ee`, `134 eo`, `114 oe`, `110 oo`) match `#21604`'s quantum-dimensional singlet-cup factor $P_{\mathrm{PS1}}(Z, N)$ with **zero fitted parameters**:

| Parity Class ($N$) | Signed Median Before $P_{\mathrm{PS1}}$ (`dex`) | Tier-1 `#21604` Prediction (`dex`) | Signed Median After $P_{\mathrm{PS1}}$ (`dex`) |
| :--- | :---: | :---: | :---: |
| `ee` (`149`) | `-0.0292` | `0.0000` ($\log_{10} 1$) | **`-0.0292`** |
| `eo` (`134`) | `-0.5930` | `-0.6068` ($\log_{10}(1/[2]_{q_0}^2)$) | **`+0.0138`** |
| `oe` (`114`) | `-0.5944` | `-0.6068` ($\log_{10}(1/[2]_{q_0}^2)$) | **`+0.0124`** |
| `oo` (`110`) | `-1.1796` | `-1.2136` ($\log_{10}(1/[2]_{q_0}^4)$ unshared) | **`+0.0339`** |

All four parity classes center at zero within **`0.034 dex`** (`< 8%` in half-life!) with zero fitted parameters.

### 3.3 Full Cohort & Benchmark Comparison (`507` Emitters, `414` in `1,051`, Bench-7, Canon-6, Cohort-12, Flagship-17)

| Gap A Arm (0 fits, `1/20` retired) | All `507` (`dex`) | In `1,051` (`414`) | `ee` (`149`) | `eo` (`134`) | `oe` (`114`) | `oo` (`110`) | `odd` (`358`) | Bench-7 | Canon-6 | Cohort-12 | Flagship-17 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `arm0`: Bare spherical WKB ($S_\alpha = 1$) | `0.6008` | `0.5180` | `0.2304` | `0.7389` | `0.6516` | `1.3543` | `0.8424` | `0.3498` | `0.2693` | `0.1661` | `0.3498` |
| `arm1`: 45-subshell BCS (RMF, no TFSD/PS1) | `0.5025` | `0.4395` | `0.2524` | `0.5247` | `0.5006` | `1.1047` | `0.6573` | `0.6088` | `0.4166` | `0.4306` | `0.3482` |
| **`arm2`: BCS45 + TFSD + `#21604` PS1 (spherical)** | **`0.4152`** | **`0.4094`** | **`0.2756`** | **`0.4796`** | **`0.4357`** | **`0.5906`** | **`0.4859`** | `0.4048` | `0.3964` | `0.3964` | `0.3748` |
| **`arm3`: BCS45 + TFSD + `#21604` PS1 (Fröman prolate)** | `0.5613` | `0.5295` | `0.4562` | `0.4655` | `0.5741` | `0.7637` | `0.6031` | **`0.3881`** | **`0.2237`** | **`0.2470`** | `0.3889` |
| **`arm4`: Tier-1 Kenyon–Reeb $C_K(q_0)$ (no RMF)** | **`0.4248`** | `0.4190` | `0.2749` | `0.4777` | `0.4504` | **`0.5606`** | **`0.4824`** | **`0.3833`** | `0.3669` | `0.3669` | **`0.3428`** |
| **`arm4b`: Tier-1 `#21816` Native $C_{\mathrm{SO}}$ (0 Walecka)** | **`0.4155`** | **`0.4145`** | `0.2758` | `0.4835` | `0.4624` | `0.6149` | `0.4928` | `0.4153` | `0.4038` | `0.4038` | `0.3805` |
| `arm5_sph`: End-to-end pure-QOU $Q_\alpha$ (`W3_MM`) | **`1.7922`** | **`1.8271`** | `2.1870` | `1.7086` | `1.7582` | `1.3971` | `1.6476` | — | `2.9872` (prol) | — | — |
| `arm6_sph`: End-to-end pure-QOU $Q_\alpha$ (`#21776`) | `2.0297` | `2.0673` | `2.2940` | `1.9852` | `2.0777` | `1.8006` | `2.0058` | — | `2.3900` (prol) | — | — |
| `arm7_sph`: End-to-end pure-QOU $Q_\alpha$ (`#21820 arm_4`) | `2.0929` | `2.1265` | `2.3223` | `2.0522` | `2.1895` | `1.6849` | `1.9363` | — | `4.6245` (prol) | — | — |
| `arm8_sph`: End-to-end pure-QOU $Q_\alpha$ (`#21820 arm_5`) | `2.0929` | `2.1296` | `2.3223` | `2.0522` | `2.1895` | `1.7350` | `1.9431` | — | `4.6245` (prol) | — | — |

### 3.4 Individual Table 3.5a Benchmark Emitters (`arm2` Spherical vs `arm3` Fröman Prolate vs `arm4b` Tier-1 `#21816`)

| Emitter | $\beta_2^d$ (`W3`) | $S_{\mathrm{total}}^{\mathrm{RMF}}$ | $S_{\mathrm{total}}^{\mathrm{native\ 21816}}$ | `arm0` bare (`dex`) | `arm2` sph (`dex`) | `arm3` prolate (`dex`) | `arm4b` `#21816` (`dex`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `${}^{8}\mathrm{Be}$` | `0.000` | `0.9936` | `0.9939` | `+0.885` | `+0.877` | `+0.877` | `+0.877` |
| `${}^{210}\mathrm{Po}$` ($N=126$) | `0.000` | **`0.0926`** | **`0.0986`** | `-1.258` | **`-0.388`** | **`-0.388`** | **`-0.415`** |
| `${}^{212}\mathrm{Po}$` ($N=128$) | `0.000` | **`0.4070`** | **`0.4085`** | `-0.350` | **`-0.032`** | **`-0.032`** | **`-0.034`** |
| `${}^{214}\mathrm{Po}$` ($N=130$) | `0.000` | `0.6526` | `0.6544` | `-0.139` | **`-0.044`** | **`-0.044`** | **`-0.046`** |
| `${}^{222}\mathrm{Rn}$` | `0.043` | `0.3425` | `0.3507` | `+0.143` | `+0.444` | `+0.430` | `+0.434` |
| `${}^{226}\mathrm{Ra}$` | `0.043` | `0.3699` | `0.3808` | `+0.189` | `+0.405` | `+0.389` | `+0.392` |
| `${}^{238}\mathrm{U}$` | `0.226` | `0.4645` | `0.4053` | `+0.405` | `+0.443` | **`-0.059`** | `+0.502` |

Key Gap A highlights:
- **Hardcoded `1/20` is completely retired:** ${}^{210}\mathrm{Po}$ ($N=126$) is suppressed automatically by **`4.396x`** below ${}^{212}\mathrm{Po}$ (`0.0926` vs `0.4070`), cutting ${}^{210}\mathrm{Po}$'s error from `-1.258 dex` to `-0.388 dex` while landing ${}^{212}\mathrm{Po}$ (`-0.032 dex`), ${}^{214}\mathrm{Po}$ (`-0.044 dex`), and prolate ${}^{238}\mathrm{U}$ (`-0.059 dex`) within `0.06 dex`!
- **Tier-1 `#21816` eliminates Walecka RMF from Gap A:** Replacing Walecka RMF with landed `#21816`'s native on-site exclusion spin-orbit $C_{\mathrm{SO}}^{\mathrm{native}} = 0.071101$ changes the 507-emitter median by only **`0.0003 dex`** (`0.4152 -> 0.4155 dex`)!

---

## 4. Gap B Results: Derived Bare Two-Mass $Q_\alpha$ Across All 1,051 Exothermic Emitters

| Model / Arm (All Zero-Fit Except Production Selected) | `cm` | `B_2542` Med `%` | Heavy `151–270` Mean (`MeV`) | `Q_α` (`1,051`) Med `%` | `|ΔQ_α|` (`MeV`) | Signed `ΔQ_α` (`MeV`) | `150–209` `%` | `A >= 210` `%` | Actinides `A >= 217` `%` | Exo / `1,051` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Bare discrete (`ACCURACY.md` Table 3.5b) | `0` | — | — | `209.1%` | — | — | — | — | — | — |
| Selected `lipkin_nogami` (`ACCURACY.md` Table 3.5b) | `on` | — | — | `17.93%` | — | — | `23.01%` | — | — | — |
| Wave-2 `#18947` (`arm_1`, raw `PN3` + `cm_sph`) | `on` | `0.1868%` | — | `14.73%` | — | — | — | — | `13.48%` | — |
| **`gapB_arm1`: `W3_MM` + `cm_sph` + `#21604 PS1`** | `on` | **`0.1192%`** | **`-0.279`** | **`11.70%`** | **`0.494`** | `+0.133` | **`9.59%`** | **`9.08%`** | `11.47%` | `1,029` |
| **`gapB_arm2`: `W3_MM` + `norec` + `#21604 PS1`** | **`0`** | `0.4701%` | `+5.326` | **`11.82%`** | `0.505` | `+0.175` | `9.76%` | `9.23%` | `11.84%` | `1,030` |
| `gapB_arm3`: `W3_MM` + `cm_sph` + `#21677` Slater exch + `PS1` | `on` | `1.4450%` | `+23.26` | `14.53%` | `0.686` | `-0.568` | `16.17%` | `10.51%` | **`10.02%`** | `996` |
| `gapB_arm4`: `arm3` + `#21705 K1` hinge removal (`Sh=0`) | `on` | `2.1579%` | `-35.63` | `26.56%` | `1.225` | `+1.215` | `25.76%` | `21.80%` | `26.71%` | `1,048` |
| `gapB_arm5`: `W3_MM` + `2-body Casimir` + `E1` + `PS1` | `on` | `1.6575%` | `+26.74` | `13.90%` | `0.616` | `-0.496` | `15.10%` | `10.31%` | **`10.33%`** | `997` |
| **`gapB_arm6`: `#21776` `Sh_n44` + `all3` + Canted + `PS1`** | **`0`** | `0.2199%` | `+0.469` | `12.90%` | `0.571` | **`-0.023`** | `10.92%` | `11.54%` | `12.94%` | `1,018` |
| **`gapB_arm7`: Landed `#21820 arm_4` (`a16` + `sym_binom`, no `PS1`)** | **`0`** | `0.1272%` | `+0.908` | `12.59%` | `0.567` | `+0.118` | `10.77%` | `12.29%` | `16.53%` | `1,032` |
| **`gapB_arm8`: Landed `#21820 arm_5` (`a16` + `sym_binom` + `PS1`)** | **`0`** | `0.1279%` | `+0.954` | `12.66%` | `0.566` | `+0.118` | `10.77%` | `12.32%` | `16.56%` | `1,032` |

### 4.1 Synthesis of `W3_MM` vs Landed `#21820` (`Sh_n44` + `sym_binom`)
Benchmarking both families side-by-side inside the same 95/85-dps witness reveals an essential structural trade-off:
- **Zero-recoil heavy-$A$ closure (`#21776`/`#21820`):** Uniform N44 edge-gluing (`Sh_n44`) + Slater Coulomb exchange + Canted AFM closes `#21677`'s `+28.87 MeV` heavy-A over-binding by `97%–98.4%` (`+0.47` to `+0.95 MeV`) with `cm = 0`, hitting `12.59%` (`arm_4`) / `12.66%` (`arm_5`) across all `1,051` $Q_\alpha$ emitters and `0.1272%` on `2,542` binding energies.
- **Sharp shell & actinide $Q_\alpha$ advantage of Wave-3 Strutinsky–LDM (`W3_MM`):** `gapB_arm1` (`11.70%` all-1,051, `0.1192%` binding, `1.792 dex` end-to-end pure-QOU WKB) and recoil-free `gapB_arm2` (`11.82%`, `cm = 0`) outperform `#21820` (`12.59%`/`12.66%`, `2.093 dex` end-to-end WKB) across **both** `1,051` $Q_\alpha$ and all-`507` pure-QOU WKB! The reason is visible in the Canonical-6 residuals: `#21820`'s `(1/4, 1/2, 1/4)` binomial Kramers filter smooths the sharp $N=126$ shell cusp (`212Po dQ = -1.37 MeV`, actinides `16.53%`), whereas `W3_MM` preserves sharp $N=126$ and quadrupole actinide minima (`210Po: +0.19 MeV`, `212Po: +0.42 MeV`, `214Po: +0.055 MeV`, `238U: +0.60 MeV`, actinides `11.47%`).
- **Ablation confirmations:** `#21677` Slater exchange alone (`gapB_arm3`, `gapB_arm5`) pulls actinide $Q_\alpha$ down to `10.02%–10.33%` (`238U: -0.105 MeV`), while `#21705` `K1` dropping 100% of hinges (`gapB_arm4`) overshoots $Q_\alpha$ to `26.56%` (`+1.215 MeV`), confirming why uniform N44 edge-sharing (`~50%` hinge weight) rather than full hinge deletion is physically required.

---

## 5. Honest Diagnosis of Remaining Open Gaps

1. **Ra–Rn Pear-Shaped $Y_{30}$ Octupole Island (`222Rn`, `226Ra`):** Across *every* quadrupole-only arm (`W3_MM`, `#21776`, and `#21820`), ${}^{222}\mathrm{Rn}$ (`+1.31` to `+1.74 MeV`) and ${}^{226}\mathrm{Ra}$ (`+2.32` to `+2.65 MeV`) exhibit a large positive $Q_\alpha$ overshoot. This matches the well-known static $Y_{30}$ octupole minimum around $Z \approx 88, N \approx 134\text{--}138$ (Butler & Nazarewicz 1996; Gaffney et al. 2013): adding axial $\varepsilon_3$ minimization in the Strutinsky–LDM potential is the natural next-wave target.
2. **Light Two-Alpha Cluster (${}^8\mathrm{Be}$):** ${}^8\mathrm{Be} \to 2\,{}^4\mathrm{He}$ (`+0.877 dex`) is a molecular two-cluster dumbbell whose touching radius exceeds the spherical $A^{1/3}$ scaling used for heavy emitters.
3. **Sharp-Surface Fröman Prolate Over-Enhancement at High $\beta_2$:** Including sharp-surface Fröman prolate barrier lowering improves strongly deformed actinide rotors (`238U`: `+0.443 -> -0.059 dex`; Canon-6: `0.396 -> 0.224 dex`; Cohort-12: `0.396 -> 0.247 dex`), but slightly degrades the full 507-emitter chart (`0.415 -> 0.561 dex`) because sharp-surface $R(\theta)$ over-reduces the barrier when quadrupole diffuseness and $\beta_4$ hexadecapole terms are omitted (matching Wave-12).
4. **End-to-End Pure-QOU WKB Sensitivity to $Q_\alpha$:** Because $\partial \log_{10} T_{1/2} / \partial Q_\alpha \approx -3$ to $-6\;\mathrm{dex/MeV}$, the remaining `0.49 MeV` (`11.7%`) bare $Q_\alpha$ median translates to `1.792 dex` end-to-end pure-QOU WKB median across all `507` emitters (`2.030 dex` for `#21776`, `2.093 dex` for `#21820`), cutting the previous `main` pure-QOU Canon-6 error (`3.626 dex`) down to `2.39–2.99 dex`. Pushing end-to-end pure-QOU WKB below `1.0 dex` requires sub-`200 keV` $Q_\alpha$ (octupole $\varepsilon_3$ + combining `Sh_n44` with sharp unsmoothed Strutinsky–LDM `W3_MM`).

---

## 6. Precision Certification & Reproducibility

- **Working / Output Precision:** `95`-dps `flint.arb` ball arithmetic + `95`-dps `mpmath` cross-check -> `85`-dps serialized witness strings (`0` raw `float64` values anywhere).
- **Exact Certified Residuals:**
  - `max_flint_eig_ball_radius`: `4.23e-91` (`PN3`: `1.13e-100`)
  - `max_95dps_strutinsky_number_resid`: `7.77e-47` $\implies$ variational energy bound $O((\delta N)^2) = 6.04 \times 10^{-93} \ll 10^{-85}$
  - `max_95dps_bcs_cleared_resid`: `0` (`<< 1e-90`)
  - `max_arb_vs_mpmath_bench7_dex_diff`: `2.19e-94` (`<< 1e-80`)
  - `walecka_qhd1_fixed_point_resid`: `9.59e-94`; `walecka_n44_fixed_point_resid`: `0.0`
- **Assertions:** `15/15` passed (`allPassed: true`), bit-for-bit identical across two independent runs (`Run #1` vs `Run #2` diff verified).
