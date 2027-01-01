# Cap and cup as lids over a facet of Bring's surface, from the vacuum ring

Owner question, 2026-12-28 (thread "Derive facet cap and cup from vacuum ring"), verbatim:
*"so I have been using wrong interpretation of cap and cup. those are the things that cap and cup
the facets of the brings surface (e.g. middle one) that is then subdivided into teatrahera w/
Pentagon center. electric network can be built and extend up into that volyume"*, *"and QOU
axioms"*, *"can we derive something like that working on vacuum ring?"*, *"like partiepl
ineteraction is cap, cup, network,?"*, and *"also corpus already has description of particle
interaciton intes of time step along q-spiral Hueng, intersection, shared volume of two particles,
then charge/discharge/rebound, they twisted into each otehr"*.

This is an analysis. It changes no paper content. Probe:
`computations/probes/facet_lid_bipyramid/` (preregistered, exact sympy).

## Literature first

* Closing a diagram with cup (coevaluation) and cap (evaluation) gives an element of
  `End(1)`: the quantum trace of any rigid (pivotal) monoidal category (Turaev, *Quantum
  invariants of knots and 3-manifolds*, 1994; Etingof–Gelaki–Nikshych–Ostrik, *Tensor
  categories*, 2015, §4.7).
* Open electrical circuits form a hypergraph category (cospans), so every object has its own cap
  and cup, and composition is gluing followed by Kron reduction (Baez–Fong, *A compositional
  framework for passive linear networks*, arXiv:1504.05625, Theory Appl. Categ. 33 (2018)).
* A triangulated 3-dimensional volume whose tetrahedra carry 6j-symbols is the Turaev–Viro state
  sum (Turaev–Viro, Topology 31 (1992)); it is invariant under Pachner moves, so the subdivision
  does not matter, but it needs a spherical *fusion* category (finitely many simple objects).

None of these three is in `library/` (checked `library/INDEX.md` for Turaev, Viro, Baez, Fong,
"passive linear", Kron); they are cited from the literature, not from held sources.

## What the corpus already has

`prop:high-energy-impact-folding-rebound` (`q-geometry/high-energy-impact-folding-rebound.md`),
item 5, is already the owner's picture for a *triangular* facet: two approaching excitations come
in along Huygens kite tails (whose closed heads contribute nothing), meet at a point, and the
point resolves into a shared facet `Δ²` with a chiral q-tetrahedron above it (spokes of
conductance `q`) and an anti-chiral one below it (spokes `q⁻¹`). The equatorial potential is
`(q + q⁻¹) φ_eq = q V₊ + q⁻¹ V₋`, no current runs in the facet, the apex-to-apex conductance is
`3/[2]_q`, and closing the axial bond (Pachner 2→3) raises it to `(3 + [2]_q)/[2]_q`. Items 3 and
4 are the fold and rebound. The owner ruling of 2026-12-03 states all of this as gluing of
electrical networks, with no physical claim.

So the reading "an interaction is cap, then a network in the shared volume, then cup" has the same
shape as that result: the upper lid is the chiral cone, the lower lid the anti-chiral cone, the
network sits in the bipyramid between them, and the fold/rebound acts on it. What is new in the
owner's message is (i) the facet is a pentagon of Bring's surface, and (ii) the volume is cut into
tetrahedra that share the pentagon centre.

## What the probe establishes (exact)

Facet = n-gon with centre `c`, lids `t` (above, spokes `q`) and `b` (below, spokes `q⁻¹`), cut
into 2n tetrahedra `(c, vᵢ, vᵢ₊₁, t)` and `(c, vᵢ, vᵢ₊₁, b)`, all sharing `c`. Rim and
centre-to-corner conductances `r`, `s` arbitrary. `δ = q + q⁻¹`.

| | statement | result |
|---|---|---|
| P1 | `C_eff(t, b) = (n+1)/δ` for all `r, s` (n = 3, 4, 5) | pass |
| P2 | without a centre, n tetrahedra round a direct axis of conductance `a`: `n/δ + a`; equal to P1 iff `a = 1/δ` | pass |
| P3 | every equatorial vertex sits at `q/δ`; no current in the facet | pass |
| P4 | removing the two lids (Kron) adds `δ/(n+1)` between every pair of facet vertices | pass |
| P5 | one path cap → corner → cup has resistance `q⁻¹ + q = δ` | pass |
| P6 | whole Bring surface (24 pentagons, 30 vertices, 60 edges from the S₅ dart model), all upper lids joined, all lower lids joined: `C_eff = 144/δ`, with `120 = 24·5 = |S₅|` corner incidences | pass (exact in q; r, s checked at three points) |

## Answer: what follows, what is a choice, what is open

**Follows from the axioms (no choice).**

1. In a rigid monoidal category, "cup, then a morphism `f`, then cap" is an element of the vacuum
   ring `End(1)`; for the fundamental strand with nothing in between it is the loop value `δ`.
   So *if* an interaction is read as cup–network–cap, its value is a vacuum-ring scalar.
2. The bar involution of the aether ring, `q ↦ q⁻¹ = δ − q`, exchanges the two lids. Everything
   in P1–P5 that is bar-invariant (`δ`, `1/δ`, `δ/(n+1)`) lies in the fraction field of the vacuum
   ring `k = ℤ[δ]`; only the equatorial potential `q/δ` needs the aether ring `k_q`. That is the
   precise sense in which the lid network "works on the vacuum ring": its observable responses
   between the two lids are bar-invariant.
3. P5: the resistance of one cap-then-cup path through a corner equals the loop value `δ`. The same
   two numbers `q`, `q⁻¹` are the pivotal weights `K = diag(q, q⁻¹)` of the cup vector `Ω_K` in
   `rem:braid-closure-physical-reading`, whose trace is `δ`. Two parallel channels `q`, `q⁻¹` add to
   `δ` (conductance); in series they give resistance `δ`.

**Needs a named choice.**

* Spoke conductances `q` above and `q⁻¹` below on a *pentagon*. The corpus fixes them for a
  triangle (item 5); extending them to a pentagon with a centre is a choice. The rim and centre
  conductances do not matter for P1–P4.
* Centre or no centre. Electrically the two cuttings agree only if the direct axis bond carries
  `1/δ` (P2), which is exactly the series of the two half-spokes `q`, `q⁻¹` through the centre. So
  the centred cutting is the self-consistent one; this is an argument, not a derivation.
* Identifying a lid (a cone of conductances) with the categorical cap/cup (a morphism to or from
  `1`). The Baez–Fong cap and cup on circuits are a different structure (Frobenius, self-dual), and
  their closed scalar is trivial in Lagrangian relations, so a functor to `k` (for example a
  Kirchhoff spanning-tree weight) must be chosen.
* Which facet (the owner's "middle one"): Bring's map is regular, so every pentagon is equivalent
  under `S₅`; the choice affects only where the picture is drawn.

**Open.**

* A Turaev–Viro reading of the volume (6j-symbols on the tetrahedra, independent of the cutting)
  needs a fusion category. At generic `q` the Temperley–Lieb category has infinitely many simples,
  so this needs a root of unity or a truncation, neither fixed by the axioms.
* The union of the 24 lid-pairs is not a 3-manifold unless the apices are identified; identifying
  all upper and all lower apices gives the suspension of the genus-4 surface, whose apex links are
  genus-4 surfaces (a pseudo-manifold). Whether the lids should be per facet or shared is open.
* Matching the phases (approach along the q-spiral, meeting, shared volume, charge, discharge,
  rebound) to cup, network, cap one by one is a reading of item 5 above; no theorem states it.

## Suggested next steps (each needs the owner's OK)

1. Lean, ring-first: the n-gon lid identities P1–P4 over a field with `q ≠ 0`, `δ ≠ 0`, general
   `n` (cone conductances; P1 is a sum of `n + 1` series pairs).
2. Add the pentagon/Bring case to `prop:high-energy-impact-folding-rebound` item 5 as a further item,
   with the centred cutting and the `1/δ` axis argument.
3. Decide whether lids are per facet or shared (suspension).
