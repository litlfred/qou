# Audit: Pure-QOU Two-Sector $\Delta m_{np}$ (Borromean Dirac-Cavity $g_S^{u-d}$ + Cloudy-Bag GLR EM), Stage-T2 $1\mathrm{u}$ Lean Formalization, Unimodular-Cup $|V_{ud}|$ Closure & `qou-d0g1` Discrete-$N$ Obstruction

- **Date:** 2026-12-30
- **Preregistration (committed prior to probe execution):** [`PREREGISTRATION_beta_two_sector_dmnp_cavity_gs_and_1u_unified_closure.md`](../../computations/standard_model/PREREGISTRATION_beta_two_sector_dmnp_cavity_gs_and_1u_unified_closure.md)
- **Lean `v4.35.0` formalization (pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `lean-best-practices-lint` `0/0/0`):** [`BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean)
- **85-dps dual-engine (`python-flint` + `mpmath`) + exact `SymPy` probe & certified witness:**
  - [`beta_two_sector_dmnp_cavity_gs_and_1u_unified_closure_probe.py`](../../computations/standard_model/beta_two_sector_dmnp_cavity_gs_and_1u_unified_closure_probe.py)
  - [`beta-two-sector-dmnp-cavity-gs-and-1u-unified-closure.witness.json`](../../computations/standard_model/beta-two-sector-dmnp-cavity-gs-and-1u-unified-closure.witness.json) (`12/12` assertions passed, `commitSha == scriptCommitSha`, max `flint` vs `mpmath` `1.34 × 10⁻¹⁰⁶`, `0` raw floats, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`).

---

## Literature

1. **González-Alonso & Martín Camalich (2014)**, *Isospin breaking in the nucleon mass and the sensitivity of $\beta$ decays to new physics*, Phys. Rev. Lett. **112**, 042501 (`arXiv:1309.4434`): establishes the exact CVC Ward identity $\Delta m_{np}^{\mathrm{QCD}} = (m_d - m_u)\,g_S^{u-d}$ and extracts $g_S^{u-d}(\overline{\mathrm{MS}}, 2\;\mathrm{GeV}) = 1.02(11)$ from lattice QCD + Cottingham EM.
2. **Borsanyi et al. (BMW Collaboration, 2015)**, *Ab initio calculation of the neutron-proton mass difference*, Science **347**, 1452 (`arXiv:1406.4088`): four-flavor lattice QCD+QED decomposition $\Delta m_{np}^{\mathrm{QCD}} = 2.52(17)(24)\;\mathrm{MeV}$ and $\Delta m_{np}^{\mathrm{QED}} = -1.00(07)(14)\;\mathrm{MeV}$ (`-1.00 ± 0.16 MeV`).
3. **Gupta et al. (PNDME Collaboration, 2018)**, Phys. Rev. D **98**, 034503 (`arXiv:1806.09006`) & **Aoki et al. (FLAG 2024)** (`arXiv:2411.04268`): $N_f = 2+1+1$ lattice QCD nucleon isovector scalar charge $g_S^{u-d}(\overline{\mathrm{MS}}, 2\;\mathrm{GeV}) = 1.02(10)$ and axial charge $g_A = 1.263(10)$.
4. **Gasser, Leutwyler & Rusetsky (GLR 2020)**, Phys. Lett. B **814**, 136087 (`arXiv:2003.13612`) & **Walker-Loud, Carlson & Miller (WLCM 2012)**, Phys. Rev. Lett. **108**, 232301 (`arXiv:1203.0254`): dispersive Cottingham $n\text{–}p$ EM self-energy benchmarks `-0.58 ± 0.16 MeV` (GLR) and `-1.30 ± 0.47 MeV` (WLCM).
5. **Seng et al. (2018)**, Phys. Rev. Lett. **121**, 241804 (`0.02467 ± 0.00022`); **Cirigliano et al. (2023)**, Phys. Rev. Lett. **131**, 021801 (`0.02426 ± 0.00032`); **Ma et al. (2024)**, Phys. Rev. Lett. **132**, 041901 (`0.02439 ± 0.00019`): modern universal inner $\gamma W$ radiative correction $\Delta_R^V$ and the resulting `~2σ` Cabibbo Angle Anomaly when paired with global CKM unitarity $|V_{ud}| = 0.97435(16)$ (PDG 2024) against Hardy & Towner (2020) $\overline{\mathcal{F}t} = 3072.24(1.85)\;\mathrm{s}$.
6. **Chodos, Jaffe, Johnson & Thorn (MIT Bag, 1974)**, Phys. Rev. D **10**, 2599; **Thomas, Théberge & Miller (Cloudy Bag, 1981)**, Phys. Rev. D **24**, 216; **Barone, Drago & Ratcliffe (2002)**, Phys. Rept. **359**, 1: relativistic $1S_{1/2}$ Dirac cavity quenching of $g_A$ and $g_S$, and QCD renormalization-group running of $g_S(\mu)$ ($\gamma_S = -\gamma_m$) from the low hadronic cavity scale $\mu_{\mathrm{cav}}$ to $\mu = 2\;\mathrm{GeV}$.
7. **Behrens & Bühring (1982)**, *Electron Radial Wave Functions and Nuclear Beta-Decay* & **Ericson, Figureau & Thévenet (1973) / Towner (1987)**: exact first-forbidden unique ($1\mathrm{u}$) matrix elements and Lorentz–Lorenz / Landau–Migdal RPA quenching.
8. **Drinfeld (1989) / Kassel (1995) / Bibikov & Kulish (1997, `q-alg/9608012`)**: quantum-group double-braiding monodromy eigenvalues $\theta(\lambda)\theta(\lambda')\theta(\nu)^{-1}$ underlying QOU's discrete spinor-strand operator $N = (V\text{ passed once around }X) - 1$ (`QOU.Nuclear.TwoNucleonHamiltonianLevels`).

---

## Conditional / External Continuum-Input Provenance Ledger (`qou-d0g1`–`qou-d0g4`)

Per strict epistemic auditing, **none** of the following four continuum-model bridges is claimed to be derived solely from QOU's discrete braid postulates; every numerical continuum input is explicitly tracked under its dedicated workitem bean:

| Workitem | Epistemic Tag | Imported Continuum Model | Affected Observables | Pure-Postulate Status |
| :--- | :--- | :--- | :--- | :--- |
| **`qou-d0g1`** | `conditional_external_continuum_input` | 3+1D spherical MIT/Borromean $1S_{1/2}$ Dirac cavity BC $(1-\mu-\omega)\sin x - x\cos x = 0$ supplying $P_L \approx 0.1747$ | $g_A^{(0)}$ (`#18908`), cavity $g_S^{u-d}$ (Pillar A) | **Obstruction proved in Lean 4.35** (§5): single-winding $N = (V\text{ around }X)-1$ gives $4k^2 < m^2 \Rightarrow P_L < 1/12$ (`≤ 0.0324` at $q_0$), whereas FLAG 2024 requires $4k^2/m^2 = 5.522 > 5$. |
| **`qou-d0g2`** | `conditional_external_continuum_input` | VMD / Reeb-dipole low-$Q^2$ dispersive ansatz for $F_3^{(0)}$ inner $\gamma W$ box $\Delta_R^V$ | $\Delta_R^V$, $\overline{\mathcal{F}t}$, $\tau_n$ (Pillar B) | Open discrete-braid derivation. |
| **`qou-d0g3`** | `conditional_external_continuum_input` | Cloudy-Bag / Cottingham dispersion integral for $\Delta m_{np}^{\mathrm{EM}}$ | $\Delta m_{np}^{\mathrm{EM}} = -0.8854\;\mathrm{MeV}$ & two-sector $\Delta m_{np}/Q_\beta$ (Pillar A) | Zero external PDG moments/polarizabilities, but continuum dispersion formula remains conditional. |
| **`qou-d0g4`** | `conditional_external_continuum_input` | Lorentz–Lorenz $\Delta$-hole + Landau–Migdal RPA denominator $(1 + g_0'\chi_0)$ | `1u` quenched half-lives (`137Cs, 90Sr, 90Y, 89Sr`) | Algebraic $1\mathrm{u}$ Wigner-$9j$, 3D-HO & RPA laws proved in Lean 4.35; nuclear RPA model itself remains conditional. |

---

## Pillar A — Borromean Dirac-Cavity $g_S^{u-d}(2\;\mathrm{GeV})$ & Two-Sector $\Delta m_{np} / Q_\beta$ (`selected = "none"`)

### A1. Borromean Dirac-Cavity Isovector Scalar Charge (Conditional `qou-d0g1`)
In the $1S_{1/2}$ Borromean Dirac cavity ($m_q = M_p/3$, $P_{\mathrm{lower}} = 0.17474133$), the bare valence scalar charge $g_S^{\mathrm{cav}} = 1 - 2 P_{\mathrm{lower}} = \mathbf{0.65051733}$ satisfies the exact Stage-T2 sum rule $2(1 - g_S^{\mathrm{cav}}) = 3(1 - Q_{\mathrm{axial}}) = 4 P_{\mathrm{lower}}$. Evolving via exact implicit 2-loop QCD beta-integral + anomalous-dimension running (Newton residual `2.74 × 10⁻¹⁰⁸`) from QOU's own $\alpha_s(M_Z) = 0.118397$ (`f15-f16`) yields:

| Zero-Fit QOU Matching Scale $\mu_{\mathrm{cav}}$ | $\mu_{\mathrm{cav}}$ (MeV) | $g_S^{u-d}(\overline{\mathrm{MS}}, 2\;\mathrm{GeV})$ (2-loop) | Pull vs FLAG 2024 / PNDME (`1.02 ± 0.10`) |
| :--- | ---: | ---: | ---: |
| Borromean cavity momentum $x_0 / R_{\mathrm{Bor}}$ | `626.96` | **`1.0933`** | **`+0.73σ`** |
| Borromean cavity energy $\omega_0 / R_{\mathrm{Bor}}$ | `700.64` | **`0.9990`** | **`-0.21σ`** |
| QOU vector meson $m_\rho = \sqrt{2/3}\,M_p$ | `766.10` | **`0.9406`** | **`-0.79σ`** |
| Reeb Sachs dipole $\Lambda_D = M_p/q_0$ | `845.31` | `0.8882` | `-1.32σ` |

### A2. Pure-QOU Two-Sector $\Delta m_{np} = g_S^{u-d}(m_d - m_u) + \Delta m_{np}^{\mathrm{EM,CB-GLR}}$ (`EM_R_Bor = -0.88538 MeV`, `+0.72σ` BMW 2015)
All CVC arms produce $Q_\beta > 0$ and **bracket CODATA $\Delta m_{np} = 1.29333\;\mathrm{MeV}$ (`Q_β = 0.78233 MeV`) inside the zero-fit cavity-scale band**:
- **`F15-F16 k=8` ($m_d - m_u = 2.1029\;\mathrm{MeV}$):** $\Delta m_{np} \in [1.2154, 1.4138]\;\mathrm{MeV}$ (`-6.02%` at $\omega_0/R_{\mathrm{Bor}}$ to `+9.31%` at $x_0/R_{\mathrm{Bor}}$; with Reeb recoil: `[1.2052, 1.4018] MeV`, $Q_\beta \in [0.6942, 0.8908]\;\mathrm{MeV}$).
- **`BD-1 k_R=14 × SO(10) 45` ($c_Q = 1/\sqrt{2}$, Type-B chiral $m_d - m_u = 2.3680\;\mathrm{MeV}$):** $\Delta m_{np}^{\mathrm{QCD}} = 2.2274\text{–}2.5891\;\mathrm{MeV}$ (`-0.99σ` to `+0.23σ` BMW 2015!); at $m_\rho^{\mathrm{QOU}}$: $\Delta m_{np} = \mathbf{1.3420\;\mathrm{MeV}}$ (`+3.77%`), with Reeb recoil $\mathbf{1.3307\;\mathrm{MeV}}$ (**`+2.89%`**), $Q_\beta = \mathbf{0.8197\;\mathrm{MeV}}$; at $\Lambda_D^{\mathrm{Reeb}}$: `1.2179 MeV` (`-5.83%`), cleanly bracketing CODATA.
- **Type-B `(3, 1)` diagnostic:** Raw `(q_0^2 - 1)^4 M_p = 2.7207 MeV` paired with physical Cloudy-Bag GLR `-0.8854 MeV` overshoots by `+41.9%` (`1.835 MeV`), showing Pathway A1's `+0.0027%` relied on cancellation with Walker–Loud's `-1.416 MeV` (`-2.60σ` BMW). `Type-B / √2` undershoots by `-19.7%` bare (`1.038 MeV`) and reaches `-5.83%` (`1.218 MeV`) with $g_S(x_0/R_{\mathrm{Bor}})$.

---

## Pillar B — Stage-T2 Lean `v4.35.0` Formalization & Unimodular-Cup $|V_{ud}|$ Unified Beta Closure

- **Pure Stage-T2 Lean `v4.35.0` (`BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean`, imported in `QOU.lean`):**
  Proves all 5 algebraic pillars (`tetW9j_*`, `legacy_smj_placeholder_deficit`, `ho_virial_minus_transition_eq`, `ho_radial_strict_pos_and_bound`, `rpa_amplitude_sq_law`, `rpa_halflife_strict_lengthening`, `dirac_cavity_charge_sum_rule`, `two_sector_qbeta_pos_iff`, `reeb_foldy_darwin_recoil`, `option4_ft_taun_ratio_lock`, `ft_vud_shift_invariance`, plus §5 `qou-d0g1` theorems) over `[CommRing R]` / `[IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms, and `0/0/0` `lean-best-practices-lint`.
- **Unimodular-Cup Stage 4A $|V_{ud}| = 0.97434687$ (`-0.02σ` PDG 2024 global fit, `unit_err = 4.23 × 10⁻¹¹⁰`) × Unified Beta Closure:**
  - Option-4 ratio lock residual: `6.57 × 10⁻¹⁰⁶`.
  - Superallowed $\overline{\mathcal{F}t}$: **`3071.14 s` (`-0.59σ` HT2020)** on Marciano–Sirlin (`0.02361`); **`3068.41 s` (`-2.07σ`)** on Weinberg $\ln 3$ (`0.024522`) & **`3068.24 s` (`-2.16σ`)** on Reeb $k=2$ (`0.024577`) — cleanly reproducing the physical Seng/Cirigliano/Ma `~2σ` Cabibbo Angle Anomaly from pure zero-fit QOU inputs!
  - Free-neutron $\tau_n^{\mathrm{Born}}$: **`885.40 s`** (`M_p/3`, `-1.05σ` beam) and **`888.06 s`** (`M_p/[3]_{q_0}`, **`+0.17σ` beam**), tightening the implied chiral pion-loop axial radiative correction needed for PDG bottle `878.4 s` to `+0.78%` (`M_p/3`) / `+0.97%` (`M_p/[3]_{q_0}`).

---

## Pillar C — Pure-Postulate Attack on `qou-d0g1` (Discrete Spinor-Strand Operator $N = (V\text{ around }X) - 1$)

Directly testing QOU's discrete double-braiding spinor-strand operator $N = (\beta_{X,V}\circ\beta_{V,X}) - 1$ (`TwoNucleonHamiltonianLevels.lean`) on `mirror_fixed_unique` $|N\rangle = u \otimes u + [3]_q w \otimes w$ (`NucleonCovariantAxial.lean`) proves three exact results (formalized in §5 of `BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean`):
1. **Exact `50/50` Diquark Norm Equipartition:** $u \cdot w = 0$ and $\|u \otimes u\|^2 = \|[3]_q w \otimes w\|^2 \implies P(u \otimes u) = P(w \otimes w) = 1/2$ identically for all $q$ (residual `1.79 × 10⁻¹¹⁰`).
2. **Exact Spectral Provenance of `[3]/[2]^2`:** On $V_{1/2} \otimes X = V_1 \oplus V_0$ ($n = 1$), the `up` ($J = 1$) $N$-spectral channel carries quantum-trace weight $[3]_{q_0}/[2]_{q_0}^2 = 0.752702$ ($g_A = 1.24201$, `-2.10σ` FLAG), equivalent to $P_L^{\mathrm{eff}} = 3 / (4[2]_{q_0}^2) = 0.18547$.
3. **Exact Stage-T2 Scale-Separation Obstruction Theorem:** Under the relativistic Dirac fold $k^2(1 - 2 P_L)^2 = 4 m^2 P_L(1 - P_L)$:
   - Reaching any $P_L \in [1/6, 1/2)$ strictly requires $4 k^2 \ge 5 m^2$ (`|k|/m > 1`; FLAG 2024 `P_L = 0.17593` requires $4 k^2/m^2 = \mathbf{5.5220}$, $|k|/m = \mathbf{1.1749}$).
   - Every single-winding discrete $N$-eigenvalue at $q_0$ ($N_{\mathrm{up}}(1) = 0.1100$, $|N_{\mathrm{down}}(1)| = 0.2688$, $|N_{\mathrm{down}}(2)| = 0.3412$, $\sqrt{\langle N^2 \rangle_N} = 0.2413$) satisfies $4 k^2 / m^2 \le 0.5738 < 1$ even at the smallest unit mass $m = q_0^{-1} = 0.9009$, forcing $P_L < 1/12$ (exact: $P_L \le 0.0324$ at $m = q_0^{-1}$, $P_L \le 0.0268$ at $m = 1$, $g_A \ge 1.591$).
   - **Honest conclusion for `qou-d0g1`:** Single-winding monodromy $N = (V\text{ around }X)-1$ is algebraically obstructed from supplying $P_L \approx 0.175$ without an $O(1)$ discrete confinement momentum scale; the spherical Dirac cavity BC MUST remain tagged as a conditional/external continuum input under `qou-d0g1`.
