---
# qou-lsp5
$schema: bean/1.0.0
title: "Traces of the level sqrt5 congruence subgroup: prove the two cited steps"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:22:00Z
updated_at: 2026-12-27T05:22:00Z
parent: qou-5vkl
---

`prop:bring-length-spectrum-traces` cites two steps of its argument: that the reduced norm is integral on the order O, and that the conjugate trace is less than 2 in absolute value because the algebra is ramified at the conjugate place.

Goal: every element of reduced norm 1 in O that is congruent to 1 or -1 modulo sqrt5 O is 1 or -1, or its trace is, up to sign, 2 + 5 phi or 3 + 5 phi or larger than 20. Still cited after this: that Bring's surface group is this group (Clark and Voight).

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [ ] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at c8a32be5e684d847f710c23352e00c6d7ee930d8 (not pushed; files in `/mnt/project-files/milestone-drain-2026-12-22/round5/length-spectrum/`). Issue #20469. Main declarations: `principal_traces`, `principal_traces_attained`, `conj_trace_le`, `principal_trace_mod`. Axioms: propext, Classical.choice, Quot.sound. Waiting for a second reader.
