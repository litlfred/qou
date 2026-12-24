# Wake of the q-deformed Kelvin dispersion

Scope (a): a scope-limited result about two corpus dispersion formulas used as isotropic surface dispersions. Conditional throughout; nothing wired. Follows [`2026-12-12-wake-dual-of-dispersion.md`](2026-12-12-wake-dual-of-dispersion.md) (dual construction, PR 13929). Preregistration, committed before the probe ran: [`computations/probes/wake_kelvin_q_dispersion/PREREGISTRATION.md`](../../computations/probes/wake_kelvin_q_dispersion/PREREGISTRATION.md); output `probe.out.txt`.

## Literature

Kelvin-wake construction as above (Lighthill, *Waves in Fluids*, §3.4, stationary phase and group velocity). Dispersive-medium wakes with a minimum phase speed (Landau criterion; capillary-gravity wakes) are classical; the new content here is only which function the corpus supplies.

## Corpus relation and an inconsistency found on the way

`prop:kelvin-dispersion-derivation` states `ω_k = Γ_q^{1/2}/(2√π a_q) · [k]_q/L_q`, which tends to a **linear** law `ω ∝ k` as q→1. `rem:kelvin-classical-limit` says the q→1 limit "immediately recovers" the classical `ω_k = Γk²/(4πa²)(ln(L/a)−c)`, and `vortex-intensity-modes` gives a second form `ω ∝ [k]_q² (ln_q(L/a_q) − c_q)`. These are three different k-dependences (`[k]`, `k²`, `[k]²`). I did not change any block (owner rule: ask before changing content); the probe treats the two q-integer forms, D1 `A[x]_q` and D2 `B[x]_q²` (log factor held constant), side by side. The mismatch between D1 and the classical-limit remark is itself a finding for the owner.

## Method

Write u = x ln q with x the (continuous) mode number, so `[x]_q = sinh u / sinh(ln q)`. D1: `v_p = c sinh u/u`, `v_g = c cosh u`. D2: `v_p = c sinh² u/u`, `v_g = c sinh 2u`; c absorbs the prefactor and `ln q / sinh(ln q)` factors. In the boat frame a stationary wave has `v_p = U cosψ` and the ray from it has `tan α = v_g sinψ /(U − v_g cosψ)`, α measured from the track through (0,π). Premises, all Conditional: (Q1) the filament dispersion is used isotropically on a 2D surface; (Q2) continuous x in place of integer k; (Q3) water at rest, no gravity term. No root finder (the family is parametrised by u, ρ = U/c is an output), no measured value except q₀ as a unit conversion.

## Results (all as preregistered)

1. **q enters only through the scale.** The wake shape depends on ρ = U/c and the function f in `ω = A f(u)`; q appears in c and in the length unit 1/ln q. So q does not move any angle at fixed ρ. What the q-deformation changes is f: linear → sinh (D1), quadratic → sinh² (D2), important only for u = k ln q ≳ 1, i.e. k ≳ 1/ln q₀ = 9.584 (proton pin).
2. **No cusp.** On 16 cases (D1, D2; ρ from 1.0004 to 6781) α(ψ) is monotone from its u→0 end to 180° at ψ = 0: 0 interior extrema on grids of 400 and 800 steps, so there is no caustic and no analogue of the 19.47° edge. Reason: the gravity pattern needs a restoring force that makes `v_g < v_p` (a maximum of the ray angle); here `v_g > v_p`, and at ψ = 0 `U − v_g cosψ < 0` (u cosh u > sinh u), so a **forward-pointing ray family** exists (like capillary waves).
3. **D1 has a threshold and a Mach edge.** Waves exist only for ρ > 1 (minimum phase speed c at u→0, Landau-type). The sector edge is the Mach angle sin α = 1/ρ, matching the values printed (e.g. ρ = 1.0004 → 88.3°, ρ = 33.6 → 1.70°). This is the q→1 behaviour: a non-dispersive Mach cone.
4. **D2 has no threshold** (v_p → 0 as u→0): waves exist at every U, edge angle → 0.
5. **Where the deformation lives.** The probe prints k* = u*/ln q₀ for each case; the deformed regime starts near k ≈ 10. The corpus decay time `τ_k = 4L_q²/(ħ_q[k]_q²)` falls doubly exponentially exactly there, so the features that differ from the q→1 limit sit in modes the same block damps.
6. **Gravity 19.47° is not recovered.** It never was in these formulas: no restoring constant g enters either form (as already stated for quantum pressure in the earlier audit).

## Open

The size of c (needs Γ_q, a_q, L_q at the scale in question) and the 2D-isotropy premise Q1 are underived; the discrete spectrum (integer k on a circle) has no 2D wake at all, so Q1/Q2 carry the whole construction. Relative size of the unit factor at the proton pin: `ln q₀/sinh(ln q₀)` = 0.99819 (computed).

## Selection hazard

Two forms × eight ρ values, all reported; features found on a grid with no tuned parameter; one pass, no variants dropped.
