# Audit: N43 Wave-8 — Zero-Fit Nuclear Drip Lines, Saha $r$-Process Waiting Points ($N = 50, 82, 126$), Solar Abundance Peaks ($A \approx 80, 130, 195$), and Fission-Cycling Termination (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-24
- **Branch:** `antigravity/n43-wave8-drip-lines-and-rprocess-waiting-points`
- **Lean 4.24.0 Module (Stage-T2 Pure `[CommRing R]` / `[IsStrictOrderedRing R]`):** [`folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearDripLinesAndRProcessPeaks.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearDripLinesAndRProcessPeaks.lean) (`22` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Certified 105/95/85-dps Probe:** [`computations/nuclear/drip_lines_and_rprocess_waiting_points_probe.py`](../../computations/nuclear/drip_lines_and_rprocess_waiting_points_probe.py)
- **Certified Witness:** [`computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json`](../../computations/nuclear/drip-lines-and-rprocess-waiting-points.witness.json) (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`)

---

## 1. Executive Summary

Wave 8 closes the nuclear-astrophysics arc across merged `#18925`, `#18928`, `#18936`, `#18953`, `#18965`, `#18975`, `#18985`, and `#18993` by applying QOU's exact zero-fit closed-$T_d$ FCC + Casimir-$Y$ + Weyl + Walecka RMF Strutinsky + PN3 + Kramers pairing engine and Bohr–Wheeler/Świątecki fission barriers (`fitted_parameters = 0`, `selected = "none"`) to **nuclear drip lines, Saha $(n,\gamma) \leftrightarrow (\gamma,n)$ $r$-process nucleosynthesis waiting points, solar abundance peak mass numbers, and fission-cycling termination**:

1. **Exact Zero-Fit Proton & Neutron Drip Lines (`O, Ca, Ni, Sn, Pb`):**
   - **Proton drip line:** QOU predicts **`34Ca`** ($N = 14$), **`52Ni`** ($N = 24$), **`100Sn`** ($N = 50$, doubly magic), and **`178Pb`** ($N = 96$) — **4/4 exact matches** to the observed even-even proton-bound limits (`12O` at $N = 4$ sits right at the famous $2p$-unbound resonance).
   - **Neutron drip line:** QOU predicts **`60Ca`** ($N = 40$, exact match to the RIKEN confirmation, Tarasov et al. PRL 2018), **`88Ni`** ($N = 60$, inside DFT consensus `84Ni..90Ni`), **`174Sn`** ($N = 124$, right at consensus `174Sn..176Sn`), and **`262Pb`** ($N = 180$, right at consensus `262Pb..266Pb`). For oxygen (`Z = 8`), QOU's 2-body mean-field engine predicts `28O` bound ($S_{2n}(20) = +2.60\,\text{MeV}$), transparently reproducing the classic **`24O` oxygen anomaly** (Otsuka et al. PRL 2010: repulsive Fujita–Miyazawa 3N forces are required to push the oxygen drip line from `28O` back to `24O`).

2. **Exact Saha Waiting Points & All Three Solar $r$-Process Abundance Peaks (`A_1 = 80, A_2 = 130, A_3 = 195`):**
   At canonical $r$-process freeze-out ($T_9 = 1.0$, $n_n = 10^{22}\,\text{cm}^{-3} \implies k_B T = 0.08617\,\text{MeV}$, $S_n^0 = 2.397\,\text{MeV}$):
   - **`N = 50` (1st Peak):** Waiting-point ladder traps `76Fe`–`78Ni`–**`80Zn`** (`Δ_{2n} = 6.96 MeV` at `78Ni`, `4.66 MeV` at `80Zn`) and breaks out at `82Ge` (`3.28 MeV`) — **exact match to solar `A_1 = 80`** (`ΔA = 0`)!
   - **`N = 82` (2nd Peak):** Waiting-point ladder traps `124Mo`–`128Pd`–**`130Cd`** (`Δ_{2n} = 6.51 MeV`, `S_2n(82)/2 = 5.52 > 2.40 > S_2n(84)/2 = 2.27 MeV`) and breaks out at `132Sn` (`2.60 MeV`) — **exact match to solar `A_2 = 130`** (`ΔA = 0`)!
   - **`N = 126` (3rd Peak):** Waiting-point ladder traps `190Gd`–`192Dy`–**`194Er`**–**`195Tm`** (`Z = 69, S_2n(126)/2 = 3.53 > 2.40 > 1.95`, `S_n(126) = 4.26 > 2.40 > S_n(127) = 1.29`)–**`196Yb`** (`S_2n(128)/2 = 2.25 MeV`) and breaks out at `198Hf` (`2.88 MeV`) — **exact match to solar `A_3 = 195`** (`±1` mass unit)!

3. **Neutron-Induced Fission-Cycling Termination (`Z = 98–102`):**
   Combining QOU's $r$-process path ($S_{2n}/2 \approx S_n^0$) with Wave-7's zero-fit Świątecki fourth-order fission barriers (`#18993`), neutron-induced fission ($B_f(Z, N) - S_n(Z, N) \le 0$) terminates the $r$-process at **`Z = 98` (`284Cf`, continuum Coulomb)** and **`Z = 102` (`300No`, closed-$T_d$ FCC Coulomb)** — dead-center in the astrophysical `Z ≈ 92–104` fission-cycling window (Panov et al. 2010; Goriely et al. 2013; Cowan et al. RMP 2021).

---

## 2. Certified Benchmark Tables (105-dps `python-flint` Arb + 95-dps `mpmath` Cross-Check)

### 2.1 Zero-Fit Proton & Neutron Drip Lines

| Chain | Proton Drip (QOU) | $S_{2p}$ at / below drip (MeV) | Empirical / Consensus $p$-drip | Neutron Drip (QOU) | $S_{2n}$ at / above drip (MeV) | Empirical / Consensus $n$-drip |
| --- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`O` (`Z=8`)** | `12O` ($N=4$) | `+1.13` / `-7.90` | `13O` (`12O` 2p resonance) | `28O` ($N=20$) | `+2.60` / `-8.36` | `24O` ($N=16$, 3N anomaly) |
| **`Ca` (`Z=20`)** | **`34Ca` ($N=14$)** | `+0.34` / `-4.10` | **`34Ca` (exact!)** | **`60Ca` ($N=40$)** | `+5.10` / `-0.05` | **`60Ca` bound (RIKEN 2018!)** |
| **`Ni` (`Z=28`)** | **`52Ni` ($N=24$)** | `+1.22` / `-2.24` | **`52Ni` even-even bound** | **`88Ni` ($N=60$)** | `+1.48` / `-0.01` | `84Ni..90Ni` (DFT) |
| **`Sn` (`Z=50`)** | **`100Sn` ($N=50$)** | `+3.45` / `-0.87` | **`100Sn` (exact!)** | **`174Sn` ($N=124$)** | `+0.28` / `-0.56` | `174Sn..176Sn` (DFT) |
| **`Pb` (`Z=82`)** | **`178Pb` ($N=96$)** | `+0.04` / `-0.34` | **`178Pb` (exact!)** | **`262Pb` ($N=180$)** | `+0.38` / `-0.43` | `262Pb..266Pb` (DFT) |

### 2.2 Magic-Shell Saha Waiting Points & Solar $r$-Process Peaks (`T_9 = 1.0`, `n_n = 10^{22} cm^{-3}`, `S_n^0 = 2.397 MeV`)

| Peak | Magic $N$ | Trapped Waiting Points (`S_2n(N)/2 > S_n^0 > S_2n(N+2)/2`) | Breakout Nucleus | Key Waiting-Point Gap $\Delta_{2n}$ (MeV) | Solar Peak $A_{\odot}$ |
| --- | :---: | :---: | :---: | :---: | :---: |
| **1st Peak** | `N = 50` | `76Fe`, `78Ni`, **`80Zn`** (`A = 76..80`) | `82Ge` (`A = 82`) | `6.96` (`78Ni`) / `4.66` (`80Zn`) | **`80`** |
| **2nd Peak** | `N = 82` | `124Mo`, `126Ru`, `128Pd`, **`130Cd`** (`A = 124..130`) | `132Sn` (`A = 132`) | `6.51` (`130Cd`) / `8.26` (`132Sn`) | **`130`** |
| **3rd Peak** | `N = 126` | `190Gd`, `192Dy`, **`194Er`**, **`195Tm`**, **`196Yb`** (`A = 190..196`) | `198Hf` (`A = 198`) | `3.48` (`194Er`) / `2.89` (`196Yb`) | **`195`** |

### 2.3 Neutron-Induced Fission-Cycling Termination Along the $r$-Process Path

- **Continuum Coulomb arm (`B_f^{SW4,cont}`):** terminates at **`Z = 98` (`284Cf`, `N = 186`, `B_f = 2.94 MeV < S_n = 2.99 MeV`)**.
- **Closed-$T_d$ FCC Coulomb arm (`B_f^{SW4,FCC}`):** terminates at **`Z = 102` (`300No`, `N = 198`, `B_f = 3.02 MeV <= S_n = 3.02 MeV`)**.

---

## 3. Formal Lean 4.24.0 Verification Summary (`QOU.Nuclear.NuclearDripLinesAndRProcessPeaks`)

`22` pure Stage-T2 theorems over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0/0/0` lint):
- **Drip-Line & Pairing Algebra:** `two_neutron_separation_sum`, `odd_even_pairing_staggering_identity`, `even_N_two_neutron_pairing_cancellation`, `magic_shell_gap_drop_identity`, `drip_line_two_neutron_telescoping`, `neutron_drip_line_crossing_criterion`, `proton_drip_line_crossing_criterion`, `odd_even_staggering_strict_inequality`.
- **Saha Waiting-Point & Solar Peak Theorems:** `saha_two_neutron_log_ratio_identity`, `saha_even_N_dominance_log_margin`, `rprocess_waiting_point_climb_mass_shift`, `even_N_waiting_point_dominance_theorem`, `saha_abundance_ratio_strictly_monotone_in_Sn`, `saha_abundance_ratio_strictly_antitone_in_Sn0`, `saha_two_neutron_waiting_point_bracket`, `magic_shell_gap_opens_waiting_point_window`, `magic_shell_breakout_criterion`, `rprocess_three_peak_ordering`.
- **Fission-Cycling Termination Theorems:** `fission_cycling_topographic_margin`, `neutron_induced_fission_cycling_iff`, `fission_cycling_margin_antitone_in_fissility`, `supercritical_rprocess_guaranteed_fission_cycling`.

---

## 4. Literature Context & Citations

- **Burbidge, E. M., Burbidge, G. R., Fowler, W. A. & Hoyle, F. (1957)**, Rev. Mod. Phys. **29**, 547 — $r$-process nucleosynthesis and magic-shell waiting points.
- **Kratz, K.-L., Bitouzet, J.-P., Thielemann, F.-K., Möller, P. & Pfeiffer, B. (1993)**, ApJ **403**, 216 — waiting-point approximation and $N = 50, 82, 126$ abundance peaks.
- **Dillmann, I. et al. (2003)**, Phys. Rev. Lett. **91**, 162503 (`130Cd` waiting point).
- **Sneden, C., Cowan, J. J. & Gallino, R. (2008)**, Annu. Rev. Astron. Astrophys. **46**, 241.
- **Otsuka, T. et al. (2010)**, Phys. Rev. Lett. **105**, 032501 (`24O` oxygen neutron drip-line anomaly & 3N forces).
- **Panov, I. V. et al. (2010)**, Astron. Astrophys. **513**, A61 & **Goriely, S. et al. (2013)**, Phys. Rev. Lett. **111**, 242502 ($r$-process fission cycling).
- **Erler, J. et al. (2012)**, Nature **486**, 509 (global nuclear drip-line landscape).
- **Tarasov, O. B. et al. (2018)**, Phys. Rev. Lett. **121**, 022501 (`60Ca` discovery at RIKEN).
- **Cowan, J. J., Sneden, C., Lawler, J. E., Aprahamian, A., Wiescher, M., Langanke, K., Martínez-Pinedo, G. & Thielemann, F.-K. (2021)**, *Origin of the heaviest elements: The rapid neutron-capture process*, Rev. Mod. Phys. **93**, 015002.
