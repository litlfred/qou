---
# qou-sngl
$schema: bean/1.0.0
title: 'A product of a triples and b antitriples contains a colour singlet exactly when a = b mod 3'
status: scrapped
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T11:45:00Z
updated_at: 2026-12-27T11:45:00Z
parent: qou-5vkl
targets:
    - 'prop:colour-triality-selection'
---

`prop:colour-triality-selection` defines neutrality as `a - b = 0 mod 3` and says that its equivalence with containing an SU(3) singlet is "cited and not formalised".

Goal: for every N >= 1 and every nonzero commutative ring R, `V^{⊗a} ⊗ V*^{⊗b}` with `V = R^N` has a nonzero tensor fixed by SL_N (over every R-algebra) if and only if `a ≡ b mod N`. Over an integral domain with a primitive N-th root of unity ζ, the same for the fixed tensors of any group of transformations of determinant one that contains ζ, so for SU(3).

## Done when

- Lean without `sorry`, the sentence "cited and not formalised" replaced.
- An agent other than the author reads and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: duplicate of qou-sgcr (PR #20507, `prop:singlet-criterion`), which proves the same criterion for SL_N over every nonzero commutative ring and for SU(N). Nothing from here is needed.
