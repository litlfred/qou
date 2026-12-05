---
thread: L2 1 PPQ derivation and gaps (many-body binding, bean qou-brng)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMB2HLQDaPzZV4YirN7s1d8p
state: review_ready
updated: 2026-12-05T09:08Z
---
# L2 1 PPQ derivation and gaps: positive many-body binding term (qou-brng)

## Goal and state
This thread looks for the positive many-body binding term above the strand-pair bound ⌊3A/2⌋, with no fitting.

Derived and merged:
- Bond words above the pair bound that pass reading 3 at q0:
  - A = 4: length 9, 8 merges.
  - A = 5: 8 and 10 merges.
- Why short long-cycle words fail: every failure is local to the first three nucleons.
- The merge count does not cap binding at q0. An A = 3 word with 2 merges reads 4.06 bits.
- Theorem (Lean): reading 3 caps the binding readout at every word length: readout ≤ A·log₂(τ₃(V³)[2]³) − log₂[3A+1]. That is 3.11, 5.49 and 7.97 bits at A = 2, 3, 4. The best words found read 2.96, 4.99 and 7.07.
- At q = 1 no bond word reaches the cap, for any A (parity argument; Lean in PR 11734).

Open: whether the cap is reached at q0.

## Open PRs and branches
- qou#11734 "no bond word reaches the reading-3 cap at q = 1 (Lean parity)": queued in the merge queue (merge-management thread). Nothing else is open; PRs 11454–11711 are merged.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cap-at-q1-2026-12-05 && git pull

## Next derivation step
Decide whether the q0 supremum over bond words equals the cap.

The cap is reached only if every two-row character except the symmetric one (n) goes to 0 while all characters stay ≥ 0. Bond words have determinant 1 on every block, so powers of one word cannot do it.

Candidate attack: lower-bound the (n−1,1)-block character of xK. It might be strictly positive at q0 from the nucleon prefix x and a q-analogue of the q = 1 parity gap.

## Waiting on Carl (cards and taps)
- None open.
- Last card, "Go on which step for the binding cap?": tapped "Prove the cap is reached" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM5xyPgy6chGnza7M3WV1o7K, 08:39Z).

## Beans
- qou-brng (positive many-body binding term): open. Record these results in the bean: readout cap (PR 11711), q = 1 non-attainment (PR 11734), merges ≠ binding at q0 (PR 11710).

## Notes for the next session
- Memory note: /channel_private/strand-routing-many-body.md.
- Fast tools:
  - computations/probes/nucleon_blocks: block engine, plus the fixed-point word engine prefix_word_diagonal_fixed (PR 11673).
  - computations/probes/readout_vs_merges/anneal_seeded.py: float64 search. Recheck any hit with the corpus path binding_ceiling_q0_probe.corpus_trace_and_pass.
- Lean files in QOU/Nuclear/: StrandRoutingMergeCount, StrandRoutingVertexBound, StrandRoutingReductionBound, ConfinementBlockDecomposition, ReadingThreeTraceFloor, ReadingThreeCapParity (in PR 11734).
- Related sibling work:
  - Positive-basis no-go, and the long 6-merge word at 6.92 bits: PR 11703.
  - Block invariants and duality: PR 11644.
- Before handing a PR over, run scripts/strangler-ratchet-diff.py --base origin/main. It flags Field-based Lean; restate over an ordered semiring.
- Background runs are killed at 2 h.
