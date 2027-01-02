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
- Eqs. (100), (101) state symmetries of the Stokes constants, as observations from the computed series. For `i ≠ j`:
  the constant at the singularity number `k` for `(i,j)` is minus the one for `(ϕ(i),ϕ(j))`, where `ϕ` exchanges 1 and 2,
  and the constant number `-k` for `(i,j)` is minus the one number `k` for `(j,i)`. At the level of single constants
  they already contain the rule below. Eqs. (310), (311) are the versions near `x = 1`. New here is the identity of
  matrices to all orders, with a proof.
- The printed list (99) does not agree with (100): by (99c) the series for (1,3) begins with `q`, so by (100) the one
  for (2,3) must begin with `-q`, but (99f) prints `-21 q`. The factorisation of `S⁺` gives `-q` for (2,3) and `-21 q` for
  (3,1). So (99f) and (99g) look interchanged.
- Fantini and Wheeler (2024) give a proof that such `q`-series are the Stokes matrices, for a family of integrals. The
  page `prop:fivetwo-stokes-unimodular` credits them for 5₂. The reviewer noted that their worked Stokes matrices are for
  other members of the family. This note does not depend on it.
- No statement that the mirror image of 5₂ exchanges 4 and 3 was found in the parts that were read.

In the paper: `thm:fivetwo-stokes-connection` proves that `S⁺` connects the state integral of 5₂ with the one of its
mirror image. `thm:fivetwo-borel-singularities` gives the Stokes constants of the asymptotic series of these integrals as
quotients of entries of `S^±`.

## Derivation

Branches: 1 geometric, 2 complex conjugate, 3 real. Let `P` exchange 1 and 2, and let `F(c)` be the unit upper
triangular matrix with `c` in the place (1,2).

1. The perturbative series of the mirror image are `Φ(-τ)`, up to constant factors. The Borel plane turns by half a
   turn. So the upper Stokes matrix of the mirror image is the lower one of the knot, and its geometric branch is the
   conjugate one of the knot. A half turn keeps the direction of crossing, so there is no inverse. The variable `q`
   becomes `1/q`, and the source writes `S⁻` in the inverse variable, so the series `S⁻(q)` appears with the same `q`. In the order of its own branches it is `P S⁻ P`. This step is analytic. It uses that
   the `q`-series are the Stokes matrices, and the Lean files do not prove it.
2. Write `S⁺ = U F(4)`. The factor `F(4)` belongs to the positive real axis and `U` to the open upper half plane.
3. **Theorem (Lean `mirror`).** `P S⁻ P = Uᵀ F(-4)`, to all orders in `q` and over every commutative ring.

So the mirror image replaces the factor `U` by its transpose and 4 by -4. This is not the transpose of `S⁺`. Also `(P U)² = 1` (Lean `reflection`).

At `q = 0` (Lean `constants`) the constants of the knot are the entries of

```
C = [[ 0,  4,  3],
     [-4,  0, -3],
     [-3,  3,  0]]
```

as in eq. (98), and `C` is antisymmetric. The constants in `P S⁻ P` and `P S⁺ P` are the entries of `-C`. So at `q = 0` every
constant changes its sign. None changes its absolute value, and none moves to another pair of branches.

Beyond `q = 0` this is not so at a fixed power of `q`. The constant of the mirror image at a singularity is minus the
constant of the knot at the complex conjugate point. Example, first order in `q`: the constant for (1,3) is 1 for the knot
and -21 for the mirror image. (By (100) and (101), which the source observed. Checked here at orders 0 and 1 only.)

## What separates 5₂ from its mirror image

The sign of one constant has no meaning by itself, because the sign of each series `Φ` is a choice. The product
`S₁₂ S₂₁` does not depend on any normalisation. It is

- `-48 q + …` for `S⁺`, and `-60 q + …` for `P S⁻ P`.

Hence (Lean `not_diagonal`): over a domain in which 12 is not zero, no diagonal matrix with entries `d₁, d₂, d₃`, which
may be power series in `q`, turns `S⁺` into `P S⁻ P`, unless `d₁ = 0` or `d₂ = 0`.

At `q = 0` the cyclic product `C₁₂ C₂₃ C₃₁` is `4 · (-3) · (-3) = 36` for 5₂ and -36 for the mirror image. Its sign does not
depend on the signs of the series. The number 36 depends on the branch of `V(σ₃)` modulo `4π²` that the source uses.

For 4₁, which equals its mirror image, the same rule holds with 3 in the place of 4. There `U₂₁ = -U₁₂`, and the sign
change of one series turns `(U, 3)` into `(Uᵀ, -3)` (Lean `mirror_is_sign_change`). With two branches there is no
cyclic product of three constants.

## Consequence for the two pages

The involution `(4,3) ↦ (3,4)` in the two propositions is not the mirror image. What is left of them is that `4 ≠ 3`
and that a symmetric function takes equal values on `(4,3)` and `(3,4)`. The reading of 7 as the even part and of 1 as
the odd part under the mirror image has no basis.

Proposed text (not applied, needs the owner's tap):

> **Proposition (the mirror image of 5₂).** *Let `P` exchange the first two indices, let `F(c)` be the unit matrix with
> `c` in the place (1,2), and put `U = S⁺ F(-4)`. (1) `P S⁻ P = Uᵀ F(-4)` and `(P U)² = 1`. (2) At `q = 0` the constants in
> `S⁺` and `S⁻` form the antisymmetric matrix `C`, and those in `P S⁻ P` and `P S⁺ P` form `-C`. (3) The product of the
> entries (1,2) and (2,1) is `-48 q + …` for `S⁺` and `-60 q + …` for `P S⁻ P`. So no invertible diagonal matrix `D` over the
> Laurent series in `q` gives `D S⁺ D⁻¹ = P S⁻ P`. For 4₁ a change of sign of one series does.*
>
> Remark. If the `q`-series are the Stokes matrices of the perturbative series, then `P S⁻ P` is the upper Stokes matrix
> of the mirror image. At `q = 0` each constant between different branches then changes its sign and keeps its absolute
> value.

With it, both old propositions and their proof pages go to the Recycle Bin. Their labels are also used in
`fivetwo-stokes-unimodular` (the sentence on the ordered pair), `fivetwo-three-sevens` (title and text: the 7 as a sum over
"chirality blocks"), `intro-fivetwo-stokes-and-collision-sdp`, `intro-fivetwo-habiro-identities`,
`knot-stokes-data-signpost`, `phi-q-lepton-mass-tower-intro`, the two chapter manifests and `definition-index.md`.

Lean: `QOU/Nuclear/DTChiralityBarInvolutionLink.lean` takes the exchange (`dt_mirror_swap`) as a hypothesis and calls it
a fact of the literature. For 5₂ it is not. No instance for a knot is declared, so nothing false is proved, but the
docstring needs the correction. `ChiralityGradedCount` and the files that import it should be read for the same words.

## Checks

- A computation with exact fractions, apart from Lean (script not kept in the repository), orders 0 to 8 in `q`: `(S⁺)ᵀ S⁻ = 1`, `(P U)² = 1` and
  `P S⁻ P = Uᵀ F(-4)` all hold.
- Both Lean files compile without `sorry`. Axioms: `propext`, `Classical.choice`, `Quot.sound`.

- An independent reviewer derived step 1 from the conventions of the source, repeated the computation through order
  4, and found the sentence on absolute values too broad. It is corrected above. The argument with `S₁₂ S₂₁` is the reviewer's.

## Not settled

Step 1 of the derivation is an argument, not a formal proof.
