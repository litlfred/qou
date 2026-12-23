---
# qou-pddf
$schema: bean/1.0.0
title: Formalize citation-justified conjecture classes to Lean (published papers ≠ infallible)
status: todo
type: epic
priority: normal
tags:
    - formalization
    - conjecture-discipline
created_at: 2026-08-01T19:00:16Z
updated_at: 2026-12-23T00:26:00Z
parent: b9cj
---

A conjecture class justified ONLY by a literature citation (e.g. a published theorem cited in its docstring/audit) is a valid *interim* justification per §3b — but a citation is NOT a Lean proof, and not all published math/physics results are fully correct or fully applicable as stated. STANDING POLICY: every conjecture class whose sole justification is a citation should be tracked here for EVENTUAL Lean formalization of the cited theorem itself. Until then it stays an instance-less conjecture class (honest open state), never axiomatized as proved (§'Axiomatization is NOT a Proof'). Child tasks track specific citation-only conjectures.



## Reorganisation 2026-10-04

Now the epic for P2.CITE under UMBRELLA: open conjectures (formal mathematics only).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Two more citation-only classes proved. `LittlewoodMertens`: for every Dirichlet character, no zeros with Re s > r exactly when the twisted Mertens sums are O(n^s) for every s > r (issue #17810, owner card tapped, PR next). `FccLatticeGreen`: the lattice Green function exists and is unique in dimension at least three (issue #17815, owner card to follow).
