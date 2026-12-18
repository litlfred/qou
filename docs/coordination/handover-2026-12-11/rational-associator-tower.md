---
thread: Build rational associator tower forms
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMSxmsZzvnaHoFPYeozrd8Zx
state: working
updated: 2026-12-11T14:30Z
---
# Build rational associator tower forms

## Goal and state
Exact natural-denominator rational associator through degree 10 with the APŠ bound D(n) in Lean (merged: 11660, 11671, 11713). The fast normal-form evaluator is merged in 11715, and the interpreter gives degree-6 pentagon defect 0. The Lean kernel proof of the degree-6 pentagon is split into 267 `decide +kernel` modules plus one generated assembly theorem (`pentagon_ev`). The run was cut off Dec 5; it restarted Dec 11 and runs one check at a time. 2-row checks peak at 8–13.5 GB (about 7 min each), so expect about 10 hours on a 15 GB machine.

## Open PRs and branches
- qou#13433 pentagon6 probe: finer split of the degree-6 pentagon kernel check — open
  reset; cd ~/space_cats/qou && git fetch && git switch claude/pentagon6-fine-split && git pull

## Next derivation step
Finish the 267 checks (computations/rational_associator/even_natural/lean_probe/pentagon6/README.md), re-split any that run out of memory into 1-row pieces, then compile Assemble.lean (its final cast/noncomm_ring step is untested). Then bridge pentagon_ev to `Pentagon` in U4 7 (A = t14,t24,t34; T = Tgen; hz from Fil). Degree 12 needs a machine with more than 15 GB.

## Waiting on Carl (cards and taps)
- None open. Past tap: "Degree 10 first, then Lean" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM1pGMvXtBaM7pzxx1PwaRuC).

## Beans
- qou-rat8 rational associator natural denominators — in progress (child of qou-3fdg)

## Notes for the next session
Memory: rational-associator-natural-denominators.md, lean-cache-restore.md. native_decide is banned. Always check exit codes: an OOM kill (-9) once looked like a pass. Never run two of these kernel checks in parallel on 15 GB.
