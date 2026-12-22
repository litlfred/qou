---
# qou-jv2n
$schema: bean/1.0.0
title: 'Lit-formalise: Nelson consistency nu_q = hbar_q/(2m) at m=1 as content block'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:27:38Z
updated_at: 2026-12-22T21:52:00Z
parent: qou-i6e2
---

Owner (2026-11-25): 'bean up to lean formalize and add'; desired = author request (case a). Process per owner: (1) Lean the paper statement faithfully, proof as template; (2) round-trip verdict on statement+result; (3) general QOU q-NS statement as separate declaration, general→paper where possible; (4) staged conjectures with attempt log; (5) provenance in narrative and formally. Done when: sorry-free Lean or honest conjecture carrier + validated content block. Base: QOU/FluidDynamics/DECNavierStokes.lean (PR #9434), audit docs/audits/2026-11-25-qns-literature-formalisation.md.

RESUME STATE 2026-11-25T16:30Z: generic Lean already proved in QOU/FluidDynamics/DECNavierStokes.lean (PR #9434, branch claude/qns-literature-formalization-2026-11-25, lean-direct exit 0). NEXT: paper-faithful statement + round-trip verdict + content block (.ts/.md, uses def:q-navier-stokes). BLOCKERS: none. ROUTE: restore oleans per AGENTS.md Step 0, lean -DautoImplicit=false -s 65536.

_2026-12-22T21:44:51Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Completed on evidence, re-measured on main b3ca557bb4. Lean: nelson_consistency (QOU/FluidDynamics/DECNavierStokes.lean:291, hbar_q^2/2 = 2 nu_q^2) and QOU/FluidDynamics/NuQWhichHalf.lean (2mD = hbar in every normalisation). Content: def:q-navier-stokes (mechanics-of-the-aether/q-navier-stokes.md) now says it in the paper: "Take the viscosity to be Nelson's diffusion constant D = hbar/(2m) ... The factor 1/2 is Nelson's D m/hbar = 1/2, which holds in every normalisation" (owner chart ruling 2026-12-07, PR #13091). A separate block would repeat it. The derivation question stays open in qou-0nqs.
