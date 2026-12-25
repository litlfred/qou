# Wave-38 Audit: Zero-Fit Anomalous Zeeman Landé $g_J$, Breit–Rabi Paschen–Back Crossover, Hydrogen Stark Dichotomy & Atomic TRK Sum Rule Bridge

**Date:** 2026-12-25  
**Branch:** `antigravity/ew-wave38-zeeman-lande-stark-and-atomic-trk-sum-rule`  
**Lean Module:** [`QOU.StandardModel.ZeemanLandeStarkAndAtomicTRKBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ZeemanLandeStarkAndAtomicTRKBridge.lean) (20 theorems, Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]`, `0 sorry`, standard axioms only)  
**Producer:** [`computations/standard_model/zeeman_lande_stark_and_atomic_trk_probe.py`](../../computations/standard_model/zeeman_lande_stark_and_atomic_trk_probe.py) (`110/85-dps` `flint.arb` + independent `mpmath` `workdps(110)` cross-check `4.74 × 10⁻¹⁰¹` + exact discrete+continuum sum rules + exact SymPy, `20/20` assertions)  
**Witness:** [`computations/standard_model/zeeman-lande-stark-and-atomic-trk-bridge.witness.json`](../../computations/standard_model/zeeman-lande-stark-and-atomic-trk-bridge.witness.json)  
**Parameters:** `fitted_parameters = 0`, `selected = "none"`

---

## 1. Executive Summary

Uniting QOU's certified Form C fine-structure constant `1/α`, Schwinger anomaly `a_e`, Bohr radius `a_0`, and Bohr magneton `μ_B` (`#18978`, `#19064`, `#19098`) with exact external-field perturbation theory and atomic dipole sum rules, we certify at **zero fitted parameters** the complete Zeeman–Paschen–Back–Stark–TRK bridge:

| Pillar / Quantity | Exact Closed Form / QOU Value | Verification | Experimental / Reference Benchmark (Comparison Boundary) |
| :--- | :--- | :--- | :--- |
| **Universal QED-Invariant Landé Sum Rule** | $g_J(\ell+\frac{1}{2}) + g_J(\ell-\frac{1}{2}) = \mathbf{2}$ (all $\ell$, all $a_e$!) | Exact `0` defect across $P, D, F$ | Both $\ell$ and QED Schwinger $a_e$ cancel identically! |
| **Sodium $D_1$ / $D_2$ Anomalous Zeeman** | $D_1$: $4$ lines ($\pm \frac{2}{3}, \pm \frac{4}{3}\,\mu_B B$, `2:1` $\sigma/\pi$); $D_2$: $6$ lines | $g({}^2S_{1/2})=2$, ${}^2P_{1/2}=\frac{2}{3}$, ${}^2P_{3/2}=\frac{4}{3}$ | Classic Preston (1898) / Landé (1923) anomalous Zeeman splitting |
| **Hydrogen $2P$ Paschen–Back Crossover** | $B_{\mathrm{PB}} = \Delta E_{\mathrm{FS}} / \mu_B = \mathbf{0.78371389\;\mathrm{T}}$ | `4.74e-101` cross-engine | Exact stretched linearity ($u^2=1$) vs non-stretched repulsion ($u=\pm\frac{1}{3}$) |
| **Hydrogen `1S` Static Polarizability** | $\alpha_E = \frac{9}{2} a_0^3 = \mathbf{0.66683120\;\text{\AA}^3}$ | Exact Dalgarno–Lewis (`9/2`) | Linear `n=2` Stark ($\pm 158.75\;\mu\mathrm{eV}$) exceeds `1S` quad (`-2.32e-4 μeV`) by `6.86e5×` at `10 kV/cm` |
| **Atomic TRK Sum Rule (`S(0) = 1`)** | Discrete **`0.565004150675`** + Stobbe cont **`0.434995849325`** | **`|sum - 1| < 10⁻³⁹`** | Lyman-$\alpha$ alone carries $8192/19683 = 41.62\%$; continuum $43.50\%$ |
| **Polarizability Sum Rule (`S(-2) = 9/2`)** | Discrete **`3.66325789031`** + Stobbe cont **`0.836742109691`** | **`|sum - 9/2| < 10⁻³⁹`** | Exact 4-tier sandwich: $4 < \frac{9}{2} < \frac{16}{3} < \frac{64}{9}$ (in $a_0^3$) |

---

## 2. Pillar-by-Pillar Physics & Algebraic Derivations

### 2.1 Pillar 1 — Anomalous Zeeman Landé $g_J$ & QED-Invariant Doublet Sum Rule

For any single-valence doublet ($s = 1/2$, $g_s = 2(1 + a_e)$), the exact Landé $g$-factors of the spin-orbit doublet $j = \ell \pm 1/2$ satisfy
$$g_J(\ell + \tfrac{1}{2}) = \frac{2\ell + 2 + 2 a_e}{2\ell + 1}, \qquad g_J(\ell - \tfrac{1}{2}) = \frac{2\ell - 2 a_e}{2\ell + 1}.$$
Summing the two partners eliminates **both** the orbital angular momentum $\ell$ and the QED Schwinger anomalous magnetic moment $a_e$ identically: **$g_J(\ell + \frac{1}{2}) + g_J(\ell - \frac{1}{2}) = 2$** (Lean Theorems 1–5). For Sodium $D_1$ (${}^2S_{1/2} \leftrightarrow {}^2P_{1/2}$) and $D_2$ (${}^2S_{1/2} \leftrightarrow {}^2P_{3/2}$), this produces the iconic `4 : 6` anomalous Zeeman line pattern with an exact `2 : 1` $\sigma$-to-$\pi$ shift ratio in $D_1$ (Lean Theorem 6).

### 2.2 Pillar 2 — Exact Breit–Rabi Diagonalization & Paschen–Back Crossover

Diagonalizing $H_{\mathrm{FS}} + H_Z$ inside the $2P$ doublet yields the exact Breit–Rabi quadratic eigenvalue identity (Lean Theorems 7–11):
$$4 (E_\pm - E_0)^2 = \Delta E_{\mathrm{FS}}^2 + 4 \Delta E_{\mathrm{FS}} u x + 4 x^2 = (\Delta E_{\mathrm{FS}} + 2 u x)^2 + 4(1 - u^2) x^2, \qquad u = \frac{2 m_j}{2\ell + 1},\; x = \mu_B B.$$
Stretched states ($u^2 = 1$, i.e. $m_j = \pm 3/2$) have zero mixing and stay strictly linear across all fields, while non-stretched states ($u = \pm 1/3$, $u^2 = 1/9 < 1$) exhibit strict avoided-crossing level repulsion ($\Delta > 0$ for every $B > 0$). Evaluating at QOU's `#19098` Hydrogen $2P$ fine structure and `#19064` $\mu_B$ pins the exact Paschen–Back crossover field to **$B_{\mathrm{PB}}(\mathrm{H}\,2P) = \Delta E_{\mathrm{FS}} / \mu_B = 0.78371389\;\mathrm{T}$**.

### 2.3 Pillar 3 — Hydrogen Stark Dichotomy & Exact Discrete+Continuum TRK / Polarizability Closure

- **Stark Dichotomy (Lean Theorems 12–14):** Parity protects the `1S` ground state from linear Stark shifts, yielding exact negative quadratic shift $\Delta E_{1S} = -\frac{1}{2}\alpha_E \mathcal{E}^2 = -\frac{9}{4}(4\pi\varepsilon_0)a_0^3 \mathcal{E}^2 < 0$ ($\alpha_E = \frac{9}{2}a_0^3 = 0.66683120\;\text{\AA}^3$ at QOU `#18978` $a_0$), whereas $n = 2$ $2S\text{–}2P$ degeneracy drives symmetric linear splitting $\Delta E_{n=2} = \pm 3 e a_0 \mathcal{E}$ (`±158.753 μeV` vs `-2.315e-4 μeV` at `10 kV/cm`).
- **Exact Discrete + Stobbe Continuum Sum-Rule Closure (Lean Theorems 15–20):** Combining Gordon's (1929) exact bound oscillator strengths $f_{1s\to np} = \frac{2^8 n^5 (n-1)^{2n-4}}{3(n+1)^{2n+4}}$ with Stobbe's (1930) exact photoionization continuum density $\frac{df}{dE_H} = \frac{2^8 k}{3(1+k^2)^4}\frac{e^{-4\arctan(k)/k}}{1 - e^{-2\pi/k}}$ closes all three atomic dipole sum rules simultaneously to `< 10⁻³⁹`:
  - **TRK Sum Rule $S(0)$:** $0.565004150675\text{ (bound)} + 0.434995849325\text{ (continuum)} = \mathbf{1}$ (Lyman-$\alpha$ $8192/19683 = 41.62\%$),
  - **Dipole Variance $S(-1) = \frac{2}{3}\langle r^2 \rangle$:** $\mathbf{2}$,
  - **Static Polarizability $S(-2) = \alpha_E$:** $3.66325789031\text{ (bound)} + 0.836742109691\text{ (continuum)} = \mathbf{\frac{9}{2}}$, strictly bracketed by the exact 4-tier algebraic sandwich $4 < \frac{9}{2} < \frac{16}{3} < \frac{64}{9}$ (in $a_0^3$)!

---

## 3. Lean 4.24.0 Certification Inventory (20/20 Theorems)

All 20 theorems in [`ZeemanLandeStarkAndAtomicTRKBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ZeemanLandeStarkAndAtomicTRKBridge.lean) are proved over arbitrary `[CommRing R]` / `[IsStrictOrderedRing K]` with zero `sorry`, zero `nlinarith`, and standard axioms only:
1. `lande_g_factor_2S_half_equals_two`
2. `lande_g_factor_2P_half_and_three_halves`
3. `lande_g_factor_2D_three_halves_and_five_halves`
4. `lande_doublet_universal_sum_rule_all_l_and_qed_ae`
5. `lande_doublet_ordering_and_splitting`
6. `sodium_d1_d2_anomalous_zeeman_line_count_ratio`
7. `breit_rabi_exact_eigenvalue_quadratic_identity`
8. `breit_rabi_zero_field_recovers_fine_structure`
9. `breit_rabi_stretched_state_exact_linearity`
10. `breit_rabi_non_stretched_strict_level_repulsion`
11. `paschen_back_crossover_field_positive_and_monotone`
12. `hydrogen_1s_static_polarizability_nine_halves`
13. `hydrogen_1s_quadratic_stark_field_monotonicity`
14. `hydrogen_n2_linear_stark_symmetric_splitting`
15. `atomic_trk_discrete_continuum_closure`
16. `gordon_lyman_alpha_oscillator_strength_exact_fraction`
17. `cauchy_schwarz_polarizability_lower_bound_four`
18. `trk_single_gap_polarizability_upper_bound_sixteen_thirds`
19. `hydrogen_polarizability_four_tier_exact_sandwich`
20. `lyman_alpha_polarizability_contribution_strict_lower_bound`

---

## 4. Literature References

1. **A. Landé** (1923), "Termstruktur und Zeemaneffekt der Multipletts", *Z. Phys.* **15**, 189–205.
2. **F. Paschen & E. Back** (1921), "Liniengruppen magnetisch vervollständigt", *Physica* **1**, 261–273.
3. **G. Breit & I. I. Rabi** (1931), "Measurement of Nuclear Spin", *Phys. Rev.* **38**, 2082–2083.
4. **J. Stark** (1913), "Beobachtungen über den Effekt des elektrischen Feldes auf Spektrallinien", *Sitzungsber. Preuss. Akad. Wiss.*, 932–946.
5. **W. Thomas** (1925), *Naturwiss.* **13**, 627; **F. Reiche & W. Thomas** (1925), *Z. Phys.* **34**, 510; **W. Kuhn** (1925), *Z. Phys.* **33**, 408 (TRK sum rule).
6. **W. Gordon** (1929), "Zur Berechnung der Matrizen beim Wasserstoffatom", *Ann. Phys.* **394**, 1031–1056.
7. **M. Stobbe** (1930), "Zur Quantenmechanik photoelektrischer Prozesse", *Ann. Phys.* **399**, 661–715.
8. **A. Dalgarno & J. T. Lewis** (1955), "The exact calculation of long-range forces between atoms by perturbation theory", *Proc. R. Soc. Lond. A* **233**, 70–74 ($\alpha_E(\mathrm{H}\,1S) = \frac{9}{2}a_0^3$).
9. **H. A. Bethe & E. E. Salpeter** (1957), *Quantum Mechanics of One- and Two-Electron Atoms*, Springer.
10. **P. Schwerdtfeger & J. K. Nagle** (2019), "2018 Table of static dipole polarizabilities of the neutral elements in the periodic table", *Mol. Phys.* **117**, 1200–1225.
