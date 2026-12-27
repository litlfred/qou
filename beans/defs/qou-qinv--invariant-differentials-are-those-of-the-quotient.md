---
# qou-qinv
$schema: bean/1.0.0
title: 'The invariant holomorphic differentials of a finite group are those of the quotient surface'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T04:32:00Z
updated_at: 2026-12-27T04:32:00Z
parent: qou-5vkl
---

Cited (chevalley-weil1934) in `prop:meson-quotient-genus-reading` (Scope) and `prop:strands-are-bring-elliptic-quotients` (Consequence), and used in `prop:bring-harmonic-types` item 2.

Goal, for every compact Riemann surface X and every finite group H of biholomorphic maps: pullback along X -> X/H is a linear isomorphism from the holomorphic 1-forms of X/H onto the H-invariant 1-forms of X. So dim H^0(X, K)^H is the genus of X/H.

Then for Bring's surface, with `RiemannSurfaceField.bring_forms_representation` (qou-hdif): |H| g(B/H) is the sum over H of sgn(h) (fixed symbols of h - 1), for every subgroup H of S5. This is the reading of `fixedSum`.

## Done when
- [x] A theorem with no `sorry` or axiom states it.
- [ ] An agent other than the author has read the statement and signed here.
- [ ] A Lean pull request has litlfred's yes on a card, and is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27 04:55Z, issue #20450. Proved: `RiemannSurfaceField.invariant_forms` (every compact Riemann surface, every finite group), `bring_quotient_genus` (every subgroup of S5, with the genus of the 19 classes), `strand_forms` (the quotient by the even stabiliser of a symbol has genus 1, and its differential pulls back to the form of 5e_i - (1,...,1)). Axioms propext, Classical.choice, Quot.sound. New page `prop:bring-quotient-genus`; edits to the three pages above. Waiting for the second reader; files in the project folder, `milestone-drain-2026-12-22/round5/invariant-forms/`.
