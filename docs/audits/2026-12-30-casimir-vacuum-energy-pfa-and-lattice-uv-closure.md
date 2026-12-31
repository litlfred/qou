# Quantum Casimir Effect ($\pi^2/240$ Parallel-Plate Pressure, $\pi^3/360$ Sphere–Plate PFA), $\zeta(-3) = 1/120$ Vacuum Modes, Thermal Crossover, and `4D A_4^*` Lattice UV-Cutoff Clearance

**Date:** 2026-12-30  
**Scope:** Electromagnetic Casimir vacuum pressure, Derjaguin Proximity Force Approximation (`PFA`), room-temperature (`300 K`) & cryogenic (`4.2 K`) quantum-to-thermal crossover, and discrete `4D A_4^*` Planck UV-cutoff compatibility in QOU.  
**Lean Formalization:** [`CasimirVacuumEnergyPFAAndLatticeUVBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CasimirVacuumEnergyPFAAndLatticeUVBridge.lean) (Stage-`T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `14` theorems/premises, `0` warnings).  
**Dual-Engine Certified Probe:** [`casimir_vacuum_energy_pfa_and_lattice_uv_probe.py`](../../computations/standard_model/casimir_vacuum_energy_pfa_and_lattice_uv_probe.py) (`python-flint` `128`-dps `arb` cross-checked against `mpmath` `120`-dps inside `with mp.workdps(120):`, `85`-dps witness output, `64` certified quantities, max cross-engine discrepancy `4.20e-120`, max internal algebraic residual `0e-130`, `0` numerical quadrature calls).  
**Stamped Witness:** [`casimir-vacuum-energy-pfa-and-lattice-uv.witness.json`](../../computations/standard_model/casimir-vacuum-energy-pfa-and-lattice-uv.witness.json).  
**Honesty & Anti-Fit Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, **`F26` (`G_N / M_Pl`) = OPEN**, **Drude-vs-Plasma real-metal Casimir puzzle = OPEN**.

---

## 1. Executive Summary

Extending our sub-micron Casimir/Yukawa screening closure (`#21943`) and nonlinear QED vacuum closure (`#21957`), this audit establishes a complete, zero-fit Stage-`T2` algebraic and `128/120/85`-dps numerical certification of the electromagnetic Casimir effect and its ultraviolet compatibility with QOU's discrete `4D A_4^*` Planck aether:

1. **Pure-Math Exactness from 2019 SI Constants:** Because $h = 6.62607015 \times 10^{-34}\;\mathrm{J\,s}$, $c = 299792458\;\mathrm{m\,s}^{-1}$, and $k_B = 1.380649 \times 10^{-23}\;\mathrm{J\,K}^{-1}$ are exact defining constants of the 2019 SI system, the ideal parallel-plate Casimir coefficient $K_C^{\mathrm{ideal}} = \pi^2 \hbar c / 240$, the sphere–plate PFA force $F_{\mathrm{PFA}} = \pi^3 R \hbar c / (360 d^3)$, the thermal photon wavelength $\lambda_T = \hbar c / (2 k_B T)$, and the $\zeta(3)$ quantum-to-thermal crossover separation $d_{\mathrm{cross}} = \pi^3 \hbar c / (60 \zeta(3) k_B T)$ carry **zero experimental input uncertainty** and are certified to `4.20e-120` cross-engine agreement across `64` quantities.
2. **Parallel-Plate & Sphere–Plate Verification:**
   - Ideal Casimir coefficient: $K_C^{\mathrm{ideal}} = \mathbf{1.30012577324437\;\mathrm{mPa}\cdot\mu\mathrm{m}^4}$ ($1.30012577324437 \times 10^{-27}\;\mathrm{N\,m}^2$), yielding $P_{\mathrm{EM}}(100\;\mathrm{nm}) = \mathbf{13.001258\;\mathrm{Pa}}$, $P_{\mathrm{EM}}(500\;\mathrm{nm}) = \mathbf{20.802012\;\mathrm{mPa}}$, and $P_{\mathrm{EM}}(1.0\;\mu\mathrm{m}) = \mathbf{1.300126\;\mathrm{mPa}}$, reaching $1\;\mathrm{atm}$ (`101325 Pa`) at $d_{1\,\mathrm{atm}} = \mathbf{10.643077\;\mathrm{nm}}$.
   - Against the direct parallel-plate measurement of **`Bressi et al. 2002`** (PRL 88, 041804, chromium-coated silicon plates over `0.5–3.0 μm`), Eq. (4) reports $K_C^{\mathrm{obs}} = (1.22 \pm 0.18) \times 10^{-27}\;\mathrm{N\,m}^2$ ($z = \mathbf{-0.445\sigma}$ from ideal, $-6.16\%$, consistent with the small negative finite-conductivity correction of chromium), while the global drift-corrected fit gives $(1.24 \pm 0.10) \times 10^{-27}\;\mathrm{N\,m}^2$ ($z = \mathbf{-0.601\sigma}$) and dynamical $d^{-5}$ frequency-shift exponent $5.0 \pm 0.1$ (`0.00σ` vs. exact `5`).
   - Exact Derjaguin PFA force at `Decca et al. 2007` radius $R = 150\;\mu\mathrm{m}$ gives $F_{\mathrm{PFA}} = \mathbf{408.4466\;\mathrm{pN}}$ (`100 nm`), $\mathbf{99.7184\;\mathrm{pN}}$ (`160 nm`), $\mathbf{51.0558\;\mathrm{pN}}$ (`200 nm`, exact `8×` halving vs. `16×` parallel-plate halving), and $\mathbf{3.2676\;\mathrm{pN}}$ (`500 nm`).
3. **Room-Temperature (`300 K`) Thermal Crossover:**
   - Thermal wavelength $\lambda_T(300\;\mathrm{K}) = \hbar c / (2 k_B T) = \mathbf{3.816474\;\mu\mathrm{m}}$ (Matsubara wavelength $\hbar c / (k_B T) = 7.632948\;\mu\mathrm{m}$).
   - Exact classical-vs-quantum pressure crossover $P_{\mathrm{th}}(d_{\mathrm{cross}}) = P_{\mathrm{EM}}(d_{\mathrm{cross}})$ occurs at $d_{\mathrm{cross}}(300\;\mathrm{K}) = \pi^3 \hbar c / (60 \zeta(3) k_B T) = \mathbf{3.281449\;\mu\mathrm{m}}$ ($P_{\mathrm{cross}} = \mathbf{11.21302\;\mu\mathrm{Pa}}$), obeying the universal temperature-independent ratio $d_{\mathrm{cross}} / \lambda_T = \pi^3 / (30 \zeta(3)) = \mathbf{0.8598117}$. At liquid-helium temperature (`4.2 K`), $d_{\mathrm{cross}}$ expands to $\mathbf{234.389\;\mu\mathrm{m}}$.
4. **`4D A_4^*` Discrete Lattice & `#21862` Gross–Pitaevskii UV Clearance:**
   - At $d = 100\;\mathrm{nm}$, the ratio $d / \ell_{\mathrm{Pl}} = \mathbf{6.18714 \times 10^{27}}$ suppresses quadratic `4D A_4^*` lattice corrections to $R_{\mathrm{lat}}(100\;\mathrm{nm}) = (\ell_{\mathrm{Pl}} / d)^2 = \mathbf{2.61228 \times 10^{-56}}$ and `#21862` superfluid healing-length corrections ($\xi_{\mathrm{GP}} = \sqrt{6}\,\ell_{\mathrm{Pl}}$) to $R_{\mathrm{GP}}(100\;\mathrm{nm}) = \mathbf{1.56737 \times 10^{-55}}$ — clearing `Decca et al. 2007`'s `0.19%` precision by **more than 52 orders of magnitude**.
5. **Honest Quarantine of Open Boundaries (`fake_retirements = 0`):**
   - The **`~1–5%` Drude-vs-plasma finite-conductivity anomaly** ("Casimir puzzle") in real gold plates at `d ~ 250–1100 nm` is a real open condensed-matter / electromagnetic-dissipation question in Lifshitz theory and is explicitly recorded as **OPEN**.
   - First-principles derivation of $G_N / M_{\mathrm{Pl}}$ (**`F26`**), which enters only the Planck UV-cutoff ratio $(\ell_{\mathrm{Pl}} / d)^2$, remains explicitly **OPEN**.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization Map

All algebraic and strict-order laws are formally proved in [`CasimirVacuumEnergyPFAAndLatticeUVBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CasimirVacuumEnergyPFAAndLatticeUVBridge.lean) over generic `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` without any global typeclass declarations or division:

| Section | Lean Theorem | Exact Cleared Statement |
| :--- | :--- | :--- |
| §1 | `casimir_em_pressure_from_zeta_neg3` | `120 * zetaNeg3 = 1 ∧ 2 * d^4 * P_EM = pi^2 * hbar * c * zetaNeg3 → 240 * d^4 * P_EM = pi^2 * hbar * c` |
| §1 | `casimir_em_twice_scalar_pressure` | `480 * d^4 * P_scalar = pi^2 * hbar * c ∧ P_EM = 2 * P_scalar → 240 * d^4 * P_EM = pi^2 * hbar * c` |
| §1 | `casimir_polarization_uniqueness_and_order` | `P_EM = 2 * P_scalar ∧ 0 < P_scalar ∧ P_scalar < P_EM` |
| §1 | `casimir_halving_sixteen_fold_law` | `2 * d_half = d → P_half = 16 * P_full` |
| §1 | `casimir_strict_inverse_quartic_monotonicity` | `0 < d1 < d2 → 0 < P2 ∧ P2 < P1` |
| §2 | `casimir_energy_to_pressure_virial_relation` | `720 * d^3 * abs_u = pi^2 * hbar * c ∧ P_EM * d = 3 * abs_u` |
| §2 | `casimir_pfa_sphere_plate_identity` | `F_PFA = 2 * pi * R_sph * abs_u → 360 * d^3 * F_PFA = pi^3 * R_sph * hbar * c` |
| §2 | `casimir_pfa_halving_eight_fold_and_slope_separation` | `F_half = 8 * F_full ∧ P_half = 16 * P_full ∧ P_half * F_full = 2 * (P_full * F_half)` |
| §2 | `casimir_pfa_strict_monotonicity` | `0 < d1 < d2 → 0 < F2 ∧ F2 < F1` |
| §3 | `casimir_thermal_to_quantum_crossover_identity` | `pi^3 * hbar * c * P_th = 60 * zeta3 * kB * T * d * P_EM ∧ d_cross * P_th = d * P_EM` |
| §3 | `casimir_thermal_quantum_regime_dichotomy` | `d < d_cross → P_th < P_EM`, `d = d_cross → P_th = P_EM`, `d_cross < d → P_EM < P_th` |
| §3 | `casimir_thermal_wavelength_to_crossover_ratio` | `30 * zeta3 * d_cross = pi^3 * lam_T` |
| §3 | `casimir_a4star_lattice_uv_suppression_bound` | `K * a0 ≤ d ∧ xi_GP^2 = 6 * a0^2 → R_GP = 6 * R_lat ∧ K^2 * R_lat ≤ 1 ∧ K^2 * R_GP ≤ 6` |
| §4 | `casimir_bressi_consistency_envelope`, `casimir_drude_vs_plasma_quarantine_honesty`, `casimir_premises_constructive_nonvacuity_int`, `casimir_vacuum_pfa_thermal_and_uv_master_capstone` | `1`-sigma quadratic consistency, explicit `Drude/F26` OPEN flags, constructive `ℤ` inhabitation, and unified capstone |

---

## 3. Dual-Engine `128/120/85`-dps Certified Quantitative Tables

### 3.1 Parallel-Plate Ideal Casimir Pressure & Vacuum Energy Density

| Gap $d$ | $P_{\mathrm{EM}}(d) = \frac{\pi^2 \hbar c}{240 d^4}$ | $|u_{\mathrm{Cas}}(d)| = \frac{\pi^2 \hbar c}{720 d^3}$ | $P_{\mathrm{th}}(d, 300\;\mathrm{K}) = \frac{\zeta(3) k_B T}{4\pi d^3}$ | $P_{\mathrm{th}} / P_{\mathrm{EM}} = d / d_{\mathrm{cross}}$ | Regime (`300 K`) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `100 nm` | `13.001257732 Pa` | `4.333752577e-7 J/m²` | `0.396204771 Pa` | `0.0304743` | Quantum zero-point |
| `200 nm` | `0.812578608 Pa` (`1/16`) | `5.417190722e-8 J/m²` | `49.5255964 mPa` | `0.0609487` | Quantum zero-point |
| `500 nm` | `20.802012372 mPa` | `3.467002062e-9 J/m²` | `3.16963817 mPa` | `0.152372` | Quantum zero-point |
| `1.0 μm` | `1.300125773 mPa` (`1/16`) | `4.333752577e-10 J/m²` | `0.396204771 mPa` | `0.304743` | Quantum zero-point |
| `3.0 μm` | `16.050935472 μPa` | `1.605093547e-11 J/m²` | `14.6742508 μPa` | `0.914230` | Near crossover |
| `3.281449 μm` ($d_{\mathrm{cross}}$) | `11.213022610 μPa` | `1.226498806e-11 J/m²` | `11.213022610 μPa` | `1.000000` | Exact crossover |
| `10.0 μm` | `0.130012577 μPa` | `4.333752577e-13 J/m²` | `0.396204771 μPa` | `3.047434` | Classical thermal |

### 3.2 Derjaguin PFA Sphere–Plate Benchmark Forces & Experimental Comparison Boundary

| Benchmark Experiment | Geometry | Separation $d$ | Ideal $F_{\mathrm{PFA}} = \frac{\pi^3 R \hbar c}{360 d^3}$ | Reported Measurement / Status (Quarantined) |
| :--- | :--- | :--- | :--- | :--- |
| **`Bressi et al. 2002`** (PRL 88, 041804) | Parallel Cr-coated Si plates | `0.5–3.0 μm` | $K_C = 1.300126\;\mathrm{mPa}\cdot\mu\mathrm{m}^4$ | $K_C = 1.22 \pm 0.18$ (`-0.445σ`); global $1.24 \pm 0.10$ (`-0.601σ`); dyn. exp. $5.0 \pm 0.1$ |
| **`Lamoreaux 1997`** (PRL 78, 5; err. 81, 5475) | Torsion lens $R = 12.5\;\mathrm{cm}$ vs. plate | `0.6 μm` / `1.0 μm` | `1.57580 nN` / `340.372 pN` | Agreement within `5%` of Lifshitz PFA across `0.6–6.0 μm` |
| **`Mohideen & Roy 1998`** (PRL 81, 4549) | AFM sphere $R = 98\;\mu\mathrm{m}$ vs. plate | `100 nm` | `266.8518 pN` | `1.6 pN` rms (`~1%` at `100 nm`) across `0.1–0.9 μm` |
| **`Decca et al. 2007`** (PRD 75, 077101) | MTO Au sphere $R = 150\;\mu\mathrm{m}$ vs. Au plate | `100` / `160` / `200` / `500 nm` | `408.447` / `99.718` / `51.056` / `3.268 pN` | `0.19%` (`160 nm`) to `9.0%` (`750 nm`); excludes Drude, matches plasma |
| **`Chen et al. 2016`** (PRL 116, 221102) | Rotating Au/Si differential MTO | `40–8000 nm` | Casimir background subtracted | Up to `10³×` stronger Yukawa fifth-force bounds |

### 3.3 `4D A_4^*` Planck Lattice & `#21862` Gross–Pitaevskii UV Clearance (`F26 = OPEN`)

| Gap $d$ | $d / \ell_{\mathrm{Pl}}$ | Lattice UV Shift $R_{\mathrm{lat}} = (\ell_{\mathrm{Pl}}/d)^2$ | `#21862` GP Healing Shift $R_{\mathrm{GP}} = (\xi_{\mathrm{GP}}/d)^2 = 6 R_{\mathrm{lat}}$ | Clearance vs. `0.19%` Lab Floor |
| :--- | :--- | :--- | :--- | :--- |
| `10 nm` | `6.18714 × 10²⁶` | `2.61228 × 10⁻⁵⁴` | `1.56737 × 10⁻⁵³` | `> 50` orders of magnitude |
| `100 nm` | `6.18714 × 10²⁷` | `2.61228 × 10⁻⁵⁶` | `1.56737 × 10⁻⁵⁵` | `> 52` orders of magnitude |
| `1.0 μm` | `6.18714 × 10²⁸` | `2.61228 × 10⁻⁵⁸` | `1.56737 × 10⁻⁵⁷` | `> 54` orders of magnitude |

---

## 4. Open Physical Boundaries (No Fake Retirements)

1. **Real-Metal Drude vs. Plasma Finite-Conductivity Anomaly ("Casimir Puzzle", OPEN):** At separations `250–1100 nm` between real gold surfaces, Lifshitz theory extrapolated to $\omega \to 0$ with the dissipative Drude permittivity ($\gamma > 0$) predicts a vanishing `n = 0` TE Matsubara reflection coefficient, yielding a `~1–5%` smaller attractive pressure (and a residual zero-temperature Casimir entropy for ideal crystal lattices in tension with the Nernst heat theorem). Short-range MTO and dynamic-AFM experiments (`Decca+2007`, `Klimchitskaya+2009`) exclude the Drude prediction and agree with the dissipationless plasma model ($\gamma = 0$), whereas macroscopic patch-potential-fitted torsion-pendulum measurements (`Sushkov+2011`) favored Drude. QOU's Planck-scale `4D A_4^*` UV substrate shifts vacuum pressure only at the `10⁻⁵⁶` level and does **not** alter low-frequency metal electrodynamics; accordingly, the Drude-vs-plasma puzzle is explicitly quarantined as **OPEN** (`fake_retirements = 0`).
2. **Gravitational Scale `F26` (`G_N / M_Pl`, OPEN):** The ideal Casimir pressure, PFA force, and thermal crossover depend solely on exact 2019 SI defining constants (`h, c, k_B`). Only the Planck-length UV-clearance ratio $(\ell_{\mathrm{Pl}} / d)^2$ imports CODATA 2022 $G_N = 6.67430 \times 10^{-11}\;\mathrm{m}^3\,\mathrm{kg}^{-1}\,\mathrm{s}^{-2}$; deriving $G_N / M_{\mathrm{Pl}}$ from first principles (`F26`) remains explicitly **OPEN**.

---

## Literature

- **H. B. G. Casimir (1948):** *On the attraction between two perfectly conducting plates*, Proc. Kon. Ned. Akad. Wetenschap. **51**, 793–795 (1948).
- **E. M. Lifshitz (1956):** *The theory of molecular attractive forces between solids*, Sov. Phys. JETP **2**, 73–83 (1956) [Zh. Eksp. Teor. Fiz. **29**, 94 (1955)].
- **B. V. Derjaguin (1934):** *Untersuchungen über die Reibung und Adhäsion, IV — Theorie des Anhaftens kleiner Teilchen*, Kolloid-Zeitschrift **69**, 155–164 (1934).
- **S. K. Lamoreaux (1997 / 1998):** *Demonstration of the Casimir Force in the 0.6 to 6 μm Range*, Phys. Rev. Lett. **78**, 5–8 (1997); Erratum: Phys. Rev. Lett. **81**, 5475–5476 (1998).
- **U. Mohideen & A. Roy (1998):** *Precision Measurement of the Casimir Force from 0.1 to 0.9 μm*, Phys. Rev. Lett. **81**, 4549–4552 (1998), `arXiv:physics/9805038`.
- **G. Bressi, G. Carugno, R. Onofrio, & G. Ruoso (2002):** *Measurement of the Casimir Force between Parallel Metallic Surfaces*, Phys. Rev. Lett. **88**, 041804 (2002), `arXiv:quant-ph/0203002`.
- **R. S. Decca, D. López, E. Fischbach, G. L. Klimchitskaya, D. E. Krause, & V. M. Mostepanenko (2007):** *Tests of new physics from precise measurements of the Casimir pressure between two gold-coated plates*, Phys. Rev. D **75**, 077101 (2007), `arXiv:hep-ph/0703290`.
- **M. Bordag, G. L. Klimchitskaya, U. Mohideen, & V. M. Mostepanenko (2009):** *Advances in the Casimir Effect*, International Series of Monographs on Physics **145**, Oxford University Press (2009).
- **G. L. Klimchitskaya, U. Mohideen, & V. M. Mostepanenko (2009):** *The Casimir force between real materials: Experiment and theory*, Rev. Mod. Phys. **81**, 1827–1885 (2009), `arXiv:0902.4022`.
- **Y.-J. Chen, W. K. Tham, D. E. Krause, D. López, E. Fischbach, & R. S. Decca (2016):** *Stronger Limits on Hypothetical Yukawa Interactions in the 40–8000 nm Range*, Phys. Rev. Lett. **116**, 221102 (2016), `arXiv:1410.7267`.
- **QOU Upstream Context:** `#21862` (Gross–Pitaevskii `4D A_4^*` superfluid healing length $\xi_{\mathrm{GP}} = \sqrt{6}\,a_0$), `#21943` (WEP `MICROSCOPE 2022` & sub-millimeter Yukawa / Casimir fifth-force screening), `#21957` (Euler–Heisenberg QED vacuum birefringence & Schwinger critical field).
