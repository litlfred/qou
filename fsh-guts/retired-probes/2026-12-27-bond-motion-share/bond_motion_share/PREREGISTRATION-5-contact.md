# Bonds between nucleons that can touch: preregistration 5 (2026-12-24)

Bean `qou-o16c`; issue #18350. Diagnostic only, no parameter chosen.

## The rule

`cells.py` counted a bond for every pair of neighbours without regard to spin. Two like nucleons with equal spins are never alike in space, so they
cannot share a contact bond. The repository already reads the edge weight as a mean over contact states (`SpinIsospinEdgeChannelSplit`, #13407):
strength `V₀₁ = w_like` for isospin 1 with spin 0, `V₁₀ = (4 w_pn − w_like)/3` for isospin 0 with spin 1. The same rule for larger cells: a triangle or
a tetrahedron has weight only if its nucleons can all be alike in space. By exclusion they are then of three, or four, different kinds (spin and
isospin). That contains the model's present rules, "both kinds of nucleon" and "two and two", as its isospin part. So one rule replaces three.

## Calculation

Uniform matter, filled levels, `r₀ = 1.172 fm`, neighbours at `d`. The weight of a cell of different kinds `a, b, …` is the product of the densities times
the part alike in space, `perm(f_ab)/n!`, with `f_aa = 1` and `f_ab² → f(k_a d) f(k_b d)`. At `N = Z` every sum keeps the size it has in the volume energy
(pairs `(2 w_like + 4 w_pn)/[2]`, triangles `8 w_face/4`, tetrahedra `2 w_tet/4`); hinges and octahedra are left out of the `N − Z` part. The motion held at
`N = Z`, `3ε_F/5`, is shared equally by the pairs that can touch. Then `C = a_kin +` the bond parts, for `f` at `d` (main value) and for contact (`f = 1`).

## On paper, before the run

At contact, with equal fillings held, the parts fall as `x²/3` (pairs of equal strength), `x²` (triangles) and `2x²` (tetrahedra). By hand this gives
about `11.7 + 7 + 2 + 5.6 + 3.4 ≈ 30` MeV, without the difference between the two pair strengths.

## Predictions

- **L1** `C` at `d` lies between 26 and 34 MeV.
- **L2** Without triangles and tetrahedra, `C` lies between 19 and 24 MeV.
- **L3** The value at `d` and at contact differ by less than 3 MeV.

Not blind. Known beforehand: the hand estimate; that production uses 23.4 MeV with a surface factor; that the scoring thread finds 23.4 MeV with that
factor too small; and that textbook values for uniform matter are about 30 MeV. The rule was found after a request to fix the symmetry energy, so a good
score alone is not evidence for it.

## Which cell energies are used

`w_face` and `w_tet` of production. No cell energy is derived at present (the thread on the strong binding terms reports three failed routes). So L2, which
uses pairs only, is the part that rests on the pair bond alone.
