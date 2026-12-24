---
# qou-dvfy
$schema: bean/1.0.0
title: 'Lit-formalise: discrete Kelvin circulation (total + harmonic) as content block'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:27:37Z
updated_at: 2026-12-22T19:20:00Z
parent: qou-i6e2
---

Owner (2026-11-25): 'bean up to lean formalize and add'; desired = author request (case a). Process per owner: (1) Lean the paper statement faithfully, proof as template; (2) round-trip verdict on statement+result; (3) general QOU q-NS statement as separate declaration, general→paper where possible; (4) staged conjectures with attempt log; (5) provenance in narrative and formally. Done when: sorry-free Lean or honest conjecture carrier + validated content block. Base: QOU/FluidDynamics/DECNavierStokes.lean (PR #9434), audit docs/audits/2026-11-25-qns-literature-formalisation.md.

RESUME STATE 2026-11-25T16:30Z: generic Lean already proved in QOU/FluidDynamics/DECNavierStokes.lean (PR #9434, branch claude/qns-literature-formalization-2026-11-25, lean-direct exit 0). NEXT: paper-faithful statement + round-trip verdict + content block (.ts/.md, uses def:q-navier-stokes). BLOCKERS: none. ROUTE: restore oleans per AGENTS.md Step 0, lean -DautoImplicit=false -s 65536.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-22T10:58:56Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed: checking the existing Lean against the literature and drafting the content block. Adding the block needs the owner's card.

## 2026-12-22T11:21:27Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Written as part of prop:discrete-energy-circulation (statement, proof, remark, Lean `Complex2.discrete_energy_circulation`), independently reviewed. Owner card 2026-12-22 11:04:33Z, "Add it and fix the sign" (DR-1171). PR follows #17180.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

PR #17325 open (issue #17324). The decision record is DR-1178, not DR-1171.

2026-12-22: done, merged in PR #17325 (ef4f724a03).
