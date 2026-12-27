# Holonomy round one tile, and what the traces see of it (2026-12-27)

Lean: `QOU.BringsSurface.TileHolonomy`. Notation: ħ = 1 − 1/q, h = q − 1/q. No measured value is used, and nothing here is a mass prediction. No paper page changes.

## What is proved

| Statement | Lean |
|---|---|
| For a trace with T(ab) = T(b·σ(a)), T(ab − ba) = T(b·(σ(a) − a)) | `twisted_trace_commutator` |
| The same trace is zero on ab − b·σ(a) | `twisted_trace_twisted_commutator` |
| If E² = F² = 0, EFE = E and FEF = F, the commutator of 1 + sE and 1 + sF is 1 + s²(EF − FE) + s³(F − E) + s⁴EF | `tile_unipotent` |
| For s = ħ, its trace with weights q and 1/q exceeds q + 1/q by 2ħ(q + 1/q − 2) | `tile_quantum_trace` |
| If xyx = yxy, then xyx⁻¹y⁻¹ = y⁻¹x | `crossing_tile` |
| If xyx = yxy, then x²y²x⁻²y⁻² = (xy⁻¹)³, the Borromean braid | `full_twist_tile` |
| If x² = hx + 1 and y² = hy + 1, then x²y² − y²x² = h²(xy − yx) | `hecke_tile` |
| If c²⁴ is a product of four commutators, its image in a commutative group has 24th power 1 | `central_tile` |
| A nonnegative c in a linearly ordered ring with c²⁴ = 1 is 1 | `central_tile_nonneg` |

`tile_quantum_trace` is the scalar identity: the weights of EF and FE on the two basis vectors are read off by hand.

## What is not claimed

- A tile here is a commutator of two chosen steps. No map from the 24 pentagons of Bring's surface to these braids is known.
- Traces of tiles do not add up to the trace of their product (`QOU.BringsSurface.NonabelianStokesTrace`).
- Nothing here explains the factor 1/ħ² in the mass laws.

## Literature and corpus

- The product of the 24 pentagon holonomies is already in `QOU.FluidDynamics.BringTessellationNonAbelianStokes`.
- `HeckeTemperleyLieb.BorromeanVanishing` treats the Borromean braid as a commutator of double crossings, in another form. That the Borromean rings come from a commutator of pure braids is classical.
- The group and algebra identities above are elementary, and no novelty is claimed.
