# Preregistration: wake of the q-deformed Kelvin dispersion (written before probe.py was run)

Question (coordinator, 2026-12-12): apply the dual construction of `docs/audits/2026-12-12-wake-dual-of-dispersion.md`
to the corpus dispersion `ω_k = A [k]_q / L_q` (`prop:kelvin-dispersion-derivation`). Does the 19.47° pattern
deform; is there a threshold or cusp angle as a function of q; is the q→1 limit recovered?

Premises (all Conditional): (Q1) the filament dispersion is used as an isotropic 2D surface dispersion
ω(|κ|) (the corpus gives it for a 1D filament only); (Q2) continuous mode number x replaces integer k
(L→∞ continuum); (Q3) water frame at rest, boat speed U, group-velocity ray, no gravity term.

Two corpus forms (they disagree; see audit): D1 `ω = A [x]_q` (derivation block) and D2 `ω = B [x]_q²`
(vortex-intensity-modes block, log factor held constant). Write u = x ln q; [x]_q = sinh u / sinh(ln q).
D1: v_p = c sinh u / u, v_g = c cosh u. D2: v_p = c sinh²u / u, v_g = c sinh 2u (c absorbs A or B, ln q, sinh ln q).
Boat frame: stationarity v_p = U cosψ; ray angle α from the track: tan α = v_g sinψ / (U − v_g cosψ), α in (0,π).

Predictions (stated before running):
P1. Shape depends only on ρ = U/c, not on q separately: q enters only through c and the length unit 1/ln q.
P2. D1 has a threshold ρ>1 (min of v_p is c at u→0); D2 has none. As u→0 D1 gives Mach sin α = 1/ρ.
P3. At ψ=0 D1 has U − v_g cosψ < 0 (u cosh u > sinh u), so a forward-pointing ray family exists.
P4. Mode number at a feature is k* = u*/ln q0; for q0 = 1.1099785827513808 (proton pin) the deformation is visible
    only at k ≳ 1/ln q0 ≈ 9.6, where the corpus decay time τ_k = 4 L²/(ħ [k]²) is doubly exponentially short.

Procedure: no root finder. Parametrise by u on a grid (u = 0.05…6); ρ(u0) = v_p(u0)/c is an output; for each u0
list ψ(u) = arccos(v_p(u)/(ρ c)), u in (0,u0], α(u). Feature detection by sign changes of finite differences of α
on the grid (no refinement). Report: ρ range, α at ψ=0, α at the u→0 end, α maximum / minimum on the family, the
sign of the denominator, number of interior extrema (cusp candidates), k* = u*/ln q0.
Selection hazard: features are located on a grid, so no tuned parameter; the only free choices are the form
(D1,D2 fixed above), the grid, and ρ; 2 forms × 8 ρ values = 16 cases, all reported. No measured value enters
except q0 for the k* conversion (a unit change, not a claim).
Success/failure: a "cusp angle" is claimed only if α has an interior extremum robust under halving the grid step.
