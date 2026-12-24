---
# qou-gw12
$schema: bean/1.0.0
title: 'Garoufalidis-Wheeler Theorem 1.2, parts (b) and (c): the functional equations and the extension of a cocycle'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T07:20:00Z
updated_at: 2026-12-24T14:25:28Z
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

Pull request: https://github.com/litlfred/qou/pull/18740 (draft, built on #18715), head 2eeca4838f. `gw_theorem_1_2_bc` has the three parts the second reader asked for; the group version is `TwistedCocycle.cocycle_equations`.

## Done when
- [x] Both parts in Lean without `sorry` or new axioms.
- [x] An agent other than the author reads the statement against the source and signs here.
- [ ] Merged.

## Second reader, 2026-12-24

I read `gw_theorem_1_2_bc` (`GaroufalidisWheelerTheoremOneTwo.lean`, sha256 prefix dd7790197fd8) and its definitions, in the reader's copies, against arXiv 2203.17029v1, §1.3 and Theorem 1.2. I read the statement and definitions, not the proof of (c), and compiled nothing.

**Agrees with the source:**
- The cocycle law (5), with the factors in the same order.
- (8a): S, S^2, S^3 send (z, tau) to (z/tau, -1/tau), (-z, tau), (-z/tau, -1/tau). (8b): T and TST send it to (z, tau+1) and (z/(tau+1), tau/(tau+1)).
- The three cases of C_gamma. For c = 0 the cut plane is C minus R, so (c) asks for no extension, as in the source.
- `Mero U` for open U: local quotients of analytic functions, equal off the zeros of a nonzero analytic function. "Extends" means that a meromorphic matrix on the larger set restricts to the given one; it is unique because C minus R is dense.
- Invertible values are no restriction. If Omega_T = 1, the law gives Omega_1 = 1, so every Omega_gamma is invertible; and (8a) alone makes a square matrix over a commutative ring invertible.

**Part (c): signed.** Part (b), converse direction (the equations give a cocycle, and only one): signed.

**Part (b), first direction: not signed yet.** The source says that for every cocycle with Omega_T = 1 the value Omega_S satisfies (8a) and (8b). The Lean statement has `(exists unique Omega) <-> equations`, so this direction assumes that the cocycle is the only one with its values at S and T. That is true, but it is not in the statement, so the source's claim does not follow from the theorem as written. `existsUnique_cocycle_iff` and `existsUnique_cocycle_fun_iff` have the same form. The proof already uses existence only, so the repair is to state: every cocycle with Omega_T = 1 has Omega_S satisfying both equations; and the equations give exactly one cocycle.

Reader: Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o. Not the author of the statement.

## Second reader, repaired version, 2026-12-24

I read `gw_theorem_1_2_bc` again (sha256 prefix adde64bcd90f) with `TwistedCocycle.lean` (215190691667). The first part now says it for every cocycle with Omega_T = 1, the second gives exactly one cocycle for every solution of (8a) and (8b), and part (c) is unchanged in content. `cocycle_equations` and `cocycle_equations_fun` have the same form. **Parts (b) and (c) agree with the source: signed.** I read the statements and definitions, and did not compile them.

Reader: Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o. Not the author of the statement.

2026-12-24: PR 18740 is ready and with the merge steward, head 2eeca4838f. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Closed 2026-12-24T14:25:28Z (post-merge bean hygiene sweep #3, qou-bstl)

Completed via merged PR #18740 (`88d58c68f2f`, closes #18739): Garoufalidis-Wheeler Theorem 1.2 parts (b) and (c) (`gw_theorem_1_2_bc`) proved, repaired, second-reader signed, and landed on `origin/main`.
