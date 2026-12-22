---
# qou-qwls
$schema: bean/1.0.0
title: 'Prove the explicit colour swap is Lusztig''s quantum Weyl element (conj:quantum-weyl-colour-swap-is-lusztig)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - braids-and-knots
created_at: 2026-12-11T01:30:57Z
updated_at: 2026-12-22T12:44:55Z
parent: b9cj
---

Owner standing rule 2026-12-11 (verbatim: "Yes, standing rule (Recommended)"): no real proof → conjecture + tracking bean.

conj:quantum-weyl-colour-swap-is-lusztig (folio/quantum-observable-universe/braids-and-knots/quantum-weyl-colour-swap-is-lusztig.ts) claims that the map T of prop:quantum-weyl-colour-swap, entered by hand as a 27-entry table in BraidKnotOctonion/QuantumWeylColourSwap.lean, is the action on (K^3)^⊗3 of Lusztig's quantum Weyl element T_{α0} (Lusztig 1993, 5.2.1) through the iterated coproduct of U_q(gl_3). Only the exact probe computations/braiding/quantum_weyl_colour_swap_probe.py checked this.

## Done when

A Lean proof derives the table from Lusztig's formula and the JimboGl3Singlet coproduct (or a cited source gives the matrix), and the conjecture is merged back into the proposition by owner card. Literature first (Lusztig 1993 §5; Jantzen, Lectures on Quantum Groups ch. 8).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.


## 2026-12-22 — completed (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measured on main: braids-and-knots/quantum-weyl-colour-swap-is-lusztig.ts is now `label: "prop:quantum-weyl-colour-swap-is-lusztig"`, `renamedFrom: ["conj:quantum-weyl-colour-swap-is-lusztig"]`, `lean: { ref: "qou:QOU.Braiding.QuantumWeylColourSwapLusztig.Tw_eq_lusztig" }`, with a proof block, and its 2026-12-15 note: "Proved and restated as a proposition (bean qou-qwls)."
