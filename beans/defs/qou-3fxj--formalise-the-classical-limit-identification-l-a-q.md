---
# qou-3fxj
$schema: bean/1.0.0
title: Formalise the classical-limit identification L(A_q) = O(B_cl) and Serre-duality descent
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T19:30:00Z
updated_at: 2026-12-23T16:45:00Z
parent: qou-rtxm
---

`thm:quantum-gap-collapse` (folio/quantum-observable-universe/stochastic-mechanics) states four degenerations under the classical limit functor $\mathcal{L}$; items 1-4 are now proved in Lean (`QOU.AlgebraicSubstrate.quantum_gap_collapse`, `braiding_monodromy_collapse`, branch `claude/lean-backing-stoch-fluid-1207`). The closing paragraph, that $\mathcal{L}(A_q)$ is the coordinate ring $\mathcal{O}(\mathcal{B}_{\mathrm{cl}})$ of the classical Bring's curve and that the self-duality $A_q \simeq \omega^\bullet_{A_q}$ descends to Serre duality, has no proof and no Lean.

## What is missing

1. A definition of $\mathcal{L}$ on the aether algebra $A_q$ (the Lean `ClassicalLimitFunctor` is an abstract monoidal functor with no object $A_q$).
2. A proof that $A_q / (q - 1) \cong \mathcal{O}(\mathcal{B}_{\mathrm{cl}})$ as Hopf algebras (or a literature citation).
3. The descent of self-duality to Serre duality (Hartshorne III.7 is the classical end).

## Done when

The identification is proved (Lean or cited), or the owner confirms the narrowed statement on the branch (the paragraph now says it is outside the theorem) and the expectation is filed as a conjecture block.


## 2026-12-22 — conjecture filed (thread "Define and report the T3 braid conjectures")
Owner card tap 17:28:37Z, option "Conjecture + start q-holonomic layer". `conj:aether-classical-limit-canonical-ring` (lifting-and-descent/aether-classical-limit-canonical-ring.{md,ts}) on branch claude/project-thread-yo4myo-descent, linked from thm:quantum-gap-collapse and rem:quantum-gap-collapse-serre-duality. Closes when that PR merges; the conjecture then tracks the three open steps.

## 2026-12-22 — conjecture merged
conj:aether-classical-limit-canonical-ring landed in PR #17463; this work item stays open as its tracker.

CLAIMED 2026-12-23 (12:55Z) by thread "Prove cited quantum-group results in Lean" (session_01Qmmkt7GhxfXaiusooQkKNJ). First finding, being formalised: conj:aether-classical-limit-canonical-ring looks false as stated. Read with A_q = O_q(SL_2), no k-algebra map O_q(SL_2) -> R onto the canonical ring R is surjective, for any non-trivial commutative ring k and any unit q (the vertex of the cone has 4 tangent directions, a point of SL_2 has 3). Read with A_q self-dual in the sense of def:frobenius-hopf-aether, its fibre is finite over k and R is not. Candidate correction: R is the cubic section of the quadric cone k[a,b,c,d]/(ad-bc), the qdet -> 0 limit of the family O_q(M_2)/(qdet = t) at q = 1. The statement change goes on an owner card.

- 2026-12-23 (R5-N1): in PR #18374, head e67891a5d3, owner card tap 13:57Z (DR-2418); handed to the merge steward. Close after the merge.

- 2026-12-23 16:45Z: CLOSED. PR #18374 merged 16:25:14Z as bf58af1439 (DR-2418). Proved in Lean: the expected identification is false: O(SL_q(2)) has no surjection onto the canonical ring of Bring for any unit q; the block is restated. No sorry; axioms propext, Classical.choice, Quot.sound.
