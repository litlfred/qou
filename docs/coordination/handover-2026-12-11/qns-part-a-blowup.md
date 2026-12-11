---
thread: Prove q-NS Part A blowup
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMCjL6c57zakke2twKwcuLXY
state: working
updated: 2026-12-11T14:30Z
---
# Prove q-NS Part A blowup

## Goal and state
Part A of conj:regularity-breakdown: Omega(q) -> infinity as q -> 1+, by algebraic Lean-formalised data. Merged: the scales, chain, eigen-cut and Gamma sign-law files, the advection audit (#11719) and the skew advection B~ with energy conservation (#11727, Carl's pick). New today (branch only, no PR yet): q_ns_skew_block_coupling.lean computes B~ on every torus-weight block of O_q(SU(2)). On the selection support the doubled B~ coupling is (1 + q^{a+m}) times the B coupling, and the remainder B - B~ is (1 - q^{a+m}) times it. On the diagonal a+m=0 (where the spin-raising coupling lives) B~ = B, and B~ keeps every channel of B. It is sorry-free and uses only the standard axioms. Part A is still open.

## Open PRs and branches
- branch claude/qns-skew-block-coupling-2026-12-11 (commit a1f583da83d). No PR yet: since 2026-12-07 a math PR needs Carl's yes, so a card is offered in the thread.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qns-skew-block-coupling-2026-12-11 && git pull
- All older qns branches are merged into main (checked with git cherry).

## Next derivation step
Use the norm closed form to turn the B~ raising couplings (unchanged from q_ns_triad_raising_coupling) into a modal transfer in ModalTriad.ofTransportSkew. Then test flux_not_infinitesimal_window: is there a non-infinitesimal flux into the window as q -> 1+?

## Waiting on Carl (cards and taps)
- Advection choice: tapped, D = skew form B~ (card cmsg_01CLiYvjTLE97k3bqmy2GDQMXjBQcQJrJoT1VgmehzErSi, 2026-12-05T08:41:22Z, recorded in owner-rulings).
- Open the math PR for q_ns_skew_block_coupling: card posted 2026-12-11 in the thread, open.

## Beans
- qou-q3dc and qou-pa7n stay open (Part A open).

## Notes for the next session
The overlay oleans in /tmp/lean-overlay-0 went stale after the base-ring restatements. Rebuild the whole import cone in order with scripts/lean-overlay-env.sh build (19 modules for q_ns_haar_triad_weight, about 2 minutes). Never run lake build.
