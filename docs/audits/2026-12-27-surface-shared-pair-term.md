# The pn pair term is not shared over production's surface (bean qou-8d6i)

2026-12-27. Preregistered in `computations/probes/surface_shared_pair_term/PREREGISTRATION.md`.
Follows `docs/audits/2026-12-27-wigner-contact-count-oddodd.md` (PR 20541). Scope (a). Nothing
wired. AME values are used only for comparison.

## Literature

The T = 0 pn pair term in the double difference is the Wigner (congruence) energy. Satuła,
Dean, Gary, Mizutori and Nazarewicz, "On the origin of the Wigner energy", Phys. Lett. B 407
(1997) 103, discuss its size and fall with A. A slower-than-1/A fall is the shape this audit
tests, with the sharing set counted on production's own cluster. Citation details are from memory
and not checked against the library (arxiv.org is not reachable here).

## Question

PR 20541 found that an even share of the odd pair's contact energy over all A nucleons falls too
steeply (×4.64 from A = 10 to 58, measured ×3.10), and the bean's backup note found that one
undiluted pair is flat. Does sharing over a set that grows more slowly than A give the measured
shape? Two derived sets were tested. The first is the surface sites S(A) of production's cluster.
The second is the open layer Ω(A) of the layered folding.

## Answer

Neither set gives a flat product. Coefficients of variation over 13 nuclei (A = 10 to 58):

| share over | CV of D_AME × count | A = 10 / A = 58 |
|---|---:|---:|
| surface sites S | 0.230 | 0.646 |
| open layer Ω | 0.249 | 0.931 |
| all nucleons A | 0.257 | 0.535 |

The surface share fails S1 and S2. The reason is structural, not a matter of size: below
A ≈ 60, production's cluster is almost all surface (S = A up to A = 18, and S = 48 at A = 58).
So "shared over the surface" is nearly the same as "shared over everyone". The open-layer share
has about the right overall fall (0.93), but it jumps at the layer closures 16 and 40, as
predicted (S3). No coefficient was fixed, and none is proposed.

## What stays open

A pair term whose count falls like the measured double difference. Not excluded:

- a count tied to the odd pair's own neighbourhood that is not a site count;
- a larger pn/like edge gap from a source other than the channel split;
- a term outside contact counting.

The A^{2/3} trend visible in D_AME, disclosed in the preregistration, was not tested, because no
derived count in the model grows like A^{2/3} at these sizes.
