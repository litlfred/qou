# What the mirror image does to the Stokes constants of 5₂

Research note, 2027-01-02. No page is changed by this branch. Lean: `QCalculus/FiveTwoStokesMirror.lean` and
`QCalculus/FigureEightStokesMirror.lean`.

## Question

Two pages say that the mirror image (equivalently `q → 1/q`) exchanges the two Stokes constants 4 and 3 of 5₂:

- `prop:fivetwo-dt-spectrum-split` (geometry volume, knot-stokes-data),
- `prop:dt-spectrum-bar-eigenspace` (standard-model volume, mass-archimedean-realisation).

What does the mirror image do?

## Literature

Garoufalidis, Gu, Mariño, *Peacock patterns and resurgence in complex Chern-Simons theory*, arXiv 2012.00062.

- Eqs. (96), (97) factor `S⁺(0)` and `S⁻(0)` into elementary factors, one for each pair of branches. Eq. (98) collects
  the constants in one matrix with the entries 4, 3, -4, -3, -3, 3. So 4 belongs to the pair (1,2) and 3 to the pair
  (1,3). Both occur in `S⁺(0)` and both occur in `S⁻(0)`, up to sign.
- Eqs. (310), (311) state symmetries of the Stokes constants under the exchange of the geometric and the conjugate
  branch. They are stated there as observations.
- No statement about the mirror image of 5₂ exchanging 4 and 3 was found there.

## Derivation

Branches: 1 geometric, 2 complex conjugate, 3 real. Let `P` exchange 1 and 2, and let `F(c)` be the unit upper
triangular matrix with `c` in the place (1,2).

1. The perturbative series of the mirror image are `Φ(-τ)`, up to constant factors. The Borel plane turns by half a
   turn. So the upper Stokes matrix of the mirror image is the lower one of the knot, and its geometric branch is the
   conjugate one of the knot. In the order of its own branches it is `P S⁻ P`. This step is analytic. It uses the
   conjecture of the source that the `q`-series are the Stokes matrices, and the Lean files do not prove it.
2. Write `S⁺ = U F(4)`. The factor `F(4)` belongs to the positive real axis and `U` to the open upper half plane.
3. **Theorem (Lean `mirror`).** `P S⁻ P = Uᵀ F(-4)`, to all orders in `q` and over every commutative ring.

So the mirror image replaces `U` by its transpose and 4 by -4. Also `(P U)² = 1` (Lean `reflection`).

At `q = 0` (Lean `constants`) the constants of the knot are the entries of

```
C = [[ 0,  4,  3],
     [-4,  0, -3],
     [-3,  3,  0]]
```

as in eq. (98), and `C` is antisymmetric. Those of the mirror image are `-C`. Every constant changes its sign. None
changes its absolute value, and none moves to another pair of branches.

## What separates 5₂ from its mirror image

The sign of one constant has no meaning by itself, because the sign of each series `Φ` is a choice. A cyclic product
does not depend on that choice. At `q = 0`:

- `C₁₂ C₂₃ C₃₁ = 4 · (-3) · (-3) = 36` for 5₂, and -36 for the mirror image.

To all orders (Lean `not_diagonal`): over a domain in which 6 is not zero, no factors `d₁, d₂, d₃`, which may be power
series in `q`, turn the data `(U, 4)` into `(Uᵀ, -4)`, unless `d₁ = d₂ = 0`. The reason is that the data force
`d₁ = -d₂` and `d₁ (U₁₃ U₃₂ + U₂₃ U₃₁) = 0`, and the series in the bracket begins with `6 q`.

For 4₁, which equals its mirror image, the same rule holds with 3 in the place of 4. There `U₂₁ = -U₁₂`, and the sign
change of one series turns `(U, 3)` into `(Uᵀ, -3)` (Lean `mirror_is_sign_change`). With two branches there is no
cyclic product of three constants.

## Consequence for the two pages

The involution `(4,3) ↦ (3,4)` in the two propositions is not the mirror image. What is left of them is that `4 ≠ 3`
and that a symmetric function takes equal values on `(4,3)` and `(3,4)`. The reading of 7 as the even part and of 1 as
the odd part under the mirror image has no basis.

Proposed text (not applied, needs the owner's tap):

> **Proposition (the mirror image of 5₂).** *Let `S⁺ = U F(4)`. (1) `P S⁻ P = Uᵀ F(-4)` and `(P U)² = 1`.
> (2) At `q = 0` the constants form the antisymmetric matrix `C` above, and those of `P S⁻ P` and `P S⁺ P` form `-C`.
> (3) No change of normalisation of the three series turns `(U, 4)` into `(Uᵀ, -4)`. For 4₁ a change of sign of one series
> does this.*
>
> Remark. If the `q`-series are the Stokes matrices of the perturbative series, as the source conjectures, then
> `P S⁻ P` is the upper Stokes matrix of the mirror image. Each constant between different branches then changes its
> sign and keeps its absolute value. The product `C₁₂ C₂₃ C₃₁` is 36 for 5₂ and -36 for its mirror image.

With it: both old propositions go to the Recycle Bin. The pages that use them need new links or sentences:
`fivetwo-stokes-unimodular` (the sentence on the ordered pair), `fivetwo-three-sevens` (the 7 as a sum over "chirality
blocks"), `intro-fivetwo-stokes-and-collision-sdp`, `intro-fivetwo-habiro-identities`, `knot-stokes-data-signpost`,
`phi-q-lepton-mass-tower-intro`.

## Checks

- An independent computation with exact fractions, orders 0 to 8 in `q`: `(S⁺)ᵀ S⁻ = 1`, `(P U)² = 1` and
  `P S⁻ P = Uᵀ F(-4)` all hold.
- Both Lean files compile without `sorry`. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

## Not settled

The identification of the `q`-series with the Stokes matrices of the resummed series stays a conjecture of the source.
For the first singularities the page `thm:fivetwo-borel-singularities` gives the signs +4 and -4 on the two sides, in
agreement with the rule.
