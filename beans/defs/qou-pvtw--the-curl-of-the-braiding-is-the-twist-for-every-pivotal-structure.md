---
# qou-pvtw
$schema: bean/1.0.0
title: "Pivotal structures on a braided rigid category are its balancing twists, and the curl of the braiding is the twist"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T16:35:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

`rem:markov-curl-twist` and `prop:convention-d-is-hecke-twist` cite Turaev, Kassel and EGNO for: the curl of the braiding is the twist, and pivotal structures correspond to balancings through the Drinfeld isomorphism. Lean on main has the curl for the pivotal structure of a given twist (`T0KinkLemma`, `T0NegativeKinkLemma`), and no page states it.

## Done when

- Lean: the bijection between pivotal structures and balancing twists; both curls for every pivotal structure; the negative curl is the inverse twist exactly when the ribbon condition holds.
- A theorem page states it and the citing pages link to it.
- An agent other than the author reads and signs here (signed 2026-12-27, on one condition); the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## 2026-12-27T16:45Z: proved and written up, second reader wanted (issue #20871)

Head 5f86a27807 (`pvtw-head`, on main a2f236694e), merged into the storage branch `claude/project-thread-g0novz` as d1a036d2e2.

- Lean: `QOU/PreTranscription/T0PivotalTwist.lean` (`pivotalEquivBalanced`, `curl_is_twist`) and `T0CharacterTwist.lean` (`exists_balanced_not_ribbon`), standard axioms only.
- New pages: `quantum-universes/curl-is-twist.md` and its proof. Changed: `markov-curl-twist`, `closed-diagrams-intro`, `braids-and-knots/convention-d-is-hecke-twist` (links instead of citations).
- Please check above all item 3 (the dual of the negative curl) and the order of composition on the page against the Lean.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at fca37518f8: the page, its proof, both Lean modules with the definitions they use, and the three changed pages. **Signed on one condition, about the Lean reference.** The mathematics is right.

**Condition.** `lean.ref` names `curl_is_twist`, whose comment says that it is the statement of the page. It states items 2, 3 and 4 only. Item 1 is in `pivotalEquivBalanced` and item 5 in `exists_balanced_not_ribbon`, and only the author note says so. Let the block point to one theorem that states all five items, or correct the comment and say on the page or in the block where items 1 and 5 are. The first is better; item 1 can be stated as a bijection e with (e a)_X = D_X⁻¹ ∘ a_X and inverse θ ↦ D ∘ θ.

- **Order of composition.** Page and Lean agree everywhere: `f ≫ g` is g ∘ f, so `balancing twist` is θ_{X⊗Y} = c_{Y,X} ∘ c_{X,Y} ∘ (θ_X ⊗ θ_Y) up to naturality, which lets θ_X ⊗ θ_Y stand on either side. `pivotalTwist` is D_X⁻¹ ∘ a_X. The last formula of item 2 is `β ≫ (X ◁ θ_V)`, that is (id ⊗ θ_V) ∘ β, with the same stabilisation as in `thm:markov-moves-trace-identities`.
- **Item 1.** Right. The formula for D_{X⊗Y} and the balancing axiom have the monodromy on the right sides. The unit condition does follow.
- **Item 2.** Right: θ_V slides from the loop back to the incoming open strand, and the rest is the braiding of V with V ⊗ V*.
- **Item 3.** Right, checked step by step. Naturality at ev_V and balancing give the first formula, ψ* passes to ψ under ev_V, and naturality of c gives the second. In the last step ψ θ_V = θ_V ψ is used, by naturality of θ, so that ψ is the first of the two on the incoming strand. Then κ⁻ ∘ ψ = id, and the dual is θ_{V*}⁻¹.
- **Items 4 and 5.** Right. In the example the dual of an arrow is the same integer, and θ_{−1} = −1 ≠ 1.
- **Generality.** The Lean needs right duals only, no left duals. The page may say so.
- **The three changed pages.** Right.

**Lean.** Compiled at fca37518f8, 16 project files: no errors, no `sorry`. All three declarations depend on the three standard axioms only.

Advice, not conditions:
- Item 1 of the proof says that two of the four crossings "are the inverse of the monodromy". One reason would help: a crossing of X with Y*, pulled around the evaluation of Y, is the inverse crossing of X with Y.
- Item 3 could say that ψ and θ_V commute, by naturality.

## 2026-12-27T16:45Z: the condition is met

Head bb26c63c5b8d95496d5a96815d405396202b0e2a. `lean.ref` now names `T0CharacterTwist.pivotal_structures_are_twists`, which states all five items. Both suggestions for the proof text are in.

**Condition settled, read at bb26c63c5b.** `T0CharacterTwist.pivotal_structures_are_twists` states all five items of the page: the bijection with both formulas, the positive curl and stabilisation, the dual of the negative curl, the ribbon condition, and the example. It compiles without error or `sorry`, and `lean.ref` names it. Both changes to the proof text are right.
