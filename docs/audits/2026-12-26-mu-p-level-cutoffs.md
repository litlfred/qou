# Does the theory already contain a cutoff that closes the muon gap? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 11:07Z: *"Work derivation."* Follows [the scope of the lepton law](2026-12-26-lepton-ratio-law-scope.md).
[Preregistration](../../computations/probes/mu_p_level_cutoffs/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_level_cutoffs/probe.py),
[output](../../computations/probes/mu_p_level_cutoffs/probe.out.txt). Nothing is wired and no pin moves.

## Result

**No.** Ten cutoffs are stated in the repository, or follow from a number in it, for reasons unrelated to the muon. None closes the gap.

1. Nine of them stop at level 61 or below and remove at least 1.2 % of the muon mass (0.34 % if the count is cut to a square). The gap is 0.2 parts per million, so they are too strong by a factor of 16,000 or more.
2. The tenth, the Planck length, sits at level 493 and removes 2 parts in 10²¹. It is too weak by 14 orders of magnitude.
3. None has a reason that reaches the muon and spares the proton, except the lepton ladder. That one stops at genus 3, and as a cutoff on this count it would remove 95 % of the muon.
4. A cutoff would also contradict what is proved. The factor `1/ħ²` is the full cone count, and `(1 − p)² C(p) = 1` holds as an identity of power series ([`muon-cone-bloch-mass`](../../folio/quantum-observable-universe/particles-defined/muon-cone-bloch-mass.md), item 2). Any finite count breaks it.

The list was not blind: the level the gap would need, 176, was already known. The rule was that a cutoff enters with its own file's number and is not dropped for its size.

## The list

The count is `1/ħ² = Σ (n + 1) pⁿ` with `p = 1/q`. Stopping it at level N removes the share `p^N (1 + N ħ)`. The last two columns divide that share, and the share for a square cut, by the gap 2.11e-7.

| cutoff and its own reason | level | share removed | share / gap | square cut / gap |
|---|---|---|---|---|
| block energies of `H₃(q)` ([`def:confinement-level`](../../folio/quantum-observable-universe/knots-particles-confinement/confinement-level.md)) | 3 | 0.95 | 4.5e6 | 4.4e6 |
| lepton ladder, genus at most 3 ([theorem](../../folio/quantum-observable-universe/knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md)) | 3 | 0.95 | 4.5e6 | 4.4e6 |
| genus ideal `u⁵ = 0` ([lemma](../../folio/quantum-observable-universe/brings-surface/genus-ideal-characterisation.md)) | 5 | 0.89 | 4.2e6 | 4.0e6 |
| Reshetikhin–Turaev level 4, a candidate ([audit](2026-05-24-rt-level-selection-bring-genus-or-embedding-max.md)) | 5 | 0.89 | 4.2e6 | 4.0e6 |
| torus knots with `m + n ≤ 9` ([definition](../../folio/quantum-observable-universe/knots-particles-confinement/knot-particle-generation.md)) | 9 | 0.74 | 3.5e6 | 3.0e6 |
| Reshetikhin–Turaev level 9, a candidate (same audit) | 10 | 0.70 | 3.3e6 | 2.8e6 |
| steps per Planck time, `1/ħ` ([proposition](../../folio/quantum-observable-universe/mechanics-of-the-aether/reeb-operations-per-planck.md)) | 10, 11 | 0.70, 0.66 | 3.3e6, 3.1e6 | 2.8e6, 2.5e6 |
| smallest term of the figure-eight series, `2 Vol/log q` ([audit](2026-12-18-fourone-eps-jet-truncation.md)) | 38 | 0.090 | 4.3e5 | 1.8e5 |
| root of unity matched to q, `2π/log q` ([audit](2026-07-17-murakami-deformed-vc-q0.md)) | 60, 61 | 0.013, 0.012 | 6.3e4, 5.8e4 | 1.8e4, 1.6e4 |
| Planck length below the electron Compton length ([scales](../../folio/quantum-observable-universe/information-theory/spacetime-length-distance-layers.md)) | 493 | 2.3e-21 | 1.1e-14 | 4.3e-16 |

**What each predicts for the proton.** The proton law contains the same `Vol(4₁)/ħ²`, so the proton loses the same share times `1 + 12/(m_p/m_e) = 1.0065`. The one exception is the lepton ladder, which speaks of leptons only.

**Two rows need care.** Reading a level as a length, one factor of q per level, is this audit's step and not a statement of the scales file. The matched root of unity is a level for q on the unit circle; for real q > 1 there is no truncation there at all ([audit, item K4a](2026-12-06-kashaev-4_1-explained-and-proved.md)).

## Truncations that supply no level

- The jet cutoff `(q − 1)^(N+1) = 0`: N is free, and the hypothesis is false at a real q > 1.
- The mass tower over jet levels: it is defined by its limit.
- The cascade cutoff `q^N ≤ Re^(3/4)`: it needs a flow scale, and nothing gives a particle one.
- The brane-tower level `n_⋆`: [refuted](2026-05-11-brane-tower-n_star-closure-audit.md).
- The row bound r = 2, or 3 for colour: it bounds the rows of a partition and not the degree.
- The confinement thresholds: they bound q.

## Literature

Truncation at a root of unity is standard (Reshetikhin–Turaev 1991; the finite list of simple objects follows from `[κ]_q = 0`). For real q the category has infinitely many simple objects, so the literature gives no finite level either.
The search for sources was a search of this repository. A cutoff stated under a word not searched for (cutoff, truncation, saturation, level, highest, Planck, grain, confinement) could have been missed.

## What this leaves

The finite-count idea is closed unless a new reason is found that is specific to the muon's connector. Together with the earlier audits, the corrections tried so far to the count, the grading, the shared scale and the proton's constant all fail.
The open step is the older one: why the muon's mass is `Vol(4₁)/ħ²` in the first place. The gap measures how far that unproved identification is off.
