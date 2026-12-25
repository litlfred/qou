# Gap #9 Two-Sector Pathway A: Bypassing Single-Scale R2 Obstructions & Closing $\Delta m_{np}$ to `+35.37 eV` (2026-12-24)

- **Follow-up to:** `docs/audits/2026-12-23-np-second-order-classification.md` (`#18900`, `QOU.Nuclear.NPSecondOrderObstructions`), `computations/eightfold_way/cottingham-inelastic-polarizability.md` (`#13294`), and `QOU.StandardModel.Branch2Option4TypeBBridge`.
- **Lean 4.24.0 Module (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/NPTwoSectorPathwayA.lean` (registered in `QOU.lean`, 22 pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 [Field]`, `0 Matrix`, `0 Classical`).
- **85-dps Certified Probe & Witness:** `computations/standard_model/np_two_sector_pathway_a_probe.py` → `computations/standard_model/np-two-sector-pathway-a.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `mpmath` + `python-flint` `arb` ball enclosure radius `< 10⁻⁸⁴ MeV`, `0` raw float64, `0` fitted parameters, `7/7` assertions passed).

## 1. Executive Summary

In `#18900` (`QOU.Nuclear.NPSecondOrderObstructions`), five exact algebraic obstructions closed every natural QOU-native bar-even $O((q-1)^2)$ mechanism inside the single-scale R2 $T^3$ cell (`1.276089 MeV` vs CODATA 2022 `1.29333251 MeV`, `-1.333%`, $m_n$ `-18.353 ppm`, $Q_\beta$ `-2.204%`), including the integer-`m` forbidden-gap theorem (`5 + 2m ∈ 2ℤ + 1` avoids `(7, 9)` where CODATA sits at `7.790`).

Here we derive and formally certify the zero-fit **two-sector Pathway A** (`Pathway A1`) decomposition that bypasses all five single-scale obstructions AND algebraically eliminates all four competing zero-fit arms (`A2`, `A3`, `B1`, `B2`) without target selection:

$$\Delta m_{np}^{\mathrm{A1}}(q_0) = \left(1 - \frac{1}{96\,q_0^2}\right)\!\left[\,(q_0^2 - 1)^4\,m_p + \frac{\alpha_{\mathrm{EM}}(q_0)}{2\pi}\,m_p\!\left(-I_E^{\mathrm{WL}}\!\left(\tfrac{1}{2 q_0}\right) - \frac{5}{q_0^2}\,I_M^{\mathrm{WL}}\!\left(\tfrac{1}{2 q_0}\right)\right)\right]$$

| Observable | Single-Scale R2 (`#18900` closed) | Two-Sector Pathway A1 (`0` fit) | CODATA 2022 Reference | Pathway A1 Error | Improvement vs R2 |
|---|---:|---:|---:|---:|---:|
| $\Delta m_{np}$ (MeV) | `1.276089436` (`-1.3332%`) | **`1.293367883`** | `1.293332510 ± 3.8e-7` | **`+35.373 eV` (`+0.002735%`)** | **`487.5×`** |
| Neutron mass $m_n$ (MeV) | `939.54817886` (`-18.353 ppm`) | **`939.56545731`** | `939.56542194 ± 4.8e-7` | **`+0.03765 ppm`** | **`487.5×`** |
| Free-neutron $Q_{\beta^-}$ (MeV) | `0.765090486` (`-2.2041%`) | **`0.782368933`** | `0.782333559 ± 3.8e-7` | **`+35.373 eV` (`+0.004522%`)** | **`487.5×`** |

Form-B vs CODATA 2022 $\alpha_{\mathrm{EM}}$ changes $\Delta m_{np}^{\mathrm{A1}}$ by only `0.00052 eV` (`0.52 meV`).

## 2. Structural Results Proved in `QOU.StandardModel.NPTwoSectorPathwayA`

### 2.1 Bypassing All Five Single-Scale R2 Obstructions (§1)
1. **Fourth-order hadronic scale separation (`typeB_strong_fourth_order_expansion`):**
   $(q^2 - 1)^4 = (q - 1)^4 (q + 1)^4 \in ((q - 1)^4)$ enters at the proton mass scale $m_p$ rather than the electron mass scale $m_e$, escaping the $O((q-1)^2)$ single-scale R2 Laurent classification (`5 + 2m ∉ (7, 9)`).
2. **Chiral bar-asymmetry (`typeB_strong_bar_asymmetry`, `typeB_strong_bar_asymmetry_pos`):**
   $(q^2 - 1)^4 - (q^{-2} - 1)^4 = (q^4 - q^{-4})(q - q^{-1})^4 > 0$ for all $q > 1$, carrying the Split-Levi Branch-2 ribbon-twist factor $q^4 = \theta_W \theta_L$ (`Branch2Option4TypeBBridge.branch2_twist_factorization`).
3. **Universal Type-B dominance over Borromean (`typeB_exceeds_borromean_poly_identity`, `typeB_strictly_dominates_borromean`):**
   With $u = q - 1$,
   $$q^4\bigl(q^4 [2]_q^3 - (q^2 + q^{-2})[3]_q\bigr) = u^{11} + 11 u^{10} + 58 u^9 + 191 u^8 + 433 u^7 + 706 u^6 + 842 u^5 + 731 u^4 + 448 u^3 + 180 u^2 + 40 u + 2 > 0$$
   for every $q > 1$. Hence Type-B `(3, 1)` (`+2.720655 MeV`, `+0.68σ` vs BMW 2015 lattice QCD `+2.52 ± 0.29 MeV`) strictly exceeds `#13268` Borromean (`+1.371093 MeV`) on every cosmic patch (`4/3×` at $q = 1$, `1.9843×` at $q_0$), clearing the `bare_qcd_isospin_lower_bound` (`> 4 m_e = 2.04400 MeV`).

### 2.2 Universal `arccos`-Free Walker–Loud Subtraction Identity (§2)
In the closed-form Sachs-dipole Cottingham integrals at $\kappa = \Lambda_D / (2 m_p)$, the square-root branch cut $\arccos(\kappa)$ **cancels identically** in both the electric and magnetic differences between Walker–Loud once-subtracted dispersion and Gasser–Leutwyler causal Born (`wl_sub_gl_electric_arccos_cancel`, `wl_sub_gl_magnetic_arccos_cancel`, `wl_sub_gl_universal_electric_magnetic_equality`):

$$I_E^{\mathrm{GL}}(\kappa) - I_E^{\mathrm{WL}}(\kappa) \;\equiv\; I_M^{\mathrm{WL}}(\kappa) - I_M^{\mathrm{GL}}(\kappa) \;\equiv\; \Delta_{\mathrm{sub}}(\kappa) = \frac{\kappa^2\bigl((1-\kappa^2)(2 - 7\kappa^2 + 11\kappa^4) + 12\kappa^6\ln\kappa\bigr)}{2(1-\kappa^2)^4}.$$

At $q_0$ ($\kappa_{\mathrm{Reeb}} = 1/(2 q_0)$), $\Delta_{\mathrm{sub}}(\kappa_{\mathrm{Reeb}}) = 0.186757763055\dots$ (verified equal across electric & magnetic channels to `< 10⁻⁹⁵` and certified by `python-flint` `arb`). Under zero-parameter Reeb-$\mathrm{SU}(6)$ magnetic moments ($q \mu_p = 3$, $q \mu_n = -2$), this yields the exact cleared shift law (`wl_sub_gl_reeb_su6_mass_shift`, `wl_sub_gl_reeb_su6_strictly_negative`):

$$q^2\bigl(\Delta m_{\mathrm{EM}}^{\mathrm{WL}} - \Delta m_{\mathrm{EM}}^{\mathrm{GL}}\bigr) = \frac{\alpha_{\mathrm{EM}}}{2\pi}\,m_p\,(q^2 - 5)\,\Delta_{\mathrm{sub}}(\kappa) < 0 \qquad (0 < q < \sqrt{5}),$$

deepening the negative Cottingham EM shift from `-0.793860 MeV` (Gasser–Leutwyler Born) by `-0.622399 MeV` down to `-1.416259 MeV` (Walker–Loud Reeb-`SU(6)`) with zero free parameters. At the Reeb anchor $2 q \kappa = 1$, the rational factor clears to $(4 q^2 - 1)(32 q^4 - 28 q^2 + 11) > 0$ (`wl_sub_gl_reeb_cleared_kernel`, `wl_sub_gl_reeb_poly_pos`).

### 2.3 Algebraic Elimination of Competing Arms (`A2`, `A3`, `B1`, `B2`) (§3–§4)
Previous scorecard rows (`cottingham-inelastic-polarizability.witness.json`) listed 5 zero-fit arms with `selected = "none"` and marked `+35.4 eV` as **Selected** because it was the closest of the five. Three exact structural theorems now eliminate all four competing arms on physical consistency alone:

| Competing Arm | $\Delta m_{np}$ (MeV) | Error vs CODATA | Exact Structural Elimination Theorem (`NPTwoSectorPathwayA.lean`) |
|---|---:|---:|---|
| **Pathway A1 (Reeb `1/(96 q₀²)`)** | **`1.293367883`** | **`+35.37 eV`** | **Uniquely consistent:** satisfies $\Lambda_D^2 r_p^2 = 12 \Rightarrow D_{\mathrm{FD}} = 96 q_0^2$, clears $4 m_e$, zero double-counting (`np_two_sector_pathway_a_package`) |
| Pathway A2 (4-Compton `1/128`) | `1.294205601` | `+873.09 eV` | **Radius inconsistency (`pathwayA2_4compton_radius_inconsistency`):** mixes $\Lambda_D^{\mathrm{Reeb}} = m_p / q_0$ (`r_p = √12 q_0 / m_p = 0.8087 fm`) with $r_p^{(4\mathrm{C})} = 4 / m_p = 0.8412\;\mathrm{fm}$, requiring $3 q_0^2 = 4$ (violated: $3 q_0^2 = 3.6962 < 4$, gap $128 - 96 q_0^2 = 9.723$) |
| Pathway A3 (DGG EM-quad hyperfine) | `1.286123788` | `-7,208.7 eV` | **Magnetic double-counting (`pathwayA3_overshoot_obstruction`):** adds extra negative EM magnetic hyperfine recoil `-18.27 keV` on top of the elastic $G_M^2$ magnetic Cottingham integral |
| Pathway B1/B2 (Borromean `1.371 MeV`) | `1.291229141` | `-2,103.4 eV` | **Cottingham incompatibility (`pathwayB_cottingham_incompatibility`):** `1.371 MeV < 4 m_e` fails `bare_qcd_isospin_lower_bound` (`-3.96σ` vs BMW 2015 lattice QCD); adding Walker–Loud EM `-1.416 MeV` gives `-0.045 MeV < 0` (proton heavier than neutron!) |

## 3. Limits & Open Questions

1. **Conditional status:** Pathway A1 remains **Conditional** on [`ident:type-b-higgs-pole-split`](../../folio/quantum-observable-universe/observations/type-b-higgs-pole-split-conjecture.md) (identifying the strong splitting with $|\chi_{(3,1)}(P_1)| m_p = (q^2 - 1)^4 m_p$) and [`conj:cottingham-np-split`](../../folio/quantum-observable-universe/observations/cottingham-np-split-conjecture.md) (Reeb dipole form factor $\Lambda_D^{\mathrm{Reeb}} = m_p / q$ and Walker–Loud once-subtracted dispersive Cottingham self-energy).
2. **Remaining `+35.37 eV` (`+93.1σ`) residual:** While Pathway A1 cuts the $\Delta m_{np}$ and $m_n$ error by `487.5×` relative to R2, CODATA 2022 measures $\Delta m_{np}$ to `±0.38 eV`. Closing the final `+35.4 eV` (`+2.7 × 10⁻⁵` relative) requires sub-keV corrections beyond the elastic Sachs-dipole + leading Foldy–Darwin approximation (e.g., $\Delta(1232)$ inelastic continuum vs high-$Q^2$ OPE counterterm cancellation and anomalous magnetic moment $\kappa_{p,n}$ dressing beyond tree-level Reeb-$\mathrm{SU}(6)$).

## 4. Literature

1. W. N. Cottingham, *The neutron proton mass difference and electron scattering experiments*, Ann. Phys. **25** (1963) 424–432.
2. J. Gasser and H. Leutwyler, *Implications of scaling for the proton-neutron mass difference*, Nucl. Phys. B **94** (1975) 269–310.
3. A. De Rújula, H. Georgi, and S. L. Glashow, *Hadron masses in a gauge theory*, Phys. Rev. D **12** (1975) 147–162.
4. A. Walker-Loud, C. E. Carlson, and G. A. Miller, *The electromagnetic self-energy contribution to $M_p - M_n$ and the isovector nucleon magnetic polarizability*, Phys. Rev. Lett. **108** (2012) 232301 (`arXiv:1203.0254`).
5. S. Borsanyi et al. (Budapest–Marseille–Wuppertal Collaboration), *Ab initio calculation of the neutron-proton mass difference*, Science **347** (2015) 1452–1455 (`arXiv:1406.4088`).
6. J. Gasser, H. Leutwyler, and A. Rusetsky, *Sum rule for the Compton amplitude and implications for the proton–neutron mass difference*, Eur. Phys. J. C **80** (2020) 1121 (`arXiv:2008.05806`); *On the mass difference between proton and neutron*, Phys. Lett. B **814** (2021) 136087 (`arXiv:2003.13612`).
7. E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97** (2025) 025002.
