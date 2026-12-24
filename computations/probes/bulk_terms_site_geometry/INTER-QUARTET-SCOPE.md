# Scope note: an inter-quartet (Hafstad–Teller) weight on the site-sum geometry

Not a preregistration yet; nothing is run. Written while the owner chooses the route (card in the thread
"Re-derive the bulk binding terms", 2026-12-14).

## Target, from this probe (B2 = site sum + Coulomb exchange)

Residual (A, A^(2/3), (N−Z)²/A): volume −0.88, surface +3.36, asymmetry +1.56 MeV. Inter-quartet contacts have
4.5 per nucleon in the bulk and surface/volume 1.23 (`strong_volume_inter_quartet/quartet-geometry.witness.json`).
A weight w per contact closes the volume at w ≈ 0.88/4.5 ≈ 0.20 MeV (0.044 b_pair), and then adds only about
0.24 MeV × A^(2/3) of surface cost. So **the inter-quartet term can carry the volume but not the surface**; the
surface must come from the cell caps (between production's geometric mean, +0, and the admissible min, +4.3).
The 2026-12-05 measurement (0.747 MeV per contact) was taken on the old c = 1 base with a very different bulk and
does not carry over.

## Corpus status (do not repeat)

* PR 12280: an α–α contact term for light nuclei is negative (the ⁸Be sign error sits on bridge edges).
* `2026-12-06-alpha-multiple-site-placement.md`: the model already weights inter-α contacts 3–4× the Hafstad–Teller
  value in ¹⁶O and ²⁰Ne. A bulk-only weight must therefore not act at A ≤ 20, or it must come with a reason
  why few-cell contacts differ (the few-cell to many-cell transition, `2026-12-06-binding-gaps-status.md` §6.1).
* `2026-12-05-port-cap-is-the-valence-budget.md`: the three-strand budget is full, so the carrier cannot be a bond
  strand.
* The K₂ slot-1 invariant (`tetrahedral_3d_simplicial_binding._k2_slot1_balls`) is a 6j recoupling on 6-strand V³
  nucleons; a junction weight would be the analogous recoupling between two K₄ words that share no vertex.

## Open design questions for the preregistration

1. Which word represents the junction (one crossing between strands of two quartets, or the commutator of the two
   K₄ words), and in which trace (Markov, convention D).
2. How the weight is switched off in the few-cell regime without a threshold chosen from data.
3. Whether the cap correction (surface) and the junction (volume) are scored together or separately.
