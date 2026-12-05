---
thread: Move Hecke/TL/Young to Core
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMfoDh5dhd5wUtoEQ8bKUyX
state: review_ready
updated: 2026-12-05T09:10Z
---
# Move Hecke/TL/Young to Core (bean qou-tnz3)

## Goal and state
This thread moves the algebraic content of the Hecke/TL/Young family, and of the S6 γγ modules, out of `QOU/Transcendental`. What remains in Transcendental for each module is one tagged archimedean step.
- **Batch 1** (#11587) is merged on main as 4549bece39.
- **Batch 2** (#11606) and **batch 3** (#11629) are built, and their gates are clean.
- Per-theorem debt goes from 8754 to 8303 across the three batches.
- New class `QOU.Core.EuclideanSqrt` (√ as algebra). Its ℝ instance is in `Transcendental/Realisation/RealSqrt.lean`.

## Open PRs and branches
- **litlfred/qou#11606**: (4,2) pair traces to Core. It targets main and waits in the strangler batch, because Carl ruled "physics gaps first" (Dec 5, 01:02Z, as relayed by the merge thread).
  reset; cd ~/space_cats/qou && git fetch && git switch claude/hecke-pair-traces-core-tnz3 && git pull
- **litlfred/qou#11629**: the 5 S6 γγ modules restated over a comm ring, plus 9 HeckeTemperleyLieb markers. It is stacked on #11606; the merge thread retargets it to main after #11606 lands.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/gammagamma-s6-core-tnz3 && git pull

## Next derivation step
Once #11606 merges, merge main into the #11629 branch if it conflicts. Then take batch 4 from the mixed files that combine log/exp with algebra: YoungChannelVertex (11), ForcedLinkNormalisation (11), YoungDiagram*Pincer*, CrossNucleonPairWedderburnZRemoval. Extract the algebra over a comm ring (Ring.inverse, IsUnit, cleared denominators) and tag the remaining step.

## Waiting on Carl (cards and taps)
- Base-ring card cmsg_01CLiYvjTLE97k3bqmy2GDQMBUdmS2oPrG8z1pZyuufvB4: tapped. Carl's "Go" is msg cmsg_01CLiYvjTLE97k3bqmy2GDQMSWvsRuBeaMNm9vs5XDurGH, which chose the field-bound exception for the batch-1 files.
- The batch-2 exception (HeckeBlockPairTraces) came from the standing pick, not from a tap of Carl's. Batch 3 needs no exception.
- Nothing else is open.

## Beans
- qou-tnz3, Hecke/TL/Young family out of Transcendental: in review (#11606, #11629).

## Notes for the next session
- Memory note: `hecke-family-to-core-tnz3`.
- Build oleans with `lean -o` against the restored cache, one module at a time. BondCubicY*Poly runs out of memory on the 15 GB box if built in parallel.
- The cone script `scripts/lean-build-cone.py` hardcodes `LEAN_ROOT=/home/user` and follows only `QOU.*` imports. Widen it to MathlibExt and HeckeTemperleyLieb.
- Run `scripts/strangler-ratchet-diff.py --base origin/main` before every push. Lower the per-theorem baseline only by hand edits, never by raising it.
- No measured values appear in any proof.
