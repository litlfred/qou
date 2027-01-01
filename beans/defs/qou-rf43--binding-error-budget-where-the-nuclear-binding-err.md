---
# qou-rf43
$schema: bean/1.0.0
title: 'Binding error budget: where the nuclear binding errors come from (2H-4He, 6Li/7Li vs AME2020)'
status: in-progress
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-11-25T16:29:06Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-v2g2
---

2026-11-25 RESUME STATE: audit docs/audits/2026-11-25-binding-error-budget.md written from corpus + seconds re-measures (owner token-budget handover: no new probes). PR #9436 (draft), branch claude/binding-error-budget-2026-11-25, head 281e13fb9. Ranked: bond word (~350x on 2H), missing positive b3 (+1.426 MeV needed; open qou-brng), nucleon block sign flip, topology; scale/pin/convention/numerics ~1%. Open entries §5: Phase B flavour (sibling session_01EucfRmaNiqxRg52fQZeNVB), all-pairs Lean, E_osc provenance (#9221), full-tower trace, gg 6Li/7Li, non-trace energy map. Owner decision §6 pending (ACCURACY.md K_A plaquette rows use E_osc chart). Keep open until §6 answered.

2026-11-25 16:45Z: owner answered §6 with '2 then 1' (relayed by the coordinator). The provenance check is done: E_osc was pre-registered, not tuned, but the +1.81% headline is the cell nearest AME out of a 6×4 grid. Added the scope note under Table 3.2a (template), regenerated ACCURACY.md (--check PASS), added the ruling row. PR #9436 head 3d4d9b6b1. The scorecard decision is closed. The bean stays open for the §5 open entries (Phase B flavour, a Lean proof for all pairs, the full-tower trace, γγ 6Li/7Li, a non-trace energy map).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math. Verdict: open; math (derivation, Lean or physics model), on a theme card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-23 — claimed by thread "Restate five open investigations in Lean"
Owner card tap 07:13:53Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg9UWaMwftwoz9JT4EaQuQ9m), option verbatim *"Restate as Lean statements"*: each open question becomes a precise Lean statement, plainly labelled open; parts that cannot be stated go to fsh-guts. Branch claude/project-thread-qwibc2. No PR without the owner's OK.

## 2026-12-23 — result, thread "Restate five open investigations in Lean"
Lean `QOU/MassTheory/VertexPowerChainSign.lean`, sorry-free. For the bare vertex V = σ₀σ₁⁻¹ and every pair of powers, the chain b₃ ≤ 0 when h² ≤ 1; when h² > 1 it is positive for one odd and one even positive power. For vertices between nucleons, the change of any functional of V^k is reduced to two ring elements (`dressed_difference`, `dressed_mixed_one_two`); their signs are NOT proved, so all-pairs for nucleons is still open. Transported (non-neighbour) bonds are not covered.
Branch claude/project-thread-qwibc2, commit c534adc1dd (PR #18304, issue #18302). Parts with no Lean statement are in fsh-guts/deprecated/docs/2026-12-23-unstatable-parts-of-five-investigations.md.

2026-12-23 11:36Z: merged as PR #18223 (issue #18222). Claim released (in-progress → todo); the open parts are in the result note above.


## 2026-12-23 — thread "Close derivation gaps in mass and atomic work"
For h^2 >= 1 the sign for all mixed pairs of vertex powers between nucleons is decided by one inequality, f(V^2) >= f(1) (`DressedVertexSign.mixed_all_iff`). Its value for the nucleon functional is not computed; h^2 < 1 is not covered.
Branch claude/project-thread-g6o3hm, commit 28da9cc4f6 (PR #18304, issue #18302). Note: docs/audits/hydrogen-spectral-algebra/2026-12-23-coulomb-derivation-gaps.md.


## 2026-12-23 — thread "Close mass, binding and spectra gaps", second result
QOU/MassTheory/NucleonVertexBond.lean gives the signs for the production proton and neutron words, every h > 0, convention D: the chain b3 is negative for powers {1,2}x{1,2} and for (3,3), positive when one bond has power 3 and the other 1 or 2. Transported (non-neighbour) bonds are not covered.
Not on main yet: compiled locally, sorry-free; PR waits for the owner's card. Copy: /mnt/project-files/coulomb-gaps-2026-12-23/.

## 2026-12-23 — same thread, third result
QOU/MassTheory/NucleonTransportedBond.lean and NucleonTwoBonds.lean (sorry-free, not on main yet). A bond carried past other nucleons has the factor of a neighbour bond, so any tree of bonds has the product as trace; in convention D no tree of V^3 bonds between production nucleons lowers the trace. Two bonds into one nucleon: tr(a) bond(j+k) + gamma(j,k) delta, one extra number delta. STILL OPEN: the sign of delta for the production words (all three pairs of 3H).
Copy: /mnt/project-files/coulomb-gaps-2026-12-23/. NucleonVertexBond.lean is in PR #18409.

Same day, later: NucleonAllPairs.lean and NucleonAllPairsSign.lean (sorry-free, not on main yet) give the exact trace with a bond on all three pairs of three nucleons, the (1,3) bond over the second nucleon, and prove that V^3 on every pair raises the trace above the free value for 1 < q, q^2 <= 2, for every production nucleon in places 2 and 3. NucleonAllPairsUnder.lean and NucleonAllPairsUnderSign.lean do the same for the under passage. This settles the sign of delta left open above. STILL OPEN: A = 4.

2026-12-23 22:40Z: PR #18409 merged. The third-round Lean files are in PR #18553 (issue #18552), handed to the merge steward, who judges it against the accuracy limit.



## 2026-12-24 07:40Z claimed
Claimed by 'Make error bounds exact and symbolic' (refill after litlfred asked why threads sit idle). Any PR that changes a printed or predicted number must be marked needs-owner-merge.



## 2026-12-24 07:45Z claim moved
The claim moves to 'Derive the lightest nuclei energies' (cmsg_01H9cBvdoT3vcjHkS7QAyTqgPZzb9HVyb9ijUhBNy2qorp). That thread derives the 2-, 3- and 4-nucleon energies, A = 4 included, from first principles, starting from the operator agreed with 'Derive the energies from first principles'. 'Make error bounds exact and symbolic' did not start it. Owner, 07:39Z: accuracy must be derived from the postulates, not found by searching for correcting terms.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.
