---
# qou-mmpc
$schema: bean/1.0.0
title: "Prove Milnor–Moore and Quillen's plus construction in Lean (part 7 of Borel, qou-g7f9)"
status: in-progress
type: task
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T23:14:00Z
updated_at: 2026-12-22T23:14:00Z
parent: qou-g7f9
---

Part 7 of the list on qou-g7f9. Issue #17599.

## Claimed
Session https://claude.ai/code/session_01Qmmkt8Qr87Pu1VXUdRF7iM, project thread "Prove Milnor–Moore and the plus construction", branch `claude/project-thread-zdegiz`. Owner card before any math PR.

## Definition agreed with the lead thread (2026-12-22)
For a perfect normal subgroup N of G: an acyclic group A with a homomorphism onto N, and BG⁺ = BG with the cone on BA glued on, along a mapping cylinder. K_n(R) = π_n(BGL(R)⁺) with N = E(R), n ≥ 1, R any ring.

## Slices
1. The logarithm of a comonoid map is primitive, in any braided preadditive monoidal category, without division. Proved on the branch: `MathlibExt/TruncatedLog.lean`, `MathlibExt/PrimitiveLogarithm.lean`.
2. The acyclic group A for a perfect group.
3. The structure theorem: a conilpotent cocommutative Hopf algebra over a ℚ-algebra is the enveloping algebra of its primitives.
4. The space BG⁺, π_1 = G/N, the homology isomorphism, the universal property; K_1 agrees with KTheory.KOne.
5. The Künneth isomorphism for group homology, and K_n(R) ⊗ ℚ ≃ KTheory.RationalK R n, natural in R (rational Hurewicz for H-spaces).

## Done when
K_n(R) is defined as above and the isomorphism of slice 5 is a Lean theorem, with no sorry and no new axioms.
