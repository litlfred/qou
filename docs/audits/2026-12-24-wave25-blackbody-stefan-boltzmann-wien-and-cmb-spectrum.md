# Wave-25 Audit: Exact Blackbody Radiation, Stefan–Boltzmann, 110-dps Wien Displacement Roots, and COBE/FIRAS CMB Thermodynamics

**Date:** 2026-12-24
**Branch:** `antigravity/ew-wave25-blackbody-stefan-boltzmann-wien-and-cmb-spectrum`
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BlackbodyStefanBoltzmannWienAndCMBBridge.lean`
**Probe & Witness:**
- `computations/standard_model/blackbody_stefan_boltzmann_wien_and_cmb_probe.py`
- `computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json`

## 1. Executive Summary

Wave-25 establishes a zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) algebraic and 110/85-dps certified bridge connecting the 2019 SI exact fundamental constants (`#18978`), the primordial relic-neutrino & CMB decoupling bridge (`#19004`), and the $\zeta(4) = \pi^4/90$, $\zeta(3)$ vacuum-fluctuation sector (`#19052`) to exact blackbody radiation thermodynamics and the COBE/FIRAS Cosmic Microwave Background (CMB) spectrum:

1. **Exact SI 2019 Stefan–Boltzmann & Radiation Constants:**
   - $\sigma_{\mathrm{SB}} = \frac{\pi^2 k_B^4}{60 \hbar^3 c^2} = \frac{2\pi^5 k_B^4}{15 h^3 c^2} = 5.67037441918442945397\dots \times 10^{-8}\;\mathrm{W\,m^{-2}\,K^{-4}}$ (cross-certified against `#18978` to relative difference `7.55 × 10⁻⁸⁶`),
   - $a_{\mathrm{rad}} = \frac{4\sigma_{\mathrm{SB}}}{c} = \frac{\pi^2 k_B^4}{15 \hbar^3 c^3} = 7.565733250033928\dots \times 10^{-16}\;\mathrm{J\,m^{-3}\,K^{-4}}$,
   - Exact Euler thermodynamic identity $u + P = T s$ with $P = u/3$ and $s = \frac{4}{3} u / T$.
2. **Exact 110-dps Wien Displacement Roots & Jacobian Non-Identity:**
   - Frequency-peak fixed point $(x_\nu - 3)e^{x_\nu} + 3 = 0$:
     $x_\nu = 3 + W_0(-3 e^{-3}) = 2.82143937212207889340\dots$ (`flint.arb` Newton + IVT ball enclosure residual `0.0`),
     $b_\nu = \frac{x_\nu k_B}{h} = 5.87892575764682494660\dots \times 10^{10}\;\mathrm{Hz/K}$.
   - Wavelength-peak fixed point $(x_\lambda - 5)e^{x_\lambda} + 5 = 0$:
     $x_\lambda = 5 + W_0(-5 e^{-5}) = 4.96511423174427630369\dots$ (`flint.arb` Newton + IVT residual `1.27 × 10⁻¹¹³`),
     $b_\lambda = \frac{h c}{k_B x_\lambda} = 2.897771955185172661\dots \times 10^{-3}\;\mathrm{m\cdot K}$ (CODATA-22 exact).
   - At the COBE/FIRAS CMB monopole anchor $T_0 = 2.72548\;\mathrm{K}$ (Fixsen 2009), the frequency peak lies at $\nu_{\max} = 160.228946\;\mathrm{GHz}$ ($\tilde\nu_{\max} = 5.344662\;\mathrm{cm^{-1}}$, $c/\nu_{\max} = 1.871026\;\mathrm{mm}$), whereas the wavelength peak lies at $\lambda_{\max} = 1.063215\;\mathrm{mm}$ ($c/\lambda_{\max} = 281.9678\;\mathrm{GHz}$), separated by the exact Jacobian ratio $x_\lambda / x_\nu = 1.759780586038\dots$.
   - Exact Rayleigh–Jeans vs Planck ultraviolet-catastrophe dominance proved algebraically for every $\nu > 0$; notably, at the Wien peaks the Planck suppression ratio satisfies the exact fixed-point identities $B_{\mathrm{Planck}}/B_{\mathrm{RJ}}\big|_{x_\nu} = 3 - x_\nu = 0.178561$ and $B_{\mathrm{Planck}}/B_{\mathrm{RJ}}\big|_{x_\lambda} = 5 - x_\lambda = 0.034886$.
3. **COBE/FIRAS CMB Photon Density, Universal `4/3` Entropy-Per-Photon, and `#19004` Coupling:**
   - $n_{\gamma,0} = \frac{2\zeta(3)}{\pi^2}(k_B T_0 / \hbar c)^3 = 410.717806\;\mathrm{cm^{-3}}$ (matches `#19004` to `4.58 × 10⁻⁸⁶`),
   - Relic neutrino density per flavor $n_{\nu,0} = \frac{3}{11} n_{\gamma,0} = 112.013947\;\mathrm{cm^{-3}}$ (3-flavor total $\frac{9}{11} n_{\gamma,0} = 336.041841\;\mathrm{cm^{-3}}$, matches `#19004` to `3.60 × 10⁻⁸⁵`),
   - Mean photon energy $\varepsilon_\gamma = \frac{\langle E_\gamma \rangle}{k_B T} = \frac{\pi^4}{30\zeta(3)} = 2.70117803\dots \implies \langle E_{\gamma,0} \rangle = 0.634409\;\mathrm{meV}$,
   - Photon entropy-per-photon $\sigma_\gamma = \frac{s_\gamma}{k_B n_\gamma} = \frac{2\pi^4}{45\zeta(3)} = 3.60157071\dots$, satisfying the universal $\pi$-free, $\zeta(3)$-free thermodynamic identity $3\sigma_\gamma = 4\varepsilon_\gamma$,
   - Total cosmological entropy-per-photon (photons + 3 relic neutrino flavors, $g_{*S,0}/g_{S,\gamma} = 43/22$):
     $\sigma_{\mathrm{tot}} = \frac{43\pi^4}{495\zeta(3)} = 7.03943366\dots$ (the textbook `7.04` factor in $\eta_B = 7.03943\,Y_B$), yielding $s_0/k_B = 2891.22075\;\mathrm{cm^{-3}}$,
   - Exact adiabatic redshift invariance at Planck 2018 last scattering $z_* = 1089.92$ ($T(z_*) = 2973.28\;\mathrm{K}$, $\nu_{\max}(z_*) = 174.797\;\mathrm{THz}$, $\lambda_{\max}(z_*) = 0.974604\;\mu\mathrm{m}$): $s_\gamma(z_*)/n_\gamma(z_*) = s_{\gamma,0}/n_{\gamma,0}$ to `0.0` relative residual.

## 2. Stage-T2 Lean Formalization (`BlackbodyStefanBoltzmannWienAndCMBBridge.lean`)

All 6 theorems are formalized over an arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms, `0 Field`, `0 Matrix`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, and `0 deriv`:

| Theorem | Algebraic Content Proved |
| :--- | :--- |
| `stefan_boltzmann_radiation_thermodynamics` | `c * a_rad = 4 * σ_SB` (`60 = 4 × 15`), `c * u = 4 * σ_SB * T⁴`, `3 * c * P = 4 * σ_SB * T⁴`, Euler `u + P = T * s`, Bose integral `15 * I3 = pi⁴`, strict positivity |
| `rayleigh_jeans_dominates_planck_ultraviolet_catastrophe` | From `2 + 2x + x² ≤ 2 ex`, proves `x < ex - 1`, `0 < B_Planck < B_RJ`, and explicit UV gap `x * pref ≤ 2 * (B_RJ - B_Planck) * (ex - 1)` |
| `wien_displacement_frequency_vs_wavelength_ordering` | From `(x_ν - 3) e_ν + 3 = 0` (`1 < e_ν`) and `(x_lam - 5) e_lam + 5 = 0` (`5 < 2 e_lam`), proves `0 < x_ν < 3 < x_lam < 5`, `x_ν * lam_ν = x_lam * lam_max`, and `0 < lam_max < lam_ν` |
| `entropy_per_photon_universal_four_thirds_identity` | `30 ζ3 ε_γ = pi⁴`, `45 ζ3 σ_γ = 2 pi⁴`, universal `π`-free and `ζ(3)`-free identity `3 σ_γ = 4 ε_γ`, and `0 < ε_γ < σ_γ` |
| `cmb_relic_neutrino_and_entropy_coupling_bridge` | `11 n_ν_tot = 9 n_γ`, `0 < n_ν_flav < n_ν_tot < n_γ`, exact cosmological `495 ζ3 σ_tot = 43 pi⁴` (`7.03943`), and `0 < σ_γ < σ_tot` |
| `blackbody_adiabatic_redshift_comoving_invariance` | Under `T' = (1 + z) T` (`z > 0`), proves `u' = (1 + z)⁴ u`, `s' = (1 + z)³ s`, comoving invariance `s' * n = s * n'`, blueshift `ν_max < ν'_max`, and contraction `lam'_max < lam_max` |

## 3. Certified 110/85-dps Precision Summary

| Observable | Certified 85-dps Value (truncated for display) | Cross-Check / Benchmark |
| :--- | :--- | :--- |
| $\sigma_{\mathrm{SB}}$ | `5.67037441918442945397...e-8 W/(m² K⁴)` | CODATA-22 exact; `#18978` diff `7.55e-86` |
| $a_{\mathrm{rad}}$ | `7.565733250033928...e-16 J/(m³ K⁴)` | Exact `4 σ_SB / c` |
| $x_\nu = 3 + W_0(-3 e^{-3})$ | `2.82143937212207889340...` | Newton IVT residual `0.0` |
| $x_\lambda = 5 + W_0(-5 e^{-5})$ | `4.96511423174427630369...` | Newton IVT residual `1.27e-113` |
| $b_\lambda$ | `2.897771955185172661...e-3 m·K` | CODATA-22 exact (`2.897771955...e-3`) |
| $b_\nu$ | `5.87892575764682494660...e10 Hz/K` | CODATA-22 exact (`5.878925757...e10`) |
| $x_\lambda / x_\nu = \lambda_\nu / \lambda_{\max}$ | `1.75978058603821178870...` | Exact Jacobian ratio |
| CMB $\nu_{\max}$ (`T_0 = 2.72548 K`) | `160.22894574 GHz` (`5.344662 cm⁻¹`, `1.871026 mm`) | COBE/FIRAS `160.23 GHz` |
| CMB $\lambda_{\max}$ (`T_0 = 2.72548 K`) | `1.06321527 mm` (`281.967788 GHz`) | COBE/FIRAS `1.063 mm` |
| CMB $n_{\gamma,0}$ | `410.71780612 cm⁻³` | `#19004` diff `4.58e-86`; PDG `410.7 ± 0.3` |
| Relic $n_{\nu,0}$ (per flavor / 3-flavor) | `112.01394712` / `336.04184137 cm⁻³` | `#19004` diff `3.60e-85` |
| CMB $u_{\gamma,0}$ | `4.174678...e-14 J/m³` (`0.260563 eV/cm³`) | Exact `a_rad T_0⁴` |
| $\langle E_{\gamma,0} \rangle$ (`ε_γ = 2.701178`) | `0.63440865 meV` | Exact `π⁴/(30 ζ(3)) k_B T_0` |
| $s_\gamma / (k_B n_\gamma)$ | `3.60157071055875...` | Exact `2 π⁴/(45 ζ(3)) = (4/3) ε_γ` |
| $s_0 / (k_B n_{\gamma,0})$ (total $\gamma + 3\nu$) | `7.03943366154665...` (`s_0/k_B = 2891.22 cm⁻³`) | Exact `43 π⁴/(495 ζ(3))`; PDG `2891.2 ± 1.8` |
| Solar $F_\odot$ & $\lambda_{\max,\odot}$ (`5772 K`) | `62.938592 MW/m²`, `502.039493 nm` | IAU 2015 nominal solar photosphere |
| Last scattering (`z_* = 1089.92`) | `2973.28 K`, `174.797 THz`, `0.974604 μm` | Exact comoving $s_\gamma/n_\gamma$ invariance (`0.0`) |

**Independent Verification Metrics:**
- `flint.arb` (115 dps) vs `mpmath` (110 dps) across all 25 observables: `max_rel_diff = 4.07 × 10⁻¹¹⁰`, `max_flint_rel_radius = 5.56 × 10⁻¹¹¹`.
- SymPy Stage-T2 polynomial defects: `0 / 11`.
- Probe runtime: `~0.6 s`, `6 / 6` assertions PASS.

## 4. References

1. **Planck, M.** (1900/1901), *Ueber das Gesetz der Energieverteilung im Normalspectrum*, Ann. Phys. **309** (3), 553–563.
2. **Wien, W.** (1894), *Temperatur und Entropie der Strahlung*, Ann. Phys. **288** (5), 132–165.
3. **Fixsen, D. J. et al.** (1996), *The Cosmic Microwave Background Spectrum from the Full COBE FIRAS Data Set*, ApJ **473**, 576; **Fixsen, D. J.** (2009), *The Temperature of the Cosmic Microwave Background*, ApJ **707**, 916–920 (`T_0 = 2.72548 ± 0.00057 K`).
4. **Tiesinga, E., Mohr, P. J., Newell, D. B., & Taylor, B. N.** (2024), *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. / NIST (exact 2019 SI definitions of $h, c, k_B, e \implies$ exact $\sigma_{\mathrm{SB}}, b_\lambda, b_\nu$).
5. **Particle Data Group (Navas, S. et al.)** (2024), *Review of Particle Physics — Astrophysical Constants and Parameters*, Phys. Rev. D **110**, 030001.
6. **Planck Collaboration** (2020), *Planck 2018 results. VI. Cosmological parameters*, A&A **641**, A6 (`z_* = 1089.92`).
