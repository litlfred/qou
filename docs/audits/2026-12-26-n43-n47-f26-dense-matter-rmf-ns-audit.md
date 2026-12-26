# Wave 4 Audit: Non-Circular `N43 + N47 + F26` Dense-Matter RMF Equation of State, Nuclear Incompressibility `(K_0, J, L)`, Causal Sound Speed `c_s² < 1`, & Dimensionless `∂/∂G_N = 0` Neutron-Star Bridge

**Date:** 2026-12-26  
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/N43N47F26DenseMatterRmfAndNeutronStarBridge.lean` (`QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge`, 12 pure Stage-`T2` theorems, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 grind`, `0` global instances, `lean-best-practices-lint`: `0/0/0`)  
**Witness Probe:** `computations/nuclear/n43_n47_f26_dense_matter_rmf_ns_probe.py`  
**Witness Artifact:** `computations/nuclear/n43-n47-f26-dense-matter-rmf-ns.witness.json` (`115`-dps `python-flint` `arb` vs `105`-dps `mpmath` inside `with mp.workdps(105):`, `85`-dps serialized output, `20/20` exact `SymPy` Stage-`T2` identities, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `0` measurement-based pass/fail gates, `100% G_N`-free dimensionless TOV solver)

---

## 1. Executive Summary & Honest Discipline (`fake_retirements = 0`)

This Wave 4 bridge unifies QOU's zero-fit nuclear-matter saturation (`N43 + N47`) with relativistic neutron-star structure (`F26`) without introducing ANY fitted parameters, ANY circularity, or ANY gravitational-constant `G_N` / solar-mass `M_sun` inputs inside the TOV or Hinderer tidal equations:

1. **Exact Cleared QHD-I RMF Saturation, Hugenholtz–Van Hove Theorem, & `N47` FCC Touching-Bag Lock (`Theorems 1–2`):**
   - Proves over arbitrary `[CommRing R]` the Euler identity `P + ε = ρ (E_F^* + C_ω^2 ρ)` (exact cancellation of scalar energy `ε_s`), the Dirac scalar gap identity `2 ε_s = (M_N - M^*) ρ_s`, Hugenholtz–Van Hove saturation (`P = 0 → ε = ρ (M_N - a_vol)`), Dirac spin–orbit amplification `W_SO^2 - (U_S + V_0)^2 = 4 (M_N - M^*) V_0 > 0`, `N43` cubic scale-invariant spin–orbit monotonicity, and `N47` FCC touching-bag geometry (`729 n_FCC^2 λ_π^6 = 128`, `81 k_F^6 λ_π^6 = 32 π^4`, anchoring `n_FCC = 0.148273 fm^-3`, `+0.08σ` vs PREX-2 implied `0.1480 ± 0.0036 fm^-3`).
2. **Unconditional Global Sub-Luminal Causality `0 < c_s² < 1` & Zel'dovich Asymptotics (`Theorem 3`):**
   - Proves exact `ω` and `ρ` vector cancellation in BOTH `ε - P = (ε_kin - P_kin) + 2 ε_s` and `dε - dP = (dε_kin - dP_kin) + 2 dε_s`, certifying `0 < P < ε` and `0 < c_s^2 = dP/dε < 1` at arbitrarily high density, with smooth approach `P / ε → 1⁻` as `ω`-repulsion dominates (never violating causality!).
3. **Exact Cleared Nuclear Incompressibility `K_0` & Symmetry Energy `(J, L)` Bridge + Linear-`ρ` No-Go (`Theorems 4–6`):**
   - Proves `E_F^* K_0 = 3 k_F^2 + 9 ρ_0 E_F^* C_ω^2 + 9 ρ_0 M^* (dM^*/dρ)`, `dM^*/dρ < 0`, strict scalar-attractive softening `K_0 < K_0^{fixed M*}`, and Boguta–Bodmer curvature sensitivity (showing algebraically why lowering `K_0` from linear QHD-I's `573 MeV` to ISGMR `~240 MeV` requires raising `M^*/M_N` to reduce `C_ω^2`).
   - Proves `24 E_F^* J = 4 k_F^2 + 3 E_F^* C_ρ^2 ρ_0`, `L = L_kin + 3 J_ρ`, `L - 3 J = L_kin - 3 J_kin`, strict relativistic stiffening `J_kin < L_kin < L`, and the **honest linear-`ρ` no-go bound**: for ANY `C_ρ^2 ≥ 0`, `L ≥ L_kin` and `L_2 - L_1 = 3 (J_2 - J_1)` (softening `L` below `L_kin` requires nonlinear `ω–ρ` mixing `Λ_v` or density-dependent `g_ρ(ρ)`).
4. **Exact `F26` `∂/∂G_N = 0` Dimensionless Chandrasekhar TOV & Tidal Deformability Bridge (`Theorems 7–9`):**
   - Defines nucleon Chandrasekhar units `M_Ch^2 G_N^3 M_N^4 = 1`, `R_Ch = G_N M_Ch` (`ħ = c = 1`) and proves `R_Ch^3 M_N^4 = M_Ch` identically, cancelling EVERY factor of `G_N` and `M_N` from compactness `C = G_N M / R = M̃ / R̃`, the mass ODE `d m̃ / d r̃ = 4 π r̃^2 ε̃`, the relativistic TOV pressure ODE, and Hinderer's tidal deformability `Λ = (2/3) k_2 C^{-5}` (`∂C/∂G_N = 0`, `∂Λ/∂G_N = 0`).
   - Proves the exact cleared **Buchdahl tidal lower bound**: `9 C < 4 → 19683 k_2 < 512 Λ` (`Λ > 38.44 k_2`), and proves the entire dimensionless RMF EOS `(ε̃, P̃)` depends solely on `(c_σ^2, c_ω^2, c_ρ^2) = (C_σ^2 M_N^2, C_ω^2 M_N^2, C_ρ^2 M_N^2)`.
5. **Honest High-Density Softening & `§3b-cond` Operational Premise (`Theorems 10–12`, `fake_retirements = 0`):**
   - Proves Euler softening `(P_pure + ε_pure) - (P_mix + ε_mix) = ρ_B (μ_pure - μ_mix) > 0` for hyperons / deconfined quarks above threshold.
   - Explicitly isolates three open physical premises in zero-instance `DenseMatterRmfAndNsPremise`:
     1. Two-body vs nonlinear `σ³–σ⁴` / touching-bag QMC scalar polarizability & `ω–ρ` isovector mixing;
     2. High-density core composition (`ρ > 2–3 n_0`: hyperons, `Δ`-isobars, quark deconfinement);
     3. `F26` conversion from dimensionless `M_max / M_Ch` to solar masses `M_sun` (pending `conj:gravitational-coupling-fefferman`).

---

## 2. Certified Zero-Fit 4-Arm Scorecard (`115/105/85-dps`, `selected = "none"`, `G_N`-Free)

At QOU's zero-fit `N47` FCC saturation anchor (`n_FCC = 0.14827287 fm^-3`, `B_sat^QOU = 16.62488 MeV`, `J_sym^QOU = 29.29214 MeV`, `FLINT(115)` vs `mpmath(105)` max relative diff `5.76e-104`, HVH/Euler residual `7.80e-106`, two-`G` invariance diff `0.0`):

| Zero-Fit RMF Arm (`selected = "none"`) | `M^*/M_N` | `K_0` (MeV) | `J` (MeV) | `L` (MeV) | `c_s^2(12 n_0)` | `M_max / M_Ch` (`G_N`-free) | `C_max` (`< 4/9`) | `Λ(0.75 M_Ch)` (`G_N`-free) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `walecka_qhd1_qou_rho` | `0.534101` | `573.09` | `29.29` | `99.03` | `0.91829` | `1.63097` | `0.3161` | `1771.83` |
| `exp_nonlinear_qou_rho` | `0.800652` | `273.78` | `29.29` | `79.16` | `0.73275` | `1.11615` | `0.2721` | `643.15` |
| `qmc_bag_qou_rho` | `0.804064` | `287.59` | `29.29` | `78.94` | `0.71831` | `1.13072` | `0.2728` | `708.67` |
| `zm1_nonlinear_qou_rho` | `0.848801` | `229.21` | `29.29` | `77.58` | `0.60605` | `0.99214` | `0.2555` | `484.04` |

---

## 3. Theorem Inventory (`QOU.Nuclear.N43N47F26DenseMatterRmfAndNeutronStarBridge`)

1. `qhd1_hvh_saturation_and_dirac_gap_cleared` — Cleared `[CommRing R]` QHD-I Euler identity, Dirac scalar gap energy, Hugenholtz–Van Hove saturation, and spin–orbit sum `W_SO`.
2. `qhd1_dirac_effective_mass_bounds_and_spin_orbit_lock` — Dirac potential ordering `U_S < 0 < V_0`, `W_SO^2 - (U_S + V_0)^2 = 4(M_N - M^*) V_0 > 0`, `N43` cubic spin–orbit monotonicity, and `N47` FCC locks (`729 n_FCC^2 λ_π^6 = 128`, `81 k_F^6 λ_π^6 = 32 π^4`).
3. `qhd1_global_subluminal_causality_and_asymptotic_stiff_limit` — Vector cancellation in `ε - P` and `dε - dP`, unconditional `0 < P < ε` and `0 < c_s^2 < 1`, and Zel'dovich asymptotic approach `P / ε → 1⁻`.
4. `nuclear_incompressibility_k0_and_softening_theorem` — Cleared `K_0`, `dM^*/dρ < 0`, scalar-attractive softening `K_0 < K_0^{fixed M*}`, and Boguta–Bodmer curvature sensitivity.
5. `symmetry_energy_j_and_slope_l_exact_cleared_bridge` — Cleared `24 E_F^* J`, relativistic `L_kin` decomposition, `L - 3 J = L_kin - 3 J_kin`, `J_kin < L_kin < L`, and exact `L_kin < 2 J_kin` criterion.
6. `symmetry_slope_linear_rho_no_go_bound` — Exact slope-3 law `L_2 - L_1 = 3(J_2 - J_1)` and honest linear-`ρ` no-go `L_kin ≤ L`.
7. `f26_tov_chandrasekhar_g_invariance_cleared` — Exact `R_Ch^3 M_N^4 = M_Ch` and `∂/∂G_N = 0` invariance of compactness, mass ODE, and TOV pressure ODE.
8. `f26_tidal_deformability_g_invariance_and_buchdahl_bound` — Two-`G` invariance `C_1 = C_2 ∧ Λ_1 = Λ_2`, tidal antitonicity, and cleared Buchdahl bound `9 C < 4 → 19683 k_2 < 512 Λ`.
9. `rmf_dimensionless_eos_coupling_lock` — Exact equivalence between physical RMF equations and `(M_N, G_N)`-free dimensionless `(c_σ^2, c_ω^2, c_ρ^2)` equations.
10. `hyperon_and_quark_softening_honest_bound` — Exact Euler softening identity and pressure drop when new baryon channels open.
11. `nonvacuity_witnesses_int` — Concrete `ℤ` non-vacuity checks via `decide`.
12. `n43_n47_f26_dense_matter_rmf_ns_capstone` — Master Stage-`T2` capstone under zero-instance `DenseMatterRmfAndNsPremise`.
