# The many-body coupler as one exact premise (U-mb, bean qou-nyo9)

Status: candidate premise, **not adopted** (owner card 2026-12-26 14:15Z: "Don't add it, record it"). The Lean file stays on branch `claude/many-body-coupler-premise`, unmerged.

## Statement

Write the binding of a nucleon set `X` through cell terms, `B(X) = Σ_{Y ⊆ X, |Y| ≥ 2} u(Y)`. Every
cost on finite sets has exactly one such expansion (Lean `cellTerms_unique`), so the expansion assumes
nothing. The premise **CellLocalCoupler** says:

1. *Locality.* `u(Y) = 0` unless `Y` is a cell of the contact complex: a bond, a face, a tetrahedron or
   an octahedron of the packing.
2. *Covariance.* Cells of the same type (shape and isospin content) carry the same term.

Lean: `QOU/Nuclear/ManyBodyCouplerPremise.lean`, class `CellLocalCoupler`. It has no instance and no
numerical value. It holds over every commutative ring, with no division.

## What follows

- `pairwise_of_no_higher`: with no cell of three or more nucleons, the binding is the bond count.
- `triple_eq`: `B{a,b,c}` is the three bond terms plus one connected three-body term.
- `connected_term_free`: shifting the three-body term by any `r` leaves every pair binding unchanged and
  moves `B{a,b,c}` by `r`. Bond data never fix a connected part.

## What it leaves free

It leaves one number per higher cell type (faces ppn and pnn, the tetrahedron ppnn, the octahedra). The
premise only cuts arbitrary set functions down to that list. It does not give any of the values. Three
corpus routes do not supply them: Turaev–Viro with the ruled label, the cup–cap trace, and the tower
cumulants (2026-12-24). Effective field theory also needs a three-body constant that two-body data
cannot fix (Bedaque, Hammer, van Kolck, PRL 82 (1999) 463). Fitting the values is forbidden. So adopting
the premise names the shape of the unknown but leaves the unknown open.
