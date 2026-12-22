---
# qou-tgq7
$schema: bean/1.0.0
title: 'Lit-formalise: BKLS epsilon-expansion vs q-1 expansion (Euler at leading order) as content block'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:27:38Z
updated_at: 2026-12-22T23:31:00Z
parent: qou-i6e2
---

Owner (2026-11-25): 'bean up to lean formalize and add'; desired = author request (case a). Process per owner: (1) Lean the paper statement faithfully, proof as template; (2) round-trip verdict on statement+result; (3) general QOU q-NS statement as separate declaration, general→paper where possible; (4) staged conjectures with attempt log; (5) provenance in narrative and formally. Done when: sorry-free Lean or honest conjecture carrier + validated content block. Base: QOU/FluidDynamics/DECNavierStokes.lean (PR #9434), audit docs/audits/2026-11-25-qns-literature-formalisation.md.

RESUME STATE 2026-11-25T16:30Z: generic Lean already proved in QOU/FluidDynamics/DECNavierStokes.lean (PR #9434, branch claude/qns-literature-formalization-2026-11-25, lean-direct exit 0). NEXT: paper-faithful statement + round-trip verdict + content block (.ts/.md, uses def:q-navier-stokes). BLOCKERS: none. ROUTE: restore oleans per AGENTS.md Step 0, lean -DautoImplicit=false -s 65536.

_2026-12-22T21:44:18Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PROVED in Lean, issue #17669: QOU/Transcendental/FluidDynamics/HydrodynamicScaling.lean. nsResidual_dil = the paper's scaling identity (BKLS section 3, eq. 4): residual(v^eps,P^eps) = eps^3 residual(v,P) at fixed viscosity. nsResidual_qstep: at q = 1+eps with viscosity nu_q the residual is eps^3 times the EULER residual up to (eps^4/2)|Laplacian v|. The conclusion is already in the paper in def:qns-unit-layers (algebraic layer: Euler-type limit). Complete when merged.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done: on main through PR #17739 (merged 2026-12-22 23:27 UTC, issue #17669, DR-1916).
