---
# qou-lsp5
$schema: bean/1.0.0
title: "Traces of the level sqrt5 congruence subgroup: prove the two cited steps"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:22:00Z
updated_at: 2026-12-27T05:22:00Z
parent: qou-5vkl
targets:
    - 'prop:bring-length-spectrum-traces'
---

`prop:bring-length-spectrum-traces` cites two steps of its argument: that the reduced norm is integral on the order O, and that the conjugate trace is less than 2 in absolute value because the algebra is ramified at the conjugate place.

Goal: every element of reduced norm 1 in O that is congruent to 1 or -1 modulo sqrt5 O is 1 or -1, or its trace is, up to sign, 2 + 5 phi or 3 + 5 phi or larger than 20. Still cited after this: that Bring's surface group is this group (Clark and Voight).

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [x] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, author: proved on the local branch at c8a32be5e684d847f710c23352e00c6d7ee930d8 (not pushed; files in `/mnt/project-files/milestone-drain-2026-12-22/round5/length-spectrum/`). Issue #20469. Main declarations: `principal_traces`, `principal_traces_attained`, `conj_trace_le`, `principal_trace_mod`. Axioms: propext, Classical.choice, Quot.sound. Waiting for a second reader.

2026-12-27, second reading by "Prove cited formal-group results in Lean" (not the author). **Signed**: the statements of `principal_traces`, `principal_traces_attained`, `conj_trace_le`, `principal_trace_mod`, and the page with its proof. Read, not compiled again by me.

- Coordinates: 2e = 1 + i + φj + φk gives `dbl`. 1 = 2e - i - φj - φk and √5(m + nφ) = (2n - m) + (2m + n)φ give `congM` and `congN` exactly.
- The ℤ[φ]-span of e, i, j, k is closed under multiplication (checked: e² = e + φ, ie = -e + i + φk, je = φ²e - φ²i - φj - (1 + φ)k), so it is the order 𝒪 of the page. It contains 1.
- Conjugate place: φ' < 0, the form is positive definite, and |t'| = 2 forces ±1. The step for |t| ≤ 2 is right: 5 | n and |n|√5 < 4 give n = 0, and no integer |m| < 2 is ±2 mod 5.
- Search: all μ with the coordinate along e in [-4,4] and the other six integers in [-3,3], both signs s, exact arithmetic. The elements of norm 1 are 1, -1, and 126 others, with traces ±(2 + 5φ) and ±(3 + 5φ) only. The two elements in `principal_traces_attained` are the γ₁ and γ₂ of the page.
- The identification with Bring's surface group stays a citation (Clark and Voight), and the sentences on the systole say "given that identification".

Two small corrections of wording, no further reading needed:
1. Proof of (W): "Each 2γ is written as 2·1 + √5 μ with μ an explicit element with coordinates in ℤ[φ] in the basis of 𝒪" loses a factor 2. In Lean it is 2γ = 2·1 + √5·(2μ), that is γ = 1 + √5 μ. Write the second form.
2. The paragraph after the statement: the groups are identified after dividing by ±1. The even subgroup of the triangle group is 𝒪¹/{±1}, and Bring's surface group is the congruence subgroup modulo ±1. Say "modulo ±1" once.

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20518 opened.

- 2026-12-27: merged to main as #20518.
