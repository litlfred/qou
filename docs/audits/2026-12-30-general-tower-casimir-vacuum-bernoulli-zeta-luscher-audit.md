# Audit & Preregistration: General-Tower Pillar T23 — `d`-Dimensional Casimir Vacuum Energy, Exact Bernoulli–Zeta Reflection, & Universal Lüscher Flux-Tube Term (`d = 1..7`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-t23-casimir-bernoulli-luscher-2026-12-30`
- **Mission:** General-Tower Pillar **T23** (Owner directive: *"Yes do general tower"*) — Dimension-agnostic quantum vacuum-energy & confining flux-tube tower across spatial dimensions `d = 1..7` (ZERO `3+1D`/SM assumptions up front):
  1. **Exact `d`-Dimensional Parallel-Plate Casimir Vacuum Energy & Force (`d = 1..7`):** Single real Dirichlet scalar `E_Cas^{scalar}(d, L)/A_{d-1} = -Γ((d+1)/2) ζ(d+1) / ((4π)^{(d+1)/2} L^d)` and `n_pol(d) = d - 1` Maxwell EM photons: exact odd-`d` Bernoulli/π laws (`d=1: -π/24` scalar & `0` EM; `d=3: -π²/1440` scalar, `-π²/720` EM energy, `-π²/240` EM force; `d=5: -π³/30240` scalar, `-π³/7560` EM energy, `-π³/1512` EM force; `d=7: -π⁴/403200` scalar, `-π⁴/67200` EM energy, `-π⁴/9600` EM force) AND exact even-`d` odd-zeta laws (`d=2: -ζ(3)/(16π)`, `d=4: -3 ζ(5)/(128π²)` scalar / `-9 ζ(5)/(128π²)` EM, `d=6: -15 ζ(7)/(1024π³)` scalar / `-75 ζ(7)/(1024π³)` EM), with strict attractive pressure `P_EM(d) < 0` for all `d ≥ 2` and `P_EM(1) = 0`.
  2. **Exact Bernoulli–Zeta Reflection & Euler Even-Zeta Identities (`m = 1, 2, 3, 4`):** `B_2 = 1/6, B_4 = -1/30, B_6 = 1/42, B_8 = -1/30`, `ζ(1 - 2m) = -B_{2m}/(2m)` (`-1/12, +1/120, -1/252, +1/240`) with strict alternating sign `(-1)^m`, and exact Euler even-zeta relation `2 (2m)! ζ(2m) = (-1)^{m+1} (2π)^{2m} B_{2m}`.
  3. **Universal Lüscher Confining Flux-Tube Zero-Point Term (`d = 1..7`):** Exact cleared `24 R E_Lüscher(d, R) = -(d - 1) π` = `(d - 1)` transverse `1D` Dirichlet scalar Casimir modes (`0` at `d = 1`, `-π/(24 R)` at `d = 2`, **`-π/(12 R)` at `d = 3`** for `3+1D` QCD static quark–antiquark potential `V(R) = σ R - π/(12 R)`, `-π/(8 R)` at `d = 4`, `-π/(6 R)` at `d = 5`, `-5π/(24 R)` at `d = 6`, `-π/(4 R)` at `d = 7`).
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.

## Literature

Prior work in the repository and published mathematical-physics literature checked before derivation:

1. **Corpus & Landed Repository Sources (`origin/main`):**
   - `QOU/Foundations/GeneralTowerHuygensHodgeDualityPFormAndBlackbodyBridge.lean` (`#22132`): General-Tower Pillar T8 (`d = 1..7` blackbody & `n_pol = d - 1` photon polarizations).
   - `QOU/Foundations/GeneralTowerPolyaTransienceMerminWagnerAndCriticalDimensionBridge.lean` (`#22142`): General-Tower Pillar T15 (lattice Green's functions & `D_uc = 4`).
   - `#21976`: QCD confining string & heavy-quarkonium static potential benchmarks.

2. **External Published Mathematical & Quantum-Vacuum Literature:**
   - H. B. G. Casimir, *On the attraction between two perfectly conducting plates*, Proc. K. Ned. Akad. Wet. **51**, 793 (1948) (`-π² ħc / (720 L³)` energy, `-π² ħc / (240 L⁴)` force).
   - T. H. Boyer, *Quantum Electromagnetic Zero-Point Energy of a Conducting Spherical Shell and the Casimir Model for a Charged Particle*, Phys. Rev. **174**, 1764 (1968) (repulsive `+0.09235 ħc/(2R)` conducting-sphere sign flip).
   - J. Ambjørn and S. Wolfram, *Properties of the vacuum. I. Mechanical and thermodynamic*, Ann. Phys. **147**, 1 (1983) (`d`-dimensional Casimir parallel-plate & cavity vacuum energy via Epstein/Riemann zeta regularization).
   - M. Lüscher, K. Symanzik, and P. Weisz, *Anomalies of the free loop wave equation in the WKB approximation*, Nucl. Phys. B **173**, 365 (1980); M. Lüscher, *Symmetry-breaking aspects of the roughening transition in gauge theories*, Nucl. Phys. B **180**, 317 (1981) (universal flux-tube zero-point term `-(d - 1) π / (24 R)` = `-π / (12 R)` in `d = 3`).
   - M. Bordag, U. Mohideen, and V. M. Mostepanenko, *New developments in the Casimir effect*, Phys. Rep. **353**, 1 (2001).
   - L. Euler (1735/1749) & B. Riemann (1859): `2 (2m)! ζ(2m) = (-1)^{m+1} (2π)^{2m} B_{2m}` and `ζ(1 - 2m) = -B_{2m}/(2m)`.

## Exact Stage-`T2` Lean Companion & Preregistered Theorems

Companion Lean 4 file: [`GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerCasimirVacuumBernoulliZetaAndLuscherStringBridge.lean) (registered in `QOU.lean`, pure `ℕ` / `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, fully kernel-checked Stage-`T2`).

1. **§1 Exact `d`-Dimensional Casimir Parallel-Plate Law, Odd-`d` Rational Tower, & Even-`d` Odd-Zeta Tower (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `casimir_em_polarization_and_attractive_pressure`: proves `E_EM = (d - 1) E_sc`, attractive pressure `P_EM = d E_EM / L` satisfies `P_EM = 0` at `d = 1` and strictly `P_EM < 0` for all `d ≥ 2` when `E_sc < 0` and `L > 0`.
   - `casimir_odd_d_cleared_tower_1_3_5_7`: exact cleared rational identities for `d = 1` (`24 L E_1 = -π`), `d = 3` (`1440 L³ E_3^{sc} = -π²`, `720 L³ E_3^{EM} = -π²`, `240 L⁴ P_3^{EM} = -π²`), `d = 5` (`30240 L⁵ E_5^{sc} = -π³`, `7560 L⁵ E_5^{EM} = -π³`, `1512 L⁶ P_5^{EM} = -π³`), and `d = 7` (`403200 L⁷ E_7^{sc} = -π⁴`, `67200 L⁷ E_7^{EM} = -π⁴`, `9600 L⁸ P_7^{EM} = -π⁴`).
   - `casimir_even_d_odd_zeta_cleared_2_4_6`: exact cleared rational odd-zeta identities at `d = 2` (`16 π L² E_2^{EM} = -ζ(3)`), `d = 4` (`128 π² L⁴ E_4^{EM} = -9 ζ(5)`), and `d = 6` (`1024 π³ L⁶ E_6^{EM} = -75 ζ(7)`).
2. **§2 Exact Bernoulli–Zeta Reflection & Euler Even-Zeta Cleared Identities (`m = 1..4`):**
   - `bernoulli_zeta_reflection_and_euler_cleared_m1_to_m4`: exact cleared `B_{2m}`, `ζ(1 - 2m) = -B_{2m}/(2m)`, strict alternating signs `ζ(-1) < 0 < ζ(-3)` and `ζ(-5) < 0 < ζ(-7)`, and exact Euler relation `2 (2m)! ζ(2m) = (-1)^{m+1} (2π)^{2m} B_{2m}` for `m = 1, 2, 3, 4`.
3. **§3 Universal Lüscher Flux-Tube Zero-Point Term & `1D` Casimir Bridge (`d = 1..7`):**
   - `luscher_flux_tube_from_1d_casimir_and_monotonicity`: proves `24 R E_Lüscher(d) = -(d - 1) π = (d - 1) (24 R E_Cas^{sc,1D})`, vanishing at `d = 1`, exact QCD `12 R E_Lüscher(3) = -π` at `d = 3`, and strict negativity/monotonicity `E_Lüscher(d + 1) < E_Lüscher(d)` for all `d ≥ 1` (`R > 0`, `π > 0`).
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premise (`fake_retirements = 0`):**
   - `ZetaRegBoyerSphereAndLatticeLuscherPremise`: cleanly separates flat parallel-plate zeta-regularized Casimir energy from Boyer's (1968) repulsive `3D` conducting-sphere `+0.09235 ħc/(2R)` geometry flip and lattice-QCD static-potential measurements of `-π/(12 R)`.

## Certified 160/150-dps Dual-Engine Results (`5/5` Assertions, `3.646e-150` Parity)

- **Dual-Engine Parity (`FLINT arb 160 dps` vs `mpmath 150 dps`):** max relative difference **`3.64582 × 10⁻¹⁵⁰`** across `34` quantities (`0` quadrature calls, `0` AST float literals, `0` raw JSON floats).
- **Exact Gamma–Zeta vs Closed-Form Lock (`d = 1..7`):** `0e-160` (`d = 1`) and `0e-159` (`d = 2..7`); Bernoulli–Zeta reflection & Euler even-zeta (`m = 1..4`): `0` residual!
- **SI `d = 3` Parallel-Plate Benchmark at `L = 1 μm`:** `P_3^{EM}(1 μm) = -(π²/240) ℏc / (1 μm)⁴ = -1.3001257732 mPa` (`-0.0013001258 Pa`).
- **General-Tower `d = 1..7` Casimir Vacuum & Lüscher Flux-Tube Table (`L = R = 1`):**

| `d` | `n_pol` | Scalar Energy Coeff | EM Energy Closed Form | EM Energy Value | EM Pressure Closed Form | EM Pressure Value | Lüscher `-(d-1)π/24` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `1` | `0` | `-π/24 = -0.1308997` | `0` | `0` | `0` | `0` | `0` |
| `2` | `1` | `-ζ(3)/(16π) = -0.0239142` | `-ζ(3)/(16π)` | `-0.0239142` | `-ζ(3)/(8π)` | `-0.0478283` | `-π/24 = -0.130900` |
| **`3`** | **`2`** | **`-π²/1440 = -0.0068539`** | **`-π²/720`** | **`-0.0137078`** | **`-π²/240`** | **`-0.0411234`** | **`-π/12 = -0.261799`** |
| `4` | `3` | `-3ζ(5)/(128π²) = -0.0024624` | `-9ζ(5)/(128π²)` | `-0.0073872` | `-9ζ(5)/(32π²)` | `-0.0295489` | `-π/8 = -0.392699` |
| `5` | `4` | `-π³/30240 = -0.0010253` | `-π³/7560` | `-0.0041014` | `-π³/1512` | `-0.0205068` | `-π/6 = -0.523599` |
| `6` | `5` | `-15ζ(7)/(1024π³) = -0.0004764` | `-75ζ(7)/(1024π³)` | `-0.0023819` | `-225ζ(7)/(512π³)` | `-0.0142914` | `-5π/24 = -0.654498` |
| `7` | `6` | `-π⁴/403200 = -0.0002416` | `-π⁴/67200` | `-0.0014495` | `-π⁴/9600` | `-0.0101468` | `-π/4 = -0.785398` |
