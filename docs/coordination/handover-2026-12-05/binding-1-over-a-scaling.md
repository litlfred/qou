---
thread: Derive the 1/A scaling of binding terms
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM8T29ZQB18yKaENAsbEUAeE
state: working
updated: 2026-12-05T09:10Z
---
# Derive the 1/A scaling of binding terms

## Goal and state
Derive the A-dependence of the isospin and binding terms categorically, never by hand-insertion; nothing wired.
Proven in Lean, for every Markov trace on the TL tower (`MarkovTower δ ε`, any field):
τ(S_n²) = n·v (merged, #9747); τ(S_{n+1}⁴) = 3v²(n+1)² + (D − 3v²)(n+1) + (2v² − 2κ) (`tau_S_four`), with v = δε − ε²,
c = δ − 2ε, κ = ε⁴ − ε², D = vc² − v² + 2κ; constant 2v at δε = 1; `fourth_cumulant`: τ(S⁴) − 3τ(S²)² is affine in n,
so excess kurtosis is O(1/n), the 1/A law derived from the trace. The q-pin of the old QCltCut class fails off q = 1
(the limit is the classical Gaussian), proved and restated (#9747, Carl's "Do both").
Open: moments k ≥ 3 (sixth cumulant extensive), the ClassicalClt instance over an Archimedean field, and qou-brng.

## Open PRs and branches
- litlfred/qou#11728 (probe + Lean fourth moment) — in merge train; queue holds head a27f949; commit 1bb9a19 (fourth_cumulant) pushed after, told merge thread.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qclt-cluster-factorisation-2026-12-05 && git pull

## Next derivation step
qou-brng: the extensive binding term. Latest bean state (2026-12-04, PR 11613): "saturated fraction = ħ_q²" refuted at the pin
for every derived form; the per-contact bulk deficit (PR 11260) and strand-routing many-body merges (#11330, #11351) are the live leads.
Try: cumulant extensivity (proved here) as the mechanism that makes B affine in A with a surface 1/A term, read off from the
connected (cumulant) part of the bond trace rather than the bond count.
CLT side: generalise `tau_S_four_step` to τ(S^{2k}) via the same ι/top-generator splitting (sixth moment next).

## Waiting on Carl (cards and taps)
- None open from this thread. Past taps: "Do both" on the QCltCut card (recorded in #9747); "Go" on the formal-groups card, closed as option 0, cumulant route.

## Beans
- qou-e1uf q-CLT / constructive moments — in progress (step 2 in Lean done, recorded 2026-12-05)
- qou-brng saturated binding fraction / extensive term — open

## Notes for the next session
Lean file: folio/quantum-observable-universe/lean/QOU/Observations/QCltMarkovFourthMoment.lean. Verify with
`bash scripts/lean-direct-cone.sh QOU.Observations.QCltMarkovFourthMoment`; its error output is truncated, so run `lean` directly
with the LEAN_PATH from that script to see goals. Beans push conflicts: restore the file to its mounted blob, `branch-store.ts mount --id beans`, re-append, push.
Audit: docs/audits/2026-11-27-qclt-fourth-moment-classical.md. No empirical values in proofs, no fitting, never self-merge.
