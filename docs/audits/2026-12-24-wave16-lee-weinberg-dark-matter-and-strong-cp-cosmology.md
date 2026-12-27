# Wave-16 Audit: Zero-Fit Cosmological Thermal Freeze-Out, Lee–Weinberg & Griest–Kamionkowski Bounds, and QOU Strong-CP $\bar\theta = 0$ vs QCD Axion Benchmark

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave16-lee-weinberg-dark-matter-and-strong-cp-cosmology`
- **Status:** Stage-T2 Certified (`fitted_parameters = 0`, `selected = "none"`)
- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/ThermalFreezeOutAndStrongCPCosmologyBridge.lean` (registered in `QOU.lean`, **18/18** `[CommRing R]` / `[IsStrictOrderedRing K]` theorems, `0 sorry`, `0` warnings, standard axioms only)
- **Certified Producer & 85-dps Witness:**
  - `computations/standard_model/thermal_freeze_out_and_strong_cp_cosmology_bridge_probe.py` (105-dps internal `flint.arb` + exact SymPy, zero float64, zero `math` module, zero global precision mutation)
  - `computations/standard_model/thermal-freeze-out-and-strong-cp-cosmology-bridge.witness.json` (**20/20** assertions passed, strict 2-step `scriptCommitSha`)

---

## 1. Executive Summary

Wave-16 fuses QOU's promoted electroweak Fermi constant (`#18946` $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$), Planck scale (`#18974` $M_{\mathrm{Pl}} = 1.220890 \times 10^{19}\;\mathrm{GeV}$), relic neutrino mass density (`#18987` $\Sigma m_\nu(\mathrm{NO}) = 59.271\;\mathrm{meV}$, `#19004` $m_{\mathrm{conv}} = 93.04455\;\mathrm{eV}$), structural Strong-CP solution (`#18962` $\bar\theta_{\mathrm{tree}} = 0$, $f_\pi = 92.9656\;\mathrm{MeV}$, five Leutwyler $m_u/m_d$ arms), and custodial left-right scale (`#18950` $M_R(1110) = 4.629 \times 10^{10}\;\mathrm{GeV}$) into a unified zero-fit audit of **dark-matter thermal freeze-out and Strong-CP cosmology** (`fitted_parameters = 0`, `selected = "none"`).

### Pillar 1 — Cowsik–McClelland Active-Neutrino Exclusion (`#18987`, `#19004`)
- Using QOU's exact `#19004` conversion factor $m_{\mathrm{conv}}(N_{\mathrm{eff}}=3.044) = 93.04455\;\mathrm{eV}$, saturating Planck 2018 cold dark matter ($\Omega_c h^2 = 0.1200$) requires the Cowsik–McClelland closure sum:
  $$\Sigma m_\nu^{\mathrm{closure}} = m_{\mathrm{conv}} \cdot \Omega_c h^2 = \mathbf{11.16535\;\mathrm{eV}}.$$
- Against QOU's derived normal-ordering neutrino mass sum $\Sigma m_\nu(\mathrm{NO}) = 59.2712\;\mathrm{meV}$ ($\Omega_\nu h^2 = 0.00063702$), standard active neutrinos supply only **$0.53085\%$** of $\Omega_c h^2$ — a **$188.38\times$ shortfall** ($0.89835\%$ / $111.32\times$ shortfall for inverted ordering $\Sigma m_\nu(\mathrm{IO}) = 100.30\;\mathrm{meV}$).

### Pillar 2 — Boltzmann Freeze-Out, Lee–Weinberg (1977) Lower Bound & Griest–Kamionkowski (1990) Unitarity Ceiling
- Solving the exact analytic Kolb–Turner transcendental freeze-out equation (with exact prefactor $\kappa_f = \frac{3\sqrt{5}}{4\sqrt{2}\,\pi^3} = 0.03824561$ and $g_{*S,0} = \frac{43}{11}$ from `#19004`) to residual $< 10^{-98}$ in 105-dps `flint.arb`:
  - **Canonical 100 GeV WIMP Miracle ($g_* = 86.25$, self-conjugate):** $x_f = 22.0043$, $\langle\sigma v\rangle_{\mathrm{th}} = \mathbf{1.9605 \times 10^{-26}\;\mathrm{cm}^3/\mathrm{s}}$ (analytic leading Kolb–Turner; full numerical Boltzmann integration of Steigman–Dasgupta–Beacom 2012 adds the classic $\sim 11\%$ freeze-out offset to $2.20 \times 10^{-26}\;\mathrm{cm}^3/\mathrm{s}$).
  - **Lee–Weinberg (1977) Heavy Dirac Neutrino Lower Mass Bound ($\sigma v = \frac{G_F^2 m_N^2}{2\pi} N_A$ at QOU $G_F$):**
    - Historical 1977 closure ($\Omega_N h^2 = 1.0$): **$1.640\;\mathrm{GeV}$** ($g_* = 61.75$, $N_A = 6.192$) to **$3.000\;\mathrm{GeV}$** ($g_* = 10.75$, $N_A = 5.078$), cleanly bracketing Lee & Weinberg's classic $\sim 2\;\mathrm{GeV}$ bound across the QCD crossover.
    - Modern Planck 2018 CDM ($\Omega_c h^2 = 0.1200$): strictly raised (Theorem 7) to **$5.191\;\mathrm{GeV}$** ($g_* = 61.75$) — **$9.388\;\mathrm{GeV}$** ($g_* = 10.75$).
  - **Griest–Kamionkowski (1990) s-Wave Partial-Wave Unitarity Ceiling ($\langle\sigma v\rangle_{\max} = \frac{4\sqrt{\pi x_f}}{m_\chi^2}$ at $g_* = 106.75$):**
    - Dirac $\chi + \bar\chi$: **$m_{\mathrm{GK}}^{\mathrm{Dirac}} = 97.525\;\mathrm{TeV}$** ($x_f = 29.514$).
    - Self-conjugate Majorana: **$m_{\mathrm{GK}}^{\mathrm{Majorana}} = 138.332\;\mathrm{TeV}$** ($x_f = 29.164$; exact fixed-$x_f$ $\sqrt{2}$ ratio proved in Theorem 10).
  - **Exact $\Omega_c h^2$-Independent Geometric-Mean Identity (Theorem 11):**
    $$m_{\mathrm{LW}}^2 \cdot m_{\mathrm{GK}}^2 \cdot G_F^2 \cdot N_A = 2\pi U \implies \sqrt{m_{\mathrm{LW}} m_{\mathrm{GK}}} = \mathbf{732.10\;\mathrm{GeV}}$$
    completely independent of $\Omega_c h^2$ and $\langle\sigma v\rangle_{\mathrm{th}}$, anchoring the geometric center of the $> 10^4$-wide thermal WIMP window right at the electroweak scale!

### Pillar 3 — QOU Structural Strong-CP $\bar\theta = 0$ (`#18962`) vs Weinberg–Wilczek QCD Axion Benchmark
- **Structural Strong-CP Verdict:** QOU already derives exact tree-level $\bar\theta_{\mathrm{tree}} = 0$ structurally in `#18962`, with the 3-loop Ellis–Gaillard radiative floor $|\bar\theta_{\mathrm{EG}}| = 2.2458 \times 10^{-16}$ sitting **$4.45 \times 10^5\times$ below** the experimental neutron EDM ceiling $|\bar\theta| < 10^{-10}$ (Abel et al. 2020). Thus QOU requires **no Peccei–Quinn axion** to solve the Strong-CP problem.
- **Weinberg–Wilczek Benchmark Across All Five `#18962` $m_u/m_d$ Arms (`selected = "none"`):**
  - Proves over `[IsStrictOrderedRing K]` (Theorem 13) the exact AM–GM bound $(m_u + m_d)^2 ((f_\pi m_\pi)^2 - 4(m_a f_a)^2) = (m_u - m_d)^2 (f_\pi m_\pi)^2 > 0$, forcing $m_a f_a < \frac{1}{2} f_\pi m_\pi$ ($\sqrt{m_a f_a} < 79.209\;\mathrm{MeV}$ at QOU $f_\pi = 92.9656\;\mathrm{MeV}$) strictly whenever $m_u \ne m_d$.
  - Evaluated at QOU's `#18962` doublet arm ($z = 0.47792$), $\sqrt{m_a f_a} = \mathbf{76.613\;\mathrm{MeV}}$ (comparable to Grilli di Cortona et al. 2016 NLO $75.5 \pm 0.5\;\mathrm{MeV}$), giving benchmark axion masses $m_a(f_a = 10^{12}\;\mathrm{GeV}) = 5.87\;\mu\mathrm{eV}$ and $m_a(f_a = M_R(1110)) = 126.8\;\mu\mathrm{eV}$.

---

## 2. Lean 4.24.0 Formalization Inventory

All 18 theorems in `QOU.StandardModel.ThermalFreezeOutAndStrongCPCosmologyBridge` compile with zero warnings, zero `sorry`, and standard axioms (`propext`, `Classical.choice`, `Quot.sound`) only:

1. `cowsik_mcclelland_closure_ratio_exact`
2. `active_neutrinos_subdominant_to_cdm`
3. `thermal_relic_inverse_cross_section_exact`
4. `dirac_double_relic_density_of_self_conjugate`
5. `lee_weinberg_cross_section_quadratic_scaling`
6. `lee_weinberg_lower_mass_bound_monotonicity`
7. `lee_weinberg_closure_vs_planck_scaling`
8. `griest_kamionkowski_unitarity_inverse_quadratic_scaling`
9. `griest_kamionkowski_upper_mass_bound_overclosure`
10. `griest_kamionkowski_dirac_below_majorana`
11. `thermal_wimp_window_nonempty_sandwich`
12. `weinberg_wilczek_am_gm_identity`
13. `weinberg_wilczek_strict_half_bound`
14. `weinberg_wilczek_isospin_symmetry`
15. `weinberg_wilczek_ratio_form_equivalence`
16. `weinberg_wilczek_axion_mass_inverse_fa_scaling`
17. `neutral_current_annihilation_channel_positivity`
18. `strong_cp_tree_zero_preserves_nedm_clearance`

---

## 3. Literature References

1. R. Cowsik and J. McClelland, *"An Upper Limit on the Neutrino Rest Mass,"* Phys. Rev. Lett. **29**, 669–670 (1972).
2. B. W. Lee and S. Weinberg, *"Cosmological Lower Bound on Heavy-Neutrino Masses,"* Phys. Rev. Lett. **39**, 165–168 (1977).
3. K. Griest and M. Kamionkowski, *"Unitarity Limits on the Mass and Radius of Dark-Matter Particles,"* Phys. Rev. Lett. **64**, 615–618 (1990).
4. E. W. Kolb and M. S. Turner, *The Early Universe*, Addison-Wesley / Westview Press (1990), Ch. 5.
5. P. Gondolo and G. Gelmini, *"Cosmic abundances of stable particles: Improved analysis,"* Nucl. Phys. B **360**, 145–179 (1991).
6. G. Steigman, B. Dasgupta, and J. F. Beacom, *"Precise Relic WIMP Abundance and its Impact on Searches for Dark Matter Annihilation,"* Phys. Rev. D **86**, 023506 (2012), arXiv:1204.3622.
7. S. Weinberg, *"A New Light Boson?,"* Phys. Rev. Lett. **40**, 223–226 (1978); F. Wilczek, *"Problem of Strong P and T Invariance in the Presence of Instantons,"* Phys. Rev. Lett. **40**, 279–282 (1978).
8. G. Grilli di Cortona, E. Hardy, J. Pardo Vega, and G. Villadoro, *"The QCD axion, precisely,"* JHEP **01** (2016) 081, arXiv:1511.02867.
9. C. Abel et al. (nEDM Collaboration), *"Measurement of the Permanent Electric Dipole Moment of the Neutron,"* Phys. Rev. Lett. **124**, 081803 (2020), arXiv:2001.11966.
10. Planck Collaboration (N. Aghanim et al.), *"Planck 2018 results. VI. Cosmological parameters,"* Astron. Astrophys. **641**, A6 (2020), arXiv:1807.06209.
