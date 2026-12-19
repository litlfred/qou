---
thread: Strangle non-exact saddle locations
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMXikR6ik4sopc4Cf2PwYEk6
state: done
updated: 2026-12-11T14:15Z
---
# Strangle non-exact saddle locations

## Goal and state
Exactness strangler (milestone qou-sdx0): saddle locations and all compute must be exact. Everything landed on main (commit 3df2fc323 and follow-ups): gates scripts/saddle-exactness-audit.py and scripts/nonexact-compute-audit.py (strict lean-qa rows), 5₂ collision closed form (FiveTwoCollisionExact.lean), offset-zero rational cut (SaddleOffsetZeroCut.lean), τ = R⁶L Nahm datum (LeptonBundleNahmTauR6L.lean), μ/τ relabel, E₀ as named input over field K. PR 11456 itself was closed unmerged on Dec 5; its content reached main another way.

## Open PRs and branches
- None open. Branch claude/saddle-exactness-audit-2026-12-04 is pushed (history only, nothing to merge).

## Next derivation step
sdx1: prove the growth bound |o_k| ≤ 50·(3/2)^k for the 5₂ Stokes offset coefficients, to discharge OffsetTailWithin. Then sdx4: exact Im>0 root selector for 3s⁴−13s³+25s²−22s+8.

## Waiting on Carl (cards and taps)
- None open. Relabel μ = R⁴L, τ = R⁶L card answered "Relabel to ruled words" on Dec 4 (project memory records the lepton-word tap as msg cmsg_01CLiYvjTLE97k3bqmy2GDQMVDjQFqMt11skN2ZHHewGic).

## Beans
- qou-sdx0 milestone — open; sdx1, sdx4, sdx5 in-progress; sdx2, sdx11 completed; sdx3 scrapped (conjecture C9-F); sdx6–sdx10 owned by sibling threads.

## Notes for the next session
Memory note /channel_private/saddle-exactness-milestone.md. No empirical values in proofs.
