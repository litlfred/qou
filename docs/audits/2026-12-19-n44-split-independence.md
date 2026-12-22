# N44: the tetrahedron/octahedron split is free (2026-12-19)

Lead 3 of the 2026-12-19 derivation-gap ranking (project file
`derivation-gap-ranking-2026-12-19/ranking.md`). Lean:
[`QOU/PreTranscription/T2N44SplitIndependence.lean`](../../folio/quantum-observable-universe/lean/QOU/PreTranscription/T2N44SplitIndependence.lean).
No axiom, content block or compute is changed.

## Question

N44 chooses one number: how the closed/open ratio `q⁻²` of a bond edge share
(open `z_D`, `[2]_q z_D = q²`; closed mirror `g`, `[2]_q g = 1`) splits between the two
tetrahedral and two octahedral cells around an FCC edge. Can the split be derived from
N18 cell gluing and the two corpus endpoints, or is it independent of them?

## Result: independent (scope (b), by explicit models)

`GluedEndpointRule q [2]_q g s` collects every hypothesis on the table: a multiplicative cell
valuation `s t o = c uᵗ vᵒ` (N18 per cell, `MultCellValuation`), both endpoints, positivity, and
strict lowering by each tetrahedron and each octahedron.

Take `q = r⁶` with `1 < r`, `r · r⁻¹ = 1`. Three rules satisfy `GluedEndpointRule` at the same
`q`, `[2]_q`, `g`:

| model | tetra factor `u` | octa factor `v` | one-tet share `s₁₀` | link-local |
|---|---|---|---|---|
| A | `r⁻³` | `r⁻³` | `c r⁻³` | yes |
| B | `r⁻²` | `r⁻⁴` | `c r⁻²` | no |
| C | `r⁻⁴` | `r⁻²` | `c r⁻⁴` | no |

Proved, all sorry-free, axioms `propext, Classical.choice, Quot.sound`:

- `modelA_rule`, `modelB_rule`, `modelC_rule`: all three satisfy every hypothesis.
- `tet_shares_strictly_ordered`, `oct_shares_strictly_ordered`: the one-cell shares differ.
- `modelB_factors_unequal`: every multiplicative valuation of model B has `u ≠ v`. The split is
  a property of the rule, not of how it is written.
- `layer_energy_B_sub_C`, `layer_energy_B_ne_C`: on the closed layers `L_n` the energies of B and
  C differ by `6 c (r⁻² − r⁻⁴)(3 − 2n)`, nonzero for every `n`. The split sits in the `n¹` and
  `n⁰` coefficients, exactly the ones `T2N44CellGluingLayers` leaves open; `s₁₁ = c q⁻¹` and
  `s₂₂ = g` are the same in all models (`glued_balanced`, `glued_closed`).
- `edgeLinkLocal_arc_iff`: for an additive arc rule (tetrahedra at arcs 0, 2; octahedra at 1, 3)
  the corpus class `QOU.Nuclear.EdgeLinkArcFactor.EdgeLinkLocal` holds iff the two factors agree.
  On `r⁻¹`-exponents model A is `(3, 3)` (an instance, `exponentA_linkLocal`) and model B is
  `(2, 4)` (not an instance, `exponentB_not_linkLocal`); both close to `12` (`q² = r¹²`).
- `hypotheses_satisfiable`: `r = 2` over `ℚ` meets every hypothesis, so the models are not vacuous.

So `EdgeLinkLocal` is neither derivable from nor refuted by N18 gluing, the endpoints and strict
lowering. N44 is provably free, and the free parameter is visible in the closed-layer energy.

## Literature first

The FCC tetrahedral-octahedral honeycomb (Conway–Sloane, *Sphere Packings, Lattices and
Groups*, ch. 4) has two cell orbits under its symmetry group, and no isometry fixing an edge
swaps them (`T2N44LinkLocalCandidates.isometry_keeps_type`), so symmetry gives no relation
between the two cell weights. Turaev–Viro state sums (Turaev–Viro 1992) attach weights to edge
labels, not per-arc cell factors (`docs/audits/2026-12-07-tf-arc-factor.md`). Neither source
fixes the split; this file turns that absence into an independence proof.

## Relation to prior work

- `T2N44LinkLocalCandidates` (2026-12-18): the ribbon twist fixes only the total
  (`split_is_coboundary`), and third-twist units admit two unequal splits (`third_twist_rivals`).
  This file adds the complete hypothesis set (both endpoints, strict lowering, the corpus
  `EdgeLinkLocal` class itself) and the layer-energy observable.
- `T2N44CellGluingLayers`: what gluing does fix (`s₁₁`, the `n²` coefficient).

## Row wording

Owner "Ok" (2026-12-19 13:08Z): the N44 row of `introduction/intro-named-choices.md` now says the split
is provably free and names the three models. The choice count is unchanged.
