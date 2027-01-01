---
# qou-sbgk
$schema: bean/1.0.0
title: 'Lean: weak vertex cannot raise the neutron R(1) above 3/4 in the linear trace class'
status: completed
type: task
priority: normal
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-30T11:55:00Z
parent: qou-10v9
---

Exact over ℚ(q) (neutron-weak-vertex/ PREREG + results): T(3,5)V³ gives R(1)=0, e⁻V³ 1/4, W* loop 3/4 (unchanged), nucleon⊔electron 3/32; N-strand bound C(N,j)/2^N ≤ 3/8 for N≥3. Also record in ACCURACY.md §3.4. The log cell 2E₀ ln q is element-independent (link qou-91w7).

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Bound and W*-invariance proved in Lean; ACCURACY note added.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
Not found in Lean on main: no bound on the neutron R(1) under the weak vertex. Stays open.

## 2026-12-19T18:06Z — claimed (thread "Finish mixing and electroweak PRs")
Done on branch claude/sbgk-weak-vertex-count-bound-2026-12-19 (f7f3a2001a): `QOU/Nuclear/WeakVertexCountingBound.lean`, sorry-free, shadow sweep green. It proves `8·C(N,j) ≤ 3·2^N` for N ≥ 3 and all j (equality at (3,1), (3,2), (4,2)), so the q=1 counting 2·C(N,j)/2^N ≤ 3/4. Not done: the per-word values (T(3,5)V³ → 0, e⁻V³ → 1/4, W* loop → 3/4, nucleon⊔electron → 3/32) and W*-invariance. The PREREG/results dir "neutron-weak-vertex/" is NOT on main (it came from a batch PR closed unmerged), so those values are unverified here. ACCURACY note not added. PR waits on the owner card (math PR rule).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

2026-12-22: counting bound goes in with issue #17476. Still open: per-word values and W* invariance.

## 2026-12-22 slice merged, claim released
PR #17502 is on main: the counting bound for weak-vertex weight blocks.
Still open: the per-word values and W* invariance.

## 2026-12-26 — word recompute on main (thread "Finish mixing and electroweak PRs")
Preregistered (7d8c1d9241), then exact probe `computations/probes/neutron_weak_vertex/` on branch
`claude/sbgk-weak-vertex-count-bound-2026-12-19`, 6/6: control V³ matches main's fV3/rClosed;
T(3,5)V³ → R(1) = 0 (agrees); V³ ⊗ spectator electron → 3/4, identical to V³ (bean's 3/32 NOT
reproduced under main's functional; scope a). e⁻V³ and W* loop: no definition on main, still open.
Counting lemma already on main via #17502; this branch now adds only the probe folder. PR waits on owner card.

## 2026-12-26 12:15Z — candidate words already on main (exploratory, not preregistered, no PR)
main's bound-electron words (NPBoundElectronMarkovRatios.lean, audit 2026-12-18): γγ clasp V³·σ₂² and
Hopf loop V³·J, J = σ₂σ₁σ₀σ₀σ₁σ₂ (0-based). Under the convention-D flavour cell (#19798's functional),
exact sympy: clasp R(1) = 3/4, Hopf loop R(1) = 3/4, inverse clasp R(1) = 3/4. So if e⁻V³ := clasp the
bean's 1/4 is not reproduced; if the W* loop := Hopf loop the bean's 3/4 is. Using these words as the
definitions is a reading and waits on an owner card (thread "Finish mixing and electroweak PRs").

## 2026-12-26 12:30Z — e⁻V³ and W* loop under the owner's ruling (branch claude/sbgk-electron-words-2026-12-26)
Owner ruled (card 12:08Z): e⁻V³ := clasp V³σ₂², W* loop := Hopf loop V³J. Preregistered (365b333ab2), probe 4/5:
R(1) = 3/4 for both (bean's 1/4 for e⁻V³ not reproduced; 3/4 loop agrees). E4 FAILS: with an electron strand
coupled, R exceeds 3/4 just above q = 1 (q = 11/10: clasp ≈ 0.7616, loop ≈ 1.034) and turns negative by q = 2.
So the bound holds at q = 1 only; main's R(q) ≤ 3/4 for q ≥ 1 is a V³-only statement. W*-invariance still open.



## 2026-12-27 03:36Z claimed
Claimed by 'Derive shell closures and magic numbers': Lean for R(1) = 3/4 for both words, the exact counterexample at q = 11/10, the true range of the V³-only bound, and W*-invariance.



## 2026-12-27 04:25Z all four parts proved in Lean (not on main yet)
(1) R(1) = 3/4 for every pure braid on 3 + k strands, not only the clasp and the loop. (2) At q = 11/10 both exceed 3/4. For q > 1 the bound returns exactly from a root on: in (1.255613, 1.255614) for the clasp and (1.537067, 1.537068) for the loop. (3) V³ alone, for q > 1/2: R ≤ 3/4 exactly when q ≥ 1 or q ≤ b, with b in (0.680768, 0.680769). It fails for 0 < q < 1/2. (4) W*-invariance is true at q = 1, since any pure insertion leaves the split unchanged modulo (q − 1)², and false for q > 1. Files: PureBraidFlavourFirstOrder, WeakVertexCellRange and WeakVertexElectronTraces; copies and a patch are in /mnt/project-files/weak-vertex-bound/. The owner card for the PR is pending, and it follows PR 20409.



## 2026-12-27 04:52Z
The owner approved it. litlfred/qou#20448 is with the merge manager; close this bean when it merges.

## 2026-12-30T11:55Z — Status-Lag Closure (`qou-y48h` Round 3, Worker S7 `qou-sw29`)
Verified PR `#20448` merged onto `origin/main` at `3852f24e4c2a195ff083c00a2cd065f81a952202` (`QOU/MassTheory/PureBraidFlavourFirstOrder.lean`, `QOU/Nuclear/WeakVertexCellRange.lean`, `QOU/Nuclear/WeakVertexCountingBound.lean`, `QOU/Nuclear/WeakVertexElectronTraces.lean`, `computations/probes/neutron_weak_vertex/RESULTS-electron-words.md`) with `0` Rule §13a conjecture references, fulfilling the `2026-12-27 04:52Z` close condition. Flipping `in-progress -> completed`.
