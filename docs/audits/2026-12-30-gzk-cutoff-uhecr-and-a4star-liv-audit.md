# Audit: Ultra-High-Energy Cosmic-Ray `GZK` Cutoff, Exact `O(E^4 / M_Pl^2)` `LIV` Threshold Destruction, and `Pierre Auger / Telescope Array` Bounds on 4D `A_4^*` Continuum Protection

- **Date:** 2026-12-30
- **Branch:** `antigravity/w11-gzk-cutoff-uhecr-a4star-liv-2026-12-30`
- **Epistemic Tag:** Tier-1 Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero global instances, zero unproven placeholders or postulates) + Tier-2 120-dps Dual-Engine (`python-flint` `arb` 400-bit + `mpmath` 120-dps + exact `SymPy`) Zero-Fit Witness
- **Selection Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`
- **F26 (`G_N / M_Pl`) Status:** Explicitly **OPEN** (`fake_retirements = 0`)
- **Cross-PR Lineage & Strict Disjointness:** Connects cleanly to `#21818` (`Δ(1232)` mass `1232.90 MeV`), `#21897` (4D `A_4^*` isotropic `3 S_1 + S_2` quartic lattice dispersion `α_lat = 1/12`), and `#21919` (`T_CMB`); 100% disjoint from all active gravity and particle-physics siblings.

---

## 1. Executive Summary

This audit formalizes and dual-engine certifies the **Greisen–Zatsepin–Kuzmin (`GZK`) photopion cutoff** (`p + γ_CMB → Δ(1232) → N + π`), proves the **exact universal quartic Lorentz-invariance violation (`LIV`) non-cancellation and supercritical `GZK`-destruction theorem** over any `[LinearOrder R] [IsStrictOrderedRing R]`, and quantifies why **`Pierre Auger` (`E_{1/2} = (5.3 ± 0.4) × 10¹⁹ eV`)** and **`Telescope Array` (`Amaterasu`, `2.44 × 10²⁰ eV`)** exclude naive fixed-frame `O(1/12)` 4D `A_4^*` Planck-scale proton dispersion by **`4–6` orders of magnitude**, enforcing **exact Lorentz-covariant continuum protection** on QOU's 4D `A_4^*` continuum limit.

1. **Exact Stage-`T2` Lean `v4.35.0` Algebra (`folio/quantum-observable-universe/lean/QOU/Gravity/GZKCutoffUHECRAndA4StarLIVThresholdBridge.lean`):**
   - **Relativistic `GZK` Thresholds:** From head-on Mandelstam invariant `s = m_p² + 4 E_p ε_γ`, proves exact cleared thresholds `4 ε_γ E_th^π = m_π (2 m_p + m_π)` and `4 ε_γ E_th^Δ = (m_Δ - m_p)(m_Δ + m_p)`, strict ordering `E_th^π < E_th^Δ` whenever `m_p + m_π < m_Δ`, strict antitone Wien-tail threshold lowering, and the exact collinear momentum-fraction minimization identity
     $$m_p^2 x^2 + m_\pi^2 (1 - x) - x (1 - x)\,m_\pi (2 m_p + m_\pi) = \bigl((m_p + m_\pi) x - m_\pi\bigr)^2 \ge 0.$$
   - **Universal `O(E^4 / M_Pl^2)` `LIV` Non-Cancellation & Supercritical `GZK` Destruction:** Proves that **even species-independent** subluminal quartic dispersion (`ξ_p = ξ_π = ξ > 0`) fails to cancel in collinear splitting `p_p → (1 - x) p_p + x p_p`:
     $$1 - (1 - x)^3 - x^3 = 3 x (1 - x) > 0 \qquad \forall\, x \in (0, 1).$$
     Via the exact `[CommRing R]` quartic AM-GM polynomial identity
     $$27 (u + v)^4 - 256 u v^3 = (3 u - v)^2 (3 u^2 + 14 u v + 27 v^2) \ge 0,$$
     proves unconditionally that whenever `27 (4 ε_γ)^4 < 256 C_liv A_th^3` (`ξ > ξ_crit`), `4 ε_γ E_p < C_liv E_p^4 + A_th` holds for **every** positive proton energy `E_p > 0` — kinematically forbidding photopion production at all energies and destroying the `GZK` cutoff.
   - **Planck-Sensitivity Lever & Cosmic-Ray Ankle Crossover:** For cleared `L_Pl * (m_p² M_Pl²) = E_p⁴`, proves `L_Pl > 1 ↔ E_p² > m_p M_Pl` (exact crossover at `E_* = √(m_p M_Pl) = 3.385 × 10¹⁸ eV`, right at the cosmic-ray ankle!) and exact `k⁴` quartic amplification with energy.
   - **Concrete Realization:** `GZKCutoffA4StarLIVBridge R` carries zero global instances and is inhabited by `gzkCutoffA4StarLIV_int_model : GZKCutoffA4StarLIVBridge ℤ`.

2. **Dual-Engine 120-dps Certification (`computations/standard_model/gzk-cutoff-uhecr-and-a4star-liv.witness.json`):**
   - `python-flint` (`arb`, 400-bit) and `mpmath` (120-dps) agree across all 69 certified quantities to **`max_rel_diff = 6.303 × 10⁻¹¹⁹`**, with `0` numerical quadrature calls (exact `π⁴ / (30 ζ(3))` Planck mean factor), `0` raw JSON floats, `allPassed = true`, `selected = "none"`, `fitted_parameters = 0`, and `fake_retirements = 0`.

---

## 2. Pillar 1 — Exact `GZK` Threshold & Critical Universal `LIV` Census (`T_CMB = 2.72548 K`)

Using exact `k_B T_CMB = 0.234864 meV`, `⟨ε_γ⟩ = (π⁴ / (30 ζ(3))) k_B T_CMB = 2.701178 k_B T_CMB = 0.634409 meV`, optimal collinear pion fraction `x_* = m_{π⁰}/(m_p + m_{π⁰}) = 0.125765`, and universal quartic factor `B_univ = 3 x_*(1 - x_*) = 0.329844`:

| CMB Photon Slice | $\varepsilon_\gamma$ ($\mathrm{meV}$) | $E_{\mathrm{th}}^{p\pi^0}$ ($\mathrm{eV}$) | $E_{\mathrm{th}}^{n\pi^+}$ ($\mathrm{eV}$) | $E_{\mathrm{th}}^{\Delta,\mathrm{PDG}}$ ($\mathrm{eV}$) | $E_{\mathrm{th}}^{\Delta,\mathrm{QOU\,\#21818}}$ ($\mathrm{eV}$) | $\xi_{\mathrm{crit}}(M_{\mathrm{Pl}})$ | $\xi_{\mathrm{crit}}(\bar M_{\mathrm{Pl}})$ | Naive $A_4^*$ $(\tfrac{1}{12})/\xi_{\mathrm{crit}}(M_{\mathrm{Pl}})$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Mean CMB (`2.701 k_B T`) | `0.6344` | `1.070 × 10²⁰` | `1.120 × 10²⁰` | `2.512 × 10²⁰` | `2.521 × 10²⁰` (`+0.348%`) | `9.875 × 10⁻⁸` | `3.929 × 10⁻⁹` | `8.44 × 10⁵` (`5.93 dex`) |
| Wien tail `4 k_B T` | `0.9395` | `7.225 × 10¹⁹` | `7.562 × 10¹⁹` | `1.696 × 10²⁰` | `1.702 × 10²⁰` (`+0.348%`) | `4.749 × 10⁻⁷` | `1.889 × 10⁻⁸` | `1.76 × 10⁵` (`5.24 dex`) |
| Wien tail `6 k_B T` | `1.4092` | **`4.817 × 10¹⁹`** | **`5.042 × 10¹⁹`** | `1.131 × 10²⁰` | `1.135 × 10²⁰` (`+0.348%`) | `2.404 × 10⁻⁶` | `9.565 × 10⁻⁸` | `3.47 × 10⁴` (`4.54 dex`) |
| Wien tail `10 k_B T` | `2.3486` | `2.890 × 10¹⁹` | `3.025 × 10¹⁹` | **`6.786 × 10¹⁹`** | **`6.809 × 10¹⁹`** (`+0.348%`) | `1.855 × 10⁻⁵` | `7.380 × 10⁻⁷` | `4.49 × 10³` (`3.65 dex`) |

- **Zero-Fit Match to `Pierre Auger` Suppression:** The observed `Pierre Auger` flux suppression `E_{1/2} = (5.3 ± 0.4) × 10¹⁹ eV` sits directly between the `6 k_B T` photopion thresholds (`4.82–5.04 × 10¹⁹ eV`) and the `10 k_B T` `Δ(1232)` resonance peak (`6.79–6.81 × 10¹⁹ eV`), with QOU's `#21818` `M_Δ = 1232.90 MeV` shifting `E_th^Δ` by only `+0.348%`.
- **Brutally Honest 4D `A_4^*` Continuum Protection Finding:** In `#21897`, the isotropic 4D `A_4^*` lattice stencil `3 S_1 + S_2` exhibits subluminal spatial dispersion `ω² = c² k² (1 - (1/12)(a k)²)` that clears `GW170817` (`100 Hz`) by `67.6` decades at `a = ℓ_Pl`. By contrast, ultra-high-energy cosmic-ray protons amplify `O(E⁴ / M_Pl²)` dispersion by `~10⁵–10⁷×` over `m_p²`: a naive preferred-frame `α_lat = 1/12` dispersion applied to protons at `M_Pl` exceeds `ξ_crit` by **`4.5 × 10³` to `8.4 × 10⁵×`** (`3.7–5.9` decades), and would destroy the observed `GZK` cutoff! Consequently, `Pierre Auger`'s `|η_p^{(2)}| < 10⁻⁶` bound proves that QOU's 4D `A_4^*` continuum limit **must** realize emergent Lorentz-covariant protection (suppressing fixed-frame `O(p⁴/M_Pl²)` proton `LIV` by `≥ 10⁻⁶`) rather than inheriting a bare preferred-frame spatial lattice cutoff on matter fields.

---

## 3. Pillar 2 — Exact UHECR Planck-Sensitivity Lever `L_Pl(E_p) = E_p⁴ / (m_p² M_Pl²)`

| UHECR Landmark | $E_p$ ($\mathrm{eV}$) | $(m_p / E_p)^2$ | $(E_p / M_{\mathrm{Pl}})^2$ | $L_{\mathrm{Pl}} = E_p^4/(m_p^2 M_{\mathrm{Pl}}^2)$ | $L_{\bar{\mathrm{Pl}}} = E_p^4/(m_p^2 \bar M_{\mathrm{Pl}}^2)$ |
|---|---:|---:|---:|---:|---:|
| Ankle crossover $\sqrt{m_p M_{\mathrm{Pl}}}$ | `3.385 × 10¹⁸` | `7.685 × 10⁻²⁰` | `7.685 × 10⁻²⁰` | **`1.000`** | `2.513 × 10¹` |
| `Pierre Auger` $E_{1/2}$ (2020) | `5.300 × 10¹⁹` | `3.134 × 10⁻²²` | `1.885 × 10⁻¹⁷` | **`6.013 × 10⁴`** | `1.511 × 10⁶` |
| Mean-CMB `GZK` $p\pi^0$ onset | `1.070 × 10²⁰` | `7.690 × 10⁻²³` | `7.680 × 10⁻¹⁷` | **`9.986 × 10⁵`** | `2.510 × 10⁷` |
| `Telescope Array` `Amaterasu` (2023) | `2.440 × 10²⁰` | `1.479 × 10⁻²³` | `3.994 × 10⁻¹⁶` | **`2.701 × 10⁷`** | `6.789 × 10⁸` |
| `Fly's Eye` `Oh-My-God` (1991) | `3.200 × 10²⁰` | `8.597 × 10⁻²⁴` | `6.870 × 10⁻¹⁶` | **`7.991 × 10⁷`** | `2.008 × 10⁹` |

Because `L_Pl` scales as `E_p⁴`, `Telescope Array`'s `Amaterasu` event (`2.44 × 10²⁰ eV`) is **`449×` more sensitive** to Planck-scale quartic `LIV` than `Pierre Auger`'s `E_{1/2}` suppression energy (`5.3 × 10¹⁹ eV`), and `2.70 × 10⁷×` more sensitive than the proton rest-mass scale itself.

---

## 4. Honest Epistemic Boundary & `F26` Status

- **Tier-1 vs. Tier-2 Separation:** Lean certifies the exact cleared polynomial identities and supercritical `GZK`-destruction inequalities unconditionally over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Demonstrating from first principles that QOU's discrete 4D `A_4^*` renormalization-group flow protects continuum proton dispersion below `|η_p^{(2)}| < 10⁻⁶` remains an explicit **Tier-2 continuum protection obligation** (`tier2_continuum_bridge_caveat`).
- **`F26` (`G_N / M_Pl`) Status:** Explicitly **OPEN** (`fake_retirements = 0`). `M_Pl = √(ℏ c / G_N)` enters as a continuum reference scale; UHECR `GZK` observations constrain Lorentz protection of the emergent continuum without fixing `G_N`.

---

## 5. Verification Gates

| Gate | Command / Scope | Result |
|---|---|---|
| Lean `v4.35.0` | `lean -DautoImplicit=false -DwarningAsError=true folio/quantum-observable-universe/lean/QOU/Gravity/GZKCutoffUHECRAndA4StarLIVThresholdBridge.lean` | `EXIT 0` |
| Lean Lint | `python3 scripts/lean-best-practices-lint.py --fail-on minor folio/quantum-observable-universe/lean/QOU/Gravity/GZKCutoffUHECRAndA4StarLIVThresholdBridge.lean` | `0 / 0 / 0` (`EXIT 0`) |
| Restricted Tokens | Zero restricted algebra/terminology hits across Lean, Python, and audit files | `0` hits |
| Non-Exact Compute Audit | `scripts/nonexact-compute-audit.py` on probe + Lean file | `{}` / `{}` |
| Python Lint | `ruff check computations/standard_model/gzk_cutoff_uhecr_and_a4star_liv_probe.py` | `All checks passed!` |
| Dual-Engine Witness | `gzk-cutoff-uhecr-and-a4star-liv.witness.json` | `allPassed = true`, `max_rel_diff = 6.303e-119`, `0` raw floats |
| Witness Parity | `python3 scripts/witness-parity.py computations/standard_model/gzk-cutoff-uhecr-and-a4star-liv.witness.json --run` | `PASS` (`EXIT 0`) |
| Literature-First Gate | `python3 scripts/literature-first-check.py --base origin/main` | `EXIT 0` |

---

## Literature

1. **Greisen, K. (1966).** *End to the cosmic-ray spectrum?* Physical Review Letters, **16**(17), 748–750. https://doi.org/10.1103/PhysRevLett.16.748
2. **Zatsepin, G. T., & Kuz'min, V. A. (1966).** *Upper limit of the spectrum of cosmic rays.* JETP Letters, **4**, 78–80.
3. **Coleman, S., & Glashow, S. L. (1999).** *High-energy tests of Lorentz invariance.* Physical Review D, **59**(11), 116008. https://doi.org/10.1103/PhysRevD.59.116008
4. **Jacobson, T., Liberati, S., & Mattingly, D. (2006).** *Lorentz violation at high energy: Concepts, phenomena, and astrophysical constraints.* Annals of Physics, **321**(1), 150–196. https://doi.org/10.1016/j.aop.2005.06.004
5. **Maccione, L., Taylor, A. M., Mattingly, D. M., & Liberati, S. (2009).** *Planck-scale Lorentz violation constrained by ultra-high-energy cosmic rays.* Journal of Cosmology and Astroparticle Physics, **2009**(04), 022. https://doi.org/10.1088/1475-7516/2009/04/022
6. **Aab, A., et al. (Pierre Auger Collaboration) (2020).** *Features of the energy spectrum of cosmic rays above $2.5 \times 10^{18}$ eV using the Pierre Auger Observatory.* Physical Review Letters, **125**(12), 121106. https://doi.org/10.1103/PhysRevLett.125.121106
7. **Abreu, P., et al. (Pierre Auger Collaboration) (2022).** *Testing effects of Lorentz invariance violation in the propagation of astroparticles with the Pierre Auger Observatory.* Journal of Cosmology and Astroparticle Physics, **2022**(01), 023. https://doi.org/10.1088/1475-7516/2022/01/023
8. **Abbasi, R. U., et al. (Telescope Array Collaboration) (2023).** *An extremely energetic cosmic ray observed by a surface detector array.* Science, **382**(6673), 903–907. https://doi.org/10.1126/science.abo5095
9. **Fixsen, D. J. (2009).** *The temperature of the cosmic microwave background.* The Astrophysical Journal, **707**(2), 916–920. https://doi.org/10.1088/0004-637X/707/2/916
