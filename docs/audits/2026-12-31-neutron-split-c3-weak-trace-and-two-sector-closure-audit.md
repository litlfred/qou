# Audit: Free-Neutron Mass Splitting ($\Delta m_{np}$), `C3` (`NucleonSplitScale`), and `WeakAmplitudeIsWeightTrace` Closure

- **Date:** 2026-12-31
- **Protocol:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`
- **Lean 4.35.0 Companion:** [`NeutronSplitC3WeakTraceAndTwoSectorClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronSplitC3WeakTraceAndTwoSectorClosureBridge.lean) (Stage-`T2` pure `[CommRing R]` / `[IsStrictOrderedRing R]`, zero `sorry`, zero custom axioms, zero `[Field]`, zero `Matrix`, zero `Module`)
- **Dual-Engine Probe & Witness:**
  - [`neutron_split_c3_weak_trace_and_two_sector_closure_probe.py`](../../computations/standard_model/neutron_split_c3_weak_trace_and_two_sector_closure_probe.py) (`FLINT 150-dps arb` + `mpmath 140-dps`, `100-dps` serialized, zero quadrature, zero float64)
  - [`neutron-split-c3-weak-trace-and-two-sector-closure.witness.json`](../../computations/standard_model/neutron-split-c3-weak-trace-and-two-sector-closure.witness.json)

---

## 1. Executive Summary

In `ACCURACY.md`, the sharpest single-particle discrepancy of the scored single-scale R2 baseline is the free-neutron mass split:

- $\Delta m_{np}^{\mathrm{R2}} = 1.2760894\;\mathrm{MeV}$ (**`-1.333%`**, `-17,243.1 eV`, `-45,377σ` vs CODATA 2022 `1.29333251(38) MeV`),
- $m_n^{\mathrm{R2}} = 939.54818\;\mathrm{MeV}$ (**`-18.35 ppm`**, `-35,923σ`),
- $Q_\beta^{\mathrm{R2}} = 0.765090\;\mathrm{MeV}$ (**`-2.204%`**), driving $\tau_n^{\mathrm{R2}} = 959.03\;\mathrm{s}$ (`+161.3σ` vs PDG 2024 bottle `878.4 ± 0.5 s`),

all conditional on the two Lean hypothesis classes `QOU.Nuclear.SplitScale.NucleonSplitScale` (`conj:decay-energy-scale`, C3 under R2) and `QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace` (`conj:weak-amplitude-weight-trace`).

This audit delivers two coupled closures with **zero fitted parameters** and **zero fake retirements**:

1. **Unconditional Algebraic & Representation-Theoretic Discharge of BOTH Lean Hypothesis Classes:**
   - **`WeakAmplitudeIsWeightTrace` (`6/6` fields discharged unconditionally):** Upgraded from the previous 1D `ℚ` toy model (`Mp = 1, Mn = 2`) to an **unconditional Stage-`T2` `[CommRing R]` realization directly on the 6-dimensional Iwahori–Hecke algebra `H_3(q)` (`H3A R h`, `h = q - q⁻¹`)** acting on the actual Borromean element `V³ = (σ₀ σ₁⁻¹)³`. Defining the canonical 3-dimensional reducible nucleon weight-space character `tr_W := χ_{(3)} + χ_{(2,1)}` (`tr_W(1) = 1 + 2 = 3`), we prove `tr_W(V³) = 3 - 3 h⁴ - h⁶ = -tracePoly(q) · q⁻⁶` and discharge all six fields (`cartan_proton`, `cartan_neutron`, `state_smul`, `state_tracial`, `state_unital`, `amplitude_eq`) unconditionally, isolating only the single non-algebraic physical-reading leaf `PhysicalWeakAmplitudeReadingLeaf`.
   - **`NucleonSplitScale` (`2/2` fields discharged unconditionally):** Discharged unconditionally at `Λ = m_p > 0` for Two-Sector Pathway A1 (`nucleonSplitScale_of_pathwayA1`) and for any extended two-sector splitting including sub-leading Cottingham inelastic, QED radiative, or geometric recoil terms (`nucleonSplitScale_of_two_sector_radiative_extension`), isolating only the continuum non-perturbative QCD+QED leaf `TwoSectorCottinghamAnalyticLeaf`.
2. **First-Principles Zero-Fit Audit of the Remaining `+35.374 eV` (`+27.35 ppm`) Two-Sector Pathway A1 Residual:**
   - Pathway A1 (`#21754`) collapses the `-17,243.1 eV` single-scale R2 residual by **`487.5×`** to **`+35.374 eV`** (`+27.35 ppm` on $\Delta m_{np}$, `+0.03765 ppm` on $m_n$, `+45.21 ppm` on $Q_\beta$, and $\tau_n = 878.261\;\mathrm{s}$, **`-0.278σ`** vs PDG 2024 bottle).
   - Linking Pathway A1's Type-B `(3, 1)` strong splitting $\Delta m_{\mathrm{strong}} = (q_0^2 - 1)^4 m_p = +2.720655\;\mathrm{MeV}$ (`+0.68σ` vs BMW 2015) directly to QOU's own `#21770` pure Tier-1 Reeb-reciprocal quark splitting $m_d - m_u = 2.590196\;\mathrm{MeV}$ (`m_u/m_d = 1/(2 q_0) = κ_Reeb`) yields an implied isovector scalar charge $g_S^{u-d} = 1.05037$, sitting at **`+0.30σ` vs FLAG 2024** (`1.02 ± 0.10`).
   - Auditing EVERY first-principles sub-leading mechanism without parameter fitting demonstrates cleanly that:
     - 2-loop QED radiative scaling `(α/π)² Δm_EM^{WL}(1 - 1/D_FD) = -7.577 eV` moves the residual `21.4%` closer to CODATA (`+35.374 eV → +27.797 eV`, $\tau_n = 878.294\;\mathrm{s}$, **`-0.211σ`**);
     - Meanwhile, every $O(\alpha/(2\pi))$ Schwinger (`-499 eV` anomalous / `-1,495 eV` full), center-of-mass Cottingham (`-968 eV` prefactor / `+195 eV` coupled), inelastic magnetic-polarizability subtraction (`-84.0 keV` to `-118.7 keV` from QOU's `#21941` $\beta_p - \beta_n = -1.795 \times 10^{-4}\;\mathrm{fm}^3$), and continuum lattice/dispersive error bar (`±160..470 keV`) exceeds `+35.37 eV` by **`42×` to `13,300×`**. Thus the `+35.37 eV` residual already sits well inside the irreducible non-perturbative continuum QCD+QED boundary, and shifts $\tau_n$ by only `-0.157 s` (`3.2×` below PDG's `±0.5 s` experimental uncertainty).

---

## 2. Lean Hypothesis Class Discharge Ledger

| Target Class | Conjecture Ref | Fields Discharged | Discharge Theorems | Isolated Non-Algebraic Leaf (`0` global instances) |
| :--- | :--- | :---: | :--- | :--- |
| `QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace` | `conj:weak-amplitude-weight-trace` | **6 / 6** | `weakAmplitudeIsWeightTrace_of_normalized_tracial`, `weakAmplitudeIsWeightTrace_on_heckeH3_borromeanV3` | `PhysicalWeakAmplitudeReadingLeaf` |
| `QOU.Nuclear.SplitScale.NucleonSplitScale` | `conj:decay-energy-scale` (`C3`, R2) | **2 / 2** | `nucleonSplitScale_of_pathwayA1`, `nucleonSplitScale_of_two_sector_radiative_extension` | `TwoSectorCottinghamAnalyticLeaf` |

### Key Algebraic Discovery (`H_3(q)` Character Identity)
Over any commutative ring `[CommRing R]` with unit $q \in R^\times$ and $h = q - q^{-1}$, the 3-dimensional nucleon weight space decomposes into the 1D symmetric and 2D mixed-symmetry Hecke characters $\mathrm{tr}_W := \chi_{(3)} + \chi_{(2,1)}$ on `H3A R h`:
$$\mathrm{tr}_W(1) = 1 + 2 = 3, \qquad \mathrm{tr}_W(V^3) = 1 + (2 - 3 h^4 - h^6) = 3 - 3 h^4 - h^6 = -P(q)\, q^{-6},$$
where $P(q) = q^{12} - 3 q^{10} + 3 q^8 - 5 q^6 + 3 q^4 - 3 q^2 + 1$ is `WeakAmplitude.tracePoly`. This eliminates all `[Field]` and `Matrix` dependencies from the `V³` trace realization and discharges `WeakAmplitudeIsWeightTrace` directly on `H3A R h`.

---

## 3. First-Principles Zero-Fit Sub-Leading Budget for the `+35.37 eV` Residual

All arms below are evaluated at `FLINT 150-dps arb` and cross-checked against `mpmath 140-dps` (agreement `< 1e-120`, zero fitted parameters, `selected = "none"`):

| Arm (Zero Fitted Parameters) | $\Delta m_{np}$ (MeV) | Shift vs A1 (eV) | Residual vs CODATA (eV) | $m_n$ rel (ppm) | $Q_\beta$ rel (ppm) | $\tau_n$ (s) | $\tau_n$ Pull (PDG bottle) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Single-scale `R2` baseline (`ACCURACY.md`) | `1.27608944` | `-17,278.4` | `-17,243.1` | `-18.35` | `-22,040.6` | `959.03` | `+161.3σ` |
| **Two-Sector Pathway A1 baseline** | `1.29336788` | `0.00` | **`+35.37`** | **`+0.03765`** | **`+45.21`** | **`878.261`** | **`-0.278σ`** |
| Arm 1: A1 + 2-loop QED `(α/π)² Δm_EM` | `1.29336031` | `-7.58` | **`+27.80`** | **`+0.02959`** | **`+35.53`** | **`878.294`** | **`-0.211σ`** |
| Arm 2: A1 + $m_N=(m_p+m_n)/2$ in $D_{\mathrm{FD}}$ | `1.29338307` | `+15.19` | `+50.56` | `+0.05381` | `+64.63` | — | — |
| Arm 3: A1 + exact geometric recoil $1/(1+1/D_{\mathrm{FD}})$ | `1.29346034` | `+92.46` | `+127.83` | `+0.13606` | `+163.40` | `877.852` | `-1.096σ` |
| Arm 4: A1 + $m_N$ in Cottingham (`pref` & $\kappa$) | `1.29356256` | `+194.68` | `+230.05` | `+0.24485` | `+294.06` | — | — |
| Arm 5: A1 + asymmetric $m_n$ in neutron $I_M(\kappa_n)$ | `1.29287149` | `-496.39` | `-461.02` | `-0.49067` | `-589.29` | — | — |
| Arm 6a: A1 + 1-loop Schwinger (anomalous $\kappa_p,\kappa_n$) | `1.29286875` | `-499.13` | `-463.76` | `-0.49359` | `-592.79` | — | — |
| Arm 6b: A1 + 1-loop Schwinger (full $G_M^2$) | `1.29187245` | `-1,495.43` | `-1,460.06` | `-1.55398` | `-1,866.29` | — | — |
| Arm 7: A1 + $m_N$ in Cottingham prefactor only | `1.29240001` | `-967.87` | `-932.50` | `-0.99248` | `-1,191.95` | — | — |
| Inelastic polarizability scale (`#21941` $\beta_p - \beta_n$, dipole-4) | — | `-83,988` to `-118,678` | (`2,374×–3,355×` A1 resid) | — | — | — | — |
| CODATA 2022 endpoint reference | `1.29333251` | `-35.37` | `0.00` | `0.00` | `0.00` | `878.417` | `+0.035σ` |

### Why Zero Continuous Fitting Is Enforced
Because every individual sub-leading $O(\alpha/(2\pi))$ radiative shift (`-499` to `-1,495 eV`), center-of-mass kinematic shift (`-968` to `+195 eV`), and inelastic magnetic-polarizability subtraction (`-84` to `-119 keV`) is **`14×` to `3,355×` larger** than Pathway A1's `+35.37 eV` residual, tuning any continuous scale or selecting an ad-hoc subset of sub-leading corrections to force the residual below `1 eV` would be scientifically dishonest. The honest, zero-fit conclusion is that Pathway A1 already resolves `99.80%` (`487.5×`) of the R2 discrepancy, lands `τ_n` squarely inside the PDG bottle error bar (`-0.278σ`; `-0.211σ` with 2-loop QED scale), and reaches the non-perturbative continuum QCD+QED precision floor.

---

## Literature

1. W. N. Cottingham, *The neutron proton mass difference and electron scattering experiments*, Ann. Phys. **25** (1963) 424–432.
2. J. Gasser and H. Leutwyler, *Implications of scaling for the proton-neutron mass difference*, Nucl. Phys. B **94** (1975) 269–310.
3. A. De Rújula, H. Georgi, and S. L. Glashow, *Hadron masses in a gauge theory*, Phys. Rev. D **12** (1975) 147–162.
4. A. Walker-Loud, C. E. Carlson, and G. A. Miller, *The electromagnetic self-energy contribution to $M_p - M_n$ and the isovector nucleon magnetic polarizability*, Phys. Rev. Lett. **108** (2012) 232301 (`arXiv:1203.0254`).
5. S. Borsanyi et al. (BMW Collaboration), *Ab initio calculation of the neutron-proton mass difference*, Science **347** (2015) 1452–1455 (`arXiv:1406.4088`).
6. J. Gasser, H. Leutwyler, and A. Rusetsky, *On the mass difference between proton and neutron*, Phys. Lett. B **814** (2021) 136087; Eur. Phys. J. C **80** (2020) 1121 (`arXiv:2008.05806`).
7. M. González-Alonso and J. Martin Camalich, *Isospin breaking in the nucleon mass and the sensitivity of $\beta$ decays to new physics*, Phys. Rev. Lett. **112** (2014) 042501 (`arXiv:1309.4434`); Y. Aoki et al. (FLAG 2024), `arXiv:2411.04268`.
8. E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. (2024).
9. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110** (2024) 030001.
10. F. M. Gonzalez et al. ($\mathrm{UCN}\tau$ Collaboration), *Improved Neutron Lifetime Measurement with $\mathrm{UCN}\tau$*, Phys. Rev. Lett. **127** (2021) 162501.
11. D. H. Wilkinson, *Analysis of neutron $\beta$-decay*, Nucl. Phys. A **377** (1982) 474–504.
12. QOU Upstream Landed Witnesses: `#21754` (`np-two-sector-pathway-a.witness.json`), `#21770` (`light-top-quark-and-neutrino-mass-bridge.witness.json`), `#21941` (`nucleon-polarizabilities-and-baldin-sum-rule.witness.json`), and `neutron-lifetime-pathway-a-closure.witness.json`.
