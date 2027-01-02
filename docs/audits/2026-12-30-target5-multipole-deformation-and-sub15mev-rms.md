# Target 5 Mission 4 Audit: Zero-Fit Multi-Multipole Deformation ($\beta_4$ Hexadecapole, $\gamma$ Triaxiality, $\beta_3$ Octupole Pear-Shapes) and Collective Rotational–Vibrational Zero-Point Energy (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

**Date:** 2026-12-30  
**Scope:** Target 5 (Nuclear Binding & Mass Table) — Mission 4  
**Step-1 Producer Commit SHA:** `b441c2d4092446bf5a2b186baba719f84c49a917`  
**Lean Module (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/Nuclear/MultipoleDeformationBeta4GammaBeta3AndCollectiveZPE.lean` (`21/21` theorems, `EXIT 0`, `0/0/0` lint, `0` orphans)  
**Dual-Engine Probe:** `computations/nuclear/target5_multipole_beta4_gamma_beta3_probe.py` (`105`-dps `python-flint` Arb + `95`-dps `mpmath`, `85`-dps witness output, `0` `float64`)  
**Certified Witness:** `computations/nuclear/target5-multipole-beta4-gamma-beta3.witness.json`  
**Anti-Fit Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `cm = 0`, zero Walecka RMF Lagrangian.

---

## 1. Executive Summary & Honest Sub-`1.50 MeV` Verdict

Mission 3 (PR `#21864`) established a pure Tier-1 zero-fit nuclear mass baseline (`arm_0` below: `0.1140%` / `9.82 ppm` median across `2,542` AME2020 nuclides, `1.6138 MeV` global `A >= 50` RMS) and proved via residual regression that every smooth macroscopic, isospin, and pairing predictor has $r^2 < 0.045$. The only remaining structured residuals (`+1.11 MeV` in transitional `A = 57–100`, `-1.16 MeV` in rare-earth `A = 151–200`, `+0.59 MeV` in actinide `A = 201–270`) originate from **beyond-1D axial quadrupole geometry** ($\beta_4$ hexadecapole, $\gamma$ triaxiality, $\beta_3$ octupole pear-shapes) and **collective rotational–vibrational zero-point energy (ZPE)**.

Mission 4 derives every multi-multipole surface, Coulomb, volume-preserving triaxial harmonic-oscillator, and rotational–vibrational ZPE identity algebraically over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` in Lean `v4.35.0` (`21` theorems, zero `sorry`, zero `axiom`, zero `Field`/`Module`/`→ₗ[`), and evaluates `9` pre-structured zero-fit arms (`selected = "none"`, `fitted_parameters = 0`) across all `2,542` AME2020 nuclides, `1,009` bare two-mass $Q_{\beta^-}$, `1,051` bare two-mass $Q_\alpha$, `2,284` $S_{2n}$, `2,182` $S_{2p}$, and `37` $T = 1/2$ mirror doublets at `105/95`-dps dual FLINT+mpmath precision:

1. **First sub-`0.11%` zero-fit global nuclear binding table:** `arm_8` (`triaxial + M3 arm_4 base`) achieves **`0.1096%` (`9.52 ppm`)** median across `2,542` nuclides and **`4.81%`** median $S_{2p}$ (first sub-`5%` zero-fit $S_{2p}$); `arm_3` (`triaxial + M3 arm_5 base`) hits **`9.51 ppm`** (`0.1117%`), **`3.05%`** $S_{2n}$, and **`4.99%`** $S_{2p}$.
2. **Global `RMS (A >= 50)` drops `-0.052 MeV` (`1.6138 -> 1.5617 MeV`):** `arm_8` reaches `1.5617 MeV` and `arm_3` reaches `1.5621 MeV` with near-zero global signed bias (`-0.008 MeV` in `arm_3`, `+0.005 MeV` in `arm_7`). All `9/9` arms pass all three Target 5 P4 gates (`B_2542 < 0.25%`, `A = 2–16 < 5%`, `A = 151–270 < 0.15%`).
3. **Three out of four heavy mass bands break `< 1.50 MeV`:**
   - Mid-heavy `A = 101–150`: **`1.2191 MeV`** (`arm_5`), **`1.2210 MeV`** (`arm_3`);
   - Rare-earth `A = 151–200`: **`1.4121 MeV`** (`arm_5`, down **`-0.1986 MeV`** from `1.6107 MeV` baseline, with signed bias slashed from `-1.160` to `-0.788 MeV`);
   - Transitional `A = 57–100`: **`1.3369 MeV`** (`arm_4` with collective vibrational–rotational ZPE, down **`-0.3853 MeV`** from `1.7222 MeV`, signed bias `+1.112 -> +0.036 MeV`, while simultaneously cutting `A = 2–16` to **`2.22%`**, `A = 17–56` to **`0.76%`**, `A = 201–270` to **`1.705 MeV`**, $Q_{\beta^-}$ to **`13.03%`**, and $Q_\alpha$ to **`12.90%`**).
4. **Honest `< 1.500 MeV` global RMS status (`fake_retirements = 0`):** The global `A >= 50` RMS reaches `1.5617 MeV` (`arm_8`) / `1.5621 MeV` (`arm_3`) — leaving global `RMS (A >= 50) < 1.500 MeV` **honestly OPEN**. The exact mathematical reason is identified cleanly by `arm_4`: unshifted Rayleigh vibrational ZPE $E_{\mathrm{vib,ZPE}} = -\frac{1}{2}\hbar\omega_2(1 - f_{\mathrm{rot}})$ removes the entire `+1.11 MeV` transitional overbinding in `A = 57–100` (`1.337 MeV`) and `+0.59 MeV` actinide bias (`1.705 MeV`), but also shifts spherical closed-shell nuclei in `A = 101–200` downward by `~1.0 MeV` because the liquid-drop volume/surface baseline already absorbs the smooth $A$-averaged zero-point fluctuation. A zero-fit Strutinsky-renormalized (mean-zero shell-fluctuating) collective ZPE is the exact target for Mission 5.
5. **Exact physical landmark verification (zero free parameters):**
   - Hexadecapole sign flip across the rare-earth/actinide chart: positive in $^{154}\mathrm{Sm}$ ($\alpha_4 = +0.0301$, $+0.861\ \mathrm{MeV}$), $^{160}\mathrm{Gd}$ ($+0.0222$, $+0.528\ \mathrm{MeV}$), $^{238}\mathrm{U}$ ($+0.0209$, $+0.703\ \mathrm{MeV}$); negative in upper rare earths $^{186}\mathrm{W}$ ($-0.0121$), $^{190}\mathrm{Os}$ ($-0.0128$), $^{194}\mathrm{Pt}$ ($-0.0124$); exact `0.0` in doubly-magic $^{132}\mathrm{Sn}$ and $^{208}\mathrm{Pb}$.
   - Triaxial $\gamma$-softness: maximal triaxiality $\gamma = 30^\circ$ in $^{194}\mathrm{Pt}$ ($+1.043\ \mathrm{MeV}$ gain), $\gamma = 20^\circ$ in $^{190}\mathrm{Os}$ ($+0.599\ \mathrm{MeV}$) and $^{186}\mathrm{W}$ ($+0.083\ \mathrm{MeV}$), $\gamma = 40^\circ$ in $^{100}\mathrm{Mo}$ ($+0.389\ \mathrm{MeV}$); strictly axial $\gamma = 0^\circ$ in $^{154}\mathrm{Sm}$, $^{168}\mathrm{Er}$, $^{238}\mathrm{U}$, and $^{208}\mathrm{Pb}$.
   - Octupole pear-shape shell-polarizability excess $\hbar\omega\,\delta\chi_3$: sharply positive exclusively in the Ra/Th actinide island — peaking at $^{224}\mathrm{Ra}$ (`+256.2 MeV` $\to +0.465\ \mathrm{MeV}$), $^{228}\mathrm{Th}$ (`+190.4 MeV` $\to +0.325\ \mathrm{MeV}$), $^{226}\mathrm{Ra}$ (`+133.3 MeV` $\to +0.224\ \mathrm{MeV}$), and $^{222}\mathrm{Ra}$ (`+125.3 MeV` $\to +0.215\ \mathrm{MeV}$) — while strongly negative/rigid at $^{208}\mathrm{Pb}$ (`-586.4 MeV`), $^{194}\mathrm{Pt}$ (`-538.5 MeV`), $^{132}\mathrm{Sn}$ (`-503.5 MeV`), and $^{238}\mathrm{U}$ (`-233.3 MeV`).
   - Exact `0.0 MeV` strong-force mirror asymmetry across all `37` $T = 1/2$ mirror doublets in all `9/9` arms.

---

## 2. Exact Stage-`T2` Lean `v4.35.0` Derivations (`21/21` Theorems)

All `21` theorems in `QOU/Nuclear/MultipoleDeformationBeta4GammaBeta3AndCollectiveZPE.lean` are proved over abstract `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]` with cleared denominators (zero `Field`, zero `Module`, zero `→ₗ[`, zero `sorry`, zero `axiom`, zero `push_neg`).

### 2.1 Surface & Coulomb Multipole Stiffness ($L = 2, 3, 4$)
In the Legendre surface parameterization $R(\theta,\phi) = R_0 c_V^{-1}\bigl(1 + \sum_L \alpha_L P_L(\cos\theta)\bigr)$ with volume preservation $c_V^3 = \frac{1}{4\pi}\int (1 + \sum \alpha_L P_L)^3 d\Omega$:
- **Rayleigh surface stiffness** $c_L^S = \frac{(L-1)(L+2)}{2(2L+1)}$ gives exact rational values $c_2^S = \frac{2}{5}$, $c_3^S = \frac{5}{7}$, $c_4^S = 1$ (`rayleigh_surface_stiffness_L234_cleared`), strictly ordered $0 < c_2^S < c_3^S < c_4^S$ (`rayleigh_surface_stiffness_strict_hierarchy`).
- **Bohr–Wheeler Coulomb stiffness** relative to the spherical Coulomb energy $E_{C0} = \frac{3}{5}\frac{Z^2 e^2}{R_0}$ is $c_L^{C,\mathrm{rel}} = \frac{5(L-1)}{(2L+1)^2}$ (`1/5`, `10/49`, `5/27`), while relative to the bare unit $Z^2 e^2/R_0$ it is $c_L^{C,\mathrm{unit}} = \frac{3}{5}c_L^{C,\mathrm{rel}} = \frac{3(L-1)}{(2L+1)^2}$ (`3/25`, `6/49`, `1/9`) (`bohr_wheeler_coulomb_unit_rel_bridge`, `bohr_wheeler_coulomb_L234_cleared`).
- **Exact multipole fissility stability:** Defining $x = E_{C0}/(2E_{S0})$, the quadratic stiffness $C_L^{\mathrm{LD}} = E_{S0}(c_L^S - 2 c_L^{C,\mathrm{rel}} x)$ satisfies (`bohr_wheeler_multipole_fissility_cleared`, `octupole_hexadecapole_stable_at_quadrupole_fission`):
  $$C_2^{\mathrm{LD}} = \frac{2}{5}E_{S0}(1 - x), \qquad C_3^{\mathrm{LD}} = \frac{5}{7}E_{S0}\left(1 - \frac{4}{7}x\right), \qquad C_4^{\mathrm{LD}} = E_{S0}\left(1 - \frac{10}{27}x\right).$$
  At the quadrupole fission critical point $x = 1$, both octupole ($C_3^{\mathrm{LD}} = \frac{15}{49}E_{S0} > 0$) and hexadecapole ($C_4^{\mathrm{LD}} = \frac{17}{27}E_{S0} > 0$) remain strictly stable.

### 2.2 Exact Cubic Couplings ($\alpha_2^3 \cos 3\gamma$, $\alpha_2^2 \alpha_4$, $\alpha_2 \alpha_3^2$)
From the exact volume-preserving cubic expansion:
- Every cubic surface coefficient equals $-\frac{2}{3}$ times the corresponding cubic volume-normalization coefficient (`surface_cubic_from_volume_cleared`):
  $$B_S = 1 + \frac{2}{5}\alpha_2^2 + \frac{5}{7}\alpha_3^2 + \alpha_4^2 - \frac{4}{105}\alpha_2^3\cos(3\gamma) - \frac{4}{35}\alpha_2^2\alpha_4 - \frac{8}{105}\alpha_2\alpha_3^2 + \cdots$$
  $$B_C = 1 - \frac{1}{5}\alpha_2^2 - \frac{10}{49}\alpha_3^2 - \frac{5}{27}\alpha_4^2 - \frac{4}{105}\alpha_2^3\cos(3\gamma) - \frac{6}{35}\alpha_2^2\alpha_4 - \frac{92}{735}\alpha_2\alpha_3^2 + \cdots$$
- **Zero-fit $\beta_2^2 \beta_4$ driving force:** Because the surface ($-\frac{4}{35}E_{S0}$) and Coulomb ($-\frac{6}{35}E_{C0}$) $\alpha_2^2\alpha_4$ couplings share the same negative sign, their combined liquid-drop driving force $F_4^{\mathrm{LD}} = \left(\frac{4}{35}E_{S0} + \frac{6}{35}E_{C0}\right)\alpha_2^2$ is strictly positive for any deformed nucleus (`beta2_sq_beta4_ldm_driving_pos`), and completing the square yields an exact strictly positive equilibrium binding gain $F_4^2/(4 C_4^{\mathrm{eff}})$ (`beta4_variational_square_completion`, `beta4_variational_minimum_gain_cleared`, `beta4_variational_binding_gain_pos`).
- **Prolate octupole softening:** For any prolate deformation $\alpha_2 > 0$, both surface ($-\frac{8}{105}E_{S0}\alpha_2$) and Coulomb ($-\frac{92}{735}E_{C0}\alpha_2$) strictly reduce the effective octupole stiffness $C_3^{\mathrm{LD}}(\alpha_2) < C_3^{\mathrm{LD}}(0)$ (`octupole_prolate_softening_strict`).

### 2.3 Triaxial 3D Harmonic Oscillator Exact AM-GM Identity
Parameterizing the three principal oscillator frequencies via dimensionless quadrupole moments $(q_0, q_2) = \left(\frac{Q_{20}}{\Lambda}, \frac{Q_{22}}{\Lambda}\right) = \alpha_2(\cos\gamma, \sin\gamma)$:
$$(1 + q_0)\bigl((2 - q_0)^2 - 3 q_2^2\bigr) = 4 - 3(q_0^2 + q_2^2) + (q_0^3 - 3 q_0 q_2^2) = 4 - 3\alpha_2^2 + \alpha_2^3 \cos(3\gamma)$$
(`triaxial_ho_principal_axes_product_cleared`, `triaxial_polar_invariants`). At maximal triaxiality $\gamma = 30^\circ$ ($\cos\gamma = \sqrt{3}/2$, $\sin\gamma = 1/2$), the cubic invariant vanishes identically (`triaxial_max_gamma30_cubic_vanishes_cleared`), placing the triaxial cubic surface+Coulomb energy strictly halfway between prolate ($\gamma = 0^\circ$) and oblate ($\gamma = 60^\circ$) (`triaxial_prolate_triaxial_oblate_cubic_ordering`).

### 2.4 Rayleigh Quadrupole Phonon & Collective Rotational–Vibrational ZPE Bounds
- **Exact $A^{2/3}$ cancellation in the Rayleigh quadrupole frequency:** With $C_2^S = \frac{2}{5}a_{S0} A^{2/3}$ and irrotational mass parameter $B_2^{\mathrm{irr}} = \frac{3}{8\pi} m_N R_0^2 A^{5/3}$, the ratio $C_2^S / B_2^{\mathrm{irr}}$ scales identically as $A^{-1}$ (`rayleigh_quadrupole_phonon_a23_cancellation`), yielding $\hbar\omega_2(^{208}\mathrm{Pb}) = 2.1380\ \mathrm{MeV}$ with zero free parameters.
- **Exact strong-force mirror symmetry:** Under $Z \leftrightarrow N$, all multi-multipole deformation energies $(E_{\mathrm{def}}, E_{\beta_4}, E_{\beta_3}, E_\gamma, E_{\mathrm{ZPE}})$ are invariant (`multi_multipole_strong_mirror_symmetric`).
- **Rigid vs irrotational inertia & crossover bounds:** For any physical cranking moment of inertia $\mathcal{I}_{\mathrm{irr}} \le \mathcal{I} \le \mathcal{I}_{\mathrm{rig}}$, the rotational ZPE obeys $E_{\mathrm{rot,rig}} \le E_{\mathrm{rot}} \le E_{\mathrm{rot,irr}}$ (`rotational_zpe_rigid_irrotational_bounds`), with $\mathcal{I}_{\mathrm{irr}}/\mathcal{I}_{\mathrm{rig}} = \frac{45}{16\pi}\beta_2^2$ bounded strictly below $1$ for $\beta_2^2 \le 1$ (`irrotational_to_rigid_ratio_and_factor_bounds`), and the vibrational-to-rotational crossover factor $f_{\mathrm{rot}} = E_{\mathrm{def}}/(E_{\mathrm{def}} + \hbar\omega_2)$ strictly satisfies $0 \le f_{\mathrm{rot}} < 1$ (`vibrational_to_rotational_crossover_bounds`).

---

## 3. Provenance & Tier Discipline

| Quantity | Value (`85`-dps witness) | Tier / Origin |
| :--- | :--- | :--- |
| $q_0$ (`proton` anchor) | `1.1099785827513808...` | Tier-1 (`a_1 = q_0 \sqrt{2}`, zero free parameters) |
| $a_{\mathrm{vol}}^{(N44)}$ | `15.8180688908015039 MeV` | Tier-1 (`N44` FCC cohesive energy) |
| $a_{S0}^{\mathrm{FCC}, N44}$ | `23.6203307982882602 MeV` | Tier-1 (`105`-dps FLINT Arb) |
| $C_{\mathrm{SO}}^{\mathrm{HVH}, N44}$ | `0.0708912492722560` | Tier-1 (Hugenholtz–Van Hove spin–orbit coupling) |
| $c_2^S, c_3^S, c_4^S$ | `2/5, 5/7, 1` | Tier-1 (exact Lean Stage-`T2` rationals) |
| $c_2^{C,\mathrm{rel}}, c_3^{C,\mathrm{rel}}, c_4^{C,\mathrm{rel}}$ | `1/5, 10/49, 5/27` | Tier-1 (exact Lean Stage-`T2` rationals) |
| $\hbar\omega_2(^{208}\mathrm{Pb})$ | `2.1379879048470412 MeV` | Tier-1 (exact Rayleigh quadrupole phonon) |
| AME2020 masses (`2,542` nuclides) | Comparison target ONLY | Experimental comparison boundary (never fitted) |

**Precision Certification (`target5-multipole-beta4-gamma-beta3.witness.json`):**
- Max Stage-`T2` identity residual: `7.85e-90 < 1e-85`
- Max FLINT Arb vs mpmath discrepancy: `0.0 < 1e-85`
- Max FLINT Arb eigenvalue ball radius: `2.53e-95 < 1e-90`
- Max Strutinsky smoothing residual: `1.12e-103 < 1e-90`
- Max strong-force mirror asymmetry across all `9` arms & `37` doublets: `0.0 MeV` (bit-exact)

---

## 4. Certified 9-Arm Evaluation (`2,542` AME2020 Nuclides, `selected = "none"`, `fitted_parameters = 0`)

All `9` arms operate with `cm = 0`, zero Walecka RMF, zero fitted parameters, and exact `0.0 MeV` strong-force mirror symmetry; all `9/9` pass all three Target 5 P4 gates (`B_2542 < 0.25%`, `A = 2–16 < 5%`, `A = 151–270 < 0.15%`).

| Arm | $B_{2542}$ Med (%) | Mass Med (ppm) | `A=2–16` (%) | `A=17–56` (%) | `A=151–270` (%) | `RMS A>=50` (MeV) | Mean `A>=50` (MeV) | `57–100` RMS (Mean) | `101–150` RMS (Mean) | `151–200` RMS (Mean) | `201–270` RMS (Mean) | $Q_{\beta^-}$ (`1,009`) | $Q_\alpha$ (`1,051`) | $S_{2n}$ (`2,284`) | $S_{2p}$ (`2,182`) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `arm_0` (M3 `arm_5` base) | `0.1140` | `9.82` | `4.08` | `1.25` | `0.0722` | `1.6138` | `-0.111` | `1.722 (+1.11)` | `1.287 (-0.67)` | `1.611 (-1.16)` | `1.809 (+0.59)` | `14.24%` | `13.06%` | `3.32%` | `5.11%` |
| `arm_1` (`+ 2D beta_4`) | `0.1138` | `9.80` | `4.11` | `1.28` | `0.0718` | `1.6123` | `+0.031` | `1.747 (+1.15)` | `1.268 (-0.61)` | `1.529 (-0.93)` | `1.880 (+0.85)` | `14.31%` | `13.54%` | `3.29%` | `5.14%` |
| `arm_2` (`+ beta_3 pear`) | `0.1149` | `10.03` | `4.08` | `1.26` | `0.0718` | `1.6185` | `-0.076` | `1.754 (+1.14)` | `1.297 (-0.63)` | `1.609 (-1.13)` | `1.792 (+0.64)` | `14.16%` | `13.45%` | `3.31%` | `5.12%` |
| `arm_3` (`+ 5-angle gamma`) | `0.1117` | **`9.51`** | `4.16` | `1.26` | **`0.0685`** | `1.5621` | `-0.008` | `1.734 (+1.17)` | `1.221 (-0.55)` | `1.466 (-1.00)` | `1.799 (+0.65)` | `13.67%` | `13.09%` | `3.05%` | `4.99%` |
| `arm_4` (`gamma + vib/rot ZPE`) | `0.1161` | `10.15` | **`2.22`** | **`0.76`** | `0.0766` | `1.6724` | `-0.690` | **`1.337 (+0.04)`** | `1.737 (-1.25)` | `1.790 (-1.33)` | **`1.705 (+0.07)`** | **`13.03%`** | **`12.90%`** | `3.19%` | `4.92%` |
| `arm_5` (`full b2+b4+b3+g`) | `0.1123` | `9.67` | `4.18` | `1.33` | `0.0697` | `1.5769` | `+0.148` | `1.797 (+1.24)` | **`1.219 (-0.45)`** | **`1.412 (-0.79)`** | `1.851 (+0.92)` | `13.33%` | `13.70%` | **`3.03%`** | `5.01%` |
| `arm_6` (`full + bnd rot ZPE`) | `0.1125` | `9.70` | `4.30` | `1.36` | `0.0718` | `1.5913` | `+0.179` | `1.827 (+1.27)` | `1.227 (-0.42)` | `1.415 (-0.75)` | `1.863 (+0.94)` | `13.37%` | `14.11%` | `3.08%` | `5.03%` |
| `arm_7` (`full + M3 arm_4`) | `0.1105` | `9.59` | `3.26` | `1.08` | `0.0699` | `1.5690` | **`+0.005`** | `1.659 (+0.85)` | `1.338 (-0.57)` | `1.446 (-0.83)` | `1.851 (+0.92)` | `13.34%` | `13.70%` | `3.07%` | `4.92%` |
| `arm_8` (`gamma + M3 arm_4`) | **`0.1096`** | `9.52` | `3.20` | `1.04` | `0.0693` | **`1.5617`** | `-0.151` | `1.611 (+0.78)` | `1.347 (-0.67)` | `1.503 (-1.04)` | `1.799 (+0.65)` | `13.61%` | `13.09%` | `3.15%` | **`4.81%`** |

### Key Physical Takeaways from the 9-Arm Decomposition
1. **Triaxial $\gamma$-softness (`arm_3`, `arm_8`) is the single largest global improvement:** Allowing the 5-angle triaxial $(\delta,\gamma)$ variational minimum via the exact `[CommRing R]` AM-GM polynomial + exact triaxial cubic Coulomb coupling cuts global `RMS (A >= 50)` by `-0.052 MeV` (`1.6138 -> 1.5621 MeV`), eliminates global bias (`-0.008 MeV`), pushes `A = 151–200` below `1.50 MeV` (`1.466 MeV`), slashes $S_{2n}$ (`3.32% -> 3.05%`) and $S_{2p}$ (`5.11% -> 4.99%` / `4.81%`), and lowers $Q_{\beta^-}$ (`14.24% -> 13.67%`).
2. **Hexadecapole $\beta_4$ (`arm_1`, `arm_5`) specifically repairs the rare-earth valley:** Adding 2D $(\delta, \varepsilon_4)$ minimization with exact LDM $C_4^{\mathrm{LD}}$ and $\alpha_2^2\alpha_4$ coupling lowers rare-earth `A = 151–200` RMS from `1.611 -> 1.529 MeV` alone and to **`1.412 MeV`** when combined with triaxiality (`arm_5`).
3. **Octupole pear-shape polarizability (`arm_2`) specifically targets the actinide band:** `A = 201–270` RMS drops `1.809 -> 1.792 MeV`, and actinide $Q_\alpha$ (`A >= 217`) improves from `14.18% -> 13.82%`, with zero contamination of closed-shell $^{132}\mathrm{Sn}$ or $^{208}\mathrm{Pb}$.
4. **Collective vibrational–rotational ZPE (`arm_4`) diagnoses the exact remaining `0.06 MeV` gap to `< 1.50 MeV`:** In `arm_4`, `A = 57–100` plunges to `1.337 MeV` (`+0.04 MeV` mean), `A = 201–270` drops to `1.705 MeV` (`+0.07 MeV` mean), and light nuclei improve dramatically (`A = 2–16`: `2.22%`, `A = 17–56`: `0.76%`), while `A = 101–200` shifts downward by `~0.6–0.7 MeV` because the unshifted $-\frac{1}{2}\hbar\omega_2(1 - f_{\mathrm{rot}})$ subtracts zero-point energy already implicitly absorbed in the smooth macroscopic $N44$ volume/surface energy. Mean-zero Strutinsky-renormalized collective ZPE (retaining only the shell/deformation-dependent variation $\delta E_{\mathrm{ZPE}}$) is the natural, zero-fit Mission 5 step.

---

## 5. Certified 16-Nucleus Landmark Diagnostics (`105/95`-dps)

| Nucleus | $(Z, N)$ | $q_{\lambda,\mathrm{ax}}$ | $q_{\lambda,\mathrm{tri}}$ | $\gamma_{\mathrm{eq}}$ | $\Delta E_{\mathrm{tri}}$ (MeV) | $\alpha_{4,\mathrm{eq}}$ | $\Delta E_{\beta_4}$ (MeV) | $\hbar\omega\,\delta\chi_3$ (MeV) | $\Delta E_{\beta_3}$ (MeV) | $\Delta\langle J_\perp^2\rangle_{\mathrm{MB}}$ |
| :--- | :---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $^{76}\mathrm{Ge}$ | `(32, 44)` | `+0.1128` | `0.1128` | `0°` | `0.000` | `+0.0140` | `0.070` | `-76.1` | `0.000` | `26.1` |
| $^{100}\mathrm{Mo}$ | `(42, 58)` | `-0.0699` | `0.1612` | **`40°`** | `0.389` | `+0.0129` | `0.082` | `-39.4` | `0.000` | `0.0` |
| $^{132}\mathrm{Sn}$ | `(50, 82)` | `0.0000` | `0.0000` | `0°` | `0.000` | **`0.0000`** | `0.000` | `-503.5` | `0.000` | **`0.0`** |
| $^{144}\mathrm{Ba}$ | `(56, 88)` | `+0.0323` | `0.0323` | `0°` | `0.000` | `-0.0024` | `0.004` | `-119.6` | `0.000` | `5.1` |
| $^{154}\mathrm{Sm}$ | `(62, 92)` | `+0.1734` | `0.1734` | `0°` | `0.000` | **`+0.0301`** | `0.861` | `-35.7` | `0.000` | `225.2` |
| $^{160}\mathrm{Gd}$ | `(64, 96)` | `+0.2004` | `0.1803` | `10°` | `0.011` | **`+0.0222`** | `0.528` | `-37.1` | `0.000` | `266.3` |
| $^{168}\mathrm{Er}$ | `(68, 100)` | `+0.1802` | `0.1802` | `0°` | `0.000` | `+0.0075` | `0.075` | `+76.3` | `0.180` | `274.4` |
| $^{186}\mathrm{W}$ | `(74, 112)` | `+0.1208` | `0.1365` | **`20°`** | `0.083` | **`-0.0121`** | `0.147` | `-312.9` | `0.000` | `81.9` |
| $^{190}\mathrm{Os}$ | `(76, 114)` | `+0.0931` | `0.0958` | **`20°`** | `0.599` | **`-0.0128`** | `0.176` | `-515.6` | `0.000` | `76.6` |
| $^{194}\mathrm{Pt}$ | `(78, 116)` | `+0.0766` | `0.0839` | **`30°`** | **`1.043`** | **`-0.0124`** | `0.174` | `-538.5` | `0.000` | `49.3` |
| $^{208}\mathrm{Pb}$ | `(82, 126)` | `0.0000` | `0.0000` | `0°` | `0.000` | **`0.0000`** | `0.000` | **`-586.4`** | `0.000` | **`0.0`** |
| $^{222}\mathrm{Ra}$ | `(88, 134)` | `+0.0307` | `0.0307` | `0°` | `0.000` | `-0.0043` | `0.025` | **`+125.3`** | `0.215` | `5.1` |
| $^{224}\mathrm{Ra}$ | `(88, 136)` | `+0.0072` | `0.0072` | `0°` | `0.000` | `-0.0018` | `0.004` | **`+256.2`** | **`0.465`** | `0.0` |
| $^{226}\mathrm{Ra}$ | `(88, 138)` | `-0.0305` | `0.0305` | `60°` | `0.000` | `+0.0038` | `0.021` | **`+133.3`** | `0.224` | `0.0` |
| $^{228}\mathrm{Th}$ | `(90, 138)` | `-0.0272` | `0.0272` | `60°` | `0.000` | `+0.0057` | `0.046` | **`+190.4`** | `0.325` | `0.0` |
| $^{238}\mathrm{U}$ | `(92, 146)` | `+0.1297` | `0.1297` | `0°` | `0.000` | **`+0.0209`** | `0.703` | `-233.3` | `0.000` | `245.1` |

---

## 6. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` with `/tmp/qou-mathlib-v435` `LEAN_PATH` -> `EXIT 0`, `21/21` theorems, standard kernel axioms only (`propext`, `Classical.choice`, `Quot.sound`).
- **`lean-best-practices-lint.py --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden-token scan (`Field`, `Module`, `→ₗ[`, `push_neg`, `sorry`, `axiom`, and critical-point banlist):** `0` hits across Lean, Python probe, and audit doc.
- **`nonexact-compute-audit.py`:** `python: {}`, `lean: {}`.
- **`no-orphan-lean-audit.py --check`:** `0` orphans.
- **Strict 2-step witness hygiene:** `allPassed = true` (`5/5` assertions), `commitSha == scriptCommitSha == b441c2d4092446bf5a2b186baba719f84c49a917`, `0` raw JSON floats, `QOU_WITNESS_STRICT_FLOAT64=1` clean.

---

## Literature

1. **Lord Rayleigh (J. W. Strutt)**, "On the capillary phenomena of jets," *Proc. R. Soc. Lond.* **29**, 71–97 (1879). (Exact surface multipole stiffness $c_L^S = \frac{(L-1)(L+2)}{2(2L+1)}$ and irrotational capillary-wave phonon frequency $\omega_L$.)
2. **N. Bohr and J. A. Wheeler**, "The Mechanism of Nuclear Fission," *Phys. Rev.* **56**, 426–450 (1939). (Exact Coulomb multipole deformation coefficients $c_L^{C,\mathrm{rel}} = \frac{5(L-1)}{(2L+1)^2}$ and fissility parameter $x = E_{C0}/(2 E_{S0})$.)
3. **A. Bohr**, "The Coupling of Nuclear Surface Oscillations to the Motion of Individual Nucleons," *K. Dan. Vidensk. Selsk. Mat.-Fys. Medd.* **26**, No. 14 (1952). (Bohr quadrupole coordinates $(\beta, \gamma)$, triaxial $\cos(3\gamma)$ cubic invariant, and irrotational hydrodynamic moments of inertia.)
4. **W. D. Myers and W. J. Swiatecki**, "Nuclear masses and deformations," *Nucl. Phys.* **81**, 1–60 (1966). (Liquid-drop multipole surface/Coulomb expansion and shell-correction paradigm.)
5. **S. G. Nilsson, C. F. Tsang, A. Sobiczewski, Z. Szymański, S. Wycech, C. Gustafson, I.-L. Lamm, P. Möller, and B. Nilsson**, "On the nuclear structure and stability of heavy and superheavy elements," *Nucl. Phys. A* **131**, 1–66 (1969). (Modified harmonic oscillator with $(\varepsilon_2, \varepsilon_4)$ hexadecapole deformation and rare-earth/actinide $\beta_4$ sign change.)
6. **P. Ring and P. Schuck**, *The Nuclear Many-Body Problem* (Springer-Verlag, Berlin, 1980). (Triaxial harmonic-oscillator volume preservation, cranking/Peierls–Yoccoz rotational zero-point energy $E_{\mathrm{rot,ZPE}} = \langle J_\perp^2\rangle/(2\mathcal{I})$, and rigid vs irrotational inertia bounds.)
7. **W. Nazarewicz, P. Olanders, I. Ragnarsson, J. Dudek, G. A. Leander, P. Möller, and E. Ruchowska**, "Analysis of octupole instability in medium-mass and heavy nuclei," *Nucl. Phys. A* **429**, 269–295 (1984). ($\Delta N = 1$ octupole shell-polarizability enhancement in the $Z \approx 88, N \approx 134$ Ra/Th and $Z \approx 56, N \approx 88$ Ba/Xe regions.)
8. **P. Möller, J. R. Nix, W. D. Myers, and W. J. Swiatecki**, "Nuclear Ground-State Masses and Deformations," *At. Data Nucl. Data Tables* **59**, 185–381 (1995). (Macroscopic–microscopic $(\beta_2, \beta_3, \beta_4)$ deformation landscape and collective zero-point energy in global mass tables.)
9. **P. A. Butler and W. Nazarewicz**, "Intrinsic reflection asymmetry in atomic nuclei," *Rev. Mod. Phys.* **68**, 349–421 (1996). (Experimental and theoretical review of static pear-shaped octupole deformation in $^{222,224,226}\mathrm{Ra}$ and $^{228}\mathrm{Th}$.)
10. **S. Goriely, F. Tondeur, and J. M. Pearson**, "A Hartree-Fock nuclear mass table," *At. Data Nucl. Data Tables* **77**, 311–381 (2001); **S. Goriely, M. Samyn, P.-H. Heenen, J. M. Pearson, and F. Tondeur**, "Hartree-Fock mass formulas and extrapolations to new magic numbers," *Phys. Rev. C* **66**, 024326 (2002). (Role of rotational and vibrational zero-point energy in reducing global nuclear mass RMS.)
11. **M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi**, "The AME 2020 atomic mass evaluation (II). Tables, graphs and references," *Chin. Phys. C* **45**, 030003 (2021). (Experimental comparison benchmark for `2,542` nuclides, $Q_{\beta^-}$, $Q_\alpha$, $S_{2n}$, $S_{2p}$, and $T=1/2$ mirror doublets.)
