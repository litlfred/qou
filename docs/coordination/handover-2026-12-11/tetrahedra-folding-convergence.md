---
thread: Bound tower convergence via tetrahedra folding
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMCebu39unL51Bt4JVy16FNG
state: done
updated: 2026-12-11T14:15Z
---
# Bound tower convergence via tetrahedra folding

## Goal and state
This thread works on the 4₁ (figure-eight knot) level cuts and the small open statements around Vol(4₁).

Everything is on main, through merge train PR #11812, which rebuilt PR #11408. That includes:
- the tower cuts and the rate equivalences, for 4₁ and 5₂;
- the motivic layer with D₂;
- Ramakrishnan's rigidity conjecture as a class;
- the horn split and the q-binomial horn;
- Li₂(ζ₆) = π²/36 + i·Vol/2 (`Li2ZetaSixSeries`);
- the 4₁ constant 3^(−1/4) (`KashaevConstant`);
- an explicit per-level cut for the constant (`KashaevConstantCut`). The lower half of this cut only bites once U < 1, from about N = 10⁷.

## Open PRs and branches
- None open. PR #11408 was closed because the train rebuilt it. Its branch is still on origin:
  reset; cd ~/space_cats/qou && git fetch && git switch claude/tetrahedra-level-cut-2026-12-04 && git pull

## Next derivation step
Derive the 1/N correction. Put the cubic Taylor term of the window into the Gaussian model, so the explicit cut no longer needs W³/N² → 0 and becomes useful at moderate N.

Still open:
- the AJ/WKB ε-jet coefficients (DGLZ);
- the optimal-truncation remainder.

## Waiting on Carl (cards and taps)
- None. The only card in this thread was "Which 4₁ gap next", cmsg_01CLiYvjTLE97k3bqmy2GDQM4wG3scp4tEoKVXQCFwcTft. Carl did not tap it. I took the recommended option under the standing rule and closed the card as my own note, not as a tap.

## Beans
- None of this thread's own.

## Notes for the next session
- Audit: docs/audits/2026-12-04-tetrahedra-folding-level-cut.md.
- Probes: computations/probes/kashaev_level_cut/constant_cut_*.py.
- Memory note: tetrahedra-level-cut.
- The speculative blocks are in folio/speculative-open-problems/vol41-transcendence-framing/.
