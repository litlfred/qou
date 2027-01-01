---
# qou-nvth
$schema: bean/1.0.0
title: Derive the Wigner coefficient [5]_q! m_e (conj:wigner-coefficient-derivation)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:32:11Z
updated_at: 2026-12-27T16:01:23Z
parent: qou-mfx1
---

Restated from prop:wigner-coefficient-derivation under the result-completeness standing rule (1) (owner 2026-12-11). The Lean only unfolds the definition wignerCoefficient 5 = [1][2][3][4][5] m_e; the narrative proof itself says the step from tr_M(T²) to [5]_q! m_e is missing, and the statement is conditional on conj:q-integer-mass-formula. Argument: rem:wigner-coefficient-derivation-argument.

## Done when

A derivation of the Wigner-term coefficient from the categorical mass formula with a Lean proof of the algebraic step (no measured values), or a refutation and retirement with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13690, branch claude/fill-lean-C-2026-12-11)

RESEARCH: conditional on conj:q-integer-mass-formula; the step Tr_M(T^2) -> [5]_q! is not defined; tension with convention D (no self-conjugate shape of 5 with at most 2 rows).

## Filed 2026-12-15

Filed under milestone qou-mfx1 (Fix the mass formula) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: Derive the Wigner coefficient [5]_q! m_e (conj:wigner-coefficient-derivation). Status todo; last recorded section before today: "Filed 2026-12-15". Research or derivation, with no chore part; it stays open until a thread claims it.



## 2026-12-27 07:35Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 07:38Z the only argument fails; retirement proposed
Lean: QOU/MassTheory/IsospinCasimirTraceFive.lean, over a commutative ring (ordered where needed), standard axioms only.
1. The starting trace: with d = q + 1/q and x = (d² − 2)/d, tr_M(T²) on five strands is (d+1)/(d+2)·(1 + x + x² + x³ + x⁴). At q = 1 it is 15/4, while [5]! = 120.
2. For every real q > 0, every weighted mean of the Casimir's values on five strands is below [5]_q!. So no trace state gives this coefficient, whatever the weights.
3. rem:wigner-np-pairing uses [3][2]²·m_e for the same energy, and no factor k ≥ 1 turns [5]_q! into it. The block also cites 'term 9' of a formula that has seven terms and no Wigner term.
4. The level 5 was supported only by a 3% agreement with a fitted 68.9 MeV.
This rules out the Casimir route, not every conceivable origin; qou-wg3c found the same gap earlier. Open: the pair strength near the Fermi level (prop:wigner-term-range-active-orbitals). Commit a947cd4c58, bundle /mnt/project-files/wigner-coefficient-2026-12-27/batch2.bundle, note 2026-12-27-wigner-coefficient-five.md. The retirement goes on the text-fix owner card.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
