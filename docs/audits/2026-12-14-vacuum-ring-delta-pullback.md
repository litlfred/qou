# Pulling bar-invariant quantities back to the vacuum ring and δ (2026-12-14)

Issue #14267, stacked on #14266 (issue #14247). Owner, verbatim: *"q is (point in) in
quadratic extension of vacuum ring"*, *"I meant x² − δx+1"*; cards *"Separate follow-up PR"*,
*"Start now, stacked branch"*.

## Literature

- q-integers as Chebyshev polynomials of the second kind in q + q⁻¹: standard; Kassel,
  *Quantum Groups* (1995), §VI.1 (`kassel1995`).
- Temperley–Lieb categories over ℤ[δ] with q a root of x² − δx + 1 (loop value δ = −[2] or
  +[2] by convention): Kauffman–Lins (1994), Turaev (1994) (`kauffman-lins1994`,
  `turaev1994`); the corpus convention is e = q − σ with loop value +[2]_q (owner ruling
  2026-11-30).
- Galois descent along k ⊂ k[x]/(x² − δx + 1): the bar involution x ↦ δ − x; fixed points
  equal k when 2 is a non-zero-divisor (standard; not stated in this PR).

## What this PR proves

`QOU/StandardModel/VacuumRingDescent.lean` and `prop:q-integers-over-vacuum-ring`:
qⁿ + q⁻ⁿ = s_n(δ), qⁿ − q⁻ⁿ = h·u_n(δ), [n]_q = u_n(δ), h² = δ² − 4, 1 + h² = δ² − 3,
Cassini u_{n+1}² − u_n u_{n+2} = 1, q(δ − 2) = (q − 1)², and the vertex cubic
(V − 1)(V² + (δ² − 3)V + 1) = 0 over k. Rewritten in this PR: `prop:photon-cartan-split`
(closing paragraph), `prop:aether-parameter-formal-group` (closing paragraph).

## Not claimed

The Markov parameter z = q³/(q² + 1) is not bar-invariant, so raw Markov-trace values are
not claimed to lie in k. Schur elements c_(3) = q³[2][3], c_(1³) = q⁻³[2][3] carry q^{±3};
only conditioned (normalised) quantities can descend, and that is not proved here.

## Backlog: blocks that write 1 + h² (candidates for δ² − 3)

Later batches, at most 15 blocks per PR (owner rule 2026-12-10). Count = occurrences.

| block | count |
|---|---|
| `appendix-knot-periodic-table/knot-operator-basis-table.md` | 1 |
| `appendix-knot-periodic-table/knot-operator-products-figure.md` | 1 |
| `appendix-mass-binding-algorithms/collision-height-sdp-certificate.md` | 1 |
| `appendix-standard-model/sm-params-higgs.md` | 1 |
| `brings-surface/borromean-photon-factorisations.md` | 1 |
| `brings-surface/photon-cartan-split.md` | 2 |
| `brings-surface/q-integers-over-vacuum-ring.md` | 2 |
| `introduction/intro-gg-hadron-highlights.md` | 1 |
| `introduction/intro-sm-26-parameters.md` | 1 |
| `knots-particles-confinement/categorical-meson.md` | 1 |
| `knots-particles-confinement/confined-particle-examples.md` | 1 |
| `knots-particles-confinement/confined-particle.md` | 3 |
| `knots-particles-confinement/electron-higgs-conjugation.md` | 2 |
| `knots-particles-confinement/electroweak-higgs-torus-link-triplet.md` | 1 |
| `knots-particles-confinement/gamma-gamma-endpoint-selection-proof.md` | 2 |
| `knots-particles-confinement/gamma-gamma-endpoint-selection.md` | 5 |
| `knots-particles-confinement/lepton-ladder-relation.md` | 5 |
| `knots-particles-confinement/lepton-meson-parallel.md` | 1 |
| `knots-particles-confinement/photon-pair-cubic.md` | 2 |
| `knots-particles-confinement/q-normal.md` | 1 |
| `mass-endomorphism/figure-eight-branching-rule-proof.md` | 1 |
| `mass-endomorphism/knot-factor-borromean-composite.md` | 1 |
| `mass-theory/borromean-two-photon-factorisation.md` | 3 |
| `mass-theory/ground-state-ordering-derivation.md` | 1 |
| `mass-theory/ground-state-ordering-table1-data.md` | 1 |
| `mass-theory/photon-vertex-sl2.md` | 2 |
| `mass-theory/three-halves-structural-factor-proof.md` | 3 |
| `mass-theory/three-halves-structural-factor.md` | 4 |
| `mass-theory/trace-flavour-no-go.md` | 1 |
| `mass-theory/transfer-matrix-identities-context.md` | 1 |
| `mass-theory/transfer-matrix-identities-proof.md` | 1 |
| `nuclear-interactions/borromean-diquark-quadrupole-split-proof.md` | 2 |
| `nuclear-interactions/borromean-diquark-quadrupole-split.md` | 3 |
| `nuclear-interactions/light-nuclei-v3-bond-deficit-proof.md` | 2 |
| `nuclear-interactions/light-nuclei-v3-bond-deficit.md` | 3 |
| `observations/deuteron-counit-skein-binding.md` | 1 |
| `observations/higgs-t28.md` | 1 |
| `predicted-spectra/breit-wheeler-pair-production.md` | 1 |
| `predicted-spectra/meson-to-proton-via-borromean.md` | 1 |
| `quantum-networks-and-entanglement/kenyon-angle-divided-powers-proof.md` | 1 |
| `quantum-networks-and-entanglement/kenyon-angle-divided-powers.md` | 1 |

A further 172 blocks write [3]_q, which is δ² − 1; those are listed by
`grep -rlE "\[3\]_q" --include=*.md folio/quantum-observable-universe` and are not rewritten
mechanically: a rewrite is worth making only where it shows that a statement lives over k.
