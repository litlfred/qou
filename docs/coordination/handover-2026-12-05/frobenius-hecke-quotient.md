---
thread: Prove non-degenerate Frobenius form on Hecke quotient
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMTFfCfVem4Z42U9fVrXXteT
state: review_ready
updated: 2026-12-05T09:06Z
---
# Prove non-degenerate Frobenius form on Hecke quotient (physics-gap front B)

## Goal and state
Front B of physics-gap-closure-2026-12-04/gap-map.md (red-team gap 4, report C rows 6a/6c). Proved and merged in
BraidKnotOctonion/TraceQuotFrobeniusGram.lean and MathlibExt/WeightedTraceCasimir.lean, over any CharZero field, generic q, convention D:
- tr_D = Σ_{two-row} y_λ tr ρ_λ; on H_n/rad it is a symmetric non-degenerate Frobenius form with invertible Gram, det = ∏ ± y_λ^{(f^λ)²};
- Schur elements 1/y_λ; the handle element is central and a unit (separable); genus sums tr(h^g) = Σ y f (f/y)^g; sum rule Σ y_λ f^λ = 1;
- dual-basis expansion (the master formula with G⁻¹ explicit); braid-word classes; ρ_λ(w)_ab as Frobenius pairings;
- the same results transported to TL_{n+1}(q+q⁻¹).
The last step, the weak-Hopf counit no-go, is in the queue.
Still open, and not part of front B: mass = |tr| remains a definition.

## Open PRs and branches
- litlfred/qou#11741 No weak-Hopf counit on the block centre of H_n/rad: queued with the merge thread, after #11737.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/frobenius-quotient-weak-counit-nogo && git pull
- Merged: #11610, #11630, #11649, #11709.

## Next derivation step
None left in front B once #11741 merges. A possible follow-up, outside front B: compose with front A's #11607 (MarkovTrace class for every n) once it is on main, to read the closure functional through QOU.Hecke.MarkovTrace.

## Waiting on Carl (cards and taps)
- None from this thread. Exceptions file entry for TraceQuotFrobeniusGram (#11610) follows the #11409 field-bound rule, the option recommended on the tnz3 card cmsg_01CLiYvjTLE97k3bqmy2GDQMBUdmS2oPrG8z1pZyuufvB4; I have no record of Carl's tap on it.

## Beans
- None opened by this thread.

## Notes for the next session
- Audit: docs/audits/2026-12-04-gg-derivation-chain-red-team.md §6–§6.4 (human-readable statements).
- Memory note: /channel_private/frobenius-hecke-quotient-front-b.md.
- Gotcha: importing JimboKernelGeneric brings QOU.MathlibExt into scope, so write `open _root_.MathlibExt`.
- Build: lean-direct-cone.sh needs PATH=/root/.elan/toolchains/leanprover--lean4---v4.24.0/bin.
- The merge queue blocks new strangler crossings: run scripts/strangler-ratchet-diff.py --base origin/main.
