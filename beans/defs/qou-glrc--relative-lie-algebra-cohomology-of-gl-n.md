---
# qou-glrc
$schema: bean/1.0.0
title: Relative Lie algebra cohomology of gl_N and its stable generators (part 2 of Borel's theorem)
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:25:00Z
updated_at: 2026-12-22T23:32:00Z
parent: qou-g7f9
---

Item 3 of the list on qou-g7f9 (issue #17599). Claimed by the project thread "Prove relative Lie algebra cohomology of gl_N", session https://claude.ai/code/session_01Qmmkt58fxQokeNbxHXTQA6, branch `claude/project-thread-uq78o9`. No PR until the owner answers a card.

## Done when

All in Lean, no sorry, no new axioms, stated as generally as they hold, compatible with gl_N -> gl_{N+1}:

- [x] H^n(L, K, S; M) for any Lie algebra over any commutative ring, any module, relative to a subalgebra K and symmetries S (a group action, for instance), with functoriality.
- [x] Symmetric pair L = K + P, trivial coefficients: the relative differential is zero and H^n is the module of K- and S-invariant alternating maps P^n -> M. Any commutative ring.
- [x] gl(V)-invariant multilinear maps End(V)^n -> M for n <= rank V are exactly the combinations of the n! trace monomials, uniquely. Any commutative ring.
- [ ] The trace monomial of a permutation is the product over its cycles of traces of products.
- [x] Alternating invariants in the stable range: one for each partition of n into distinct odd parts (as a module, any commutative ring, coefficients without 2-torsion).
- [ ] The product: the exterior algebra on classes of degree 1, 3, 5, ..., and its generators.
- [x] Complex place, as a module: H^n(gl_N(C), u(N), U(N); M) for n <= N and a complex M is the functions from the partitions of n into distinct odd parts to M. Proved for the fixed points of any semilinear Lie involution over a quadratic ring extension.
- [ ] Complex place with real coefficients.
- [ ] Orthogonal invariants of symmetric endomorphisms in the stable range.
- [ ] Real place: gl_N(R) relative to O(N). Generators in degrees 1, 5, 9, ...
- [ ] Stability: restriction along gl_N -> gl_{N+1} is an isomorphism in the stable range and respects the generators.
- [ ] Product formula for (prod g_v, prod K_v), and the passage to g^1, the kernel of the weighted sum of traces (asked for by the lead thread).

## 2026-12-22 — first slice

`MathlibExt/LieCohomology/`: `ChevalleyEilenberg.lean`, `Relative.lean`, `SymmetricPair.lean`, `EndInvariants.lean`. Main declarations: `LieCohomology.d_apply`, `d_d`, `relCohomology`, `relMap`, `IsSymmetricPair.relCohomologyEquivInvForms`, `invariantEquiv`. Axioms: propext, Classical.choice, Quot.sound. This does not yet give the generators, so the task is not finished.

## 2026-12-22 — slices 4 and 5 (head 819161e55f)

`AlternatingInvariants.lean` (`altInvariantEquivPartition`), `FormDescent.lean`, `SemilinearInvolution.lean` (`relCohomologyEndEquiv`), `QOU/Transcendental/MathlibExt/LieCohomologyComplexPlace.lean` (`relCohomologyComplexEquiv`). All eight files compile, standard axioms only. This is a statement about modules: it does not give the product, so no exterior algebra yet.

Plan for the real place, over any commutative ring with 2 invertible, n <= rank V, aiming at one free parameter for each partition of n into distinct parts congruent to 1 mod 4:
1. A function F of labels w : beta -> iota, |beta| <= 2|iota|, invariant under o(N) and sign changes, is determined by the w whose fibres have 0 or 2 elements: replace one label in a fibre of size >= 4 by an unused one (induct on the number of labels used).
2. For labels (p, q) with all fibres 0 or 2, Hall's theorem picks one endpoint of each edge injectively, so after flips q = p o sigma.
3. c(sigma) = f(S(e a, e sigma a)), S(i,j) = E_ij + E_ji, is a sign-twisted class function that does not change when single cycles are inverted. Inverting a cycle of length k = 3 mod 4 is conjugation by an odd permutation, so those vanish.
4. Restricting the gl-invariants to symmetric endomorphisms gives c(sigma) = 2^(number of cycles) m(sigma), hence surjectivity.
