# Wave-18 Audit: Zero-Fit Chandrasekhar Mass Limit, >85-dps Lane–Emden Polytropes, Oppenheimer–Volkoff Free-Fermi Limit & $\Gamma_1 > 4/3$ Stability Bridge

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave18-chandrasekhar-limit-and-polytrope-stability`
- **Status:** Stage-T2 Certified (`fitted_parameters = 0`, `selected = "none"`)
- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/ChandrasekharLimitAndPolytropeStabilityBridge.lean` (registered in `QOU.lean`, **18/18** `[CommRing R]` / `[IsStrictOrderedRing K]` theorems, `0 sorry`, `0` warnings, standard axioms only)
- **Certified Producer & 85-dps Witness:**
  - `computations/standard_model/chandrasekhar_limit_and_polytrope_stability_bridge_probe.py` (110-dps internal `flint.arb` + exact SymPy, zero float64, zero `math` module, zero global precision mutation)
  - `computations/standard_model/chandrasekhar-limit-and-polytrope-stability-bridge.witness.json` (**20/20** assertions passed, strict 2-step `scriptCommitSha`)

---

## 1. Executive Summary

Wave-18 bridges QOU's gravitational constant and Planck mass (`#18974` $G_N, M_{\mathrm{Pl}}$), nucleon/electron masses (`#18915`, `#18978`), and unified RMF neutron-star TOV equation of state (`#18975` `neutron-star-rmf-eos-tov-gw170817.witness.json`) into the complete degenerate-matter compact-object ladder — **white dwarfs, Lane–Emden polytropes, Chandrasekhar collapse thresholds, and the Oppenheimer–Volkoff free-Fermi neutron-star limit vs QOU's repulsive strong-interaction mass lift** — at strictly zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`).

### Pillar 1 — Exact `> 85-dps` Lane–Emden Polytropes ($n = 3$ & $n = 3/2$)
- Solving $\frac{1}{\xi^2}\frac{d}{d\xi}\bigl(\xi^2 \frac{d\theta}{d\xi}\bigr) + \theta^n = 0$ ($\theta(0) = 1, \theta'(0) = 0$) by analytic high-order Taylor continuation in 110-dps `flint.arb`, validated against the exact analytic $n = 1$ benchmark ($\theta(\xi) = \sin\xi/\xi \implies \xi_1 = \omega_1^0 = \pi$) to $< 10^{-95}$ and cross-checked across Taylor orders $P = 66$ vs $P = 80$ to $< 10^{-85}$:
  - **$n = 3$ (ultra-relativistic degenerate Fermi gas, $\Gamma_1 = 4/3$):**
    - $\xi_1^{(3)} = \mathbf{6.89684861937696\dots}$
    - $\omega_3^0 = -\xi_1^2 \theta'(\xi_1) = \mathbf{2.0182359509662\dots}$
  - **$n = 3/2$ (non-relativistic degenerate Fermi gas, $\Gamma_1 = 5/3$):**
    - $\xi_1^{(3/2)} = \mathbf{3.6537537362191\dots}$
    - $\omega_{3/2}^0 = -\xi_1^2 \theta'(\xi_1) = \mathbf{2.7140551201086\dots}$

### Pillar 2 — Zero-Fit Chandrasekhar Mass Limit & Non-Relativistic White-Dwarf Mass-Radius Law
- Evaluating $M_{\mathrm{Ch}}(Y_e) = \frac{\omega_3^0 \sqrt{3\pi}}{2} \frac{M_{\mathrm{Pl}}^3}{m_u^2} Y_e^2$ at QOU's `#18974` $G_N, M_{\mathrm{Pl}}$:
  - **Carbon/Oxygen White Dwarf ($Y_e = 1/2$):**
    - Using atomic mass unit $m_u$: **$M_{\mathrm{Ch}}(\mathrm{C/O}) = 1.45630\,M_\odot$** (using proton mass $m_p$: **$1.43533\,M_\odot$**).
    - Including General Relativistic $\Gamma_1 - 4/3$ dynamical instability and inverse-$\beta$ neutronization lowers the physical C/O progenitor ceiling to $\sim 1.38\text{--}1.40\,M_\odot$, cleanly above the heaviest observed white dwarfs Sirius B ($1.018 \pm 0.011\,M_\odot$) and ZTF J1901+1458 ($1.327\text{--}1.365\,M_\odot$) and matching the Type Ia supernova threshold.
  - **Iron Core ($^{56}\mathrm{Fe}$, $Y_e = 26/56$):**
    - **$M_{\mathrm{Ch}}(^{56}\mathrm{Fe}) = 1.25569\,M_\odot$**, obeying the exact pure-ring ratio (Theorem 10):
      $$\frac{M_{\mathrm{Ch}}(^{56}\mathrm{Fe})}{M_{\mathrm{Ch}}(^{12}\mathrm{C})} = \left(\frac{26}{28}\right)^2 = \frac{169}{196} = 0.862245\dots$$
  - **Micro-Macro Planck-Cube Nucleon Bridge (Theorem 11):**
    - $N_{\mathrm{Ch}}(\mathrm{C/O}) = M_{\mathrm{Ch}} / m_u = \frac{\omega_3^0 \sqrt{3\pi}}{8} (M_{\mathrm{Pl}}/m_u)^3 = \mathbf{1.7438 \times 10^{57}}$ nucleons.
  - **Non-Relativistic $n = 3/2$ Mass-Radius Cube Law ($R^3 M = \mathrm{const}$, Theorem 7):**
    - $R_{\mathrm{NR}}(0.6\,M_\odot) = 10526.8\;\mathrm{km} > R_{\mathrm{NR}}(1.018\,M_\odot) = 8826.0\;\mathrm{km}$ (heavier white dwarfs are strictly smaller!).

### Pillar 3 — Exact GR Oppenheimer–Volkoff (1939) Free-Fermi Limit vs QOU `#18975` RMF Strong-Interaction Lift
- Integrating the exact General Relativistic Tolman–Oppenheimer–Volkoff equations for a pure ideal relativistic neutron Fermi gas in the non-singular Tolman–Ehrenfest chemical-potential variable $u = \ln\sqrt{1+x^2}$ (where $\tilde\varepsilon + \tilde P = \frac{8}{3} x^3 \sqrt{1+x^2}$ cancels $\operatorname{arsinh} x$ identically and $c_s^2(x) = \frac{x^2}{3(1+x^2)} < \frac{1}{3}$ is strictly sub-conformal everywhere, Theorems 17–18):
  - **Free-Fermi Oppenheimer–Volkoff Maximum Mass:** **$M_{\mathrm{OV}} = 0.71018\,M_\odot$** at $R_{\mathrm{OV}} = 9.160\;\mathrm{km}$ (compactness $2GM/(Rc^2) = 0.229 < 8/9$ Buchdahl ceiling; step-halving convergence $4.35 \times 10^{-7} < 10^{-6}$).
  - **Astrophysical Comparison:** $M_{\mathrm{OV}} = 0.710\,M_\odot$ sits at **`-19.57σ`** below the Shapiro-delay pulsar **PSR J0740+6620** ($2.08 \pm 0.07\,M_\odot$, Fonseca et al. 2021).
  - **QOU Strong-Interaction Lift (`#18975`):** QOU's repulsive $\omega/\phi$-meson vector interaction in `qmc_bag_qou_rho` lifts the maximum mass to **$2.0635\,M_\odot$** (**`2.906×` mass lift**, closing the `-19.57σ` gap to **`-0.24σ`**; `exp_nonlinear_qou_rho`: $2.0359\,M_\odot$, `2.867×` lift), certifying the strict compact-object hierarchy:
    $$M_{\mathrm{OV}}\,(0.710\,M_\odot) < M_{\mathrm{Ch}}(^{56}\mathrm{Fe})\,(1.256\,M_\odot) < M_{\mathrm{Ch}}(\mathrm{C/O})\,(1.456\,M_\odot) < M_{\mathrm{RMF}}^{\mathrm{QOU}}\,(2.064\,M_\odot).$$

---

## 2. Lean 4.24.0 Formalization Inventory

All 18 theorems in `QOU.StandardModel.ChandrasekharLimitAndPolytropeStabilityBridge` compile with zero warnings, zero `sorry`, and standard axioms (`propext`, `Classical.choice`, `Quot.sound`) only:

1. `polytropic_total_energy_virial_exact`
2. `polytrope_dynamical_stability_iff_gamma_gt_four_thirds`
3. `polytrope_neutral_instability_at_four_thirds`
4. `polytrope_unbound_below_four_thirds`
5. `polytrope_index_gamma_conversion`
6. `nonrelativistic_fermi_polytrope_is_stable`
7. `polytrope_mass_radius_nonrel_cube_law`
8. `polytrope_ultrarelativistic_density_independence`
9. `chandrasekhar_ye_quadratic_scaling`
10. `chandrasekhar_iron_to_carbon_exact_ratio`
11. `chandrasekhar_micro_macro_planck_cube_identity`
12. `lane_emden_n0_exact_solution`
13. `lane_emden_n5_exact_schuster_solution`
14. `tov_gr_amplification_strictly_exceeds_newtonian`
15. `buchdahl_compactness_strict_bound`
16. `free_fermi_ov_below_rmf_lift_ordering`
17. `fermi_eos_trace_cubic_cancellation`
18. `fermi_eos_sound_speed_strictly_causal`

---

## 3. Literature References

1. S. Chandrasekhar, *"The Maximum Mass of Ideal White Dwarfs,"* Astrophys. J. **74**, 81–82 (1931); *"The Highly Collapsed Configurations of a Stellar Mass (Second Paper),"* MNRAS **95**, 207–225 (1935).
2. S. Chandrasekhar, *An Introduction to the Study of Stellar Structure*, University of Chicago Press (1939).
3. S. Chandrasekhar, *"The Dynamical Instability of Gaseous Masses Approaching the Schwarzschild Limit in General Relativity,"* Astrophys. J. **140**, 417–433 (1964).
4. J. R. Oppenheimer and G. M. Volkoff, *"On Massive Neutron Cores,"* Phys. Rev. **55**, 374–381 (1939).
5. R. C. Tolman, *"Static Solutions of Einstein's Field Equations for Spheres of Fluid,"* Phys. Rev. **55**, 364–373 (1939).
6. H. A. Buchdahl, *"General Relativistic Fluid Spheres,"* Phys. Rev. **116**, 1027–1034 (1959).
7. S. L. Shapiro and S. A. Teukolsky, *Black Holes, White Dwarfs, and Neutron Stars*, Wiley-Interscience (1983), Ch. 3 & Ch. 9.
8. H. E. Bond et al., *"The Sirius System and Its Astrophysical Puzzles: Hubble Space Telescope and Ground-Based Astrometry,"* Astrophys. J. **840**, 70 (2017).
9. I. Caiazzo et al., *"A highly magnetized and rapidly rotating white dwarf as small as the Moon,"* Nature **595**, 39–42 (2021), arXiv:2107.08458.
10. E. Fonseca et al., *"Refined Mass and Geometric Measurements of the High-Mass PSR J0740+6620,"* Astrophys. J. Lett. **915**, L12 (2021), arXiv:2104.00880.
