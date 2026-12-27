# Wave-34 Audit: Zero-Fit Quantum Magnetism & Topological Phase Bridge — Landau Levels, Magnetic Length, Dirac `g = 2` vs Schwinger `a_e` Splitting, Onsager dHvA & Aharonov–Bohm Phase

**Date:** 2026-12-24  
**Branch:** `antigravity/ew-wave34-landau-levels-cyclotron-dhva-and-aharonov-bohm`  
**Lean Module:** [`QOU.StandardModel.LandauLevelsCyclotronDHVAAndAharonovBohmBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/LandauLevelsCyclotronDHVAAndAharonovBohmBridge.lean) (20 theorems, Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]`, `0 sorry`, standard axioms only)  
**Producer:** [`computations/standard_model/landau_levels_cyclotron_dhva_and_aharonov_bohm_probe.py`](../../computations/standard_model/landau_levels_cyclotron_dhva_and_aharonov_bohm_probe.py) (`110/85-dps` `flint.arb` + independent `mpmath` `workdps(110)` cross-check `1.43 × 10⁻¹⁰⁰` + exact SymPy, `20/20` assertions)  
**Witness:** [`computations/standard_model/landau-levels-cyclotron-dhva-and-aharonov-bohm-bridge.witness.json`](../../computations/standard_model/landau-levels-cyclotron-dhva-and-aharonov-bohm-bridge.witness.json)  
**Parameters:** `fitted_parameters = 0`, `selected = "none"`

---

## 1. Executive Summary

Uniting QOU's certified quantum electrical & magnetic constants (`#19064` $R_K, \Phi_0, \Phi_N, \mu_B$), QOU Form C `1/α` & Wave-5/Wave-9 electron anomaly `a_e` and `m_e` (`#18978`), and Wave-30 Copper Fermi energy (`#19077`), we certify at **zero fitted parameters** the complete quantum magnetism & topological-phase bridge:

| Pillar / Observable | Zero-Fit QOU / Exact SI Value | 110-dps Verification | Experimental Benchmark (Comparison Boundary) |
| :--- | :--- | :--- | :--- |
| **Normal Flux Quantum** $\Phi_N = h/e$ | **`4.13566769692 × 10⁻¹⁵ Wb`** | Exact $\Phi_N = 2\Phi_0$ (`0e-109`) | Electron holography AB $2\pi$ period (Tonomura et al. 1986) |
| **Magnetic Length** $\ell_B(1\;\mathrm{T})$ | **`25.65564182 nm`** (`8.11303 nm` at `10 T`) | $\pi \ell_B^2 B = \Phi_0$, $2\pi \ell_B^2 N_\Phi = A$ | $N_\Phi(1\;\mathrm{T}, 1\;\mathrm{cm}^2) = 2.41799 \times 10^{10}$ states |
| **Landau–QHE Conductance Lock** | $\sigma_{xy} R_K = \nu$ identically | Exact `0e-109` (`#19064`) | Algebraic origin of quantized Hall plateaus $\sigma_{xy} = \nu e^2/h$ |
| **Free-Electron Cyclotron Freq.** $f_c / B$ | **`27.99248984 GHz/T`** ($\hbar\omega_c = 2\mu_B B = 115.768\;\mu\mathrm{eV/T}$) | `1.43e-100` cross-engine | Exact free-Dirac `g = 2` accidental degeneracy $E(n,+) = E(n+1,-)$ |
| **Penning-Trap QED Anomaly Freq.** $f_a / B$ | **`32.46155188 MHz/T`** ($2 a_e \mu_B = 0.134250\;\mu\mathrm{eV/T}$) | Strict QED lifting $E(n+1,-) < E(n,+)$ | Northwestern Penning-trap $a_e$ (`-0.56 σ`, Fan et al. 2023) |
| **Copper dHvA Frequency** $F_{\mathrm{dHvA}}(\mathrm{Cu})$ | **`60.7489 kT`** ($\Delta(1/B) = 1.646 \times 10^{-5}\;\mathrm{T}^{-1}$) | $4\pi^2 F = \Phi_N A_F$, $2 e F = \hbar k_F^2$ | Shoenberg Cu $\langle 111\rangle$ belly `58.15 kT` (`4.5%` BZ necking) |
| **Graphene Dirac Landau Levels** | $E_1(1\;\mathrm{T}) = \mathbf{36.2826\;\mathrm{meV}}$ ($E_0 = 0$) | $E_3 - E_2 < E_2 - E_1$ (`11.53 < 15.03 meV`) | Graphene IR magneto-spectroscopy (Jiang et al. 2007) |

---

## 2. Pillar-by-Pillar Physics & Algebraic Derivations

### 2.1 Pillar 1 — Magnetic Length $\ell_B$, Flux-Quantum Degeneracy & Quantum Hall Filling Lock

For a 2D electron gas in a perpendicular magnetic field $B$, the magnetic length $\ell_B = \sqrt{\hbar / (e B)} = 25.65564182\;\mathrm{nm}$ at $B = 1\;\mathrm{T}$ satisfies $\pi \ell_B^2 B = \Phi_0 = h/(2e)$ and $2\pi \ell_B^2 B = \Phi_N = h/e$ (Lean Theorem 1). Every Landau level accommodates $N_\Phi = B A / \Phi_N$ states, locking the area per quantum state to $2\pi \ell_B^2$ independently of $B$ (Lean Theorems 2, 3, 5). Combining the filling factor $\nu = n_e \Phi_N / B$ with $\sigma_{xy} = n_e e / B$ and Wave-26's von Klitzing constant $R_K = h / e^2$ (`#19064`) yields the exact algebraic bridge $\sigma_{xy} R_K = \nu$ (Lean Theorem 4).

### 2.2 Pillar 2 — Dirac `g = 2` Accidental Landau Degeneracy & Schwinger $a_e > 0$ Lifting

For a free Dirac electron, the orbital cyclotron quantum $\hbar\omega_c = \hbar e B / m_e$ equals **exact $2 \mu_B B$** (Lean Theorem 6). Consequently, at tree-level Dirac $g = 2$ ($a_e = 0$), every excited Landau level exhibits an exact supersymmetric accidental degeneracy $E(n, +) = E(n+1, -)$ with an exact zero-mode ground state $E(0, -) = 0$ (Lean Theorems 7–8).

Switching on QED's Schwinger anomaly $a_e > 0$ (evaluated at QOU's Form C value $a_e = 0.001159652180517\dots$ from `#18978` / `#18960`) **strictly breaks every single Dirac degeneracy** (Lean Theorems 9–12):
$$E(n, +) - E(n+1, -) = 2 a_e \mu_B B = 0.134250191\;\mu\mathrm{eV/T} > 0, \qquad E(0, -) = -a_e \mu_B B < 0,$$
directly generating the Penning-trap spin-anomaly frequency $f_a / B = a_e f_c / B = 32.46155188\;\mathrm{MHz/T}$ measured by Fan et al. (2023) to `0.11 ppb`!

### 2.3 Pillar 3 — Onsager–Lifshitz dHvA, Aharonov–Bohm Phase & Relativistic Graphene Landau Levels

- **Onsager–Lifshitz de Haas–van Alphen Quantization (Onsager 1952):** Extremal Fermi-surface cross-sections $A_F$ oscillate periodically in $1/B$ with frequency $F_{\mathrm{dHvA}} = \frac{\hbar A_F}{2\pi e} = \frac{\Phi_N A_F}{4\pi^2}$ (`2 e F = ħ k_F^2` for a spherical Fermi surface, Lean Theorems 13–15). Evaluating at `#19077`'s zero-fit Copper Fermi energy yields $F_{\mathrm{dHvA}}(\mathrm{Cu, free}) = 60.7489\;\mathrm{kT}$ ($\Delta(1/B) = 1.646 \times 10^{-5}\;\mathrm{T}^{-1}$), within $4.5\%$ of Shoenberg's experimental Cu $\langle 111\rangle$ belly frequency `58.15 kT` (the $4.5\%$ shift reflects Brillouin-zone necking along $\langle 111\rangle$).
- **Aharonov–Bohm Topological Phase (Aharonov & Bohm 1959):** Threading flux $\Phi$ shifts electron interference phase by $\Delta\varphi_{\mathrm{AB}} = 2\pi \Phi / \Phi_N$, advancing by exact $2\pi$ per normal flux quantum $\Phi_N = h/e$ and producing exact destructive interference $\Delta\varphi_{\mathrm{AB}} = \pi$ at half-flux $\Phi = \Phi_N / 2$ (Lean Theorems 16–17).
- **Relativistic Massless Dirac (Graphene) Landau Levels:** Unlike the uniform non-relativistic Landau ladder (Theorem 12), massless Dirac fermions obey $E_n^2 = n E_1^2$ ($E_1(1\;\mathrm{T}) = 36.2826\;\mathrm{meV}$ at $v_F = 10^6\;\mathrm{m/s}$), harbor a topologically protected $E_0 = 0$ zero mode independent of $B$, and exhibit **strictly contracting level spacing** $E_3 - E_2 < E_2 - E_1$ (`11.532 meV < 15.029 meV`, Lean Theorems 18–20).

---

## 3. Lean 4.24.0 Certification Inventory (20/20 Theorems)

All 20 theorems in [`LandauLevelsCyclotronDHVAAndAharonovBohmBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/LandauLevelsCyclotronDHVAAndAharonovBohmBridge.lean) are proved over arbitrary `[CommRing R]` / `[IsStrictOrderedRing K]` with zero `sorry`, zero `nlinarith`, and standard axioms only:
1. `magnetic_length_normal_cooper_flux_identity`
2. `landau_degeneracy_equals_area_over_2pi_ellB_sq`
3. `magnetic_length_inverse_sqrt_field_monotonicity`
4. `landau_filling_quantum_hall_conductance_lock`
5. `landau_degeneracy_linear_in_field`
6. `cyclotron_energy_equals_two_bohr_magnetons`
7. `dirac_g2_landau_accidental_degeneracy_exact`
8. `dirac_g2_lowest_landau_zero_mode`
9. `schwinger_ae_strictly_lifts_dirac_degeneracy`
10. `schwinger_ae_pushes_ground_state_strictly_negative`
11. `penning_trap_anomaly_cyclotron_frequency_ratio`
12. `cyclotron_uniform_level_spacing`
13. `onsager_dhva_frequency_flux_quantum_equivalence`
14. `onsager_dhva_inverse_field_period_monotone`
15. `onsager_free_electron_spherical_fermi_surface_lock`
16. `aharonov_bohm_flux_quantum_2pi_periodicity`
17. `aharonov_bohm_half_flux_destructive_interference`
18. `graphene_dirac_landau_square_scaling`
19. `graphene_dirac_landau_zero_mode_exact`
20. `graphene_landau_nonuniform_spacing_contraction`

---

## 4. Literature References

1. **L. D. Landau** (1930), "Diamagnetismus der Metalle", *Z. Phys.* **64**, 629–637 (Landau quantization).
2. **J. Schwinger** (1948), "On Quantum-Electrodynamics and the Magnetic Moment of the Electron", *Phys. Rev.* **73**, 416–417.
3. **L. Onsager** (1952), "Interpretation of the de Haas–van Alphen effect", *Phil. Mag.* **43**, 1006–1008.
4. **Y. Aharonov & D. Bohm** (1959), "Significance of Electromagnetic Potentials in the Quantum Theory", *Phys. Rev.* **115**, 485–491.
5. **A. Tonomura et al.** (1986), "Evidence for Aharonov–Bohm effect with magnetic field completely shielded from electron wave", *Phys. Rev. Lett.* **56**, 792–795.
6. **D. Shoenberg** (1984), *Magnetic Oscillations in Metals*, Cambridge University Press (Copper dHvA `58.15 kT`).
7. **K. S. Novoselov et al.** (2005), "Two-dimensional gas of massless Dirac fermions in graphene", *Nature* **438**, 197–200.
8. **Z. Jiang et al.** (2007), "Infrared Spectroscopy of Landau Levels of Graphene", *Phys. Rev. Lett.* **98**, 197403.
9. **X. Fan, T. G. Myers, B. A. D. Sukra & G. Gabrielse** (2023), "Measurement of the Electron Magnetic Moment", *Phys. Rev. Lett.* **130**, 071801.
10. **P. J. Mohr, D. B. Newell, B. N. Taylor & E. Tiesinga** (2025), "CODATA Recommended Values of the Fundamental Physical Constants: 2022", *Rev. Mod. Phys.* **97**, 025002.
