# Wave-27 Audit: Zero-Fit Coherent Elastic Neutrino–Nucleus Scattering (CEvNS) & Solar MSW Matter-Oscillation Resonance Bridge

**Date:** 2026-12-24
**Branch:** `antigravity/ew-wave27-cevns-coherent-scattering-and-solar-msw-resonance`
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/CEvNSAndSolarMSWResonanceBridge.lean`
**Probe & Witness:**
- `computations/standard_model/cevns_and_solar_msw_resonance_probe.py`
- `computations/standard_model/cevns-and-solar-msw-resonance-bridge.witness.json`

## 1. Executive Summary

Wave-27 establishes a zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) algebraic and 110/85-dps certified bridge uniting QOU's derived low-energy weak mixing angle $\sin^2\theta_W(0) = 0.23865716$ (`#19034`), Fermi constant $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (`#18946`), all 7 QOU Bring-curve PMNS arms and both QOU $\Delta m_{21}^2$ anchors, and the QOU solar $pp$ luminosity sum-rule flux $\Phi_{pp} = 5.9531 \times 10^{10}\;\mathrm{cm}^{-2}\,\mathrm{s}^{-1}$ (`#19051`) across laboratory **Coherent Elastic Neutrino–Nucleus Scattering (CEvNS)** and solar **Mikheyev–Smirnov–Wolfenstein (MSW)** matter oscillations:

1. **Zero-Fit `CEvNS` Weak Nuclear Charges & $\pi$-DAR Flux-Averaged Cross Sections:**
   - With $\sin^2\theta_W(0) = 0.23865716$, the proton neutral-current coupling $1 - 4\sin^2\theta_W(0) = 0.04537136$ is suppressed by a factor of **`22.04×`** relative to the neutron coupling, so $Q_W(Z, N) = N - (1 - 4\sin^2\theta_W(0)) Z \approx 0.963\text{–}0.969\,N$ and $\sigma \propto Q_W^2 \approx N^2$.
   - Integrating the exact recoil kinematics $T_{\max}(E_\nu) = \frac{2 E_\nu^2}{M + 2 E_\nu}$ with the Helm nuclear form factor ($s = 0.9\;\mathrm{fm}$, $R_n = 1.23 A^{1/3}\;\mathrm{fm}$) over the Spallation Neutron Source (SNS) stopped-pion ($\pi$-DAR) neutrino spectrum ($\nu_\mu$ prompt line at `29.792 MeV`, delayed Michel $\bar\nu_\mu$ and $\nu_e$ spectra up to `52.829 MeV`) via 32×28 Gauss-Legendre quadrature in both 110-dps `mpmath` and 115-dps `flint.arb`:
     - **COHERENT CsI (2022):** $\langle\sigma\rangle_{\mathrm{CsI}} = 15.2778 \times 10^{-39}\;\mathrm{cm}^2$ vs $(16.5^{+3.0}_{-2.5}) \times 10^{-39}\;\mathrm{cm}^2$ (**`-0.41σ`**, zero-fit!),
     - **COHERENT LAr (2021):** $\langle\sigma\rangle_{\mathrm{Ar}} = 1.6694 \times 10^{-39}\;\mathrm{cm}^2$ vs $(2.2 \pm 0.7) \times 10^{-39}\;\mathrm{cm}^2$ (**`-0.76σ`**, zero-fit!),
     - Strict weak-charge hierarchy $Q_W(^{40}\mathrm{Ar}) < Q_W(^{72}\mathrm{Ge}) < Q_W(^{127}\mathrm{I}) < Q_W(^{133}\mathrm{Cs}) < Q_W(^{132}\mathrm{Xe})$ (both $^{133}\mathrm{Cs}$ and $^{132}\mathrm{Xe}$ have $N = 78$, and one fewer proton in $^{132}\mathrm{Xe}$ yields slightly larger $Q_W$).
2. **Zero-Fit Solar-Core MSW Resonance & Full 3-Flavor Parke Adiabatic Survival Curve:**
   - Solar core electron density $N_e = 100\,N_A\;\mathrm{cm}^{-3}$ gives $V_{\mathrm{CC}}^{\mathrm{core}} = \sqrt{2} G_F N_e = 7.63246667 \times 10^{-12}\;\mathrm{eV}$ (using exact SI 2019 $\hbar c = h c / (2\pi e)$).
   - Across all 7 QOU PMNS arms (`selected = "none"`), the solar-core MSW resonance energy $E_{\mathrm{res}} = \frac{\Delta m_{21}^2 \cos(2\theta_{12})}{2 \cos^2\theta_{13} V_{\mathrm{CC}}^{\mathrm{core}}}$ lies at **`2.02–2.09 MeV`** (`PMNS_W16_A`–`E`, `G`) and **`1.61–1.64 MeV`** (`PMNS_W16_F`), placing $pp$ (`0.267 MeV`) and $^7\mathrm{Be}$ (`0.862 MeV`) in the vacuum-dominated LMA regime ($P_{ee} \approx 0.52\text{–}0.55$, matching Borexino `0.57 ± 0.09` and `0.53 ± 0.05` within `< 0.5σ`), $pep$ (`1.44 MeV`) in the transition onset ($P_{ee} \approx 0.48\text{–}0.51$, Borexino `0.43 ± 0.11`), and $^8\mathrm{B}$ (`10 MeV`) on the adiabatic MSW plateau ($P_{ee} \approx 0.311\text{–}0.346$, matching SNO/Super-K `0.328 ± 0.016` and Borexino `0.37 ± 0.08`).
   - Coupling with `#19051` QOU solar $pp$ luminosity sum-rule flux predicts the terrestrial electron-neutrino flux $\Phi_{pp}^{\oplus}(\nu_e) = (3.09\text{–}3.27) \times 10^{10}\;\mathrm{cm}^{-2}\,\mathrm{s}^{-1}$.
3. **Exact Shared-$G_F$ Cross-Observable Lock:**
   - Eliminating $G_F^2$ between laboratory `CEvNS` ($\sigma_0 = G_F^2 Q_W^2 E^2 / (4\pi)$) and the solar-core MSW potential ($V_{\mathrm{CC}}^2 = 2 G_F^2 N_e^2$) locks the two sectors by the exact $G_F$-free identity $8\pi \sigma_0 N_e^2 = V_{\mathrm{CC}}^2 Q_W^2 E^2$ (certified to `0.0` relative residual).

## 2. Stage-T2 Lean Formalization (`CEvNSAndSolarMSWResonanceBridge.lean`)

All 6 theorems are formalized over an arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms, `0 Field`, `0 Matrix`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, and `0 deriv`:

| Theorem | Algebraic Content Proved |
| :--- | :--- |
| `cevns_weak_charge_proton_suppression_and_N2_hierarchy` | `0 < 1 - 4 s_W² < 1`, exact bracket `0 < 4 s_W² Z ≤ Q_W < N`, strict monotonicity in `s_W²`, and `Q_W²` (`≈ N²`) cross-section ordering across targets |
| `cevns_differential_recoil_kinematics_and_positivity` | From `(M + 2 E) T_max = 2 E²`, proves `0 < T_max < E`, exact deficit `2 E² - M T_max = 2 E T_max > 0`, and strict positivity `0 < 2 E² - M T` across `0 ≤ T ≤ T_max` |
| `msw_effective_mixing_resonance_minimum_and_maximal_mixing` | Avoided crossing `0 < (Δ s2θ)² ≤ Δ_m²`, exact resonance minimum `Δ_m² = (Δ s2θ)² ↔ A = Δ c2θ`, `0 < sin²(2θ_m) ≤ 1`, and exact maximal mixing `sin²(2θ_m) = 1 ↔ A = Δ c2θ` |
| `msw_solar_adiabatic_lma_upturn_theorem` | `2 P_vac = 2 - sin²(2θ₁₂)`, exact Parke vacuum & solar-core endpoints, strict LMA upturn `0 < P_msw < 1/2 < P_vac < 1`, and exact gap `P_vac - P_msw = (1 - 2 s₁₂²)(1 - s₁₂²) > 0` |
| `msw_three_flavor_theta13_correction_bound` | Exact deficit `P_2f - P_3f = s₁₃² ((1 + c₁₃²) P_2f - s₁₃²)` and strict suppression `0 < P_3f < P_2f` whenever `s₁₃² < P_2f < 1` |
| `cevns_coherent_to_msw_common_fermi_coupling_bridge` | Eliminates `G_F²` between CEvNS `4 π σ_0 = G_F² Q_W² E²` and MSW `V_CC² = 2 G_F² N_e²` to prove `8 π σ_0 N_e² = V_CC² Q_W² E²` |

## 3. Certified 110/85-dps Numerical Results

### 3.1 CEvNS Target Hierarchy & COHERENT $\pi$-DAR Benchmarks

| Target | $(Z, N)$ | $R_0$ (fm) | $Q_W(Z, N)$ | $Q_W/N$ | $T_{\max}(29.79\;\mathrm{MeV})$ (keV) | $\sigma(\nu_\mu)$ ($10^{-39}\;\mathrm{cm}^2$) | $\langle\sigma\rangle_{\pi\text{-DAR}}$ ($10^{-39}\;\mathrm{cm}^2$) | Helm Factor ($\nu_\mu$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{40}\mathrm{Ar}$ | $(18, 22)$ | `5.044` | `21.1833` | `0.9629` | `47.611` | `1.4112` | `1.6694` | `0.8405` |
| $^{72}\mathrm{Ge}$ | $(32, 40)$ | `6.292` | `38.5481` | `0.9637` | `26.473` | `4.3142` | `4.9157` | `0.7760` |
| $^{127}\mathrm{I}$ | $(53, 74)$ | `7.724` | `71.5953` | `0.9675` | `15.009` | `13.3406` | `14.5740` | `0.6956` |
| $^{133}\mathrm{Cs}$ | $(55, 78)$ | `7.852` | `75.5046` | `0.9680` | `14.331` | `14.6809` | `15.9816` | `0.6883` |
| $^{132}\mathrm{Xe}$ | $(54, 78)$ | `7.831` | `75.5499` | `0.9686` | `14.440` | `14.7243` | `16.0381` | `0.6895` |
| **CsI (avg)** | — | — | — | — | — | `14.0107` | **`15.2778`** | — |

### 3.2 Solar MSW Resonance & Adiabatic Survival Across All 7 QOU PMNS Arms (Pure QOU Seesaw $\Delta m_{21}^2 = 7.6367 \times 10^{-5}\;\mathrm{eV}^2$, `selected = "none"`)

| QOU PMNS Arm | $\sin^2\theta_{12}$ | $P_{ee}^{\mathrm{vac}(3\nu)}$ | $P_{ee}^{\mathrm{MSW}(3\nu)}$ | $E_{\mathrm{res}}$ (MeV) | $P_{ee}(pp)$ | $P_{ee}(^7\mathrm{Be})$ | $P_{ee}(pep)$ | $P_{ee}(^8\mathrm{B})$ | $\Phi_{pp}^{\oplus}(\nu_e)$ ($10^{10}\;\mathrm{cm}^{-2}\,\mathrm{s}^{-1}$) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `PMNS_W16_A` | `0.299115` | `0.55529` | `0.28627` | `2.0564` | `0.54663` | `0.52558` | `0.50321` | `0.31289` | `3.2542` |
| `PMNS_W16_B` | `0.298633` | `0.55643` | `0.28618` | `2.0598` | `0.54774` | `0.52659` | `0.50413` | `0.31288` | `3.2608` |
| `PMNS_W16_C` | `0.296301` | `0.55741` | `0.28355` | `2.0853` | `0.54868` | `0.52740` | `0.50475` | `0.31059` | `3.2664` |
| `PMNS_W16_D` | `0.296339` | `0.55745` | `0.28362` | `2.0848` | `0.54872` | `0.52744` | `0.50478` | `0.31066` | `3.2666` |
| `PMNS_W16_E` | `0.298486` | `0.55629` | `0.28592` | `2.0618` | `0.54760` | `0.52646` | `0.50399` | `0.31264` | `3.2599` |
| `PMNS_W16_F` | `0.340049` | `0.52707` | `0.32537` | `1.6374` | `0.51974` | `0.50231` | `0.48440` | `0.34599` | `3.0941` |
| `PMNS_W16_G` | `0.298171` | `0.55757` | `0.28613` | `2.0631` | `0.54885` | `0.52762` | `0.50505` | `0.31290` | `3.2674` |

*(The witness JSON records identical full 85-dps curves for both `QOU_pure_seesaw_LR_k14_r` and `QOU_F3_markov_x_NuFIT60_` $\Delta m_{21}^2$ anchors.)*

**Independent Verification Metrics:**
- `flint.arb` (115 dps) vs `mpmath` (110 dps) across all 61 observables: `max_rel_diff = 3.62 × 10⁻¹¹⁰`, `max_flint_rel_radius = 7.22 × 10⁻¹¹³`.
- SymPy Stage-T2 polynomial defects: `0 / 11`.
- Probe runtime: `~1.7 s`, `6 / 6` assertions PASS.

## 4. References

1. **Freedman, D. Z.** (1974), *Coherent effects of a weak neutral current*, Phys. Rev. D **9**, 1389.
2. **Helm, R. H.** (1956), *Inelastic and Elastic Scattering of 187-MeV Electrons from Selected Even-Even Nuclei*, Phys. Rev. **104**, 1466.
3. **COHERENT Collaboration (Akimov, D. et al.)** (2021), *First Measurement of Coherent Elastic Neutrino-Nucleus Scattering on Argon*, Phys. Rev. Lett. **126**, 012002; **Akimov, D. et al.** (2022), *Measurement of the Coherent Elastic Neutrino-Nucleus Scattering Cross Section on CsI by COHERENT*, Phys. Rev. Lett. **129**, 081801.
4. **Wolfenstein, L.** (1978), *Neutrino oscillations in matter*, Phys. Rev. D **17**, 2369; **Mikheyev, S. P. & Smirnov, A. Yu.** (1985), *Resonance enhancement of oscillations in matter and solar neutrino spectroscopy*, Sov. J. Nucl. Phys. **42**, 913.
5. **Parke, S. J.** (1986), *Nonadiabatic Level Crossing in Resonant Neutrino Oscillations*, Phys. Rev. Lett. **57**, 1275.
6. **Borexino Collaboration (Agostini, M. et al.)** (2018), *Comprehensive measurement of pp-chain solar neutrinos*, Nature **562**, 505–510.
7. **SNO Collaboration (Aharmim, B. et al.)** (2013), *Combined analysis of all three phases of solar neutrino data from the Sudbury Neutrino Observatory*, Phys. Rev. C **88**, 025501.
