# Zero-Fit `N43` Wave-12 Audit: Giant Quadrupole & Dipole Collective Resonances (`ISGQR`, `IVGDR`), Thomas–Reiche–Kuhn Sum Rule & Goldhaber–Teller / Steinwedel–Jensen Crossover

**Date:** 2026-12-24  
**Scope:** Nuclear `N43` Wave-12 (direct continuation of merged Waves 1–11: `#18928`, `#18936`, `#18953`, `#18965`, `#18975`, `#18985`, `#18993`, `#19000`, `#19020`, `#19038`, `#19046`)  
**Zero-Fit Protocol:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`  
**Lean Module:** [`QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/GiantResonancesISGQRIVGDRAndTRKBridge.lean) (20 pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms)  
**Certified Probe & Witness:** [`giant_resonances_isgqr_ivgdr_and_trk_probe.py`](../../computations/nuclear/giant_resonances_isgqr_ivgdr_and_trk_probe.py) → [`giant-resonances-isgqr-ivgdr-and-trk.witness.json`](../../computations/nuclear/giant-resonances-isgqr-ivgdr-and-trk.witness.json) (`105-dps python-flint Arb` + `95-dps mpmath` independent cross-check `< 1.81e-84`, `85-dps` output, `0` float64)

---

## 1. Executive Summary

Wave-12 closes the collective nuclear giant-resonance triad (`ISGMR` from Wave-6 `#18985`, plus `ISGQR` and `IVGDR` here) using **exclusively** previously derived zero-fit QOU nuclear parameters (`fitted_parameters = 0`, `selected = "none"`):

1. **Pillar 1 — Isoscalar Giant Quadrupole Resonance (`ISGQR`) Effective-Mass Test ($E_{\mathrm{GQR}} = \sqrt{2}\,\hbar\omega_0 \sqrt{M_N / M^*}$):**
   - From Wave-1/Wave-5 (`#18928`/`#18975`), QOU's saturation Dirac effective mass is $y_D = M_D^*/M_N = 0.53410124$ and its exact relativistic Landau effective mass at the Fermi surface (`k_{F0} = 257.145 MeV`) is
     $$y_L = \frac{M_L^*}{M_N} = \frac{E_F^*}{M_N} = \frac{\sqrt{k_{F0}^2 + (M_D^*)^2}}{M_N} = 0.59988980.$$
   - Bare non-relativistic scaling ($M^* = M_N$) is **decisively falsified** across all 6 RCNP/TAMU $(\alpha,\alpha')$ nuclei ($^{40}\mathrm{Ca}, ^{48}\mathrm{Ca}, ^{90}\mathrm{Zr}, ^{116}\mathrm{Sn}, ^{120}\mathrm{Sn}, ^{208}\mathrm{Pb}$): `9.98%–13.80%` too soft (`-7.8σ` to `-10.9σ`, median `|err| = 13.12%`).
   - Using QOU's exact finite-nucleus Woods–Saxon density-averaged Landau effective mass $y_L(A) = 1 - \langle f \rangle_A (1 - y_L)$ (evaluated via exact closed-form polylogarithmic Fermi integrals with FCC half-spacing $a_{\mathrm{ws}} = r_0^{\mathrm{FCC}}/2 = 0.58603\;\mathrm{fm}$) and Wave-2/Wave-6's zero-fit 2-pion RMS radius $\langle r^2 \rangle_{\mathrm{QOU}}$, **median `|err|` collapses `5.89×` from `13.12%` down to `2.23%`**:
     - $^{40}\mathrm{Ca}$: `17.79 MeV` vs `17.80(30) MeV` (**`-0.03σ`**)
     - $^{48}\mathrm{Ca}$: `17.08 MeV` vs `17.00(30) MeV` (**`+0.29σ`**)
     - $^{90}\mathrm{Zr}$: `14.69 MeV` vs `14.30(20) MeV` (`+1.95σ`, `+2.7%`)
     - $^{116}\mathrm{Sn}$: `13.75 MeV` vs `13.50(20) MeV` (`+1.30σ`, `+1.9%`)
     - $^{120}\mathrm{Sn}$: `13.63 MeV` vs `13.30(20) MeV` (`+1.69σ`, `+2.5%`)
     - $^{208}\mathrm{Pb}$: `11.74 MeV` (`r2_QOU`) and `10.61 MeV` (`r2_WS`, `-2.55%`) cleanly bracket `10.89(10) MeV`.
   - Furthermore, the relativistic **Landau effective mass $M_L^*$ strictly beats the bare Dirac effective mass $M_D^*$ on ALL 6/6 nuclei** (`2.23%` vs `5.76%` median `|err|`), quantitatively confirming the Jaminon–Mahaux (1989) / Ring et al. (2001) / Roca-Maza et al. (2013) relativistic RPA theorem that collective quadrupole flow is governed by $M_L^* = E_F^*$, not $M_D^*$.

2. **Pillar 2 — Isovector Giant Dipole Resonance (`IVGDR`), Exact `TRK` Sum Rule Closure with Wave-6 $\alpha_D$, & Exact Goldhaber–Teller / Steinwedel–Jensen Crossover:**
   - Combining the exact $B(E1)$ Thomas–Reiche–Kuhn (`TRK`) energy-weighted sum rule $m_1 = \frac{9(\hbar c)^2 e^2}{8\pi m_N}\frac{NZ}{A}(1+\kappa)$ with Wave-6's zero-fit dipole polarizability $m_{-1} = \frac{9}{8\pi}\alpha_D^{\mathrm{QOU}}$ cancels the geometric factor $8\pi/9$ identically (`migdal_trk_product_cleared_identity`):
     $$m_N A (\alpha_D E_{\mathrm{GDR}}^2) = (\hbar c)^2 e^2 N Z (1 + \kappa).$$
   - Evaluating $E_{-1} = \sqrt{m_1 / m_{-1}}$ transparently across three zero-fit meson-exchange Fock arms (`κ = 0`, `κ = η_TV(q_0) = 0.106207`, `κ = h_0(q_0) = 0.209056`, `selected = "none"`):
     - The pure $q_0$-invariant **`κ = η_TV(q_0)` arm achieves `2.209%` median `|err|` across all 7 nuclei (`40Ca..208Pb`)**, matching and slightly outperforming the 2-parameter empirical Berman–Fultz fit $31.2 A^{-1/3} + 20.6 A^{-1/6}$ (`2.225%`) with **zero fitted parameters**!
     - Hits $^{120}\mathrm{Sn}$ at **`-0.84σ` (`-1.09%`)**, $^{116}\mathrm{Sn}$ at `-1.16σ` (`-1.48%`), $^{90}\mathrm{Zr}$ at `-1.44σ` (`-1.71%`), $^{48}\mathrm{Ca}$ at `+1.39σ` (`+2.21%`), and brackets $^{208}\mathrm{Pb}$ (`13.43 MeV`) tightly between `η_TV` (`13.02 MeV`) and `h_0` (`13.61 MeV`, `+1.20σ`).
   - Splitting the Migdal–Droplet polarizability into its bulk ($1$) and surface ($\frac{5}{3}\kappa_{sv}^{\mathrm{QOU}} A^{-1/3}$) terms yields the exact Myers–Swiatecki (1977) harmonic crossover law $E_{\mathrm{GDR}}^{-2} = E_{\mathrm{SJ}}^{-2} + E_{\mathrm{GT}}^{-2}$ with a **zero-fit crossover mass number**
     $$A_{\mathrm{cross}}^{\mathrm{QOU}} = \left(\frac{5}{3}\kappa_{sv}^{\mathrm{QOU}}\right)^3 = \left(\frac{15}{4 q_0}\right)^3 = 38.5612 \approx {}^{40}\mathrm{Ca}.$$
     At $^{40}\mathrm{Ca}$, pure Steinwedel–Jensen (`28.92 MeV`) and pure Goldhaber–Teller (`29.09 MeV`) cross at nearly exact equipartition (`50.3% / 49.7%`), transitioning smoothly to `63.6%` Steinwedel–Jensen bulk dominance at $^{208}\mathrm{Pb}$.

---

## 2. Certified Zero-Fit Numerical Benchmarks (`85-dps` Witness Summary)

### 2.1 Pillar 1: `ISGQR` Effective-Mass Comparison (`MeV`)

| Nucleus | Exp `E_ISGQR` (MeV) | Bare `M* = M_N` (`err%`) | QOU Fin-Landau `r2_QOU` (`pull`) | QOU Fin-Landau `r2_WS` (`err%`) | QOU Fin-Dirac `r2_QOU` (`err%`) | `64 A^{-1/3}` (MeV) |
|---|---:|---:|---:|---:|---:|---:|
| $^{40}\mathrm{Ca}$ | `17.80 ± 0.30` | `15.46` (`-13.15%`) | **`17.79` (`-0.03σ`)** | `13.78` (`-22.60%`) | `18.29` (`+2.74%`) | `18.71` |
| $^{48}\mathrm{Ca}$ | `17.00 ± 0.30` | `14.78` (`-13.08%`) | **`17.09` (`+0.29σ`)** | `13.54` (`-20.36%`) | `17.59` (`+3.44%`) | `17.61` |
| $^{90}\mathrm{Zr}$ | `14.30 ± 0.20` | `12.50` (`-12.58%`) | **`14.69` (`+1.95σ`)** | `12.45` (`-12.92%`) | `15.17` (`+6.10%`) | `14.28` |
| $^{116}\mathrm{Sn}$ | `13.50 ± 0.20` | `11.64` (`-13.80%`) | **`13.76` (`+1.30σ`)** | `11.93` (`-11.66%`) | `14.23` (`+5.41%`) | `13.12` |
| $^{120}\mathrm{Sn}$ | `13.30 ± 0.20` | `11.52` (`-13.35%`) | **`13.64` (`+1.69σ`)** | `11.85` (`-10.88%`) | `14.11` (`+6.09%`) | `12.98` |
| $^{208}\mathrm{Pb}$ | `10.89 ± 0.10` | `9.80` (`-9.98%`) | `11.74` (`+7.84%`) | **`10.61` (`-2.55%`)** | `12.18` (`+11.88%`) | `10.80` |
| **Median `|err|`** | — | **`13.12%`** | **`2.23%`** (`5.89×` drop) | `12.30%` | `5.76%` | `2.65%` |

*Diagnostic note:* The `r2_WS` arm uses the raw FCC half-spacing Woods–Saxon diffuseness $a_{\mathrm{ws}} = r_0^{\mathrm{FCC}}/2 = 0.586\;\mathrm{fm}$, whose $(7/5)\pi^2 a_{\mathrm{ws}}^2 = 4.74\;\mathrm{fm}^2$ surface-thickness term exceeds Wave-2's 2-pion convolution $3 a_{\mathrm{diff}}^2 = (3/4) r_\pi^2 = 1.50\;\mathrm{fm}^2$ in light nuclei ($A \lesssim 120$) but converges smoothly to within `-2.55%` on $^{208}\mathrm{Pb}$. Both arms are retained transparently (`selected = "none"`).

### 2.2 Pillar 2: `IVGDR` Exact `m_1 / m_{-1}` Closure & `GT/SJ` Hydrodynamic Crossover (`MeV`)

| Nucleus | Exp `E_IVGDR` (MeV) | Bare TRK `κ=0` | QOU `κ=η_TV` (`err%`, `pull`) | QOU `κ=h_0` | Pure `E_SJ` (`η_TV`) | Pure `E_GT` (`η_TV`) | `SJ` Weight | Berman–Fultz |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $^{40}\mathrm{Ca}$ | `19.77 ± 0.30` | `19.50` | `20.51` (`+3.75%`, `+2.47σ`) | `21.44` | `28.92` | `29.09` | `50.3%` | `20.26` |
| $^{48}\mathrm{Ca}$ | `18.90 ± 0.30` | `18.37` | `19.32` (`+2.21%`, `+1.39σ`) | `20.20` | `26.83` | `27.84` | `51.8%` | `19.39` |
| $^{68}\mathrm{Ni}$ | `17.10 ± 0.30` | `16.77` | `17.64` (`+3.17%`, `+1.81σ`) | `18.44` | `23.86` | `26.21` | `54.7%` | `17.84` |
| $^{90}\mathrm{Zr}$ | `16.85 ± 0.20` | `15.74` | `16.56` (`-1.71%`, `-1.44σ`) | `17.31` | `21.93` | `25.26` | `57.0%` | `16.69` |
| $^{116}\mathrm{Sn}$ | `15.67 ± 0.20` | `14.67` | `15.44` (`-1.48%`, `-1.16σ`) | `16.14` | `20.08` | `24.14` | `59.0%` | `15.73` |
| $^{120}\mathrm{Sn}$ | `15.40 ± 0.20` | `14.48` | **`15.23` (`-1.09%`, `-0.84σ`)** | `15.92` | `19.77` | `23.89` | `59.3%` | `15.61` |
| $^{208}\mathrm{Pb}$ | `13.43 ± 0.15` | `12.38` | `13.02` (`-3.05%`, `-2.73σ`) | **`13.61` (`+1.20σ`)** | `16.31` | `21.60` | `63.6%` | `13.72` |
| **Median `|err|`** | — | `5.96%` | **`2.21%`** | `3.40%` | — | — | — | `2.22%` |

---

## 3. Formal Lean 4.24.0 Theorem Catalog (`20` Stage-T2 Theorems)

Module `QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge` uses only `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `sorry`, `0` custom axioms, `0/0/0` lint):

- **§1 TRK Symmetry & Maximum-at-`N = Z`:** `trk_four_nz_identity`, `trk_nz_symm`, `trk_four_nz_le_sq_and_eq_iff`, `trk_strict_lt_of_neutron_excess`, `trk_enhancement_strictly_raises_m1`.
- **§2 Cauchy–Schwarz Moment Ordering (`m_0² ≤ m_1 m_{-1}`) & Centroid Hierarchy (`E_{-1} ≤ E_1`):** `cauchy_schwarz_two_level_identity`, `cauchy_schwarz_two_level_le`, `cauchy_schwarz_two_level_eq_iff`, `centroid_ordering_eNeg1_le_e1`, `centroid_ordering_strict_of_fragmented`.
- **§3 `ISGQR` Relativistic Effective-Mass Enhancement & Landau vs Dirac Hierarchy:** `isgqr_effective_mass_strict_enhancement`, `isgqr_strict_antitone_in_effective_mass`, `landau_mass_strictly_exceeds_dirac_mass`, `isgqr_landau_strictly_softer_than_dirac`, `finite_nucleus_effective_mass_brackets_bulk`.
- **§4 Migdal–TRK Product Identity & Goldhaber–Teller / Steinwedel–Jensen Crossover:** `migdal_trk_product_cleared_identity`, `gt_sj_exact_crossover_identity`, `migdal_trk_centroid_strict_monotone_in_kappa`, `gt_sj_hybrid_strictly_softer_than_both`, `gt_sj_heavy_regime_dominance`.

All cleared algebraic identities are independently certified to `< 1e-80` (with exact `0` / `0e-99` residuals) in the 105-dps `python-flint Arb` witness and cross-checked against 95-dps `mpmath` (`max diff = 1.80e-84`).

---

## 4. Literature References

1. B. L. Berman and S. C. Fultz, *Measurements of the giant dipole resonance with monoenergetic photons*, Rev. Mod. Phys. **47**, 713–761 (1975).
2. W. D. Myers, W. J. Swiatecki, T. Kodama, L. J. El-Jaick, and E. R. Hilf, *Droplet model of the giant dipole resonance*, Phys. Rev. C **15**, 2032–2043 (1977).
3. O. Bohigas, A. M. Lane, and J. Martorell, *Sum rules for nuclear collective excitations*, Phys. Rep. **51**, 267–316 (1979).
4. J. P. Blaizot, *Nuclear compressibilities*, Phys. Rep. **64**, 171–248 (1980).
5. M. Jaminon and C. Mahaux, *Effective masses in relativistic approaches to the nucleon-nucleus mean field*, Phys. Rev. C **40**, 354–367 (1989).
6. E. Lipparini and S. Stringari, *Sum rules and giant resonances in nuclei*, Phys. Rep. **175**, 103–261 (1989).
7. P. Ring, Z.-Y. Ma, N. Van Giai, D. Vretenar, A. Wandelt, and L.-G. Cao, *The time-dependent relativistic mean-field theory and the random phase approximation*, Nucl. Phys. A **694**, 249–268 (2001).
8. D. H. Youngblood et al., *Isoscalar giant resonances in $^{40}\mathrm{Ca}$ / $^{90}\mathrm{Zr}$ / $^{208}\mathrm{Pb}$*, Phys. Rev. C **63**, 067301 (2001); Phys. Rev. C **69**, 034315 (2004).
9. T. Li et al., *Isoscalar giant resonances in the Sn isotopes*, Phys. Rev. C **81**, 034309 (2010); Y.-W. Lui et al., Phys. Rev. C **83**, 064327 (2011).
10. A. Tamii et al., *Complete electric dipole response and the neutron skin in $^{208}\mathrm{Pb}$*, Phys. Rev. Lett. **107**, 062502 (2011).
11. X. Roca-Maza et al., *Electric dipole polarizability in $^{208}\mathrm{Pb}$: Insights from the droplet model* & *Isoscalar giant quadrupole resonance*, Phys. Rev. C **87**, 034301 (2013); Phys. Rev. C **88**, 024316 (2013).
12. J. Birkhan et al., *Electric dipole polarizability of $^{48}\mathrm{Ca}$ and implications for the neutron skin*, Phys. Rev. Lett. **118**, 252501 (2017).
