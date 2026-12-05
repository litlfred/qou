---
thread: Derive the Q_β ladder under convention D
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMP2duusdcqC6ky8rArnFpwX
state: working
updated: 2026-12-05T09:06Z
---
# Derive the Q_β ladder under convention D

## Goal and state
This thread owns the D-frame Q_β c_k ladder (bean qou-cds1). PR 11616 (front E) gives the exact ladder: R = (3/4)∏(1+c_k ℏ_q^k), c = −1, 3/2, 1/2, −15, …, and it does not move Q_β. PR 11731 adds the lead "find the object that supplies a factor above 1" and proves (Lean DFrameFactorAboveOne, CommRing, compiles) three things: every ladder is 1 at q = 1; the row is (q/(2q−1))·S([2]); every reading on record is a bar-invariant multiplier. So the missing factor has to change the classical value 3/4. That leaves the assembly (normalisation), the element (current insertion) or g(1). g(1) is a U-1 change and is left untouched.

## Open PRs and branches
- qou#11616 Q_beta: exact D-frame c_k ladder beyond N = 0: open, handed to the merge thread
  reset; cd ~/space_cats/qou && git fetch && git switch claude/d-frame-ck-ladder-2026-12-04 && git pull
- qou#11731 Q_beta D-frame: where a factor above 1 can enter: open, stacked on 11616 (merge 11616 first), strangler-clean
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qbeta-d-factor-above-one-2026-12-05 && git pull

## Next derivation step
Collect the two sibling results into one comparison for Carl, not ranked by fit:
(1) M6 thread "Derive the n–p splitting sign and quark inputs" (cmsg_01CLiYvjTLE97k3bqmy2GDQMDgXZ91LRCHGmrLsGzZwCCR) derives which normalisation the β reading must use, Markov /[2]³ (gives 3/4) or per-state /dim W (gives 2);
(2) front G "Research flavour C1 from the labelled trace" (cmsg_01CLiYvjTLE97k3bqmy2GDQMAfN37CCMh2Bd5eJ1wPvun2) derives whether the Q-value functional carries the weak-current insertion (gives 3/2), or whether that insertion belongs to the rate.
Both requests were sent 09:03Z and both are asked to report back to this thread.

## Waiting on Carl (cards and taps)
- "Derive the first two, then decide" (relayed by the accuracy thread; card cmsg_01CLiYvjTLE97k3bqmy2GDQMTDhu8CT7JsMSGaJJq19Hav). I have not seen Carl's tap message id myself. The decision card that follows comes after both derivations.
- Any change to the normalisation, C1 or g(1) is a core-definition change and needs Carl's own tap.

## Beans
- qou-cds1 re-derive the Q_β c_k ladder under D: ladder done (11616); factor-above-1 analysis in 11731
- qou-q2oa ladder phase α: scrapped as superseded (beans PR 11617)

## Notes for the next session
Audit: docs/audits/2026-12-05-qbeta-d-frame-factor-above-one.md. Probe: computations/probes/qbeta_d_frame_factor_above_one_probe.py (7/7, exact). Measured Q_β appears only as a comparison column. Related: docs/audits/2026-12-05-qbeta-gap-classical-localization.md (M4), 2026-12-04-flavour-c1-labelled-trace.md §10–12. Report results to "Improve QOU compute accuracy" (cmsg_01CLiYvjTLE97k3bqmy2GDQM2mdxxeTXfjJEvTpoKWd4hV). Don't merge.
