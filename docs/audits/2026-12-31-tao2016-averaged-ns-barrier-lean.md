# Audit: Lean 4 Stage-`T2` Formalization of the Tao (2016) Averaged Navier–Stokes Dyadic Cascade Barrier (`tao2016`)

**Date:** 2026-12-31  
**Branch:** `antigravity/w10-tao2016-averaged-ns-barrier-lean`  
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/FluidDynamics/TaoAveragedNSBarrierBridge.lean` (registered additively in `QOU.lean`)  
**Citation Key:** `tao2016` (`Cited result: tao2016#theorem:1.5 (part; ...)`, `-- Ref: [tao2016]`)  
**Epistemic Guarantee:** `fake_retirements = 0`, pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero division fields, zero linear maps or modules, zero `sorry`, zero custom axioms, zero global instances.

## 1. Executive Summary & Architectural Purpose

In Terence Tao (2016), *Finite time blowup for an averaged three-dimensional Navier–Stokes equation* (J. Amer. Math. Soc. **29**, 601–674), an averaged bilinear nonlinearity $\tilde{B}(u, u)$ is constructed that obeys **both** the exact $L^2$ energy cancellation identity $\langle \tilde{B}(u, u), u \rangle = 0$ and the exact three-dimensional Navier–Stokes critical scaling symmetry $u_s(x, t) = s u(s x, s^2 t)$, yet still exhibits finite-time blowup via a dyadic shell cascade.

This establishes a sharp **barrier theorem** for QOU Volume 2's Navier–Stokes discussion: any proof mechanism relying solely on energy cancellation, Leray–Hopf dissipation ($dE/dt \le 0$), Navier–Stokes scaling symmetry, and categorical Euler-class vanishing ($\mathrm{NS}(A) = e(\xi) = 0$) **cannot** distinguish globally regular flows (`stokesZeroBilinear`) from finite-time blowup averaged-NS flows (`taoDyadicBilinear` / $\tilde{B}$).

## 2. Formalized Theorems in `TaoAveragedNSBarrierBridge.lean`

| Section | Declaration | Statement / Role | Axioms |
|---|---|---|---|
| §1 | `dyadic_shell_power_eq_flux_diff` | Pointwise shell power `u_n B_n = Φ_{n-1} - Φ_n` on `0 ≤ n ≤ N` | `[propext, Quot.sound]` |
| §1 | `dyadic_energy_conservation` | Exact telescoping energy conservation `∑_{n=0}^N u_n B_n(λ, u) = 0` over any `[CommRing R]` (`tao2016#theorem:1.5`, algebraic core) | `[propext, Classical.choice, Quot.sound]` |
| §1 | `dyadic_low_high_flux_split` | Low-to-high energy flux across any cutoff `M < N` equals `±shellFlux lam u M` | `[propext, Classical.choice, Quot.sound]` |
| §1 | `dyadic_viscous_energy_balance` & `dyadic_viscous_energy_dissipation` | Exact Leray–Hopf viscous dissipation `∑ u_n RHS_n = -ν ∑ (λ_n u_n)^2 ≤ 0` (`< 0` if `ν > 0` and any `λ_{n₀} u_{n₀} ≠ 0`) | `[propext, Classical.choice, Quot.sound]` |
| §1 | `dyadic_forward_flux_pos` | Strict forward cascade sign `0 < Φ_M` when `0 < λ_{M+1}`, `u_M ≠ 0`, `0 < u_{M+1}` | `[propext, Classical.choice, Quot.sound]` |
| §2 | `dyadic_drift_scaling_invariance` & `dyadic_rhs_scaling_invariance` | Exact cubic NS scaling `B_n(s λ, s u) = s^3 B_n(λ, u)` and `RHS_n(ν, s λ, s u) = s^3 RHS_n(ν, λ, u)` | `[propext, Quot.sound]` |
| §2 | `dyadic_flux_and_dissipation_scaling` | Exact quartic `s^4` scaling of inter-shell energy flux and viscous dissipation rate | `[propext, Classical.choice, Quot.sound]` |
| §3 | `EnergyScalingAdmissibleBilinear`, `stokesZeroBilinear`, `taoDyadicBilinear`, `scaleAdmissibleBilinear` | Zero-global-instance class of energy-canceling, NS-scaling bilinear shell operators | — |
| §3 | `admissible_viscous_energy_independent` | Viscous energy rate is identical across all admissible bilinear operators | `[propext, Classical.choice, Quot.sound]` |
| §3 | `tao_averaged_ns_barrier_independence` | **Barrier Independence Theorem:** any invariant factoring through `(energyRate, scalingExponent = 3, e_cat)` takes identical values on `B_zero` and `B_dyadic`, even though `B_dyadic ≠ B_zero` (`tao2016#theorem:1.5`, barrier core) | `[propext, Classical.choice, Quot.sound]` |
| §4 | `riccati_cleared_ode_identity` | Division-free Riccati identity `(1 - c y_0 t)^2 (dy_ref - c y_ref^2) = 0` | `[propext, Quot.sound]` |
| §4 | `riccati_no_regular_extension_at_blowup_time` | At `c y_0 t* = 1`, no finite ring element `y_star` satisfies `(1 - c y_0 t*) y_star = y_0` (`y_0 ≠ 0`) | **none** (`0` axioms) |
| §4 | `riccati_exceeds_any_threshold_before_blowup` | Any trajectory dominating the cleared Riccati profile exceeds every threshold `M` strictly before `t*` | Standard Lean axioms only |
| §4 | `discrete_superquadratic_acceleration` & `dyadic_geometric_amplification` | Strict super-quadratic increment growth and dyadic enstrophy amplification `(2 ρ)^{2n} u_0^2 ≤ (2^n u_n)^2` | Standard Lean axioms only |
| §5 | `TaoAveragedNSAnalyticBoundary` & `tao2016_constructive_witness_over_rat` | Explicit zero-global-instance quarantine of Tao (2016) §§4–8 analytic 3D Fourier-multiplier PDE embedding + constructive `ℚ` witness (`N = 3`, `lam n = 2^n`, `u n = 1`) | Standard Lean axioms only |

## 3. Honest Scope Quarantine (`fake_retirements = 0`)

- **Proved unconditionally in Lean `v4.35.0`:** exact dyadic telescoping energy conservation, Leray–Hopf dissipation, cubic Navier–Stokes scaling invariance, barrier independence separating energy/scaling/Euler-class invariants from operator dynamics, cleared Riccati finite-time obstruction, and discrete super-quadratic / dyadic geometric amplification.
- **Explicitly quarantined in `TaoAveragedNSAnalyticBoundary`:** the analytic construction in Tao (2016) §§4–8 embedding the delayed-blowup dyadic logic circuit into an averaged Fourier multiplier $\tilde{B}(u, u)$ on $L^2(\mathbb{R}^3)$ and the Picard–Lindelöf $H^s(\mathbb{R}^3)$ ODE continuation up to $T^* < \infty$.

## Literature

- Tao, T. (2016). *Finite time blowup for an averaged three-dimensional Navier–Stokes equation*, J. Amer. Math. Soc. **29**, 601–674, `doi:10.1090/jams/838`, `arXiv:1402.0290` (`tao2016`).
- Katz, N. H. & Pavlović, N. (2005). *Finite time blow-up for a dyadic model of the Euler equations*, Trans. Amer. Math. Soc. **357**, 695–708 (`katz-pavlovic2005`).
- Ladyzhenskaya, O. A. (1969). *The Mathematical Theory of Viscous Incompressible Flow*, 2nd ed., Gordon and Breach, New York (`ladyzhenskaya1969`).
- Fefferman, C. L. (2000). *Existence and smoothness of the Navier–Stokes equation*, Clay Mathematics Institute Millennium Problem Description (`fefferman2000`).
