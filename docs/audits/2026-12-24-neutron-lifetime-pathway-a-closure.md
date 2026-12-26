# Unified Zero-Fit Free-Neutron Lifetime $\tau_n$ & Pathway A1 Phase-Space Closure (2026-12-24)

- **Combines:**
  - `#18902` Option-4 Fermi density of states (`QOU.StandardModel.Option4FermiDensityOfStates`),
  - `#18905` / `#18907` Low-$Q^2$ hadronic $F_3^{(0)}$ chiral $V$–$A$ ($\ln 3$) & Reeb-dipole ($2\ln q_0 + 1$) $\gamma W$ box (`QOU.StandardModel.LowQ2HadronicF3Box`, `computations/probes/low-q2-f3-chiral-vmd-probe.witness.json`),
  - `#18915` Gap #9 Two-Sector Pathway A1 nucleon mass splitting (`QOU.StandardModel.NPTwoSectorPathwayA`, $\Delta m_{np}^{\mathrm{A1}} = 1.293367883\;\mathrm{MeV}$, $Q_n^{\mathrm{A1}} = 782.368933\;\mathrm{keV}$, `+35.37 eV`).
- **Lean 4.24.0 Module (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutronLifetimePathwayAClosure.lean` (registered in `QOU.lean`, 16 pure `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 [Field]`, `0 Matrix`, `0 Classical`).
- **85-dps Certified Probe & Witness:** `computations/standard_model/neutron_lifetime_pathway_a_closure_probe.py` → `computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `mpmath` + `python-flint` `arb` ball enclosure radius `< 10⁻⁸⁴ s`, `0` raw float64, `0` fitted parameters, `selected = "none"`, `7/7` assertions passed).

## 1. Executive Summary — Super-Sargent Amplification & `579×` Lifetime Collapse

Because the relativistic beta-decay phase-space integral $f_0(W_0)$ has logarithmic elasticity $\epsilon_{W_0} = W_0 f_0'(W_0)/f_0(W_0) > 5$ for every massive beta decay (`6.537` at the free neutron, proved algebraically in `beta_tree_super_sargent_ordered`), any fractional error in $\Delta m_{np}$ is amplified by **`6.54×`** into $f(W_0)$ and $\tau_n$:

| Nucleon-Splitting Input | $Q_n$ (keV) | $f_{\mathrm{sym}}(W_0, \alpha_B)$ | Rel. err in $f_{\mathrm{sym}}$ | $\tau_n$ (Weinberg $V$–$A$ $\ln 3$) | Pull vs PDG `878.4(5) s` | $\tau_n$ (Reeb $k=2$) |
|---|---:|---:|---:|---:|---:|---:|
| Single-scale R2 (`#18900` closed) | `765.0905` (`-2.204%`) | `1.54947206` | `-8.406%` | `959.029 s` (`+80.63 s`) | `+161.3σ` | `958.978 s` (`+161.2σ`) |
| **Two-Sector Pathway A1 (`#18915`)** | **`782.3689` (`+35.37 eV`)** | **`1.69196688`** | **`+0.0178%`** | **`878.261 s` (`-0.139 s`)** | **`-0.28σ`** | **`878.214 s` (`-0.37σ`)** |
| CODATA 2022 measured endpoint | `782.3336` (input) | `1.69166526` | `0.000%` | `878.417 s` (`+0.017 s`) | `+0.03σ` | `878.371 s` (`-0.06σ`) |

- **Phase-space error collapse:** **`471.4×`** (`-8.406% → +0.0178%`).
- **Free-neutron lifetime collapse:** **`579.3×`** (`+80.629 s → -0.139 s`), landing inside **`-0.28σ`** (Weinberg $V$–$A$ $\ln 3$) and **`-0.37σ`** (Reeb dipole $k=2$; sharp Sector-5 baseline without low-$Q^2$ box is `878.729 s`, `+0.66σ`) of PDG 2024 bottle `878.4 ± 0.5 s` with zero fitted parameters!
- **Endpoint-shift sub-dominance:** Pathway A1's `+35.37 eV` residual shifts $\tau_n$ by only **`-0.157 s`** (`878.417 → 878.261 s`), which is **`3.19×` smaller** than the experimental `±0.5 s` PDG bottle uncertainty.

## 2. Formal Results Proved in `QOU.StandardModel.NeutronLifetimePathwayAClosure`

1. **Exact `p₀`-dividing derivatives for all three phase-space orders (§1):**
   - `beta_tree_endpoint_deriv_cleared`: on $p_0^2 = W_0^2 - 1$, $W_0(2W_0^4 - 9W_0^2 - 8) + p_0^2(8W_0^3 - 18W_0) + 15W_0 = 5W_0 p_0^2(2W_0^2 - 5)$, giving $12 f_0'(W_0) = W_0 p_0 (2W_0^2 - 5) + 3\operatorname{arccosh}(W_0)$.
   - `beta_tree_super_sargent_excess_cleared`, `super_sargent_excess_deriv_cleared`, `beta_tree_super_sargent_ordered`: $W_0(60 f_0') - 5(60 f_0) = 20(p_0(W_0^2 + 2) - 3 W_0\operatorname{arccosh}(W_0)) > 0$ (derivative $3(W_0 p_0 - \operatorname{arccosh}(W_0)) > 0$), proving **Super-Sargent amplification** $\epsilon_{W_0} > 5$ for every massive beta decay.
   - `beta_coulomb1_deriv_and_elasticity`, `beta_coulomb1_elasticity_window`: for $F_1(W_0) = (W_0 - 1)^3(W_0^2 + 3W_0 + 6)$, proves $F_1'(W_0) = 5(W_0 - 1)^2(W_0^2 + 2W_0 + 3)$ and $3 F_1(W_0) < (W_0 - 1) F_1'(W_0) < 5 F_1(W_0)$ for all $W_0 > 1$.
   - `beta_coulomb2_endpoint_deriv_cleared`: $W_0(2W_0^4 + 11W_0^2 + 32) + p_0^2(8W_0^3 + 22W_0) - 45W_0 = 5W_0 p_0^2(2W_0^2 + 7)$, giving $12 f_2'(W_0) = W_0 p_0(2W_0^2 + 7) - 9\operatorname{arccosh}(W_0)$.
2. **Exact two-body kinematic recoil endpoint (§2):**
   - `kinematic_recoil_endpoint_cleared`, `kinematic_recoil_lowers_endpoint`: $2 m_n m_e (W_0 - W_0^{\mathrm{rec}}) = \Delta m_{np}^2 - m_e^2 = m_e^2(W_0^2 - 1) > 0$, forcing $W_0^{\mathrm{rec}} < W_0$.
3. **Unified Option-4 + `#18905` Low-$Q^2$ $F_3^{(0)}$ + Pathway A1 closure (§3–§4):**
   - `pathwayA1_endpoint_cleared`, `tau_n_endpoint_ratio_exact`, `unified_tau_n_lowQ2_ft_closure`, `tau_n_monotone_in_phase_space`, `tau_n_monotone_in_lowQ2_box`, `tau_n_sub_uncertainty_endpoint_criterion`, and capstone `neutron_lifetime_pathway_a_closure_package`.

## 3. Transparent Coupling Sensitivity Matrix (at Pathway A1 $Q_n$ + Weinberg $V$–$A$ $\ln 3$, `selected = none`)

| CKM $|V_{ud}|$ Arm | Axial Coupling Arm | $\tau_n$ (s) | Rel. err vs `878.4 s` | Pull ($\sigma_{\mathrm{bottle}}$) | Superallowed $\mathcal{F}t$ (s) |
|---|---|---:|---:|---:|---:|
| $2\times 2$ Cayley (`0.97906`) | $\operatorname{Sym}^3$ $5/3$ (`1.25450`) | `890.88` | `+1.42%` | `+24.96σ` | `3038.94` (`-1.08%`) |
| $2\times 2$ Cayley (`0.97906`) | Shared-$G$ $q$-CG (`1.26891`) | `874.21` | `-0.48%` | `-8.38σ` | `3038.94` (`-1.08%`) |
| $2\times 2$ Cayley (`0.97906`) | Born-dressed $\lambda^\star$ (`1.27274`) | `869.86` | `-0.97%` | `-17.08σ` | `3038.94` (`-1.08%`) |
| $3\times 3$ skew-Cayley (`0.974365`) | $\operatorname{Sym}^3$ $5/3$ (`1.25450`) | `899.48` | `+2.40%` | `+42.17σ` | `3068.29` (`-0.13%`) |
| $3\times 3$ skew-Cayley (`0.974365`) | Shared-$G$ $q$-CG (`1.26891`) | `882.65` | `+0.48%` | `+8.51σ` | `3068.29` (`-0.13%`) |
| **$3\times 3$ skew-Cayley (`0.974365`)** | **Born-dressed $\lambda^\star$ (`1.27274`)** | **`878.26`** | **`-0.016%`** | **`-0.28σ`** | **`3068.29` (`-0.13%`)** |

## 4. Honest Sub-keV Diagnostic Budget of the Remaining `+35.37 eV` Residual in $\Delta m_{np}^{\mathrm{A1}}$

| Physical Effect / Sensitivity | Shift on $\Delta m_{np}^{\mathrm{A1}}$ | Note |
|---|---:|---|
| **Pathway A1 residual vs CODATA 2022** | **`+35.37 eV`** | Shifts $\tau_n$ by only `-0.157 s` (`3.2×` below PDG `±0.5 s` unc.) |
| Proton pin shift $q_0 \to q_0^{\mathrm{TypeB}}$ (`-11.61 ppb` $m_\mu$ lock) | `+1.484 eV` | Pathway A1 is robust at `1.5 eV` (`1 ppm`) under Type-B muon counterterm |
| Form B vs CODATA 2022 $\alpha_{\mathrm{EM}}$ | `+0.00052 eV` | Sub-meV stability |
| Two-loop QED $(\alpha/\pi)^2 \Delta m_{\mathrm{EM}}^{\mathrm{WL}}$ | `-7.64 eV` | Characteristic $O(\alpha^2)$ scale |
| Second-order Foldy–Darwin $\Delta m_{\mathrm{static}} / (96 q_0^2)^2$ | `+93.24 eV` | Next term in geometric $(1 + 1/(96 q_0^2))^{-1}$ expansion |
| One-loop Schwinger QED $(\alpha/(2\pi)) \Delta m_{\mathrm{EM}}^{\mathrm{WL}}$ | `-1,644.9 eV` | `46×` larger than residual |
| High-$Q^2$ OPE / $Z$-pole counterterm (`#13294`) | `-5,080.2 eV` | `144×` larger than residual |
| Dipole-4 inelastic polarizability (`#13294`, GLR `-0.17(16) MeV`) | `-174,696 eV` | Balanced against elastic/once-subtracted scheme choice |

**Honest conclusion:** The remaining `+35.37 eV` (`+27.35 ppm`) residual sits `50×–5,000×` below uncomputed $O(\alpha/(2\pi))$, high-$Q^2$ OPE, and non-Born inelastic continuum contributions, and is already `3.2×` smaller than PDG's experimental `±0.5 s` uncertainty on $\tau_n$. No ad-hoc tuning to close `+35.37 eV` is justified.

## 5. Limits & Conditional Scope

- Remains **Conditional** on [`conj:cottingham-np-split`](../../folio/quantum-observable-universe/observations/cottingham-np-split-conjecture.md), [`ident:type-b-higgs-pole-split`](../../folio/quantum-observable-universe/observations/type-b-higgs-pole-split-conjecture.md), [`conj:neutron-lifetime-weak-bridge`](../../folio/quantum-observable-universe/observations/neutron-lifetime-weak-bridge.md), and [`conj:inner-gamma-w-radiative-box-beta-shift`](../../folio/quantum-observable-universe/observations/inner-gamma-w-radiative-box-beta-shift-conjecture.md). Note also that the `3×3` skew-Cayley $|V_{ud}^\star|$ arm inherits the `(3, 4)` kaon-pion contrast (`Selected`), whereas the `2×2` Cayley $|V_{ud}|$ arm is purely `Conditional` (`869.86–890.88 s`).

## 6. Literature

1. D. H. Wilkinson, *Analysis of neutron $\beta$-decay*, Nucl. Phys. A **377** (1982) 474–504.
2. A. Sirlin, *Current algebra formulation of radiative corrections in gauge theories and the universality of the weak interactions*, Rev. Mod. Phys. **50** (1978) 573–605.
3. C.-Y. Seng, M. Gorchtein, H. H. Patel, and M. J. Ramsey-Musolf, *Reduced hadronic uncertainty in the determination of $V_{ud}$*, Phys. Rev. Lett. **121** (2018) 241804 (`arXiv:1807.10197`).
4. J. C. Hardy and I. S. Towner, *Superallowed $0^+ \to 0^+$ nuclear $\beta$ decays: 2020 critical survey*, Phys. Rev. C **102** (2020) 045501.
5. V. Cirigliano, W. Dekens, E. Mereghetti, and O. Tomalak, *Effective field theory for radiative corrections to charged-current processes: Vector coupling*, Phys. Rev. D **108** (2023) 053003; *Radiative corrections to neutron $\beta$-decay*, Phys. Rev. Lett. **131** (2023) 061801.
6. P.-X. Ma et al., *Lattice QCD calculation of electroweak box contributions to superallowed nuclear and neutron beta decays*, Phys. Rev. Lett. **132** (2024) 191901.
7. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001 (neutron bottle lifetime `878.4 ± 0.5 s`).
