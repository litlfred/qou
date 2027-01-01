# Complete Lamb Shift & Rydberg Suite, Individual Nucleon Magnetic Moments ($\mu_p, \mu_n$), and Discrete Regge HVP Attack on `qou-d0g7` (`F47`)

**Date:** 2026-12-30  
**Lean Module (Stage T2, `v4.35.0`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/LambRydbergNucleonMomentsAndDiscreteHvpBridge.lean`  
**Producer:** `computations/standard_model/lamb_rydberg_nucleon_moments_and_discrete_hvp_probe.py`  
**Witness:** `computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json`  
**Precision & Hygiene:** `115` compute dps / `85` output dps, dual FLINT `arb` + `mpmath` (`max_abs_diff = 3.81 × 10⁻⁹⁹`), `13/13` exact SymPy Stage-T2 checks, `0` raw `float64`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, canonical `#21830` `Mp₂(ℤ)`-proved `E_η = 210.793 ppb` muon mass.

---

## 1. Executive Summary

### Pillar 1 — Complete Lamb Shift & Rydberg Suite
Combining Form-C `1/α₀ = 137.0359991737`, `#21783` `m_p/m_e`, `#21830` uniquely proved canonical `E_η = 210.793 ppb` muon mass (`m_μ/m_e = 206.768282785...`), `#21815` bag-free proton & neutron radii, and QOU Reeb–Coester / AME2020 deuteron binding energies (`B_d`):

| Observable | `R1_4Compton` (`0.841236 fm`) | `R2_WeinbergVMD` (`0.837818 fm`) | Legacy `CODATA-14` (`0.8751 fm`) | Experiment / Benchmark |
| :--- | :---: | :---: | :---: | :---: |
| Ordinary `H 2S-2P` Lamb Shift | **`1057.83262 MHz`** (`+0.88σ` Bez / `-1.38σ` LP81) | **`1057.83150 MHz`** (`+0.53σ` Bez / `-1.50σ` LP81) | `1057.84398 MHz` (`+4.43σ` Bez) | Bezginov 2019 `1057.8298(32) MHz`; LP81 `1057.845(9) MHz` |
| `H 1S-2S` Implied $R_\infty$ | **`+0.453 ppt` (`+0.41σ` CODATA-22)** | `-2.731 ppt` (`-2.50σ` CODATA-22) | `+32.705 ppt` (`+29.91σ` CODATA-22) | CODATA-22 `10 973 731.568157(12) m⁻¹` (`72.2×` tightening!) |
| Muonic Deuterium `μD 2S-2P` | QOU `B_d`: `r_d = 2.1416 fm (+0.75%)`, **`202.461 meV (-0.21%)`** | AME2020 `B_d`: `r_d = 2.1301 fm (+0.21%)`, **`202.762 meV (-0.058%)`** | — | CREMA 2016 `202.8785(34) meV`, `r_d = 2.12562(78) fm` |

### Pillar 2 — Individual Nucleon Magnetic Moments ($\mu_p, \mu_n$) via Exact `J_z = S_z + L_z = 1/2` Magnetic Quenching
In `LambRydbergNucleonMomentsAndDiscreteHvpBridge.lean`, we prove in pure `[CommRing R]` that for ANY relativistic `j = 1/2` quark state (bag-free `#21796` `U_q(sl_2)` OR Dirac cavity) with lower-component weight `P_L`, exact angular momentum conservation `J_z = S_z + L_z = 1/2` with axial spin quenching `Q_A = 1 - (4/3) P_L` and orbital angular momentum `⟨L_z⟩ = (2/3) P_L` identically forces:
$$Q_M = \langle 2 S_z + L_z \rangle = Q_A + \langle L_z \rangle = 1 - \frac{2}{3} P_L = \frac{1 + Q_A}{2}, \qquad Q_A < Q_M < 1.$$
Evaluating this exact theorem on `#21796`'s bag-free `U_q(sl_2)` weights (`P_L(K1) = 1/(2[3]_q)`, `P_L(K2) = 1/([2]_q[3]_q)`) collapses static SU(6)'s `+13.66%` isoscalar `μ_S` error by **`11.3×`** down to **`+1.21%`** with **ZERO bag model**, and pairing with `#21747`'s zero-fit `Z_2(N + Δ)` chiral pion cloud at `R_4 = 4 ħc/m_p` closes **BOTH individual moments simultaneously**:

| Arm (`selected = "none"`) | `μ_S` (`μ_N`) | `μ_p` (`μ_N`) | `μ_n` (`μ_N`) | `μ_p / μ_n` |
| :--- | :---: | :---: | :---: | :---: |
| `N0_Static_SU6_NoQuenching` | `0.50000` (`+13.66%`) | `3.00000` (`+7.42%`) | `-2.00000` (`+4.55%`) | `-1.50000` |
| `N1_BagFree_Uqsl2_K1_1BodyOnly` | **`0.44524` (`+1.21%`)** | `2.67145` (`-4.35%`) | `-1.78097` (`-6.90%`) | `-1.50000` |
| **`N3_BagFree_Uqsl2_K1_plus_Z2ND_R4`** | **`0.44524` (`+1.21%`)** | **`2.80286` (`+0.36%`)** | **`-1.91237` (`-0.035%`)** | `-1.46564` (`-0.39%`) |
| **`N4_BagFree_Uqsl2_K2_plus_Z2ND_R4`** | `0.44554` (`+1.28%`) | **`2.80464` (`+0.42%`)** | **`-1.91356` (`+0.027%`)** | `-1.46566` (`-0.39%`) |
| `N5_BagFree_Uqsl2_K1_plus_Z2N_R4` | `0.44524` (`+1.21%`) | `2.84563` (`+1.89%`) | `-1.95515` (`+2.20%`) | `-1.45546` (`+0.30%`) |
| CODATA 2022 Benchmark | `0.439902` | `2.792847` | `-1.913043` | `-1.459898` |

### Pillar 3 — Discrete Regge Pole-Sum Attack on `qou-d0g7` (`F47` Hadronic VP)
Testing whether a pure discrete QOU vector-meson + dual radial Regge pole sum `M_n² = m_V² (1 + n · ΔM²/m_V²)` (ZERO continuum RChT-GS integral, ZERO external `e⁺e⁻` data!) reproduces `#21813` continuum RChT-GS yields an exact, honest separation:
1. **Light chiral sector (`ρ, ω, φ`):** Dual `q`-Koszul `n = 0` (`g_{ργ}² = 12 π [2]_q/[3]_q`) + Veneziano `d = 2` (`n ≥ 1`) (`D3_Dual_qKoszul_n0_Veneziano_d2_2mq`) delivers **`a_μ^{HVP,LO} = 705.76 × 10⁻¹⁰` (`-0.32σ` BMW20 Lattice `707.5(5.5)`)**, within **`0.32%`** (`-2.29 × 10⁻¹⁰`) of `#21813` continuum RChT-GS (`708.05 × 10⁻¹⁰`). Moreover, the exact `n ≥ 1` discrete-minus-continuum asymptotic digamma constant is `2 - γ_E - 2 ln 2 = 0.03649` (`< 0.0001` in `Δα_had`).
2. **Exact `qou-d0g7` (`F47`) obstruction diagnosis (remains honestly OPEN):**
   - Pure uniform Veneziano (`D5`, `g² = 4 π², d = 2`) yields `a_μ^{HVP,LO} = 481.36 × 10⁻¹⁰` (`-41.1σ`), proving the `n = 0` `ρ` ground-state coupling enhancement (`4 π² / (8 π) = π / 2`) is physically mandatory (and still lacks a dynamical QOU derivation of `g_{ργ}`).
   - In `Δα_had^{(5)}(M_Z²)`, applying a `d = 2` Regge tower to heavy quarks `(c, b)` starting at `2 m_q` overshoots the exact on-shell perturbative threshold `-5/3` by **`γ_E - ln 2 + 5/3 = +1.5507`** (`+0.00200` in `Δα_had`), shifting bare `D3` from `0.02867` to `0.02667` (and `× (1 + α_s/π) ≈ 0.02768` vs PDG `0.02766(10)`). Heavy quarks are Coulombic (`|ψ(0)|² ∝ α_s³`), not chiral Regge.

---

## 2. Tier Classification (Tier-1 Pure QOU vs Tier-2 Quarantined Bridges)
- **Tier-1 (Pure Stage-T2 Lean `v4.35.0` & Zero-Fit QOU):** All 13 algebraic/order theorems in `LambRydbergNucleonMomentsAndDiscreteHvpBridge.lean` (`0 sorry`, `0` warnings, `lean-best-practices-lint 0/0/0`), Form-C `1/α₀`, `#21830` canonical `E_η` muon mass, `#21783` `m_p/m_e`, `#21815` `r_p(4 ħc/m_p)`, `#21796` bag-free `U_q(sl_2)` `P_L` & `Q_M = (1 + Q_A)/2`, LO `C_FS(H, 1S/2S)` & `C_FS(μD)`, and exact Regge duality / digamma constants.
- **Tier-2 (Explicitly Quarantined Continuum Bridges):** Yerokhin et al. (2019) point-proton `H 2S-2P` QED `1057.69428 MHz`; Krauth et al. (2016) `μD` `E_QED = 228.7766 meV`, `δC_FS^rad = 0.0371 meV/fm²`, `E_TPE = 1.7096 meV`, and triplet NN effective range `ρ_t = 1.753 fm`; `#21747` Cloudy-Bag chiral pion-cloud `δμ_V`; and open `qou-d0g7` (`F47`) dynamical `g_{ργ}` / heavy Coulombic threshold matching.

---

## Literature

1. S. R. Lundeen and F. M. Pipkin, *Measurement of the Lamb Shift in Hydrogen, n = 2*, Phys. Rev. Lett. **46** (1981) 232–235.
2. N. Bezginov, T. Valdez, M. Horbatsch, A. Marsman, A. C. Vutha, and E. A. Hessels, *A measurement of the atomic hydrogen Lamb shift and the proton charge radius*, Science **365** (2019) 1007–1012.
3. C. G. Parthey et al., *Improved Measurement of the Hydrogen 1S–2S Transition Frequency*, Phys. Rev. Lett. **107** (2011) 203001.
4. V. A. Yerokhin, K. Pachucki, and V. Patkóš, *Theory of the Lamb shift in hydrogen and light hydrogen-like ions*, Ann. Phys. (Berlin) **531** (2019) 1800324.
5. R. Pohl et al. (CREMA Collaboration), *Laser spectroscopy of muonic deuterium*, Science **353** (2016) 669–673.
6. J. J. Krauth et al., *Theory of the n = 2 levels in muonic deuterium*, Ann. Phys. **366** (2016) 168–196.
7. J. L. Friar, J. Martorell, and D. W. L. Sprung, *Nuclear sizes and the isotope shift*, Phys. Rev. A **56** (1997) 4579–4586.
8. S. Théberge and A. W. Thomas, *Magnetic moments of the nucleon octet calculated in the cloudy bag model*, Nucl. Phys. A **393** (1983) 252–282.
9. S. Peris, M. Perrottet, and E. de Rafael, *Matching long and short distances in large-N_c QCD*, JHEP **05** (1998) 011.
10. T. Aoyama et al. (Muon g-2 Theory Initiative), *The anomalous magnetic moment of the muon in the Standard Model*, Phys. Rep. **887** (2020) 1–166; Sz. Borsányi et al. (BMW Collaboration), Nature **593** (2021) 51–55.
11. E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97** (2025) 025002.
12. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001.
