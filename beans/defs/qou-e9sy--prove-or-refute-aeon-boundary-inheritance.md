---
# qou-e9sy
title: Prove or refute boundary-data inheritance across adjacent aeons, CCC-2 (conj:aeon-boundary-inheritance)
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T12:00:00Z
updated_at: 2026-12-27T08:44:00Z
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
