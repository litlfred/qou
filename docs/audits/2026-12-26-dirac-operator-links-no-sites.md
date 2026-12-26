# Can the paper's Dirac operator move a nucleon between lattice sites? (2026-12-26)

**Beans:** `qou-v0gn`, `qou-cojh` (both stay open). **Issue:** #20163. **Scope:** Lean and this note. Nothing is wired; no number,
scorecard row or paper text changes. No measured value is used.

**Lean:** general algebra in `MathlibExt/CategoryTheory/ModuleConnectionRegion.lean`, `MathlibExt/CoactionOperator.lean` and
`MathlibExt/DerivationFunctions.lean`; the rest in `QOU/Nuclear/SiteRegionWall.lean` and `QOU/Nuclear/NucleonMotion.lean`. No `sorry`; axioms at most `propext`, `Classical.choice`, `Quot.sound`.

## Result

1. **The Dirac operator links no two sites**, whether a site is a label beside the aether or a point of it.
2. **Motion is allowed but has no operator.** The owner ruling of 2026-12-23 lets nucleons spread over several sites and names no
   operator. N47 gives the lattice and its spacing.
3. **The surface is not fixed by hopping alone.** Once a hopping rule is added, a hard and a free wall both satisfy it.
4. **Three added statements fix the operator up to one number** (section 4). They are not adopted here.

## 1. A connection commutes with every region

Take a connection `d : A -> A (x) Omega` with the two-sided Leibniz rule, functions passing one-forms by the braiding
(`def:categorical-connection`), and a module connection on `E` (`def:categorical-module-connection`). A *region* is an idempotent
`p : A -> A` of the category, linear on both sides.

`d` commutes with `p`, and every module connection commutes with the matching projection of `E`. So does the Reeb term `P`, when its
right action respects the region.

*Why.* Put `F = d p - p d`. The products `p(a) b`, `a p(b)` and `p(a) p(b)` are all `p(ab)`, so the Leibniz rule computes `F(ab)` in three
ways. Together they give `F(ab) = 2 p(F(ab))`. Applying `p` gives `p(F(ab)) = 0`, hence `F(ab) = 0`; put `b = 1`. There is no division.

On the functions on a finite set, with one action on forms, every derivation is zero.

Lean: `Region.proj_comp_of_isDerivation`, `RegionOn.proj_comp_of_isModuleConnection`, `RegionOn.proj_comp_reeb`,
`derivation_functions_eq_zero`.

## 2. Sites as a label

By the ruling of 2026-12-21 the kinetic operator is the twisted Dirac operator of the frame coaction, on `A (x) X`. Let `X = Y (x) M`, with `M`
the functions on the sites, and let the coaction ignore `M`. Every linear map of `M` then respects the coaction, and the operator commutes with
every map that does. So it is the same on every site and links none.

This covers operators of the form `T(S) o (L (x) 1) o T(id)`, with `T(u)(a (x) x) = a u(x_(-1)) (x) x_(0)` and any linear `L`, `S`. That each entry of
the Dirac matrix has this form is by hand.

Lean: `labelled_natural`, `T_natural`, `rTensor_natural`, `T_no_hop`; for any natural family, `natural_no_hop`.

## 3. Sites as points of the aether

A point is an algebra map from `O_q(SL_2)` to a commutative domain.

- When `q^2` is not 1, every point has `b = c = 0` and `a d = 1` (`points_on_torus`). A point is one invertible number, and nothing given
  chooses one for each site of the rank-three lattice.
- `y = 1 + k b c` has the value 1 at every point, as the element 1 does (`value_at_points`). But `P 1 = 0` and `P y = r y` with
  `r = (q^3 + q^-3 - q - q^-1)/[2]`, not zero when `q^4` is not 1 (`spin_one_value`). So `P` induces no operator on the functions on any non-empty
  set of points (`no_descent`).
- By hand: closing the spinor strand of `D` gives `[2] P`, so `D` induces none either.

Cited or by hand, not in Lean: the values of `P` on the Peter-Weyl blocks, and that the weight-zero element of the spin-one block has the form
`1 + k b c`. The elements of degree at most two and weight zero on both sides are spanned by `1` and `b c`; the counit is 1 on this matrix coefficient
and 0 on `b c`.

## 4. With hopping added

**The wall.** Let a one-form on a contact `(x, y)` be multiplied by `a(x)` from the left and `a(y)` from the right. For waves that vanish off a
region, the connection that sees the empty sites and the one that sees only contacts inside the region both satisfy this rule. Their contractions
differ by the weight of the contacts that leave the region, and they are different (`hard_isBondConnection`, `free_isBondConnection`,
`contract_free_sub_hard`, `exists_hard_ne_free`).

**The operator.** Ask that an operator on functions on the sites links only touching sites, has the same weight on every contact, and does not act on
the constant wave. Then it is `t` times the Laplacian of the contacts (`eq_smul_laplacian`), with `t` free, zero included (`laplacian_links`). Asked for the
sites of the nucleus, the last condition gives the free wall. This agrees with `2026-12-06-weyl-boundary-condition-from-complex.md`, which reads
the free wall off the finite complex. That three conditions are the fewest possible is not proved.

**Not a new binding term.** By the ruling of 2026-12-24 (07:09Z) the bond energies already include the motion. Such an operator could add only its change
with `N - Z`.

## 5. A near miss

`prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb` identifies the lattice of N47 with the root lattice of Wigner's `sl_4`, and its nearest neighbours
with the roots. A weight of `sl_4` is a spin and isospin state. A text search of the paper and the rulings found no statement that it is the position
of a nucleon.

## Literature

- A. Dimakis, F. Mueller-Hoissen, *Discrete differential calculus, graphs, topologies and gauge theory*, hep-th/9404112 (abstract read). A calculus on
  a discrete set is a choice of arrows between its points: the hopping rule of section 4.
- M. Dubois-Violette, P. Michor, *Connections on central bimodules in noncommutative differential geometry* (1996), cited by `ModuleConnection.lean`.
- Corpus: `2026-12-06-weyl-boundary-condition-from-complex.md`, `2026-12-06-heavy-asymmetry-a-shape.md`,
  `2026-12-06-discrete-ladder-heavy-drift.md`, `2026-12-23-hop-size-and-on-site-cost.md` (the hop size, on a premise),
  `2026-12-23-pauli-ladder-spacing-not-fixed.md`.
