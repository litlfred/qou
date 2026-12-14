# Shell-depth maps and the one-sided law: findings (issue 13844)

Prereg 2026-12-12-depth-maps-preregistration.md (committed before scoring). Probe computations/probes/diatomic_depth_maps_probe.py; output 2026-12-12-depth-maps-output.json. Scope (a), Conditional.

## Why one-sided (Lean, ReebSpectralTransform.lean, sorry-free)
Class `TwoCausalLaws`: dilation (1 - qX)A = S and accumulation (1 - X)S = 1 give the forward-hit boundary condition (instance `forwardOfLaws`), so `ForwardHitResponse` follows from two first-order causal laws. The accumulation law is the zero mode of the shell difference ((1 - X) * sum X^p = 1), the pole at z = 1, which duality fixes. The mirror response (poles q and qi) differs from the one-sided one at the first shell by qi - 1 (`mirror_first_coeff_diff`), so duality symmetrisation changes the profile unless q = 1. This replaces one open class by two named causal laws; they are still assumptions (no instance), so the status is Conditional, now on the laws.

## Depth maps (C profile, 15 molecules, 15% cut)
| map | pass | notes |
|---|---|---|
| D0 period | 13/15 | Li2 -53.2, Na2 -42.7 |
| D1 Madelung rank | 1/15 | p-block overshoots (I2 +219, Br2 +133); Na2 improves to -24.2 |
| D2 n + l | 1/15 | p-block overshoots by 17 to 61%; alkali unchanged |

All preregistered predictions held (D1 at most 8, D2 at most 10, Li2 unchanged, Na2 improved but failing, D0 best). No map rescues the alkali dimers.

## Diagnostic, not a rule
The depth that would fit Li2 is 4.55 and Na2 is 5.17 (solving the profile for the observed r_e). The period gives 2 and 3. This is read off the data after the fact and is NOT a map; it says only that alkali dimers behave like atoms with depth about 2.5 to 2 higher than their period, so a valence-shell count (period, Madelung) cannot be the missing variable, and a bond-order or valence-electron-count dependence (one valence electron, a sigma bond only) is the next thing to test with a preregistered form.
