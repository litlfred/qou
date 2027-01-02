# Completing the Giant-Resonance Triad — Isoscalar Giant Quadrupole Resonance ($E_{\mathrm{GQR}}$, Effective Mass $m^*/m$), Bohr–Mottelson $\sqrt{2}\,\hbar\omega_0$ Sum Rule, & Pygmy Dipole Resonance (`PDR`) Neutron-Skin Fraction

**Date:** 2026-12-30  
**Scope:** Zero-fit collective-excitation certification completing QOU's full nuclear giant-resonance triad alongside `#21907` (IVGDR & electric dipole polarizability) and `#21972` (ISGMR breathing mode & nuclear incompressibility): Bohr–Mottelson ISGQR effective-mass scaling across $^{40}\mathrm{Ca}$, $^{90}\mathrm{Zr}$, $^{116}\mathrm{Sn}$, $^{144}\mathrm{Sm}$, and $^{208}\mathrm{Pb}$, exact quadrupole-to-monopole EWSR lock $4\pi m_1(E2) = 25\,m_1(E0)$, and Pygmy Dipole Resonance (`PDR`) neutron-skin TRK exhaustion across $^{40}\mathrm{Ca}$, $^{48}\mathrm{Ca}$, $^{68}\mathrm{Ni}$, $^{132}\mathrm{Sn}$, and $^{208}\mathrm{Pb}$.  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `quadrature_calls = 0`.

---

## 1. Executive Summary

1. **Stage-`T2` Ring-First Lean `v4.35.0` Bridge (`QOU.Nuclear.GiantQuadrupoleResonanceEffectiveMassAndPygmyDipoleBridge`):**
   - `9` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` theorems (`0` `Field`, `0` `Module`, `0` `→ₗ[`, `0` `saddle`, `0` `sorry`, `0` custom axioms, `0` global instances, `0` deprecated `push_neg`, `0` empirical literals):
     - **§1 Bohr–Mottelson `GQR` Effective-Mass Scaling:** Exact cleared effective-mass & Landau $F_2$ identity (`gqr_effective_mass_landau_F2_cleared`), mass–centroid-squared invariance (`gqr_effective_mass_product_invariance`), strict antitonicity $m_1 < m_2 \Rightarrow E_2^2 < E_1^2$ (`gqr_strict_antitone_in_effective_mass`), and exact quadrupolar Landau $F_2$ softening ($F_2 > 0$) vs stiffening ($-5 < F_2 < 0$) criterion (`gqr_landau_F2_sign_criterion`).
     - **§2 Exact Quadrupole EWSR & `25 / (4π)` Ratio Against `#21972` Monopole EWSR:** Exact cleared identity $4\pi m_1(E2) = 25\,m_1(E0)$ (`quadrupole_to_monopole_ewsr_cleared`, `quadrupole_ewsr_ratio_and_strict_growth`) linking `#21972`'s monopole sum rule $m_N m_1(E0) = 2\hbar^2 A\langle r^2\rangle$ directly to $4\pi m_N m_1(E2) = 50\hbar^2 A\langle r^2\rangle$, with strict linear growth in $A\langle r^2\rangle$.
     - **§3 Exact `PDR` Neutron-Excess Skin-Oscillation Split:** Exact cleared TRK core–skin partition $2 N R_0 S_{\mathrm{PDR}} = 3 (N - Z) \Delta R_{np} S_{\mathrm{TRK}}$ (`pdr_trk_skin_oscillation_split_cleared`), proving exact vanishing on symmetric $N = Z$ cores ($^{40}\mathrm{Ca}$: $S_{\mathrm{PDR}} = 0$, $S_{\mathrm{GDR}} = S_{\mathrm{TRK}}$) and strict positivity $0 < S_{\mathrm{PDR}} < S_{\mathrm{TRK}}$ for neutron-rich skins (`pdr_symmetric_vanishing_and_neutron_rich_positivity`).
     - **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`):** Non-class premise structures `HarakehVanDerWoude2001GQRPremise`, `RocaMaza2013EffectiveMassPremise`, and `AdrichWielandTamiiPDRPremise` wired into the capstone `giant_quadrupole_resonance_effective_mass_and_pygmy_dipole_bridge`.

2. **Zero-Fit ISGQR Effective-Mass Benchmarks (`selected = "none"`, `fitted_parameters = 0`):**
   - **Bare nucleon mass control ($m_{\mathrm{eff}} = m_N$):** Fails by **`-13.15%`** median across all 5 Harakeh–van der Woude / TAMU / RCNP benchmarks (`40Ca -13.15%`, `90Zr -12.58%`, `116Sn -13.80%`, `144Sm -14.59%`, `208Pb -9.98%`) — confirming directly that $m^*/m < 1$ is required!
   - **Finite-nucleus relativistic Landau effective mass $y_L^{\mathrm{fin}}(A) = 1 - \langle f \rangle_A (1 - y_L)$ (`0.754 → 0.696`, matching Roca-Maza 2013 `[0.70, 0.85]`):**
     - Cuts median $|\mathrm{rel\ err}|$ by **6.85×** down to **`1.92%`** (`#21908/#21953` RMF $y_L = 0.5999$) and **`2.19%`** (Walecka-free native `#21816` HVH $y_L^{\mathrm{nat}} = 0.5945$)!
     - Landmark hits: $^{40}\mathrm{Ca}$ **`17.79` vs `17.80 ± 0.30 MeV`** (**`-0.048%` / `-0.03σ`**!), $^{144}\mathrm{Sm}$ **`12.99` vs `12.80 MeV`** (`+1.49%`), $^{116}\mathrm{Sn}$ **`13.76` vs `13.50 MeV`** (`+1.92%`), $^{90}\mathrm{Zr}$ **`14.69` vs `14.30 MeV`** (`+2.73%`), and $^{208}\mathrm{Pb}$ `11.74` vs `10.89 MeV` (`+7.84%`, honestly exposing residual quadrupolar Landau $F_2 > 0$ softening in heavy $^{208}\mathrm{Pb}$).
   - **Finite-nucleus Dirac scalar effective mass $y_D^{\mathrm{fin}}(A)$:** `5.43%` median error (systematically stiffer than Landau $E_F^*/m_N$, as expected from `gqr_strict_antitone_in_effective_mass` since $m_D^* < E_F^* < m_N$).

3. **Exact Quadrupole-to-Monopole EWSR Ratio & `PDR` Neutron-Skin Exhaustion:**
   - Exact $4\pi m_1(E2) = 25\,m_1(E0)$ verified to residual **`0`** across all 5 landmarks (`73,525 MeV·fm⁴` on $^{40}\mathrm{Ca}$ → `1,044,568 MeV·fm⁴` on $^{208}\mathrm{Pb}$).
   - Zero-fit geometric skin-oscillation `PDR` fraction $f_{\mathrm{PDR}} = \frac{N-Z}{2N}\frac{3\Delta R_{np}}{R_0}$:
     - $^{40}\mathrm{Ca}$: exact **`0%`** (symmetric core control);
     - $^{208}\mathrm{Pb}$: **`1.46%`** (bulk) / `0.92%` (MSC) vs Tamii (2011) `1.70 ± 0.40%` (**`-0.60σ`**!);
     - $^{132}\mathrm{Sn}$: **`2.09%`** (bulk, `1.43×` above $^{208}\mathrm{Pb}$) / `1.64%` (MSC) vs Adrich (2005) `4.0 ± 1.5%` (`-1.28σ`);
     - $^{68}\mathrm{Ni}$: **`1.36%`** (bulk) / `1.11%` (MSC) vs Wieland (2009) `~5%` / Rossi (2013) `2.8 ± 0.6%`;
     - $^{48}\mathrm{Ca}$: `1.32%` (bulk) / `1.12%` (MSC) vs Derya (2014) `0.39 ± 0.04%` (below 10 MeV cutoff).
     - Shell-dependent single-particle pygmy fragmentation beyond a smooth droplet skin is honestly preserved (`fake_retirements = 0`).

4. **Dual-Engine + Exact SymPy Certification:**
   - All `4/4` SymPy symbolic checks exact zero, `max|flint - mpmath| = 2.87 × 10^{-90}`, `max_flint_rad = 9.05 × 10^{-109}`, `max_stage_t2_resid = 0`, `0` quadrature calls, `0` raw JSON floats, `11/11` assertions passing (`allPassed = true`).

---

## 2. Pillar 1 & 2 — ISGQR Effective-Mass Benchmarks & Exact Quadrupole EWSR

| Nuclide | $E_{\mathrm{GQR}}^{\mathrm{exp}}$ (MeV) | Bare $m_N$ (MeV / %) | Fin. Landau RMF (MeV / % / $y_L^{\mathrm{fin}}$) | Fin. Dirac RMF (MeV / %) | $m_1(E2)$ ($\mathrm{MeV\,fm^4}$) | $4\pi m_1(E2)/m_1(E0)$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{40}\mathrm{Ca}$ | `17.80(30)` | `15.46` (`-13.15%`) | **`17.79` (`-0.05%`, `0.754`)** | `18.29` (`+2.73%`) | `73,525` | `25` (exact) |
| $^{90}\mathrm{Zr}$ | `14.30(20)` | `12.50` (`-12.58%`) | **`14.69` (`+2.73%`, `0.724`)** | `15.17` (`+6.11%`) | `268,092` | `25` (exact) |
| $^{116}\mathrm{Sn}$ | `13.50(20)` | `11.64` (`-13.80%`) | **`13.76` (`+1.92%`, `0.715`)** | `14.23` (`+5.43%`) | `403,948` | `25` (exact) |
| $^{144}\mathrm{Sm}$ | `12.80(20)` | `10.93` (`-14.59%`) | **`12.99` (`+1.49%`, `0.708`)** | `13.45` (`+5.11%`) | `573,682` | `25` (exact) |
| $^{208}\mathrm{Pb}$ | `10.89(30)` | `9.80` (`-9.98%`) | `11.74` (`+7.84%`, `0.696`) | `12.19` (`+11.92%`) | `1,044,568` | `25` (exact) |
| **Median $|\mathrm{err}|$** | — | **`13.15%`** | **`1.92%`** (`2.19%` native `#21816`) | `5.43%` | — | **Resid `0`** |

---

## 3. Pillar 3 — Pygmy Dipole Resonance (`PDR`) Neutron-Skin TRK Exhaustion

| Nuclide | $(Z, N)$ | $\Delta R_{np}^{\mathrm{bulk}}$ (fm) | $f_{\mathrm{PDR}}^{\mathrm{bulk}}$ (% TRK) | $f_{\mathrm{PDR}}^{\mathrm{MSC}}$ (% TRK) | $f_{\mathrm{PDR}}^{\mathrm{exp}}$ (% TRK) | Upper $\frac{N-Z}{2N}$ (%) | Note / Pull |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| $^{40}\mathrm{Ca}$ | `(20, 20)` | `0` | **`0%`** | **`0%`** | `0.00%` | `0%` | Exact symmetric core vanishing |
| $^{48}\mathrm{Ca}$ | `(20, 28)` | `0.1313` | `1.32%` | `1.12%` | `0.39(4)%` | `14.29%` | Below 10 MeV experimental cutoff |
| $^{68}\mathrm{Ni}$ | `(28, 40)` | `0.1446` | `1.36%` | `1.11%` | `5.0(15)%` / `2.8(6)%` | `15.00%` | Shell-concentrated neutron excess |
| $^{132}\mathrm{Sn}$ | `(50, 82)` | `0.2127` | **`2.09%`** | `1.64%` | `4.0(15)%` | `19.51%` | `-1.28σ` (Adrich 2005); `1.43×` $^{208}\mathrm{Pb}$ |
| $^{208}\mathrm{Pb}$ | `(82, 126)` | `0.1933` | **`1.46%`** | `0.92%` | `1.70(40)%` | `17.46%` | **`-0.60σ`** (Tamii 2011) |

---

## 4. Verification Gates

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`9` theorems, `0` custom axioms, `0` global instances).
- **`lean-best-practices-lint --fail-on minor`:** `0` critical, `0` major, `0` minor.
- **Forbidden tokens (`Module`, `→ₗ[`, `[Field`, `saddle`, `sorry`, `axiom`, `push_neg`):** `0` hits.
- **`nonexact-compute-audit`:** `{}` (Python) & `{}` (Lean).
- **`probe-float64-guard --diff --strict` & `ruff check`:** clean (`0` violations).
- **Dual-engine + SymPy witness (`gqr-effective-mass-and-pygmy-dipole.witness.json`):** `0` quadrature calls, `4/4` SymPy exact zero, `11/11` assertions passing (`allPassed = true`), `0` raw JSON floats, `max|flint - mpmath| = 2.87e-90`, `max_flint_rad = 9.05e-109`, `max_stage_t2_resid = 0`, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

- **[bohr-mottelson1975]** A. Bohr and B. R. Mottelson, *Nuclear Structure, Vol. II: Nuclear Deformations* (W. A. Benjamin, Reading, MA, 1975).
- **[harakeh2001]** M. N. Harakeh and A. van der Woude, *Giant Resonances: Fundamental High-Frequency Modes of Nuclear Excitation* (Oxford University Press, 2001).
- **[roca-maza2013]** X. Roca-Maza et al., *"Giant quadrupole resonances in $^{208}\mathrm{Pb}$, the nuclear symmetry energy, and the neutron skin thickness,"* Physical Review C **87** (2013) 034301.
- **[adrich2005]** P. Adrich et al., *"Evidence for pygmy and giant dipole resonances in $^{130}\mathrm{Sn}$ and $^{132}\mathrm{Sn}$,"* Physical Review Letters **95** (2005) 132501.
- **[wieland2009]** O. Wieland et al., *"Search for the pygmy dipole resonance in $^{68}\mathrm{Ni}$ at $600\;\mathrm{MeV}/\text{nucleon}$,"* Physical Review Letters **102** (2009) 092502.
- **[tamii2011]** A. Tamii et al., *"Complete electric dipole response and the neutron skin in $^{208}\mathrm{Pb}$,"* Physical Review Letters **107** (2011) 062502.
- **[savran2013]** D. Savran, T. Aumann, and A. Zilges, *"Experimental studies of the pygmy dipole resonance,"* Progress in Particle and Nuclear Physics **70** (2013) 210–245.
- **[qou-prior-art]** QOU corpus nuclear collective-excitation triad & EOS chain: `#21816` (Walecka-free native HVH effective mass), `#21881` (droplet neutron skin), `#21907` (IVGDR, TRK sum rule, & electric dipole polarizability), `#21908` & `#21953` (unified nuclear symmetry energy & RMF saturation), `#21923` (33-nuclide zero-fit charge/matter radii), and `#21972` (ISGMR breathing mode & monopole EWSR $m_1(E0)$).
