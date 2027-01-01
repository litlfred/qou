---
# qou-dtrs
$schema: bean/1.0.0
title: 'Drain result-completeness: observations chapter (2026-12-07, second worker)'
status: in-progress
type: epic
priority: normal
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:31:56Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-uisz
targets:
    - 'prop:algebraic-gns-embedding'
---

Claimed by thread 'Drain observations proofs' (branch claude/project-thread-84kz92), 2026-12-07. Scope: the observations chapter's open keys in docs/audits/result-completeness-baseline.json. Batch 1: tracking beans for the 44 conjecture-untracked keys. Batch 2: independent narrative/Lean agreement reviews for the agreement keys (brane-tower-q-laplacian-decay left to PR #13059).

2026-12-08: batch 1 is PR #13206 (44 conjectures tracked). Batch 2 is committed locally on claude/project-thread-84kz92 (a9ff3dd6b5): 6 agreement passes and the fold-level-ladder-scaling fail (part 5); owner cards are pending on how it ships and on two statement fixes. Open: algebraic-gns-embedding (needs the Hecke Markov-trace positivity and the GNS completion in Lean), brane-tower (in PR #13059).

2026-12-08 00:40Z: batch 2 committed locally (3 commits after 590d8293eb): 8 agreement passes incl. fold-level (part 5 restated, owner card) and crossing-energy-decomposition (volume conjecture cited, owner card). Ships as a new PR after #13206 merges (owner card). Exposition follow-ups for the owner: crossing-energy-decomposition opening sentence 'under the mirror operation sigma' should read 'under lambda -> -lambda'; fold-level UniformLayerSpacing class does not express uniformity. Open: algebraic-gns-embedding (Lean gap), brane-tower (PR #13059).



## 2026-12-24 00:52Z claimed
Taken over 2026-12-24 by thread 'Derive the beta decay inputs' (branch claude/project-thread-eqj6vt). The earlier claim, claude/project-thread-84kz92, has been idle since 2026-12-12. HeckeMarkovGns.lean on the old branch has no sorry but is stated over ℝ. It is being restated over an ordered commutative ring, without fractions, and extended from each finite level to the whole Hecke tower, which proves hypothesis (P) of prop:algebraic-gns-embedding. The PR opens after 18384 merges. Removing (P) from the paper's statement needs an owner card.



## 2026-12-24 01:55Z beta decay thread (relayed)
Markov-trace positivity is proved in litlfred/qou#18608, which is with the merge steward. At 01:31Z litlfred approved, on a card, stating the positivity as proved in the paper. That text follows in its own PR after 18608 merges.



## 2026-12-26 16:15Z
Positivity of the Markov trace is merged: litlfred/qou#18608 (Lean) and #18803 (paper text). This bean stays open, because its scope is every open key of the observations chapter in docs/audits/result-completeness-baseline.json, not only positivity.

## Sub-Epic Organization (2027-01-01)

Per owner approval (`2027-01-01`, 2-3 level hierarchy & domain grouping), all flat direct open children remain open with exact IDs intact under thematic sub-epics:

| Sub-Epic | Open Children | Domain |
|---|---:|---|
| `qou-dtg1` | 8 | Observations conjectures: Bond share, port cap & cell network |
| `qou-dtg2` | 5 | Observations conjectures: Coulomb, FCC packing & mirror splitting |
| `qou-dtg3` | 6 | Observations conjectures: Shell/Pauli ladder, deuteron & proton assembly |
| `qou-dtg4` | 9 | Observations conjectures: Electroweak, neutron decay, leptons & mass scale |
