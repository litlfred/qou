# An isotropic zero-point spread cannot raise the A=3 Coulomb value

**Date:** 2026-12-05 · **Beans:** `qou-mbfv` (energy-to-length map), `qou-922d` (closed; length goes to mbfv) · **Follows:** [`2026-12-05-coulomb-site-sum-heavy-drift.md`](2026-12-05-coulomb-site-sum-heavy-drift.md) Next item 2
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/a3_zero_point_spread/PREREGISTRATION.md), committed before the probe. **Probe/witness:** `zero_point_spread_probe.py`, `zero-point-spread.witness.json` (mpmath 30 dps). Nothing wired.

## Literature
The pair potential of two normalised smeared charges is the potential of a nonnegative density, hence superharmonic; mean-value inequalities for superharmonic functions and Newton's shell theorem are in Lieb & Loss, *Analysis* (2nd ed.), ch. 9. Nolen & Schiffer (1969) and Auerbach, Phys. Rep. 98 (1983) 273 give the standard light-nucleus Coulomb-displacement context; I did not compare against them here.

## Statement and proof (scope b, isotropic spreads)
Let V(r) = (αħc/r)[1 − e^{−r/a}(1 + r/2a)] (point charges: a → 0). Then ΔV = −4πρ ≤ 0 with ρ the overlap density of the two Yukawa-smeared charges, so V is superharmonic on R³. For any spherically symmetric distribution μ of the relative displacement x, the mean-value inequality gives ⟨V(|d+x|)⟩ = ∫ V(|d+x|) dμ(x) ≤ V(|d|). Equality only for μ = δ₀ (or for a point charge with the spread entirely outside the origin's neighbourhood). Invariant cited: superharmonicity (ΔV ≤ 0).

## Numerical check (witness)
Site sum, d = 3/2 λ̄_π = 2.1207 fm, Gaussian spread σ = 0…1.0 λ̄_π per component:

| arm | V(σ=0) | V(σ=λ̄_π) | vs AME 0.763755 at σ=0 | monotone decreasing | reaches AME |
|---|---|---|---|---|---|
| smeared, a = λ̄_π/2 | 0.59448 | 0.49113 | −22.16 % | yes | no |
| point charges | 0.67900 | 0.58827 | −11.10 % | yes | no |

P1, P2, P3 hold. σ was scanned, not chosen.

## Reading
The previous audit's guess that a zero-point spread of the three site positions would raise the A=3 value is false for isotropic spreads: the spread lowers it, so the ³H/³He gap grows. What remains possible is a non-isotropic or non-centred distribution (for example a distance distribution whose mean is below the nominal d, as in a compact s-shell state), or a different d. The q-Hankel shape factor that production already uses for A ≤ 4 is that kind of object, which is consistent with c = q₀² fitting A = 3 while the rigid site sum does not. Not excluded: anisotropic spreads; not tested: any wave-function-based pp distance distribution.
