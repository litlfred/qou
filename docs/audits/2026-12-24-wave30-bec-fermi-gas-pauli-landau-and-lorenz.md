# Wave-30 Audit: Zero-Fit Quantum Statistical Mechanics Thresholds — BEC Criticality, Degenerate Fermi Gas EOS, Pauli–Landau `3 : -1` Magnetism & Wiedemann–Franz / Wilson Ratio Bridge

**Date:** 2026-12-24  
**Branch:** `antigravity/ew-wave30-bec-fermi-gas-pauli-landau-and-lorenz`  
**Lean Module:** [`QOU.StandardModel.BECFermiGasPauliLandauAndLorenzBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BECFermiGasPauliLandauAndLorenzBridge.lean) (20 theorems, Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]`, `0 sorry`, standard axioms only)  
**Producer:** [`computations/standard_model/bec_fermi_gas_pauli_landau_and_lorenz_probe.py`](../../computations/standard_model/bec_fermi_gas_pauli_landau_and_lorenz_probe.py) (`110/85-dps` `flint.arb` + independent `mpmath` `workdps(110)` cross-check `3.51 × 10⁻¹⁰⁰` + exact SymPy, `20/20` assertions)  
**Witness:** [`computations/standard_model/bec-fermi-gas-pauli-landau-and-lorenz-bridge.witness.json`](../../computations/standard_model/bec-fermi-gas-pauli-landau-and-lorenz-bridge.witness.json)  
**Parameters:** `fitted_parameters = 0`, `selected = "none"`

---

## 1. Executive Summary

Uniting QOU's certified quantum electrical & magnetic constants (`#18978`, `#19064`: $R_K, \mu_0, \mu_B, m_e$) and exact 2019 SI `(h, e, k_B)` with exact quantum statistical mechanics, we certify at **zero fitted parameters** the universal Bose–Einstein, degenerate Fermi-gas, Pauli–Landau, Wiedemann–Franz, and Wilson-ratio bridges:

| Pillar / Universal Quantity | Exact Closed Form / QOU Value | 110-dps Verification | Experimental Benchmark (Comparison Boundary) |
| :--- | :--- | :--- | :--- |
| **BEC Threshold Constant** $\zeta(3/2)$ | **`2.612375348685…`** | `3.51e-100` cross-engine | $n \lambda_c^3 = \zeta(3/2)$; ideal $^4\mathrm{He}$ $T_c = 3.134\;\mathrm{K}$ vs $2.177\;\mathrm{K}$ $\lambda$-point |
| **BEC Heat-Capacity Cusp** $\frac{C_V(T_c^-)}{N k_B}$ | $\frac{15\zeta(5/2)}{4\zeta(3/2)} = \mathbf{1.9256716755\dots} > \frac{3}{2}$ | $5\zeta(5/2) > 2\zeta(3/2)$ exact | Strictly exceeds classical monatomic ideal-gas $3/2$ by $+0.4257$ |
| **Degenerate Fermi EOS (Cu)** | $P_0 = \frac{2}{5} n E_F = \mathbf{38.18\;\mathrm{GPa}}$, $B_0 = \frac{5}{3} P_0 = \mathbf{63.63\;\mathrm{GPa}}$ | $3 c_s^2 = v_F^2$ (`0e-109`) | $E_F = 7.033\;\mathrm{eV}$, $c_s = 9.081 \times 10^5\;\mathrm{m/s} < v_F = 1.573 \times 10^6\;\mathrm{m/s}$ |
| **Pauli–Landau Magnetism Ratio** | $\chi_L = -\frac{1}{3}\chi_P \implies \chi_{\mathrm{tot}} = \frac{2}{3}\chi_P > 0$ | Exact $m^*/m_e = 1/\sqrt{3}$ crossover | Free electrons strictly paramagnetic; light-carrier Bi ($m^*/m_e \ll 0.577$) diamagnetic |
| **Wiedemann–Franz Lorenz Number** $L_0$ | $\frac{\pi^2 k_B^2}{3 e^2} = \mathbf{2.4430045091 \times 10^{-8}\;\mathrm{W\,\Omega\,K^{-2}}}$ | $3 h L_0 = \pi^2 k_B^2 R_K$ exact | Noble metals at $273\text{–}373\;\mathrm{K}$: Cu `2.23–2.33`, Ag `2.31–2.37`, Au `2.35–2.40 × 10⁻⁸` |
| **Free-Fermi Wilson Ratio** $R_W$ | $\frac{\pi^2 k_B^2 \chi_P}{3\mu_0 \mu_B^2 \gamma} = \mathbf{1}$ | $e^2 L_0 \chi_P = \mu_0 \mu_B^2 \gamma$ (`0e-109`) | Stoner-enhanced Fermi liquids: $^3\mathrm{He}$ $R_W \approx 3.3$, Pd $R_W \approx 6\text{–}10$ |

---

## 2. Pillar-by-Pillar Physics & Cross-Sector Bridges

### 2.1 Pillar 1 — Bose–Einstein Condensation ($\zeta(3/2)$, $C_V(T_c^-)$ Cusp & Ideal Benchmarks)

For a uniform 3D ideal Bose gas of mass $m$ and density $n$, macroscopic ground-state occupation begins at $n \lambda_c^3 = \zeta(3/2) = 2.612375348685\dots$ (Bose 1924; Einstein 1925), with condensate fraction $N_0/N = 1 - (T/T_c)^{3/2}$ (Lean Theorems 1–2). Below $T_c$, energy and entropy satisfy the exact thermodynamic lock $5 U = 3 T S$ (Lean Theorem 4), while the heat capacity reaches a universal finite cusp at $T_c^-$:
$$\frac{C_V(T_c^-)}{N k_B} = \frac{15\,\zeta(5/2)}{4\,\zeta(3/2)} = 1.9256716755\dots > \frac{3}{2},$$
strictly exceeding the classical monatomic ideal-gas equipartition value $3/2$ because $5\zeta(5/2) = 6.70744 > 2\zeta(3/2) = 5.22475$ (Lean Theorem 3). Evaluating $T_c$ from exact SI 2019 $(h, k_B)$ reproduces liquid $^4\mathrm{He}$ ($3.134\;\mathrm{K}$ ideal vs $2.177\;\mathrm{K}$ interacting $\lambda$-point, London 1938), JILA 1995 $^{87}\mathrm{Rb}$ ($34.06\;\mathrm{nK}$ at $2.5\times 10^{18}\;\mathrm{m}^{-3}$, Anderson et al. 1995), and MIT 1995 $^{23}\mathrm{Na}$ ($1.973\;\mu\mathrm{K}$ at $1.5\times 10^{20}\;\mathrm{m}^{-3}$, Davis et al. 1995).

### 2.2 Pillar 2 — Ideal 3D Degenerate Fermi Gas Equation of State & Bulk Modulus

Combining the 3D non-relativistic virial relation $3 P = 2 u$ (Lean Theorem 5) with zero-temperature kinetic energy density $u_0 = \frac{3}{5} n E_F$ certifies the exact degenerate equation of state, isothermal bulk modulus, and first-sound speed (Lean Theorems 6–10):
$$5 P_0 = 2 n E_F, \qquad 3 B_0 = 5 P_0 = 2 n E_F \quad (B_0 > P_0), \qquad 3 c_s^2 = v_F^2 \quad (c_s = v_F/\sqrt{3} < v_F).$$
At copper conduction-electron density $n_{\mathrm{Cu}} = 8.47 \times 10^{28}\;\mathrm{m}^{-3}$ using QOU's `#18978` $m_e$, zero-fit gives $E_F = 7.033\;\mathrm{eV}$ ($T_F = 8.161 \times 10^4\;\mathrm{K}$), $P_0 = 38.18\;\mathrm{GPa}$, $B_0 = 63.63\;\mathrm{GPa}$, and room-temperature electronic heat capacity suppressed by Pauli exclusion to $1.21\%$ of classical equipartition $\frac{3}{2} N k_B$.

### 2.3 Pillar 3 — Pauli–Landau `3 : -1` Magnetism, Wiedemann–Franz Lorenz Number & Wilson Ratio

For free electrons in a magnetic field, spin alignment (Pauli 1927) and quantized Landau orbital levels (Landau 1930) obey the exact `3 : -1` ratio $\chi_L = -\frac{1}{3}\chi_P \implies \chi_{\mathrm{tot}} = \frac{2}{3}\chi_P > 0$ (Lean Theorem 11), while in the classical limit $\hbar \to 0$ both vanish identically (Bohr–van Leeuwen theorem, Lean Theorem 14). Including band effective mass $m^*$ scales Landau diamagnetism as $(m_e / m^*)^2$, proving the exact trichotomy at $m^* / m_e = 1/\sqrt{3} = 0.577350\dots$ (Lean Theorems 12–13): light-carrier semimetals such as bismuth ($m^*/m_e \sim 0.01\text{–}0.05 \ll 1/\sqrt{3}$) flip to strong net diamagnetism ($\chi_{\mathrm{tot}} / \chi_P = -132.3$ at $m^*/m_e = 0.05$).

Finally, uniting Wiedemann–Franz thermal/electrical transport ($L_0 = \frac{\pi^2 k_B^2}{3 e^2} = 2.4430045091 \times 10^{-8}\;\mathrm{W\,\Omega\,K^{-2}}$), Pauli magnetism ($\chi_P = \mu_0 \mu_B^2 N(0)$), Sommerfeld thermodynamics ($3\gamma = \pi^2 k_B^2 N(0)$), and Wave-26's von Klitzing resistance ($R_K = h/e^2$, `#19064`) yields three exact parameter-free cross-sector laws (Lean Theorems 15–20):
$$R_W = \frac{\pi^2 k_B^2 \chi_P}{3 \mu_0 \mu_B^2 \gamma} = 1, \qquad e^2 L_0 \chi_P = \mu_0 \mu_B^2 \gamma, \qquad 3 h L_0 = \pi^2 k_B^2 R_K.$$

---

## 3. Lean 4.24.0 Certification Inventory (20/20 Theorems)

All 20 theorems in [`BECFermiGasPauliLandauAndLorenzBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BECFermiGasPauliLandauAndLorenzBridge.lean) are proved over arbitrary `[CommRing R]` / `[IsStrictOrderedRing K]` with zero `sorry`, zero `nlinarith`, and standard axioms only:
1. `bec_critical_density_thermal_wavelength_lock`
2. `bec_condensate_fraction_strict_bounds`
3. `bec_heat_capacity_cusp_exceeds_classical_three_halves`
4. `bec_below_tc_entropy_energy_ratio_five_thirds`
5. `bec_free_energy_pressure_virial_relation`
6. `fermi_gas_zero_temp_pressure_energy_lock`
7. `fermi_gas_bulk_modulus_five_thirds_pressure`
8. `fermi_gas_sound_speed_vF_over_sqrt3`
9. `fermi_gas_pressure_strict_density_monotonicity`
10. `fermi_gas_sommerfeld_linear_heat_capacity`
11. `pauli_landau_three_to_minus_one_net_paramagnetism`
12. `pauli_landau_effective_mass_diamagnetic_crossover`
13. `pauli_landau_exact_crossover_cancellation`
14. `bohr_van_leeuwen_classical_vanishing`
15. `wiedemann_franz_lorenz_number_exact`
16. `wiedemann_franz_conductance_ratio_universality`
17. `wilson_ratio_free_fermi_gas_exact_unity`
18. `wilson_ratio_lorenz_connection`
19. `wilson_ratio_fermi_liquid_enhancement`
20. `lorenz_number_von_klitzing_bridge`

---

## 4. Literature References

1. **S. N. Bose** (1924), "Plancks Gesetz und Lichtquantenhypothese", *Z. Phys.* **26**, 178–181; **A. Einstein** (1925), *Sitzungsber. Preuss. Akad. Wiss.*, 3–14.
2. **F. London** (1938), "The $\lambda$-Phenomenon of Liquid Helium and the Bose–Einstein Degeneracy", *Nature* **141**, 643–644.
3. **M. H. Anderson et al.** (1995), "Observation of Bose–Einstein Condensation in a Dilute Atomic Vapor", *Science* **269**, 198–201 ($^{87}\mathrm{Rb}$).
4. **K. B. Davis et al.** (1995), "Bose–Einstein Condensation in a Gas of Sodium Atoms", *Phys. Rev. Lett.* **75**, 3969–3973 ($^{23}\mathrm{Na}$).
5. **A. Sommerfeld** (1928), "Zur Elektronentheorie der Metalle auf Grund der Fermischen Statistik", *Z. Phys.* **47**, 1–32.
6. **W. Pauli** (1927), "Über Gasentartung und Paramagnetismus", *Z. Phys.* **41**, 81–102.
7. **L. D. Landau** (1930), "Diamagnetismus der Metalle", *Z. Phys.* **64**, 629–637 (`3 : -1` diamagnetism ratio).
8. **R. Franz & G. Wiedemann** (1853), *Ann. Phys.* **165**, 497–531; **L. Lorenz** (1872), *Ann. Phys.* **223**, 429–452.
9. **K. G. Wilson** (1975), "The renormalization group: Critical phenomena and the Kondo problem", *Rev. Mod. Phys.* **47**, 773–840 (Wilson ratio $R_W$).
10. **N. W. Ashcroft & N. D. Mermin** (1976), *Solid State Physics*, Saunders College; **C. Kittel** (2005), *Introduction to Solid State Physics*, 8th ed.
