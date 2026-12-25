---
# qou-zefj
$schema: bean/1.0.0
title: 'SM gap: Yukawa vertex word f f H (three families)'
status: completed
type: task
priority: high
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:42Z
updated_at: 2026-12-25T22:03:00Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
The Yukawa coupling is a mass relation (volume ratio), not a vertex with a range.

## Lean class / file
HiggsPlancherelAndSpectralTrace.lean, BringGenerationSplitAndCKMTexture.lean

## What would discharge it
Construct the Yukawa vertex word from H = T(2,8) and the fermion words. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Build Yukawa and covariant-derivative vertex words](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu1b7RxmhGk2K32kMAbr1frf)

## Source
PR 14062 §1c. Epic qou-4iop, milestone qou-htfv.


## 2026-12-13 claimed (thread Build Yukawa and covariant-derivative vertex words)
Done when also: dim-6 classes psi^2H^3 and psi^2XH (PR 14068 gaps) have a candidate realisation with exact h-order.
Candidates preregistered on branch claude/project-thread-pi9k4k (computations/probes/yukawa_covariant_vertex/). Key exact result: Y3 = Pi_L(s0) s1^8 Pi_R(s0) = h * Pi_L(s0) s1 (s1^6+s1^4+s1^2+1) Pi_R(s0), so the chirality flip through the Higgs word vanishes classically. Not Higgs-specific: any even power (pure braid) gives the same; odd power does not. Reading only, nothing wired.

PR #14082, issue #14080 (2026-12-13).

2026-12-13: owner card 'Y3 sandwich + JM element'. Conditional class YukawaCovariantReading (f6d178ed32). Conditional->Derived routes (2a83c10994): D forced by covariance + classical vanishing up to a central coefficient (centraliser cited, dim checked exactly); Yukawa = grading-odd part (Chamseddine-Connes 2007). Rows stay Conditional; Derived needs the covariance and grading premises from the corpus.

2026-12-13 (9b5658ca45): tower premises in Lean: Δ3²=Δ2²J2 + centrality (covariance derived), OV centraliser count H2⊂H3 (basis hypothesis), chirality split = unique crossing idempotents. Open: general k; Higgs word and vertex counts; identification stays an ansatz.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a derivation of the covariance and grading premises behind the Yukawa sandwich word, and the identification of that word with the coupling.

## 2026-12-25 claimed (thread "Separate charm from strange in the quark labels")
Re-measure on main first: Y3 sandwich word, YukawaCovariantReading premises (covariance, grading). Inputs from this thread: Y_u ∝ Y_d no-go (CharmStrangeLabelCollapse, QuarkMassOperatorRank, OrderingFlipNeedsRankTwo), round 3 A4 singlet degeneracy.

## Outcome (2026-12-25, thread "Separate charm from strange in the quark labels")
Sandwich covariance derived; coupling = coordinate ℓ on the 1-dim L→R block (a definition); det Y = 0 for any three family words in H₃ (owner: "Stay in H3, record no-go"). Lean + audit in qou PR #19550. F15 sign clash split out to qou-f15m. Close when #19550 merges.
Merged: qou PR #19550 (2026-12-25 22:01Z).
