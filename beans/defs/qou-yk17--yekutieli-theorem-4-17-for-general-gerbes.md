---
# qou-yk17
$schema: bean/1.0.0
title: 'Yekutieli 0801.0083 Theorem 4.17: obstruction to lifting objects along a central extension of gerbes, in general'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T04:35:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-0801.0083v4#theorem:4.17`, cited 12 times in Lean.

`MathlibExt/StackGerbeCentralExtensionTheorem417.lean` (qou-533l) has one type of objects for the whole site, so
every object is global. By local essential surjectivity the gerbe has a global object, that is, it is neutral. It also
assumes that the comparison isomorphisms lift on the given cover, and its class is on one cover.

## Done when

- [x] Gerbes as categories fibred in groupoids over a site, with local objects
- [x] The class in the colimit over covers is trivial exactly when the object lifts
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18718 (head be8f78779f, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-0801.0083v4#theorem:4.17`: `yekutieli_theorem_4_17_opens`, `MathlibExt/FibredGerbe/Obstruction.lean`
