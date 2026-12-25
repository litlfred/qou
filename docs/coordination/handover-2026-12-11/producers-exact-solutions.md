---
thread: Move producers to exact solutions
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMDQTSMjfSdgHee7ZYQRtdya
state: working
updated: 2026-12-11 15:10Z
---
# Move producers to exact solutions

## Goal and state
Epic qou-n72n (exact solutions behind every cited value). Started 15:01Z after waiting ~1 h for a free cloud session.
qou-0wma (global minimum of the VSEPR angle energies): proof route found, being written. The energy is convex in the
Gram matrix; at a critical point whose N vectors have a one-dimensional linear dependency (N = 4 in R^3 non-coplanar,
or N = 3 on a great circle) the KKT multiplier is rank one and positive, so the point is the unique global minimum
over (S^2)^N up to O(3). Certificate per molecule: weights v with sum v_i p_i = 0 and w_i w_j / d_ij^3 proportional to v_i v_j.
Key inequality is algebraic: 1/d - 1/d* + (d^2 - d*^2)/(2 d*^3) = (x-1)^2 (x+2)/(2 x d*) >= 0, x = d/d*.

## Open PRs and branches
- none pushed yet

## Next derivation step
Lean lemma + producer certificate for qou-0wma, then qou-7k0l, qou-ysqm, qou-zxm2, qou-zl0p.

## Waiting on Carl (cards and taps)
- none

## Beans
- qou-n72n epic; qou-0wma in progress; qou-7k0l, qou-ysqm, qou-zxm2, qou-zl0p todo

## Notes for the next session
Bean qou-h0v1 sibling sections "exact-angles" and "producers" list traps (muon vs proton pin, shallow clone origin/main, strangler --base).
