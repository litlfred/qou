# Can the weights of the binding cells be derived from the shelling rule?

Bean `qou-a8bo`, issue #12801. This follows `2026-12-07-octahedral-weight-derivation.md`, which left two things open: the shelling rule itself, and the weight `b ρ²` of the tetrahedron.

**Answer.**

1. The shelling rule fails for contact energies. It gives two nucleons that do not touch a weight that is not zero, and with the production values that weight is `b`, the same as a bond.
2. The weight `b ρ²` of the tetrahedron is not derived. Within the shelling rule it is equivalent to that same false statement.

3. The isospin energy of one braid word goes beyond bonds, but it does not give these weights. It excludes them for every real `q > 0` (section 7).

So the octahedral weight `b ρ⁴` has no derivation now. No value was changed.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/CellWeightShelling.lean` and `IsospinCellWeight.lean` beside it, over a commutative ring without zero divisors. No order is needed. The last item uses polynomials over the rational numbers.

## 1. The rule

A cell is built vertex by vertex. A vertex that touches `d` earlier ones brings the factor `f(d)`, and the weight is `C ∏ f(d_i)`. For the octahedron the result must be the same for every order. The edge has weight `b` and the face `b ρ`. Let `T` be the weight of the tetrahedron and `W` that of the octahedron.

## 2. All orders allowed

Some orders begin with two nucleons that do not touch. To these two the rule gives `w = C f(0)²`. Then (`apart_mul`)

    T w = b² ρ²,      W w³ = b⁴ ρ⁴.

- `T = b ρ²` holds exactly when `w = b` (`tet_iff_apart`).
- If `w = 0`, then `W = 0` (`eq_zero_of_apart`).

In the binding model, two nucleons that do not touch have no binding between them, so `w` should be 0.

## 3. Only connected orders allowed

One can ask that each new nucleon touches an earlier one. Then the pair in section 2 never occurs. But some orders begin with an open chain of three nucleons, with two contacts. The rule gives it the weight `P = C f(0) f(1)²`, and (`chain_mul`)

    T P = b² ρ³,      W P³ = b⁴ ρ⁷.

- `T = b ρ²` holds exactly when `P = b ρ`: the open chain weighs as much as the closed triangle (`tet_iff_chain`).
- `P = 0` is impossible (`chain_ne_zero`).

The model gives a three-nucleon weight only to closed triangles, so `P` should be 0.

## 4. Only orders that start with a triangle

Then every order has the same back-degrees, `0, 1, 2, 2, 3, 4` (`face_orders`, checked over all 720 orders). The rule imposes nothing. Edge, face and tetrahedron leave the octahedron free: it can be `b ρ³ s` for every `s` (`octahedron_free`).

So the rule gives `b ρ⁴` only through orders that pass through sets of nucleons to which the model gives no weight.

**What this assumes.** It assumes that the rule also gives the weight of the partial sets it passes through. If the partial products have no meaning of their own, sections 2 and 3 are no contradiction. Then the rule is only a formula for `b ρ⁴`, with no reason behind it.

## 5. The tetrahedron and the face come from different kinds of rule

`ρ² = [2][3]/[4] = (q⁴ + q² + 1)/(q⁴ + 1)`. This is not the square of a rational function of `q` (`face_not_rational`; at `q = 2` it is 21/17).

- A rule with values in the rational functions of `q`, such as a Markov trace of a braid, can give the tetrahedron's ratio `ρ²`. The cable cut law does give it, as its ratio `c₂ = [2][3]/[4]`. But no such rule can give the face's ratio `ρ`.
- The Kenyon angles give the face's ratio `ρ`. Continued one step, they give `[3]/√[5]` for the tetrahedron, not `ρ²` (`OctahedralWeightRules.ladder_tet_lt_production`).

So neither of the two routes in the corpus gives both weights. A rule whose values contain square roots, such as 6j symbols in the unitary normalisation, is not excluded by this argument. Those were tried on 5 December for the octahedron, with a result that depended on the labels.

## 6. What this leaves

- `ACCURACY.md` row A6 and the rows `binding_one_density_octahedral*` are conditional on this weight. Their status did not change here. The audit gives a reason to expect that the condition cannot be met in this form.
- A derivation has to start from an energy. The energy of a set of nucleons minus the energies of its parts gives cell weights that vanish for sets that are not connected. This was computed for the braid tower on 24 December (`computations/probes/tower_cell_cumulants`), up to four nucleons. It does not supply the weights: its three-nucleon cells have the wrong sign, and its four-nucleon cell is about a tenth of what the data needs. What is missing is a reason why three or four nucleons bound together gain energy beyond their bonds.

## 7. The isospin energy of one braid word

In the chain of the energy thread, bound nucleons are one braid word. Its isospin energy depends on the total isospin `T` only: `f(2T) = q^(2T+1) + q^(-2T-1) - q - 1/q`. This is adopted there, not derived from the postulates. A plain part `u` for each touching pair is added, and its strength is open. Let `d = q + 1/q`. One nucleon has the value `(d + 1)(d - 2)`. All results of this section are for nucleons at rest.

**It excludes the weights.** The binding model says that three nucleons release `3b + bρ` and four release `6b + 4bρ + bρ²`. The braid word says that four nucleons of isospin 0 release exactly twice what three of isospin 1/2 release, for every `q` and `u` (`four_eq_two_three`). Together these give `bρ(2 + ρ) = 0`, so `ρ = -2`. But `ρ² = [2][3]/[4] = (d² - 1)/(d² - 2)`, and this is 4 only when `3d² = 7`. No real `q > 0` does that, since then `d ≥ 2` (`weights_excluded_of_two_le`).

**What it gives instead.**

| Set | Weight from the braid word | Weight in the binding model |
|---|---|---|
| Triangle | `t = (d - 2)²(3d + 4)/2` | `b ρ` |
| Tetrahedron | `-2t` | `b ρ²` |
| Open chain of three | the isospin part of a bond, plus `t` | 0 |

The table assumes that each pair is half in isospin 0 and half in isospin 1. This is the average over all states of the word's isospin, and that average does not depend on the word. For other states the tetrahedron's weight is the sum of the six pairs minus `2 E₃` (`tetrahedron_eq`). The exclusion above does not use the average.

- The triangle's weight is positive but small. It vanishes to second order at `q = 1`, while a bond vanishes to first order in `d - 2`. The reason is that at `q = 1` the energy `T(T+1)` is a sum over pairs.
- The tetrahedron's weight has the opposite sign.
- Nucleons that do not touch each other now contribute, because they are in the same word. As `q` tends to 1, the octahedron's weight is **minus** the isospin energy released by its three opposite pairs (`opposite_pair` for the coefficient; `T(T+1)` as a sum over pairs is by hand). It does not come from the eight triangles.

So this energy does have parts beyond bonds, but with other signs and sizes than the model needs. Either the model's weights or the isospin energy at rest is wrong, or energy of motion changes the count. The energy thread has found that motion does change the ratio of four nucleons to three (section 5ad of its notes). Motion is not a fixed weight for each cell.

## 8. Literature

Expansions in connected clusters are standard in statistical mechanics (Ursell 1927; Mayer), and there the weight of a set that falls into separate parts is zero. Shelling orders are in Ziegler, *Lectures on Polytopes*, chapter 8. Both are cited from memory. No search was made for this item; the earlier audits searched for cell weights.
