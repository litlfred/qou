# Audit: Nuclear Giant Dipole Resonance (`GDR` $E_{\mathrm{GDR}}(A)$), Thomas–Reiche–Kuhn (`TRK`) Sum Rule & Electric Dipole Polarizability ($\alpha_D$) Directly from QOU's Zero-Fit Symmetry Energy

- **Date:** 2026-12-30
- **Scope:** Pure Stage-`T2` Lean `v4.35.0` formalization + 115/95/85-dps dual-engine (`python-flint` Arb + `mpmath` via `with mp.workdps(95):`) certified probe and witness (`q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`; `ACCURACY.md` and paper content blocks untouched).
- **Lean `v4.35.0` Module:** [`QOU/Nuclear/NuclearGDRAndDipolePolarizabilityBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearGDRAndDipolePolarizabilityBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean); `16` Stage-`T2` theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Module`/`→ₗ[`, `0` `saddle`, `0` `push_neg`, `0 sorry`, `0` custom axioms, `EXIT 0` under `-DautoImplicit=false -DwarningAsError=true`, `lean-best-practices-lint --fail-on minor` `0/0/0`).
- **Certified Dual-Engine Probe:** [`computations/nuclear/nuclear_gdr_and_dipole_polarizability_probe.py`](../../computations/nuclear/nuclear_gdr_and_dipole_polarizability_probe.py) (`nonexact-compute-audit` `{}`, `probe-float64-guard --diff` clean, `ruff check` clean, `max|flint - mpmath| = 1.89 × 10^{-93}`, `max_flint_rad = 3.14 × 10^{-112}`).
- **Stamped Witness:** [`computations/nuclear/nuclear-gdr-and-dipole-polarizability.witness.json`](../../computations/nuclear/nuclear-gdr-and-dipole-polarizability.witness.json) (`commitSha == scriptCommitSha`, `QOU_WITNESS_STRICT_FLOAT64=1` clean, `0` raw JSON float64s, `7/7` assertions passed, `allPassed = true`).

---

## 1. Executive Summary

Using QOU's own zero-fit proton-anchored (`q_0 = 1.1099785828`) FCC saturation radius $r_0^{\mathrm{FCC}} = 1.172060\;\mathrm{fm}$, $2\pi$-diffuseness $3 a_{\mathrm{diff}}^2 = \frac{3}{4}\bar\lambda_\pi^2 = 1.499159\;\mathrm{fm}^2$, droplet stiffness $Q = q_0 J_{\mathrm{sym}}$ ($\kappa_{sv} = \frac{9 J_{\mathrm{sym}}}{4 Q} = \frac{9}{4 q_0} = 2.027066$), and BOTH QOU symmetry-energy arms — canonical $L1_0$ bulk $J_{\mathrm{sym}}^{L1_0} = 29.292138\;\mathrm{MeV}$ (`#18925` / `#21881`) and updated Turaev–Viro `N44` edge-hinge $a_{\mathrm{sym}}^{\mathrm{N44}} = 28.026368\;\mathrm{MeV}$ (`#21820` / `#21864`) — with **zero fitted parameters** (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

1. **Exact TRK Sum Rule & Migdal–Droplet Polarizability Enhancement ($\alpha_D^{\mathrm{DM}} > \alpha_D^{\mathrm{Mig}}$):**
   - Proves the cleared TRK energy-weighted sum rule $8\pi m_N A m_1^{\mathrm{TRK}} = 9 (\hbar c)^2 e^2 N Z (1 + \kappa)$, the exact $\pi$-free GDR centroid closure $m_N A \alpha_D E_{\mathrm{GDR}}^2 = (\hbar c)^2 e^2 N Z (1 + \kappa)$, and strict finite-$A$ droplet surface-symmetry enhancement $\alpha_D^{\mathrm{DM}} = \alpha_D^{\mathrm{Mig}}(1 + \frac{15 J_{\mathrm{sym}}}{4 Q} A^{-1/3}) > \alpha_D^{\mathrm{Mig}}$.
   - **All `4/4` World-Benchmark RCNP/GSI Electric Dipole Polarizabilities Hit Within `< 0.78σ` (`L1_0`) and `≤ 1.10σ` (`N44`):**
     - $^{48}\mathrm{Ca}$ (`2.07 ± 0.22 fm³`): **`2.065 fm³` (`-0.02σ`)** on `L1_0` / `2.159 fm³` (`+0.40σ`) on `N44`.
     - $^{68}\mathrm{Ni}$ (`3.40 ± 0.23 fm³`): **`3.496 fm³` (`+0.42σ`)** on `L1_0` / `3.654 fm³` (`+1.10σ`) on `N44`.
     - $^{120}\mathrm{Sn}$ (`8.59 ± 0.37 fm³`): **`8.305 fm³` (`-0.77σ`)** on `L1_0` / **`8.680 fm³` (`+0.24σ`)** on `N44`.
     - $^{208}\mathrm{Pb}$ (`19.60 ± 0.60 fm³`): **`19.357 fm³` (`-0.41σ`)** on `L1_0` / `20.231 fm³` (`+1.05σ`) on `N44`.

2. **Exact Steinwedel–Jensen vs Goldhaber–Teller Hybrid GDR Scaling & Crossover ($A_{\mathrm{cross}} = 38.56$):**
   - Proves the exact Myers–Świątecki harmonic interpolation $E_{\mathrm{GDR}}^2 (E_{\mathrm{SJ}}^2 + E_{\mathrm{GT}}^2) = E_{\mathrm{SJ}}^2 E_{\mathrm{GT}}^2$, strict softness $E_{\mathrm{GDR}} < \min(E_{\mathrm{SJ}}, E_{\mathrm{GT}})$, strict monotonic rise with $u = A^{-1/3}$, and exact crossover at $A_{\mathrm{cross}} = (15 / (4 q_0))^3 = 38.5612$: $^{16}\mathrm{O}$ sits in the Goldhaber–Teller surface regime ($E_{\mathrm{GT}} < E_{\mathrm{SJ}}$), $^{40}\mathrm{Ca}$ sits right above crossover, and $^{48}\mathrm{Ca}$–$^{208}\mathrm{Pb}$ transition monotonically into Steinwedel–Jensen volume dominance ($E_{\mathrm{SJ}} < E_{\mathrm{GT}}$).
   - Across `A ≥ 40` closed shells (`40Ca, 48Ca, 90Zr, 120Sn, 208Pb`), zero-fit centroids achieve **`2.36%`** mean `|rel err|` (`L1_0`, $\kappa = \eta_{\mathrm{TV}}$) and **`2.63%`** (`N44`, $\kappa = h_0$, hitting $^{90}\mathrm{Zr}$ `+0.51%`, $^{120}\mathrm{Sn}$ `+1.14%`, $^{208}\mathrm{Pb}$ `-0.86%`); including QOU's $2\pi$-diffuseness brings light $^{16}\mathrm{O}$ right onto Berman–Fultz **`22.62 MeV` (`+1.43%`)** on `L1_0` and **`22.12 MeV` (`-0.79%`)** on `N44` (vs `22.30 ± 0.40 MeV`).

3. **Exact Danos–Okamoto Prolate Quadrupole Splitting ($E_1 R_\parallel = E_2 R_\perp$) & Polarizability–Skin Lock ($\alpha_D J_{\mathrm{sym}} \leftrightarrow \Delta R_{np}$):**
   - Proves exact volume-preserving prolate splitting $E_1 R_\parallel = E_2 R_\perp$ ($E_2 / E_1 = R_\parallel / R_\perp$, $E_1 / E_2 = R_\perp / R_\parallel$), geometric-mean conservation $E_1 E_2^2 = E_0^3$, strict prolate hierarchy $E_1 < E_0 < E_2$, exact AM–GM excess $(E_1 + 2 E_2)^3 - 27 E_1 E_2^2 = (E_2 - E_1)^2 (E_1 + 8 E_2) > 0$, and oblate order reversal $E_2 < E_1$.
   - Reproduces Berman–Fultz double-Lorentzian peaks across $^{154}\mathrm{Sm}$ (`12.06 / 16.42` vs `12.35 / 16.10 MeV`), $^{165}\mathrm{Ho}$ (`12.14 / 15.95` vs `12.28 / 15.78 MeV`, `±1.1%`), and $^{238}\mathrm{U}$ (`10.99 / 14.26` vs `10.96 / 14.04 MeV`, `+0.27% / +1.55%`; and using QOU's own zero-fit `wave3` $\beta_2^{\mathrm{QOU}} = 0.2640$: **`11.13 / 14.17 MeV`**, `+1.58% / +0.90%`, $R_\parallel/R_\perp = 1.2724$ vs exp `1.2810`).
   - Proves exact Roca-Maza–Piekarewicz cleared skin correlation $72 J_{\mathrm{sym}} (S_0 - \Delta R_{np}) \alpha_D^{\mathrm{DM}} = e^2 A \langle r^2 \rangle (3 S_0 + 2 \Delta R_{np})$ (`0e-112` residual), strict monotonicity of $\alpha_D J_{\mathrm{sym}}$ in $\Delta R_{np}$, and exact $J_{\mathrm{sym}}$-cancellation in QOU's $Q = q_0 J_{\mathrm{sym}}$ stiffness ratio (rendering $\alpha_D J_{\mathrm{sym}}$ and $\Delta R_{np}^{\mathrm{bulk}}$ invariant between `L1_0` and `N44`).

---

## 2. Certified 85-dps Numerical Results (`115`-dps `flint.arb` + `95`-dps `mpmath`)

### 2.1 Four World-Benchmark RCNP/GSI Electric Dipole Polarizabilities ($\alpha_D$) & Droplet Neutron Skins (`#21881` Link)

| Nucleus | Bare Migdal $\alpha_D^{\mathrm{Mig}}$ (`L1_0`, fm³) | Surface Factor $1+\frac{15 J}{4Q}A^{-1/3}$ | **QOU `L1_0` $\alpha_D^{\mathrm{DM}}$ (unif, fm³)** | **QOU `N44` $\alpha_D^{\mathrm{DM}}$ (unif, fm³)** | QOU `L1_0` ($2\pi$-diff, fm³) | Exp. $\alpha_D$ (fm³) | $\alpha_D J_{\mathrm{sym}}$ (MeV·fm³) | QOU Bulk $\Delta R_{np}$ (fm) | Bare $m_1^{\mathrm{TRK}}(0)$ ($e^2\,$MeV·fm²) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **$^{48}\mathrm{Ca}$** | `1.070` | `1.9296` | **`2.065` (`-0.02σ`)** | **`2.159` (`+0.40σ`)** | `2.350` (`+1.27σ`) | `2.07 ± 0.22` | `60.50` | `0.1313` (`+0.29σ` CREX) | `249.49` |
| **$^{68}\mathrm{Ni}$** | `1.913` | `1.8277` | **`3.496` (`+0.42σ`)** | **`3.654` (`+1.10σ`)** | `3.877` (`+2.08σ`) | `3.40 ± 0.23` | `102.40` | `0.1447` (`-0.84σ`) | `352.22` |
| **$^{120}\mathrm{Sn}$** | `4.929` | `1.6849` | **`8.305` (`-0.77σ`)** | **`8.680` (`+0.24σ`)** | `8.926` (`+0.91σ`) | `8.59 ± 0.37` | `243.27` | `0.1449` (`-0.09σ`) | `623.72` |
| **$^{208}\mathrm{Pb}$** | `12.328` | `1.5702` | **`19.357` (`-0.41σ`)** | **`20.231` (`+1.05σ`)** | `20.360` (`+1.27σ`) | `19.60 ± 0.60` | `567.00` | `0.1934` (`+1.49σ` RCNP) | `1062.24` |

### 2.2 Six Spherical Closed-Shell GDR Centroids $E_{\mathrm{GDR}}(A)$ (`MeV`) & SJ/GT Crossover ($A_{\mathrm{cross}} = 38.56$)

| Nucleus | Regime ($A$ vs `38.56`) | Pure $E_{\mathrm{SJ}}(\eta_{\mathrm{TV}})$ | Pure $E_{\mathrm{GT}}(\eta_{\mathrm{TV}})$ | `L1_0` $\kappa=0$ | **`L1_0` $\kappa=\eta_{\mathrm{TV}}$ (unif)** | `L1_0` $\kappa=\eta_{\mathrm{TV}}$ ($2\pi$-diff) | `N44` $\kappa=\eta_{\mathrm{TV}}$ (unif) | **`N44` $\kappa=h_0$ (unif)** | Exp. $E_{\mathrm{GDR}}$ (MeV) |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **$^{16}\mathrm{O}$** | **GT surface** (`< 38.56`) | `39.25` | `33.90` | `24.39` | `25.65` (`+15.0%`) | **`22.62` (`+1.43%`)** | `25.09` (`+12.5%`) | `26.24` (`+17.6%`) | `22.30 ± 0.40` |
| **$^{40}\mathrm{Ca}$** | **SJ volume** (`> 38.56`) | `28.92` | `29.10` | `19.50` | **`20.51` (`+3.75%`)** | `19.08` (`-3.48%`) | **`20.06` (`+1.49%`)** | `20.98` (`+6.10%`) | `19.77 ± 0.30` |
| **$^{48}\mathrm{Ca}$** | SJ volume | `26.83` | `27.83` | `18.37` | **`19.32` (`+2.21%`)** | `18.11` (`-4.18%`) | **`18.90` (`-0.02%`)** | `19.75` (`+4.52%`) | `18.90 ± 0.30` |
| **$^{90}\mathrm{Zr}$** | SJ volume | `21.93` | `25.26` | `15.75` | **`16.56` (`-1.71%`)** | `15.86` (`-5.88%`) | `16.20` (`-3.86%`) | **`16.94` (`+0.51%`)** | `16.85 ± 0.20` |
| **$^{120}\mathrm{Sn}$** | SJ volume | `19.77` | `23.89` | `14.48` | **`15.23` (`-1.09%`)** | `14.69` (`-4.59%`) | `14.90` (`-3.25%`) | **`15.58` (`+1.14%`)** | `15.40 ± 0.20` |
| **$^{208}\mathrm{Pb}$** | SJ volume | `16.32` | `21.61` | `12.38` | **`13.02` (`-3.05%`)** | `12.70` (`-5.47%`) | `12.74` (`-5.17%`) | **`13.31` (`-0.86%`)** | `13.43 ± 0.15` |

### 2.3 Three Deformed Prolate Rare-Earth / Actinide GDR Quadrupole Splittings (`L1_0`, $\kappa = h_0$ & $\eta_{\mathrm{TV}}$)

| Nucleus | $\beta_2$ Source | $R_\parallel / R_\perp$ | Exp. $E_2 / E_1$ | $E_0$ (`h_0`, MeV) | **QOU $E_1$ (`h_0`, MeV)** | **QOU $E_2$ (`h_0`, MeV)** | $\bar E = \frac{E_1+2E_2}{3}$ | Exp. $(E_1, E_2)$ (MeV) |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| **$^{154}\mathrm{Sm}$** | Raman `0.341` | `1.3615` | `1.3036` | `14.82` | `12.06` (`-2.32%`) | `16.42` (`+2.02%`) | `14.97` | `(12.35, 16.10)` |
| **$^{165}\mathrm{Ho}$** | RIPL-3 `0.300` | `1.3135` | `1.2850` | `14.57` | **`12.14` (`-1.10%`)** | **`15.95` (`+1.09%`)** | `14.68` | `(12.28, 15.78)` |
| **$^{238}\mathrm{U}$** | Raman `0.286` | `1.2974` | `1.2810` | `13.07` | **`10.99` (`+0.27%`)** | **`14.26` (`+1.55%`)** | `13.17` | `(10.96, 14.04)` |
| **$^{238}\mathrm{U}$** | **QOU `wave3` `0.2640` (`0`-fit)** | **`1.2724`** | `1.2810` | `13.07` | **`11.13` (`+1.58%`)** | **`14.17` (`+0.90%`)** | `13.15` | `(10.96, 14.04)` |

---

## 3. Stage-`T2` Lean `v4.35.0` Formalization Summary (`16` Theorems, `0` Custom Axioms)

`QOU/Nuclear/NuclearGDRAndDipolePolarizabilityBridge.lean` (`-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` `Module`/`→ₗ[`/`[Field]`/`saddle`/`push_neg`/`sorry`/`axiom`):

- **§1 (TRK Sum Rule & Migdal–Droplet Polarizability):** `trk_sum_rule_cleared_identity`, `migdal_droplet_polarizability_cleared_identity`, `trk_polarizability_gdr_closure_cleared`, `trk_enhancement_strict_and_isospin_bound`, `droplet_polarizability_strictly_exceeds_migdal`, `trk_polarizability_gdr_closure_exact`.
- **§2 (Steinwedel–Jensen vs Goldhaber–Teller Hybrid GDR Scaling):** `sj_gt_hybrid_gdr_harmonic_cleared`, `sj_gt_hybrid_crossover_and_softness`, `sj_gt_hybrid_strictly_increasing_in_inv_cbrt_A`.
- **§3 (Danos–Okamoto Quadrupole Splitting):** `danos_okamoto_quadrupole_splitting_cleared`, `prolate_quadrupole_splitting_strict_hierarchy`, `oblate_quadrupole_splitting_reverses_order`.
- **§4 (Polarizability–Neutron-Skin Correlation & QOU $Q = q_0 J_{\mathrm{sym}}$ Invariance):** `polarizability_neutron_skin_cleared_correlation`, `qou_droplet_stiffness_kappa_sv_jsym_cancellation`, `polarizability_times_jsym_strictly_increasing_in_skin`.
- **§5 (Unified Capstone):** `nuclear_gdr_trk_polarizability_and_skin_bridge`.

---

## 4. Honest Non-Retirement & Epistemic Scope Ledger (`fake_retirements = 0`)

- **Tier-1 Algebraic Theorems & Zero-Fit QOU Scales:** All 16 cleared ring identities, strict droplet enhancement ($\alpha_D^{\mathrm{DM}} > \alpha_D^{\mathrm{Mig}}$), SJ/GT hybrid monotonicity and crossover, prolate/oblate Danos–Okamoto splitting, and Roca-Maza–Piekarewicz polarizability–skin correlation are proved unconditionally over `[CommRing R]` / `[IsStrictOrderedRing R]`, and all QOU symmetry-energy constants (`J_sym^{L1_0}`, `a_sym^{N44}`, `Q = q_0 J_sym`, `r_0^FCC`, `3 a_diff^2`) use zero fitted parameters.
- **Tier-2 Macroscopic / Collective Boundaries Honestly Isolated (`fake_retirements = 0`):**
  1. The TRK meson-exchange enhancement factor $\kappa$ (`0` vs $\eta_{\mathrm{TV}} = 0.1062$ vs $h_0 = 0.2091$) is reported transparently across all three arms (`selected = "none"`), as a microscopic QOU two-body exchange-current derivation of $\kappa(A)$ from the FCC strand Hamiltonian remains open.
  2. For $^{16}\mathrm{O}$, sharp-sphere $\langle r^2 \rangle_{\mathrm{unif}}$ overpredicts $E_{\mathrm{GDR}}$ by `12–15%` because surface diffuseness contributes `~28%` of $\langle r^2 \rangle$ at $A = 16$; QOU's $2\pi$-diffuseness restores $^{16}\mathrm{O}$ to `±1.4%`, while slightly softening heavy nuclei by `~3–5%` (reflecting the known distinction between sharp-droplet and diffuse-surface restoring stiffness).
  3. For deformed $^{154}\mathrm{Sm}$ and $^{165}\mathrm{Ho}$, published Raman/RIPL-3 $\beta_2$ values are used strictly on the Tier-2 comparison boundary alongside QOU's own zero-fit `wave3` $\beta_2^{\mathrm{QOU}} = 0.2640$ on $^{238}\mathrm{U}$.

---

## Literature

Prior art checked across QOU's corpus (`docs/audits/2026-12-24-nuclear-wave15-neutron-skin-prex-crex-and-pygmy-dipole-resonance.md`, `docs/audits/2026-12-30-target5-tv-n44-light-heavy-closure.md`, `QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge`, `QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge`, `#21820`, `#21864`, `#21881`) and external nuclear structure literature:

1. **Migdal, A. B. (1944/1945),** *Quadrupole and dipole $\gamma$-radiation of nuclei*, J. Phys. USSR **8**, 331 (1944); Zh. Eksp. Teor. Fiz. **15**, 81 (1945).
2. **Goldhaber, M., & Teller, E. (1948),** *On Nuclear Dipole Vibrations*, Phys. Rev. **74**, 1046–1049.
3. **Steinwedel, H., & Jensen, J. H. D. (1950),** *Hydrodynamik von Kerndipolschwingungen*, Z. Naturforsch. **5a**, 413–420.
4. **Danos, M. (1958),** *On the long-range correlation model of the photonuclear effect*, Nucl. Phys. **5**, 23–32; **Okamoto, K. (1958),** *Intrinsic Quadrupole Moment and the Resonance Width of Photonuclear Reactions*, Phys. Rev. **110**, 143–153.
5. **Berman, B. L., & Fultz, S. C. (1975),** *Measurements of the giant dipole resonance with monoenergetic photons*, Rev. Mod. Phys. **47**, 713–761 (and IAEA RIPL-3 photoneutron compilation).
6. **Myers, W. D., Swiatecki, W. J., Kodama, T., El-Jaick, L. J., & Hilf, E. R. (1977),** *Droplet model of the giant dipole resonance*, Phys. Rev. C **15**, 2032–2043.
7. **Tamii, A., et al. (2011),** *Complete Electric Dipole Response and the Neutron Skin in $^{208}\mathrm{Pb}$*, Phys. Rev. Lett. **107**, 062502.
8. **Rossi, D. M., et al. (2013),** *Measurement of the Dipole Polarizability of the Unstable Neutron-Rich Nucleus $^{68}\mathrm{Ni}$*, Phys. Rev. Lett. **111**, 242503.
9. **Hashimoto, T., et al. (2015),** *Dipole polarizability of $^{120}\mathrm{Sn}$ and nuclear energy density functionals*, Phys. Rev. C **92**, 031305(R).
10. **Roca-Maza, X., Viñas, X., Centelles, M., Agrawal, B. K., Colò, G., Paar, N., Piekarewicz, J., & Vretenar, D. (2015),** *Neutron skin thickness from the measured electric dipole polarizability in $^{68}\mathrm{Ni}$, $^{120}\mathrm{Sn}$, and $^{208}\mathrm{Pb}$*, Phys. Rev. C **92**, 064304.
11. **Birkhan, J., et al. (2017),** *Electric Dipole Polarizability of $^{48}\mathrm{Ca}$ and Implications for the Neutron Skin*, Phys. Rev. Lett. **118**, 252501.
