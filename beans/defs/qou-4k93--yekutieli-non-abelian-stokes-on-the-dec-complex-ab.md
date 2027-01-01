---
# qou-4k93
$schema: bean/1.0.0
title: 'Yekutieli non-abelian Stokes on the DEC complex: abelian DEC vorticity as its specialisation'
status: todo
type: task
priority: normal
created_at: 2026-11-25T16:33:40Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-a3n3
targets:
    - 'rem:bring-tree-cotree'
---

Owner 2026-11-25: 'is the discrete Stokes, discrete na-Stokes per yektieli? do we need to use that?' (1) discrete multiplicative-integral face holonomy on a 2-complex using MathlibExt/YekutieliIntegration; (2) prove the abelian DEC vorticity d1 v (PR #9434) is its abelian specialisation; (3) say what in q-NS needs the non-abelian form.

2026-11-25T16:55Z DONE (1)(2)(3) in DECYekutieliStokes.lean, PR #9434, sorry-free: faceHolonomy_abelian, faceHolonomy_eq_vort (general->paper). Velocity 1-form needs only abelian; non-abelian needed only for connection-valued vorticity (SU_q(2) gauge-covariant diffusion, braid/Hecke transports). REMAINING: global non-abelian Stokes on Bring (ordered conjugated kite product of 24 faces = product of 8 commutators) — needs spanning tree + face order of Bring map in Lean; content block.

2026-11-25T17:05Z owner Q 'non-commutative vorticity, gap?': TwistedHarmonicBound.lean (sorry-free): any flat rank-r twist on Bring keeps dim H1 >= 6r (chi=-6), scope (b). Curved connection could gap sections but breaks d1d0=0; not formalised.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

_2026-12-22T17:13:29Z_ — Claimed by clt-local — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

COMPLETED: parts (1)-(3) were done on 2026-11-25; the item listed as REMAINING is on main. `bring_yekutieli_nonabelian_stokes` (`QOU/FluidDynamics/BringTessellationNonAbelianStokes.lean`, on main): for every group G and every edge connection on the 60 edges, the ordered product of the 24 kite holonomies equals [a1,b1][a2,b2][a3,b3][a4,b4]. Recompiled 2026-12-22, standard axioms. See qou-wv2b.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

CORRECTION, reopened: the note above closed this too early. The Lean part of REMAINING is on main, but the same line also asks for a content block, and no block in the paper states the theorem (`rem:bring-tree-cotree` only mentions the traversal). What is left: one block stating the surface relation for a connection on the Bring map, with a narrative proof, Lean ref `bring_yekutieli_nonabelian_stokes`. It adds paper text, so it needs an owner card first.
