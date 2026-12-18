---
# qou-6fz0
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:su2-clebsch-gordan (provedIn fulton-harris1991)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-15T18:00:00Z
---

Block `prop:su2-clebsch-gordan` (folio/quantum-observable-universe/quantum-observable-universes/su2-clebsch-gordan.ts) is provedIn `fulton-harris1991` (Lecture 11, §11.2). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-6fz0"]`.

The block has no lean.ref yet.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.

2026-12-12 partial result: QOU/Braiding/Sl2CharacterClebschGordan.lean (sorry-free; axioms propext, Classical.choice, Quot.sound; lean-direct exit 0): Weyl numerator and `clebsch_gordan`, χ_m χ_{m+d} = Σ_{j≤m} χ_{2m+d-2j} over LaurentPolynomial ℤ. Still open: the representation isomorphism and the Sym²/Λ² parity placement; bean stays todo.

2026-12-15 claimed (thread "Formalise the finite-algebra cited results", owner card "A: exact, build sl2 layer"). Builds on MathlibExt/Sl2Modules (PR #14789). Plan for the module isomorphism V(m) ⊗ V(n) ≅ ⊕_{k ≤ min(m,n)} V(m+n−2k) over a commutative ring where every k ≤ 2(m+n+1) is a unit:
1. separation lemma: eigenvectors of one endomorphism with pairwise unit eigenvalue differences summing to 0 are 0;
2. highest-weight lemmas: e w = 0, h w = N w ⇒ h f^l w = (N−2l) f^l w, e f^{l+1} w = (l+1)(N−l) f^l w; f nilpotent ⇒ f^{N+1} w = 0; so v_l ↦ f^l w / l! is an intertwiner V(N) → M;
3. explicit w_k = Σ_i (−1)^i ascFact(n−k+1, i) descFact(m−i, k−i) v_i ⊗ v_{k−i};
4. injectivity: separation by the Casimir 4fe + h² + 2h (eigenvalue N(N+2)) across k and by h within V(N);
5. surjectivity: induction on weight; W_p = f(W_{p−1}) + R w_p, using Σ_i C(a+i,i) C(b−i,p−i) = C(a+b+1,p);
6. parity placement for m = n via the swap on w_k (sign (−1)^k).

2026-12-15: Sl2Mod.su2_clebsch_gordan proved (MathlibExt/Sl2HighestWeight, MathlibExt/Sl2ClebschGordan; axioms propext, Classical.choice, Quot.sound): the module isomorphism over any commutative ring with 1..2(m+n)+2 units, plus the (−1)^k swap sign for m = n. lean.ref set. PR litlfred/qou#14800 (issue #14799), stacked on #14789, handed to the merge steward. Complete when it merges.

- 2026-12-15: PR #14800 merged; completed.
