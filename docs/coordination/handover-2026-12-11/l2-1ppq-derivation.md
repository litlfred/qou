---
thread: L2 1 PPQ derivation and gaps (many-body binding, bean qou-brng)
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMB2HLQDaPzZV4YirN7s1d8p
state: review_ready
updated: 2026-12-11T14:12Z
---
# L2 1 PPQ derivation and gaps: positive many-body binding term (qou-brng)

## Goal and state
This thread looked for a positive many-body binding term above the strand-pair bound ⌊3A/2⌋, with no fitting. Everything derived is merged (PRs 11454–11734):
- Bond words above the pair bound pass reading 3 at q0 at A = 4 and A = 5.
- At q0 the merge count does not cap binding.
- Theorem (Lean): reading 3 caps the binding readout at every word length, at A·log₂(τ₃(V³)[2]³) − log₂[3A+1] bits.
- No bond word reaches that cap at q = 1 (Lean parity argument).

Open: whether the cap is reached at q0. The best word found at A = 2 reads 2.96 bits against a cap of 3.11.

## Open PRs and branches
None open. Every branch is pushed to origin. The last branch was:
  reset; cd ~/space_cats/qou && git fetch && git switch claude/cap-at-q1-2026-12-05 && git pull

## Next derivation step
Lower-bound the (n−1,1)-block character of xK at q0, uniformly over bond words K. A strictly positive bound would show that the q0 ceiling lies strictly below the cap.

## Waiting on Carl (cards and taps)
None open. The last card was tapped: "Prove the cap is reached" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM5xyPgy6chGnza7M3WV1o7K).

## Beans
- qou-brng (positive many-body binding term): open. Add the cap theorem (PR 11711), the q = 1 non-attainment (PR 11734) and the result that merges are not binding at q0 (PR 11710) to the bean.

## Notes for the next session
- Details are in /mnt/project-files/handover-2026-12-05/l2-1ppq-derivation.md and memory /channel_private/strand-routing-many-body.md.
- Run scripts/strangler-ratchet-diff.py --base origin/main before any handover. It flags Lean that uses Field; restate over an ordered semiring.
