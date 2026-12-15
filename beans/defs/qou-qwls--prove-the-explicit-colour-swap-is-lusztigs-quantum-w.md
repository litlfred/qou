---
# qou-qwls
$schema: bean/1.0.0
title: Prove the explicit colour swap is Lusztig's quantum Weyl element (conj:quantum-weyl-colour-swap-is-lusztig)
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - braids-and-knots
created_at: 2026-12-11T01:30:57Z
updated_at: 2026-12-14T23:39:04Z
parent: b9cj
---

Owner standing rule 2026-12-11 (verbatim: "Yes, standing rule (Recommended)"): no real proof → conjecture + tracking bean.

conj:quantum-weyl-colour-swap-is-lusztig (folio/quantum-observable-universe/braids-and-knots/quantum-weyl-colour-swap-is-lusztig.ts) claims that the map T of prop:quantum-weyl-colour-swap, entered by hand as a 27-entry table in BraidKnotOctonion/QuantumWeylColourSwap.lean, is the action on (K^3)^⊗3 of Lusztig's quantum Weyl element T_{α0} (Lusztig 1993, 5.2.1) through the iterated coproduct of U_q(gl_3). Only the exact probe computations/braiding/quantum_weyl_colour_swap_probe.py checked this.

## Done when

A Lean proof derives the table from Lusztig's formula and the JimboGl3Singlet coproduct (or a cited source gives the matrix), and the conjecture is merged back into the proposition by owner card. Literature first (Lusztig 1993 §5; Jantzen, Lectures on Quantum Groups ch. 8).
