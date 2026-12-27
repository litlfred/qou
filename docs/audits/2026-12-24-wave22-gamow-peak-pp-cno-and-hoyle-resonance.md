# Wave-22 Audit: Zero-Fit Standard Solar Model, Gamow Peak ($pp$ vs CNO), Bahcall Luminosity Sum Rule & Triple-Alpha $^{12}\mathrm{C}$ Hoyle State Resonance

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave22-gamow-peak-pp-cno-and-hoyle-resonance`
- **Status:** Stage-T2 Certified (`fitted_parameters = 0`, `selected = "none"`)
- **Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/StellarFusionGamowPeakAndHoyleBridge.lean` (registered in `QOU.lean`, **18/18** `[CommRing R]` / `[IsStrictOrderedRing K]` theorems, `0 sorry`, `0` warnings, standard axioms only)
- **Certified Producer & 85-dps Witness:**
  - `computations/standard_model/stellar_fusion_gamow_peak_and_hoyle_bridge_probe.py` (105-dps internal `flint.arb` + exact SymPy, zero float64, zero `math` module, zero global precision mutation)
  - `computations/standard_model/stellar-fusion-gamow-peak-and-hoyle-bridge.witness.json` (**20/20** assertions passed, strict 2-step `scriptCommitSha`)

---

## 1. Executive Summary

Wave-22 unites QOU's Form C fine-structure constant (`#18950` $1/\alpha = 137.0359991737$), QOU's derived solar $pp$ astrophysical S-factor (`#18972` $S_{11}(0) = 3.94714 \times 10^{-25}\;\mathrm{MeV\,b}$, `-0.041σ` vs Adelberger et al. 2011), and exact nuclear mass systematics (`#18947`, AME2020) into a zero-fit audit of **stellar thermonuclear burning** across the $pp$ chain, the CNO cycle, the Bahcall solar luminosity–neutrino constraint, and the triple-alpha $^{12}\mathrm{C}$ Hoyle state resonance (`fitted_parameters = 0`, `selected = "none"`).

### Pillar 1 — Gamow Peak Variational Stationarity ($pp$ vs CNO) & Solar-Core Proton Lifetime
- For $f(E) = \frac{E}{k_B T} + \sqrt{\frac{E_G}{E}}$ with $E_G = 2\mu c^2 (\pi\alpha Z_1 Z_2)^2$, setting $u = \sqrt{E}$ certifies the unique global-minimum cube law $4 E_0^3 = (k_B T)^2 E_G$ (Theorems 1–2), window relation $\tau (\Delta E_0)^2 = 16 E_0^2$ (Theorem 4), and exact temperature exponent $k_B T (3\nu + 2) = 3 E_0$ (Theorem 3), with strict CNO > $pp$ domination proved over `[IsStrictOrderedRing K]` (Theorems 5–6).
- Evaluated at solar core $T_c = 1.57 \times 10^7\;\mathrm{K}$ ($k_B T_c = 1.3529\;\mathrm{keV}$) using QOU Form C `1/α`:
  - **$pp$ chain ($p + p \to d + e^+ + \nu_e$):** $E_G = 493.16\;\mathrm{keV}$, **$E_0 = 6.0881\;\mathrm{keV}$**, $\tau_{pp} = 13.500$, **$\nu_{pp} = 3.8333$** (gentle temperature scaling stabilizing main-sequence hydrogen burning).
  - **Solar-Core Proton Lifetime from QOU `#18972` $S_{11}(0)$:** $\langle\sigma v\rangle_{pp}(T_c) \implies \mathbf{\tau_p(n_p = 3\times 10^{25}\;\mathrm{cm}^{-3}) = 7.486\;\mathrm{Gyr}}$, directly grounding the Sun's $\sim 10\;\mathrm{Gyr}$ main-sequence lifetime in QOU's zero-fit weak-plus-QED sector!
  - **CNO bottleneck ($^{14}\mathrm{N}(p,\gamma)^{15}\mathrm{O}$):** $E_G = 45.098\;\mathrm{MeV}$, **$E_0 = 27.426\;\mathrm{keV}$**, $\tau_{\mathrm{CNO}} = 60.815$, **$\nu_{\mathrm{CNO}} = 19.605$** ($5.1\times$ steeper than $pp$, driving the main-sequence $pp \to \mathrm{CNO}$ crossover at $M \approx 1.3\,M_\odot$ and Borexino 2020's CNO neutrino detection).

### Pillar 2 — Bahcall Solar Luminosity–Neutrino Sum Rule
- For $4\,p \to {}^4\mathrm{He} + 2\,e^+ + 2\,\nu_e$ (exact baryon/charge/lepton conservation, Theorem 7), positron annihilation adds exact $4 m_e c^2$ (Theorem 8):
  $$Q_{\mathrm{bare}} = 4 m_p - m_\alpha - 2 m_e = 24.6870\;\mathrm{MeV}, \qquad Q_{\mathrm{tot}} = Q_{\mathrm{bare}} + 4 m_e = \mathbf{26.73102\;\mathrm{MeV}}.$$
- Using IAU 2015 $L_\odot = 3.828 \times 10^{26}\;\mathrm{W}$ and exact $1\,\mathrm{AU} = 1.495978707 \times 10^{11}\;\mathrm{m}$ gives solar irradiance $S_\odot = \mathbf{1361.166\;\mathrm{W/m}^2}$.
- Evaluating the exact **Bahcall (2002) Luminosity Sum Rule** $S_\odot = \sum_i \bigl(\frac{Q_{\mathrm{tot}}}{2} - \langle E_{\nu,i}\rangle\bigr) \Phi_i$:
  - Pure-$pp$ ceiling: $\Phi_{pp}^{\mathrm{pure}} = 6.485 \times 10^{10}\;\mathrm{cm}^{-2}\mathrm{s}^{-1}$.
  - Subtracting subdominant channels ($^7\mathrm{Be}, pep, {}^{13}\mathrm{N}, {}^{15}\mathrm{O}, {}^8\mathrm{B}$, Theorem 11): **$\Phi_{pp} = 5.9531 \times 10^{10}\;\mathrm{cm}^{-2}\mathrm{s}^{-1}$**, matching **Borexino (2018)** $(6.1 \pm 0.5) \times 10^{10}\;\mathrm{cm}^{-2}\mathrm{s}^{-1}$ to **`-0.294σ`** (and B16-GS98 SSM $5.98 \times 10^{10}$ to `-0.45%`), with solar neutrinos carrying **$L_\nu / (L_\odot + L_\nu) = 2.349\%$** of the Sun's nuclear power!

### Pillar 3 — Triple-Alpha $^{12}\mathrm{C}$ Hoyle State Resonance ($0_2^+$ at `7.654 MeV`)
- Exact $3\,{}^4\mathrm{He} \to {}^{12}\mathrm{C}$ mass threshold: $Q_{3\alpha} = 3 M(^4\mathrm{He}) - M(^{12}\mathrm{C}) = \mathbf{7.274748\;\mathrm{MeV}}$.
- Against the $^{12}\mathrm{C}(0_2^+)$ Hoyle excitation $E_x = 7.65407\;\mathrm{MeV}$, the exact resonance energy above the $3\alpha$ threshold is **$\Delta E_{\mathrm{Hoyle}} = 379.322\;\mathrm{keV}$** (Theorem 14).
- Exact resonant Saha–Boltzmann temperature exponent $k_B T (\nu_{3\alpha} + 3) = \Delta E_{\mathrm{Hoyle}}$ (Theorems 15–16):
  - **$T_8 = 1.0$ ($10^8\;\mathrm{K}$):** **$\nu_{3\alpha} = 41.019$** (explaining explosive red-giant helium flash ignition at $T \approx 10^8\;\mathrm{K}$),
  - **$T_8 = 1.5$:** $\nu_{3\alpha} = 26.346$; **$T_8 = 2.0$:** $\nu_{3\alpha} = 19.009$,
  - **Hoyle Boltzmann Sensitivity:** a $\pm 50\;\mathrm{keV}$ shift in $\Delta E_{\mathrm{Hoyle}}$ shifts the triple-$\alpha$ rate at $T_8 = 1.0$ by **$331.05\times$**!
- Certifies both complete stellar ladders (Theorems 17–18):
  - Sensitivity: $0 < \nu_{pp}\,(3.83) < \nu_{\mathrm{CNO}}\,(19.61) < \nu_{3\alpha}\,(41.02)$,
  - Energy: $k_B T_c\,(1.35\;\mathrm{keV}) < E_0(pp)\,(6.09\;\mathrm{keV}) < E_0(\mathrm{CNO})\,(27.43\;\mathrm{keV}) < \Delta E_{\mathrm{Hoyle}}\,(379.3\;\mathrm{keV}) < Q_{3\alpha}\,(7.275\;\mathrm{MeV}) < Q_{pp}\,(26.731\;\mathrm{MeV})$.

---

## 2. Lean 4.24.0 Formalization Inventory

All 18 theorems in `QOU.StandardModel.StellarFusionGamowPeakAndHoyleBridge` compile with zero warnings, zero `sorry`, and standard axioms (`propext`, `Classical.choice`, `Quot.sound`) only:

1. `gamow_peak_variational_stationarity_cube_law`
2. `gamow_peak_second_variation_strictly_positive`
3. `gamow_peak_tau_and_exponent_identity`
4. `gamow_peak_width_cleared_identity`
5. `gamow_energy_quadratic_charge_scaling`
6. `cno_dominates_pp_gamow_peak_and_exponent`
7. `pp_chain_baryon_charge_lepton_conservation`
8. `pp_chain_total_vs_bare_q_value_positron_annihilation`
9. `pp_chain_exothermic_binding_positivity`
10. `bahcall_luminosity_sum_rule_positivity`
11. `bahcall_subdominant_channels_reduce_pp_flux`
12. `bahcall_neutrino_luminosity_fraction_bound`
13. `triple_alpha_baryon_charge_conservation`
14. `triple_alpha_q_value_and_hoyle_threshold_identity`
15. `hoyle_resonant_temperature_exponent_identity`
16. `hoyle_exponent_monotone_decreasing_with_temperature`
17. `burning_regime_sensitivity_ladder`
18. `stellar_burning_energy_ladder`

---

## 3. Literature References

1. G. Gamow, *"Zur Quantentheorie des Atomkernes,"* Z. Phys. **51**, 204–212 (1928).
2. H. A. Bethe and C. L. Critchfield, *"The Formation of Deuterons by Proton Combination,"* Phys. Rev. **54**, 248–254 (1938); H. A. Bethe, *"Energy Production in Stars,"* Phys. Rev. **55**, 434–456 (1939).
3. F. Hoyle, *"On Nuclear Reactions Occurring in Very Hot Stars. I. The Synthesis of Elements from Carbon to Nickel,"* Astrophys. J. Suppl. **1**, 121–146 (1954).
4. M. Freer and H. O. U. Fynbo, *"The Hoyle state in $^{12}\mathrm{C}$,"* Prog. Part. Nucl. Phys. **78**, 1–23 (2014).
5. D. D. Clayton, *Principles of Stellar Evolution and Nucleosynthesis*, University of Chicago Press (1983).
6. J. N. Bahcall, *"The Luminosity Constraint on Solar Neutrino Fluxes,"* Phys. Rev. C **65**, 025801 (2002), hep-ph/0108148.
7. E. G. Adelberger et al., *"Solar fusion cross sections. II. The $pp$ chain and CNO cycles,"* Rev. Mod. Phys. **83**, 195–245 (2011), arXiv:1004.2318.
8. N. Vinyoles et al., *"A New Generation of Standard Solar Models,"* Astrophys. J. **835**, 202 (2017), arXiv:1611.09867.
9. Borexino Collaboration (M. Agostini et al.), *"Comprehensive measurement of $pp$-chain solar neutrinos,"* Nature **562**, 505–510 (2018).
10. Borexino Collaboration (M. Agostini et al.), *"Experimental evidence of neutrinos produced in the CNO fusion cycle in the Sun,"* Nature **587**, 577–582 (2020), arXiv:2006.15115.
