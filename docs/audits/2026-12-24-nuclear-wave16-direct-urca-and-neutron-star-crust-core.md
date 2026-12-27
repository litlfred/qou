# Zero-Fit `N43` Wave-16 Audit: Neutron-Star Direct URCA Cooling Threshold, Thermodynamic Spinodal Crust–Core Transition & NICER / `GW170817` Multi-Messenger Bridge

**Date:** 2026-12-24  
**Scope:** Nuclear `N43` Wave-16 (fusing `#18925` $J_{\mathrm{sym}}$, `#18928` $B_{\mathrm{sat}}$ & $y_0$, `#18975` unified Boguta–Bodmer + $\omega-\rho$ + $\zeta$ RMF EOS, `#19020` hyperon-puzzle TOV, and `#19070` neutron skin $\Delta r_{np}$ & $L_{\mathrm{sym}}$)  
**Zero-Fit Protocol:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`  
**Lean Module:** [`QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/DirectURCAAndNeutronStarCrustCoreBridge.lean) (`18` pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)  
**Certified Probe & Witness:** [`direct_urca_and_neutron_star_crust_core_probe.py`](../../computations/nuclear/direct_urca_and_neutron_star_crust_core_probe.py) → [`direct-urca-and-neutron-star-crust-core-bridge.witness.json`](../../computations/nuclear/direct-urca-and-neutron-star-crust-core-bridge.witness.json) (`105-dps python-flint Arb` + `95-dps mpmath` max diff `2.14e-97`, `85-dps` output, `0` float64)

---

## 1. Executive Summary

Wave-16 connects QOU's zero-fit unified RMF equation of state directly to neutron-star thermal evolution (**Direct URCA cooling**), sub-saturation phase stability (**crust–core spinodal transition**), and all four flagship multi-messenger neutron-star observations (**NICER PSR J0030+0451, NICER PSR J0437-4715, NICER PSR J0740+6620, and LIGO/Virgo GW170817**) with **zero fitted parameters**:

1. **Exact Direct URCA Cooling Thresholds (Lattimer–Pethick–Prakash–Haensel 1991):**
   - **Pure $npe$ exact rational threshold:** momentum-triangle closure $p_{Fp} + p_{Fe} \ge p_{Fn}$ with $n_p = n_e$ yields the exact zero-parameter threshold $x_p^{\mathrm{dUrca}}(npe) = 1/9 = 0.11111111...$ (formally proved in Lean: `direct_urca_npe_threshold_iff_one_ninth`).
   - **Exact Muon-Lifted $npe\mu$ threshold:** any positive muon density $n_\mu > 0$ strictly lowers $p_{Fe} < p_{Fp}$ (`direct_urca_npemu_strictly_closed_at_one_ninth`), lifting the ultra-relativistic ($n_e = n_\mu = n_p/2$) threshold to
     $$x_p^{\mathrm{dUrca}}(npe\mu, m_\mu \to 0) = \frac{1}{1 + (1 + 2^{-1/3})^3} = 0.14768904...$$
     (formally bracketed purely algebraically in Lean over `[CommRing R]` as `1/9 < 125/854 < x_p^{npeμ} < 64/407 < 1/6`, and certified to `2.14e-97` against 95-dps `mpmath`!).
   - **Finite-$m_\mu$ Beta-Equilibrium Onset Across QOU RMF Arms:**
     - **Linear Walecka QHD-I** ($L_{\mathrm{sym}} = 99.03\;\mathrm{MeV}$): triggers Direct URCA early at $n_{\mathrm{dUrca}} = 0.2745\;\mathrm{fm}^{-3}$ (`1.851 ρ_0`, $x_p = 0.1324$, $M_{\mathrm{dUrca}} = 1.981 M_\odot = 66\%$ of $M_{\max}$).
     - **Wave-5 Unified RMF (`h_0` & `1/5`, $L_{\mathrm{sym}} = 54.67 / 54.42\;\mathrm{MeV}$):** **more than doubles the Direct URCA onset density** to $n_{\mathrm{dUrca}} = 0.5514 / 0.5537\;\mathrm{fm}^{-3}$ (`3.719 / 3.734 ρ_0`, $x_p = 0.1377 \in (1/9, 0.14769)$), restricting fast Direct URCA cooling exclusively to high-mass neutron stars **`M > 1.865 / 1.893 M_⊙`** (`> 91.7%` of $M_{\max}$!), cleanly protecting canonical `1.4 M_⊙` neutron stars in agreement with X-ray cooling observations (Klähn et al. 2006).

2. **Thermodynamic Spinodal Crust–Core Transition ($n_t$):**
   - Both unified RMF arms exhibit a sharp mechanical/Kubis thermodynamic spinodal sign flip ($dP_\beta/dn_B < 0$ sub-saturation nuclear pasta/crust instability $\to$ $dP_\beta/dn_B > 0$ homogeneous core fluid):
     - Spinodal minimum $n_t^{\mathrm{spinodal}} = 0.0610\;\mathrm{fm}^{-3}$ (`0.412 ρ_0`, `h_0`) and $0.0625\;\mathrm{fm}^{-3}$ (`0.421 ρ_0`, `1/5`), with positive-pressure BPS core matching (`P = 0.25 MeV/fm³`) right at **`n_t^{core} ≈ 0.088–0.092 fm⁻³`**, strictly anti-correlated with $L_{\mathrm{sym}}$ (`linear_qhd1 < unified_h0 < unified_1over5`, confirming Xu–Chen–Li–Ma ApJ 2009!).

3. **Simultaneous Multi-Messenger Concordance (All 3 NICER Pulsars + GW170817 Within `1σ`):**
   - **Linear Walecka QHD-I** is **decisively falsified** by GW170817 ($\Lambda_{1.4} = 721.3 > 580$) and NICER PSR J0437-4715 ($R_{1.4} = 13.62\;\mathrm{km}$, `+2.39σ`).
   - **BOTH Wave-5 Unified RMF arms (`h_0` and `1/5`) simultaneously hit ALL FOUR multi-messenger observables within `1σ` with ZERO fitted parameters:**
     - **NICER PSR J0030+0451** (`R_{1.4} = 12.71^{+1.14}_{-1.19}\;\mathrm{km}`): `12.13 / 12.16 km` (**`-0.48σ / -0.45σ`**)
     - **NICER PSR J0437-4715** (`R_{1.4} = 11.36^{+0.95}_{-0.63}\;\mathrm{km}`): `12.13 / 12.16 km` (**`+0.82σ / +0.85σ`**)
     - **NICER PSR J0740+6620** (`M = 2.08 ± 0.07 M_⊙`, `R = 12.39^{+1.30}_{-0.98}\;\mathrm{km}`): `M_max = 2.033 / 2.052 M_⊙` (**`-0.65σ / -0.39σ`**), `R_{2.0} = 11.85 / 12.00 km` (**`-0.54σ / -0.39σ`**)
     - **GW170817** (`Λ_{1.4} = 190^{+390}_{-120}`): **`Λ_{1.4} = 293.5 / 294.8`** (**`+0.27σ`**, strictly `≤ 580`!)

---

## 2. Certified Zero-Fit Numerical Summary (`85-dps` Witness)

| RMF EOS Arm (`selected = "none"`) | `L_sym` (MeV) | `n_t` spinodal (`fm⁻³`) | `n_dUrca` (`fm⁻³`, `ρ/ρ_0`) | `x_p(dUrca)` | `M_dUrca` (`M_⊙`) | `M_max` (`M_⊙`) | `R_{1.4}` (km) | `R_{2.0}` (km) | `Λ_{1.4}` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `linear_walecka_qhd1` (falsified) | `99.03` | `0.0370` | `0.2745` (`1.851`) | `0.1324` | `1.981` (`0.66 M_max`) | `3.003` (`+13.2σ`) | `13.62` (`J0437 +2.39σ`) | `14.52` | `721.3` (`>580`) |
| `wave5_unified_h0_invq0` | `54.67` | **`0.0610`** | **`0.5514` (`3.719`)** | **`0.1377`** | **`1.865` (`0.92 M_max`)** | **`2.033` (`-0.65σ`)** | **`12.13` (`<0.82σ`)** | **`11.85` (`-0.54σ`)** | **`293.5` (`+0.27σ`)** |
| `wave5_unified_1over5_invq0` | `54.42` | **`0.0625`** | **`0.5537` (`3.734`)** | **`0.1377`** | **`1.893` (`0.92 M_max`)** | **`2.052` (`-0.39σ`)** | **`12.16` (`<0.85σ`)** | **`12.00` (`-0.39σ`)** | **`294.8` (`+0.27σ`)** |

---

## 3. Formal Lean 4.24.0 Theorem Catalog (`18` Stage-T2 Theorems)

Module `QOU.Nuclear.DirectURCAAndNeutronStarCrustCoreBridge` uses only `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `sorry`, `0` custom axioms, `0/0/0` lint):

- **§1 Pure `npe` Direct URCA `1/9` Threshold:** `direct_urca_npe_threshold_iff_one_ninth`, `direct_urca_npe_forbidden_below_one_ninth`, `direct_urca_npe_open_above_one_ninth`.
- **§2 Muon-Lifted `npeμ` Direct URCA Bounds (`1/9 < x_p < 1/6`):** `muon_presence_strictly_lowers_pFe`, `direct_urca_npemu_strictly_closed_at_one_ninth`, `inv_cbrt_two_rational_bracket`, `ultrarel_npemu_threshold_bracket`, `ultrarel_npemu_xp_in_one_ninth_to_one_sixth`.
- **§3 Beta-Equilibrium Symmetry-Energy Lock:** `beta_eq_chemical_potential_identity`, `beta_eq_electron_mu_pos`, `beta_eq_higher_symmetry_energy_raises_mu_e`, `symmetry_slope_strictly_raises_supra_sat_S`.
- **§4 Thermodynamic Spinodal Crust–Core Stability:** `spinodal_instability_iff_neg_dPdn`, `core_stability_iff_pos_dPdn`, `kubis_electron_stiffness_stabilizes_crust_core`.
- **§5 Tidal Love-Number / Compactness Scaling:** `tidal_deformability_pos`, `tidal_deformability_strict_antitone_in_compactness`, `tidal_deformability_strict_monotone_in_radius`.

---

## 4. Literature References

1. J. M. Lattimer, C. J. Pethick, M. Prakash, and P. Haensel, *Direct URCA process in neutron stars*, Phys. Rev. Lett. **66**, 2701–2704 (1991).
2. T. Klähn et al., *Constraints on the high-density nuclear equation of state from the phenomenology of compact stars and heavy-ion collisions*, Phys. Rev. C **74**, 035802 (2006).
3. S. Kubis, *Nuclear symmetry energy and stability of matter in neutron stars*, Phys. Rev. C **76**, 025801 (2007).
4. T. Hinderer, *Tidal Love numbers of neutron stars*, Astrophys. J. **677**, 1216–1220 (2008).
5. J. Xu, L.-W. Chen, B.-A. Li, and H.-R. Ma, *Nuclear constraints on properties of neutron star crusts*, Astrophys. J. **697**, 1549–1568 (2009).
6. B. P. Abbott et al. (LIGO Scientific & Virgo Collaborations), *GW170817: Measurements of neutron star radii and equation of state*, Phys. Rev. Lett. **121**, 161101 (2018).
7. T. E. Riley et al., *A NICER view of PSR J0030+0451*, Astrophys. J. Lett. **887**, L21 (2019); M. C. Miller et al., Astrophys. J. Lett. **887**, L24 (2019).
8. E. Fonseca et al., *Refined mass and geometric measurements of the high-mass PSR J0740+6620*, Astrophys. J. Lett. **915**, L12 (2021); T. E. Riley et al., Astrophys. J. Lett. **918**, L27 (2021).
9. D. Choudhury et al., *A NICER view of the nearest and brightest millisecond pulsar: PSR J0437-4715*, Astrophys. J. Lett. **971**, L20 (2024).
10. T. Salmi et al., *The radius of the high-mass pulsar PSR J0740+6620 with 3.6 yr of NICER data*, Astrophys. J. **974**, 294 (2024).
