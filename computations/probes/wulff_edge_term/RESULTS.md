# Edge term of the lowest-energy lattice shape: results

Run of 2026-12-24, `edge.py`, witness `edge.out.json`. No measured value enters the script. Nothing is wired.

**Result.** For the production cell energy at N = Z, the largest binding over clusters of A sites is

B(A) = 15.3788 A − 18.2116 A^(2/3) + 1.5294 A^(1/3) + 3.104 + … MeV.

| Coefficient | Value (MeV) | Before |
|---|---|---|
| a_vol | 15.378765 | the same |
| a_surf | 18.211575 | 18.360107 (`wulff.py`) |
| a_edge | −1.529389 | not known |
| constant | +3.1036 in B | not known; not preregistered, found while checking P3 |

**How it follows.** On the clusters |x|+|y|+|z| ≤ n, |x|,|y| ≤ a, |z| ≤ b the deficit a_vol A − B is exactly one quadratic polynomial in
(n, a, b), and A is a cubic one. The polynomial from ten clusters gives eleven others to more than 40 digits. The rest is the minimum of the
first at a fixed value of the second. It is a closed form: the quadratic part of the deficit is s · ∇V₃, with V₃ the cubic part of A and s the
three facet energies, so the best shape is proportional to s (Wulff's rule) and a_surf = 3 V₃(s)^(1/3). One linear solve gives the next two terms.

**Why a_surf changes.** The proton planes are the planes of constant z. A (001) facet cuts four pair contacts per site, a (100) facet two pair and
two like contacts, so their energies differ. `wulff.py` used the (001) value for all six. The best shape is slightly flattened across the
planes: a/n = 0.6783 and b/n = 0.7195.

**Sharp edges are best.** Cutting one, two or three layers of rows from any of the four kinds of edge raises a_edge by 0.60 to 5.7 MeV
(table in the witness). Other edge patterns were not tried, so a_edge is proved to be the minimum only among these.

**Predictions.** P1 held (the (100) facet costs less than the (001) facet). P2 held (−1.53, smaller than the ball's 4.34). P3 held: the best clusters up to
A = 35947 stay within 0.6 to 3.1 MeV of the three terms, all on the side of more binding, which is the constant +3.10.

## Effect on the errors, for information

2477 nuclei under the bulk rule, medians in percent. Beta is the difference of the model's bindings. The Coulomb energy is the site sum at 1.172 fm of
`one_density_every_term`, computed for a ball. Symmetry, pairing and shell terms are production's unless stated.

| Terms replaced | Binding | Beta | Alpha |
|---|---|---|---|
| none (production) | 0.54 | 12.0 | 17.9 |
| volume, surface 18.360, Coulomb | 1.19 | 33.7 | 40.7 |
| volume, surface 18.212, Coulomb | 0.82 | 33.7 | 39.2 |
| **volume, surface 18.212, edge, Coulomb** | **0.40** | **33.7** | **37.8** |
| the same with the constant | 0.43 | 33.7 | 37.8 |
| volume, surface, edge, Coulomb, and the isospin symmetric symmetry term | 0.71 | 55.7 | 39.0 |

With volume, surface, edge and radius all taken from the lattice, the median binding error is below production's, whose volume and surface terms come from
a regression on eight listed clusters. The beta and alpha errors get worse. A term that depends only on A cannot change beta; that error comes from the symmetry
energy, which is too soft at this radius. The radius itself rests on the named choice N47.

## Limits
- The coefficients are for the best shape at each A. A real cluster of A sites lies on or below this curve.
- The Coulomb energy of the faceted shape is not used, and its effect on the best shape is ignored.
