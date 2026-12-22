---
# qou-x09d
$schema: bean/1.0.0
title: 'GAP: derive the exterior-quotient antisymmetry (sign on Λ²V, Hecke relation, Λ²W ≅ Wᘁ)'
status: completed
type: task
priority: high
tags:
    - 8f-decide
created_at: 2026-11-27T20:00:00Z
updated_at: 2026-12-22T22:20:48Z
parent: qou-x08k
---

Owner 2026-11-27: "What is the justification for these axioms physically? Where are they coming from?" / "Are these something derivable as we derived q?" — tapped "Yes, derive it".

Done (branch claude/derive-exterior-antisymmetry-2026-11-27, QOU/Core/ExteriorAntisymmetryDerivation.lean, sorry-free; audit docs/audits/2026-11-27-deriving-exterior-antisymmetry.md):
- balancing fixes c on Λ²V ≅ 1 only up to sign (s²c² = 1);
- Hecke value −q⁻¹ forces θ_V = ±q (not q^½);
- a Z/3 grading or grouplikes cannot move c²t (rebraid invariance);
- Λ²W ≅ Wᘁ + ribbon gives c²t = 1.

Open (keep this bean open until the math closes):
1. The sign c = −s⁻¹ on Λ²V is not derived (symmetric quotient satisfies the axioms).
2. The Hecke relation on all of V⊗V does not follow (spin-1 Rep_q(SL2) counterexample, paper level). Try the pivotal partial-trace route θ_V = λ₊(d − 1/d) + λ₋/d.
3. Λ²W ≅ Wᘁ is a hypothesis; would follow from a perfect wedge pairing.
4. Multi-fibre groupoid not examined as a source of the Z/3.
5. Corpus defect: braiding-eigenvalue-extraction asserts λ₊λ₋ = −1, which is the GL_q normalisation, inconsistent with Λ²V ≅ 1 in Rep_q(SL2). Not edited.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T22:00:00Z)
- **Holder:** Sibling 1 (`487a37fa`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws1-precision`
- **Branch:** `claude/drain-x09d-exterior-pivotal-wedge-duality-20261128`

## Progress Update (2026-11-28)
- Landed `ExteriorPivotalWedgeDuality.lean` via PR #10196 (`2ad9df42f6fa89d95145eac132153fad04e5b7dd`).

## Progress 2026-12-19 (session_0151ZZJwdUk9m2ohQg7sXVGm)
- Item 1 REDUCED, not closed: `QOU/Core/ExteriorSignFromLoopPositivity.lean` (sorry-free) proves that for a TL braiding `a + b e`, Yang–Baxter (`a² + abδ + b² = 0`), the pivotal twist `θ = aδ + b` and balancing `(θλ₋)² = 1` force `θλ₋ = −1` (`c = −θ⁻¹`, antisymmetric) when the loop `δ > 0`; the orthogonal sign forces `δ = −(a² + a⁻²) < 0`. Both signs solve Yang–Baxter, so loop positivity is the one extra premise. Open: derive `δ > 0` from the corpus premises. Audit `docs/audits/2026-12-19-exterior-sign-from-loop-positivity.md`.
- Items 2, 3, 5 covered by PR 10196 (merged). Item 4 still unexamined.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claim
Claimed by thread "Clear stalled milestone items, part 2". Working the two open points: loop positivity, and item 4 (multi-fibre groupoid).

## 2026-12-22 items 1 and 4 settled in Lean, not yet on main (session_01Qmmkt8g4fxNdSNvS5gDFek)
QOU/Core/TwistCharacterSign.lean (no sorry, standard axioms). Multiplying the twist by an invertible tensor character keeps the braiding; parity of the q-faithful witness is −1 on V and turns c = −s⁻¹ into c = +s⁻¹. So the sign is independent of the braiding, balancing, fibre functor, volume form and coform, and stays an axiom. Item 4: isomorphisms of fibre functors preserve scalars, and a ribbon character with ω³ = 1 is trivial, so neither gives a cube root. Item 2 (Hecke relation) stays a hypothesis, by the spin-1 counterexample. PR waits on the owner's card.

2026-12-22: PR #17495 (issue #17494), draft, checks green; waits on the owner's merge card.

## 2026-12-22 done
PR #17495 is on main (issue #17494 closed). Items 1 and 4 are settled in `QOU/Core/TwistCharacterSign.lean`: the sign is independent of the other structure and stays an axiom, and the multi-fibre route gives no cube root. Item 2 (the Hecke relation) stays a stated hypothesis, because spin 1 is a counterexample to deriving it.
