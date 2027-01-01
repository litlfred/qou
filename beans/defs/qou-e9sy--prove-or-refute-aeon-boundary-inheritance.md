---
# qou-e9sy
$schema: bean/1.0.0
title: Prove or refute boundary-data inheritance across adjacent aeons, CCC-2 (conj:aeon-boundary-inheritance)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T12:00:00Z
updated_at: 2026-12-27T16:01:21Z
parent: b9cj
---

Split from prop:qou-is-ccc by the 2026-12-11 result-completeness drain (owner standing rule 1, verbatim "Yes, standing rule (Recommended)"). Claim: for a chain of adjacent aeons in an affine chart of a QOU, the initial boundary datum CMB(S_0^(k+1)) of each aeon equals the terminal degree >= 1 boundary datum of its predecessor on the shared aeon boundary. The proposition now proves only CCC-1 and CCC-3 (QOU.qou_is_ccc_statement); adjacency gives the shared boundary, but no construction of the CMB datum of an aeon from its predecessor exists, in prose or in Lean.

## Done when

The CMB-of-aeon construction is defined (beyond the field structure of JetHorizon), the identity is proved in Lean for adjacent aeons, and the conjecture is folded back into prop:qou-is-ccc; or a counterexample chain is exhibited and the conjecture retired to fsh-guts with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13691, branch claude/fill-lean-D1-2026-12-11)

RESEARCH: no construction of the CMB datum of an aeon from its predecessor; providing one is a core-definition change (owner card). Route: CMB(S_0^(k+1)) as the degree >= 1 jet restriction of JetHorizon on the shared boundary.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").



## 2026-12-27 08:46Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



# qou-e9sy: update from thread "Prove so(N) and sp(N) braid relations", 2026-12-27

Result (local branch wip/aeon, head d28b404493d610f837884c88fa700634f6b46fb2; bundle, diff and draft in /mnt/project-files/aeon-inheritance/). No PR yet: the definition change is on an owner card.

- Construction: the boundary datum of an aeon at Y is the colimit of the sections of A_k/A_0 along an approach (a cofiltered diagram inside that aeon with limit Y).
- Proved in Lean, no sorry (QOU.AeonInheritance.inheritance): if A_k is continuous along both approaches, the data of two adjacent aeons at Y agree by exactly one isomorphism over the value at Y. Continuity of A_0 is not needed.
- Proved in Lean (QOU.AeonInheritance.Sharp.inheritance_fails): without that hypothesis the identity is false; the two data can be any two objects X, X'.
- continuous_one: the hypothesis is satisfiable by two different aeons with any datum X.
- Bundle: QOU.AeonInheritance.Sharp.aeon_boundary_inheritance. Axioms: propext, Classical.choice, Quot.sound.
- Not settled: whether the concrete brane tower of a given QOU chart is continuous at its horizons.
- Gates: 16 ratchets clean, KG pass, preflight pass, deletion guard OK.

Two side findings, not fixed here:
- folio-assistant-sci/pipeline/generate-index.ts still writes to index-of-definitions/ (the folder is now notation/), so it stops with ENOENT.
- notation/definition-index.md on main is stale: 2027 entries listed, 2342 generated, with shifted chapter numbers.



## 2026-12-27 11:03Z
The owner approved it on its card; the PR is being opened by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27 12:26Z
litlfred/qou#20604 is open with the merge manager. Close this bean when it merges.



## 2026-12-27 16:02Z: litlfred/qou#20604 merged (ee3c4915c0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
