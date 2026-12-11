---
# qou-aguv
$schema: bean/1.0.0
title: 'Formalise in Lean that the conformal automorphism group of Bring''s curve is S5 (cited in prop:bring-reflection-parity)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - citation-lean
    - brings-surface
created_at: 2026-12-11T14:38:49Z
updated_at: 2026-12-11T22:31:31Z
---

Result-completeness drain vol3, 2026-12-11. prop:bring-reflection-parity now cites riera-rodriguez-1992 (p. 3 of the paper, after Gonzalez-Rodriguez) for: Bring's curve is the only genus-4 surface with S5 acting, and S5 is its full conformal automorphism group. From that, the full isometry group is S5 x <c> by an index-two argument. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean".

Also used by thm:descartes (provedIn riera-rodriguez-1992): every genus-4 curve with a faithful S5-action is isomorphic to Bring's curve; the elementary steps (genus from chi, Riemann-Hurwitz degree one, trivial centre of S5) are in descartes_elementary_steps. Still to formalise there: the classification itself and Out(S5) = 1.

## Done when

A Lean statement of Aut(B) = S5 for the Bring map / curve (for instance: every automorphism of the regular map {5,4} on 120 darts that preserves orientation is left multiplication by an element of S5, together with the map-to-surface identification), proved, and cited from prop:bring-reflection-parity.

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

Map-level Aut = S5 x <c> proved (BringMapAutomorphisms.lean map_automorphisms, in reflection_parity_statement). Open: Aut(curve) = S5 (map-to-curve identification); Out(S5) = 1 for thm:descartes.
