---
# qou-mp3m
$schema: bean/1.0.0
title: 'R3: prove (1)↔(3) Jones = Potts/Temperley-Lieb partition function (state-sum = vertex-model Z)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T18:33:15Z
updated_at: 2026-12-16T16:29:01Z
parent: qou-0cyu
---

Research, historically grounded. Jones (1985) derived the polynomial FROM the Temperley-Lieb algebra of the Potts-model transfer matrix (Baxter). Kauffman bracket IS a lattice state-sum = vertex-model Z. Prove the QOU Markov-trace knot state-sum equals a Potts/vertex partition function. Cite Jones 1985 + Baxter. Corpus: skein-mass-relation-proof, braiding-unit-circle-convention.

## Round 70 Update (lane-e667)
- Formalized in `folio/quantum-observable-universe/lean/QOU/Foundations/DyadicShellSummationCentralIdempotentFiberAdjointPlanarTransferPivotalMonoidality.lean`
- 80-dps mpmath probe: `computations/probes/dyadic_shell_summation_central_idempotent_fiber_adjoint_planar_transfer_pivotal_monoidality_probe.py`
- Witness: `computations/probes/dyadic-shell-summation-central-idempotent-fiber-adjoint-planar-transfer-pivotal-monoidality.witness.json` (`scriptHash = 65da05b0114c`, `scriptCommitSha = e3073696f062c7ba6a16becdc35a768b99bba3c2`)
- PR: https://github.com/litlfred/qou/pull/8382 (`eaf480ab4ed647b2e4dc199177fe5aeacf717fb8`)



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — vertex model = Markov trace (issue #14663, branch claude/state-sum-markov-trace-c0sy35)
`BraidKnotOctonion/StateSumMarkovTrace.lean`, sorry-free, axioms propext/Classical.choice/Quot.sound. `levelMat_sl2Model`: each letter's sl2 vertex-model level matrix is its R-matrix transport (relabel true->0, false->1). `value_sl2Model_braidClosure`: value(closure l) = q^{-(m+1)} Tr(diag(1,q^2)^{(m+1)} hol l). `massClass_eq_value_braidClosure`: the Markov-trace invariant of the braid class = vertex-model partition function of the closure, explicit scalars. This is the (1)<->(3) state-sum = vertex-model Z identity. Still open: the Potts reading (Baxter duality TL transfer matrix <-> Q-state Potts); TL state-sum form of the trace side already exists (`massClass_wordBraid_eq_tlStateSum`).


- Closed via PR #14678 (`[CommRing R]` state-sum Markov trace equivalence) merged onto `origin/main @ c5b40b6d07e` (2026-12-16T16:29:01Z).

## 2026-12-16 16:29Z — PR #14678 merged; claim released
The state-sum = vertex-model Z = Markov-trace identity is on main (lifted by another session to `[CommRing R] (q : Rˣ)`). Remaining: the Potts reading (Baxter duality). Status in-progress -> todo.
