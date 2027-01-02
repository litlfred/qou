# One rule for the surface constants of 1/α and the electroweak relation

Requested by the owner on 2026-12-29: look for a reason behind the surface constant that both formulas assume.

**Outcome.** One rule, built from the carriers of each tree term, gives both constants: 2/(3π) in 1/α and 1/π in the electroweak relation. The arithmetic is proved in Lean. The step from the rule to a coupling is still an assumption, so neither formula becomes derived. No block, definition or value in the paper changes.

## What needed explaining

At curvature −1 the area of a surface S is 2π|χ(S)|, so b₁/Area = (1/2π)·b₁/|χ|. π enters only through 1/(2π), and what needs a reason is two rational numbers, 4/3 for 1/α and 2 for the electroweak relation. Their ratio, 2 : 3, does not depend on units, so it tests any common reason.

## The rule

Take the carriers in the tree term. Each is a torus knot or link c with a fibre surface of genus g(c). Close the holes of that surface to get a closed surface F(c). Then

    constant = (total b₁ of all the F(c)) / (total area of all the F(c)),   area = 4π(g − 1) by Gauss–Bonnet.

| formula | carriers | genera | total b₁ | total area | constant |
|---|---|---|---|---|---|
| 1/α | T(2,9), T(3,5) | 4, 4 | 16 | 24π | 2/(3π) |
| electroweak | T(2,4), T(2,6), T(2,8) | 1, 2, 3 | 12 | 12π | 1/π |

- **Bring's surface in 1/α.** Both carriers have genus 4. Two equal surfaces have the same modes per unit area as one, so the paper's b₁/Area on a single genus-4 surface is this rule.
- **Bring's area in the electroweak formula.** The paper writes 1/π as twice the total genus over Bring's area, 12/(12π). The carriers' own surfaces have total area 4π(0 + 1 + 2) = 12π, so Bring's surface is not needed there. The equal areas are a coincidence of the genera.
- The rule is an alternative to the earlier one, 1/(3π) per carrier, which was found by solving for the two known values.

## What it does not settle

1. **Found with both values known.** It was not predicted, so agreement is not evidence of the usual strength. In a grid of 216 similar ratios (nine carrier invariants, factors ½, 1, 2) only this rule matches, in two spellings. The grid was also chosen afterwards.
2. **The torus.** T(2,4) has genus 1. Its closed surface is flat, so it adds two modes and no area. The totals make sense, but that surface has no curvature −1 metric.
3. **Closing the holes.** With the holes left open the rule gives 8/7 and 5/4 in units of 1/(2π), instead of 4/3 and 2. For 1/α the paper already identifies the genus of a knot with that of a closed surface. For the electroweak links closing the holes is an extra step.
4. **Modes to coupling.** Why modes per unit area add to an inverse coupling is still assumed in both formulas.
5. **No third formula exists to test it.** For a single carrier the rules differ: T(2,8) alone would give 3/(4π) here and 1/(3π) under the old rule.

## What is proved

`QOU/StandardModel/CarrierSurfaceZeroMode.lean`, with π a symbol p in a commutative ring:

- `em_genera`, `ew_genera`, `isGenus_unique`: the genera follow from χ and the number of components.
- `surface_constants_from_carriers`: for whatever genera the carriers have, the rule gives 3pz = 2 for 1/α and pz = 1 for the electroweak relation (integral domain of characteristic 0).
- `isModeDensity_replicate`: several copies of a surface give the same value as one.
- `ew_totalArea_eq_bring`: the closed electroweak surfaces have the area of Bring's surface.
- `open_surface_totals`: the totals when the holes stay open.

It extends `ew_em_genusAffine_unique_domain`, which showed that an affine rule per carrier must be 4 modes over Bring's area.

## Reasons that fail

| candidate | outcome |
|---|---|
| Density of harmonic 1-forms (the paper's present reading) | Gives the number b₁/Area but not a coupling. The energy pairing ∫ η∧∗η of 1-forms on a surface does not depend on the scale of the metric, so the area cannot enter through it. The step from density to coupling remains an assumption. |
| Two-dimensional U(1) gauge theory with e² = 1/8 | Gives n/(3π) only if charge is continuous. With integer charges each factor gives 0.0799 instead of 1/(3π) = 0.1061, a factor 0.753. The paper's charges are discrete. The value 1/8 was already an assumption. |
| Massless charged matter on the surface | Its natural unit is 1/(2π) per squared charge, but it acts as a photon mass term, not a shift of 1/α. With one Standard Model generation the ratio of electric to weak content is 8 : 3, not 2 : 3. |
| Reducing a higher-dimensional field on the surface | Harmonic 1-forms give couplings through the period matrix, with no area. The area class gives d²/Area for flux d, and such terms do add. Matching needs d = 2 on each of two carriers and each of three carriers, and a further normalisation. Nothing in the paper supplies these. |
| One surface rule, with carriers as holes | Fails. No genus gives 4/3 with two holes and 2 with three. On a genus-4 surface each extra hole lowers the number (4/3, 8/7, 9/8, 10/9), while the electroweak number is larger. |

### The three-holed sphere

On the sphere with three holes b₁ = 2 and |χ| = 1, so b₁/Area = 1/π, which made it a lead. It fails. The sphere with holes comes from counting carriers, and that count treats both formulas alike: two holes for 1/α, three for the electroweak formula. I found nothing in either definition that moves 1/α from its two-holed sphere to a closed surface. The two-holed sphere has Euler number 0, so b₁/Area is undefined there. Using different surfaces for the two formulas would be a choice made to fit.

## Literature

- Witten, *Two dimensional gauge theories revisited*, https://arxiv.org/abs/hep-th/9204083. The non-abelian partition function, with its sum over representations and flux corrections. The U(1) case above is my own computation by the same kind of sum.
- Three web searches (harmonic forms and inverse couplings, sums of inverse couplings, two-dimensional U(1) theory) found no source for a shift b₁/Area of an inverse coupling. That is a limited search, not proof that none exists.

## Reproduce

The Lean file proves the genera, both constants and the open totals. The integer-charge factor 0.753 is the ratio, at t = 12π/8, of the mean of m² over the integers with weight exp(−tm²/2) to its continuous value 1/t. No measured value was used.
