# Weighting contact cells by q-dimension does not give a new symmetry-energy shape (2026-12-19)

Bean qou-8d6i, lead 2 (q-dimension variant). Scope (a), diagnostic; nothing wired, no measured value in any derived
statement. Preregistration, probe and outcome: `computations/probes/weighted_surface_fraction/`. Lean:
`QOU/Nuclear/WeightedSurfaceFraction.lean`.

## Literature
Myers-Swiatecki 1966; Danielewicz-Lee 2009 (0807.3743, held): a_A(A) = a_V/(1 + k A^(-1/3)). Corpus: bean qou-8d6i §3
(contact fraction shape, distance 1.17, not significant), `2026-12-06-mixed-cell-counting-heavy-asymmetry.md`.

## Derived (Lean, sorry-free, division-free over an ordered commutative ring)
* `weighted_eq_of_uniform`: a uniform weight cancels from a single-type proportion.
* `weighted_ge_of_each_ge`, `weighted_le_of_each_le`: weighted totals keep any bound that every cell type satisfies, so a
  weighted surface fraction stays between the smallest and largest per-type fraction, whatever the weights.

## Measured (production FCC radial ordering, exact counts, mpmath distances)
Contact 1.168, triangle 0.836, tetrahedron 0.916; q-dimension weightings 0.909 to 0.922; decoy 5th percentile 0.889,
best decoy 0.865 (post hoc). Prediction W3 (no weighting reaches the 5th percentile) failed at the triangle corner only.

## Verdict
The q-dimension version of the surface fraction is the counted one up to a few percent, and no q-dimension weighting is
significant against the literature softening family. The triangle corner is a scanned best case, and the family's own
best member is nearly as close, so it is not evidence for a reading. The symmetry term's size and scale are untouched:
still the Pauli ladder's ε_F (see `2026-12-07-kostant-killing-symmetry-shape.md`).

## Bean status refresh (corpus-grep, this session)
The bean's §8 list is behind the corpus: G2 was executed (§3l), G5 by `computations/probes/g5_isospin_stabilizer/`
(2026-12-04), the Kostant lead by `2026-12-07-kostant-killing-symmetry-shape.md`, and the T = 0 pair link to ¹⁰Be and ¹⁴C
by PR 16029 amendment 2. Still open: the energy scale (one ε_F), the T = 0 pn pair term, the two-coupling SU(4) scale g,
and the electrical-network ceiling.
