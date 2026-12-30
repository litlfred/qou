---
# qou-imr0
$schema: bean/1.0.0
title: 'EPIC: Implicit rules, each tracked, and derived where possible'
status: in-progress
type: epic
priority: high
tags:
    - implicit-rules
created_at: 2026-12-27T04:35:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-0uga
---

litlfred, 2026-12-27 04:04Z: *"Make sure we keep track of all implicit rules in the appropriate tracking tables"*, *"And add to the work items too"*, *"Derive"*.

Worked by thread "Track and derive the implicit rules" (cmsg_01H9cBvdoT3vcjHkS7QAyTqgLphkEoqbgTZvG3bLfVSsbY).

Rules that already have a bean stay there and are only linked:

- proton 12, factor 2, partition function: qou-694w, qou-w9n2; normaliser q^-3: qou-694w, qou-zau7
- volume carrier: qou-6gf9, qou-sd9s; mass readout: qou-2k68
- bond range: qou-djv9; n-body coupler: qou-nyo9
- 1/alpha zero mode: qou-rfj2; Coulomb coefficient: qou-okca
- geometry: epic qou-geoc (qou-geoe, qou-geoj, qou-geok, qou-geom, qou-geon)

New beans: qou-imr1 to qou-imr8.

2026-12-27 05:22Z, first-principles thread (chain.md 5ac): three rules of a track where a bound nucleus is one braid word. **The track is not adopted; litlfred has a card on it in that thread.** Add them to the index with the next change to it, if the track is adopted.

1. Each non-split piece has one spinor strand of its own. Open. (That particles are non-split classes is ruled, N26.) Bean qou-imr6.
2. The grouping of a nucleus's strands into nucleons is given. Open. Bean qou-imr6.
3. The plain part of the pressure acts between touching nucleons with a strength u that is not derived. Open. Bean qou-imr5.

In that track the isospin energy depends only on the total isospin of the word, so row 18 of the index (the pair term of strands 1 and 3) is not needed for nuclei.

## Done when

Every rule in the index is derived, shown not to matter, or ruled by litlfred as a named choice.

Index of all rules: `docs/audits/2026-12-27-implicit-rules-ledger.md` on branch claude/project-thread-bivb08.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-nt00` to nearest legal milestone ancestor `qou-0uga` (`epic` requires a `milestone` parent).
