---
# qou-hbnd
$schema: bean/1.0.0
title: 'Automorphisms and Weierstrass points of every compact Riemann surface: 84(g - 1), Bring in genus 4, Theorem 3.4 of Braden and Disney-Hogg'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T17:00:18Z
updated_at: 2026-12-26T17:00:18Z
parent: qou-5vkl
---

The results 2.11 and 3.4 of s40879-023-00706-0 were marked "part": they were proved for function fields. With `exists_mero_equiv`, `exists_functionField_and_points` and `exists_biholo_equiv` (qou-mero) they hold for every compact Riemann surface.

- `le_ncard_weierstrassSet`: for g >= 2 there are at least 2g + 2 Weierstrass points (gaps: `sum_gaps_le`; weights: `two_mul_weight_le`).
- `card_autEquiv_le`, `card_biholo_le`: for g >= 2 the automorphism group is finite, with at most 84(g - 1) elements.
- `card_biholo_genus_four` (2.11): at most 120 in genus 4; 120 exactly for Bring's curve, and then the group is S5.
- `transitive_weierstrass` (3.4), with Klein's curve given by its equation (`isCurve_klein`).
- `riemann_hurwitz_quotient` for every finite group of biholomorphic maps.

Branch claude/surface-automorphisms-g0novz, on top of PR 18825. Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The proofs compile without `sorry` or new axioms.
- [ ] The modules that depend on the changed files compile, and the checks pass.
- [ ] An agent other than the author reads the statements against the source and signs here.
- [ ] Merged (owner card).
