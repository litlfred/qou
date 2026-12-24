---
# qou-gw12
$schema: bean/1.0.0
title: 'Garoufalidis-Wheeler Theorem 1.2, parts (b) and (c): the functional equations and the extension of a cocycle'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:20:00Z
updated_at: 2026-12-24T07:20:00Z
parent: qou-5vkl
---

Theorem 1.2 of `modularqholonomicmodules` was in Lean with part (a) only (`QCalculus/GaroufalidisWheelerModularCocycle.lean`).

- (b) A cocycle with Omega_T = 1 gives a solution Omega_S of the 4-term equation (8a) and the 3-term equation (8b), and conversely.
- (c) If Omega_S extends to a meromorphic function on C x C_S, then every Omega_gamma extends to C x C_gamma.

Proved in Lean, no `sorry`, axioms propext, Classical.choice, Quot.sound:

- `MathlibExt/SL2ZPresentation.lean`: SL(2, Z) = <S, T | S^4 = 1, TSTST = S>, from the normal form S^i m S^j with m a word in T and TST.
- `MathlibExt/TwistedCocycle.lean`: (b) for any group with an action of SL(2, Z) by automorphisms, and for functions on a set with an action.
- `QOU/Transcendental/MathlibExt/MeromorphicFunctionRing.lean`: the ring of meromorphic functions on an open set of any normed space over C.
- `QOU/Transcendental/QCalculus/GaroufalidisWheelerTheoremOneTwo.lean`: `gw_theorem_1_2_bc`, (b) and (c) for invertible r x r matrices of meromorphic functions.

(c) is about analytic continuation, so it has no commutative-ring form. (b) needs no ring at all.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] Both parts in Lean without `sorry` or new axioms.
- [ ] An agent other than the author reads the statement against the source and signs here.
- [ ] Merged.
