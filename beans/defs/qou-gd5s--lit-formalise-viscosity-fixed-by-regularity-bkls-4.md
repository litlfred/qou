---
# qou-gd5s
$schema: bean/1.0.0
title: 'Lit-formalise: viscosity fixed by regularity (BKLS §4 / BHMR §4.5) — paper stmt + QOU nu_q conjecture carrier'
status: completed
type: task
priority: normal
created_at: 2026-11-25T16:27:36Z
updated_at: 2026-12-22T23:31:00Z
parent: qou-i6e2
---

Owner (2026-11-25): 'bean up to lean formalize and add'; desired = author request (case a). Process per owner: (1) Lean the paper statement faithfully, proof as template; (2) round-trip verdict on statement+result; (3) general QOU q-NS statement as separate declaration, general→paper where possible; (4) staged conjectures with attempt log; (5) provenance in narrative and formally. Done when: sorry-free Lean or honest conjecture carrier + validated content block. Base: QOU/FluidDynamics/DECNavierStokes.lean (PR #9434), audit docs/audits/2026-11-25-qns-literature-formalisation.md.

RESUME STATE 2026-11-25T16:30Z: not started. Route (coordinator, owner question 'can we generalize and make use?'): (1) Lean BKLS §4 statement (smoothness at cutoff forces eta = r_c) in their setting; (2) QOU analogue as conjecture carrier: does a regularity/convergence condition on the q-step (Habiro convergence of q-difference NS operator; well-posedness of q-difference Cauchy problem; positivity of q-energy dissipation) FORCE nu_q, force another value, or leave it free. Anti-fit: do not pick the condition because it gives hbar_q/2. First observation: positivity of dissipation (energy_nonincreasing) only needs nu >= 0, so it leaves nu_q free (scope-(a) negative for that candidate).

2026-11-25T16:45Z: three QOU conditions tested (ViscosityRegularityRoutes.lean, PR #9434, sorry-free): dissipation positivity leaves nu free; explicit-step stability on unbounded ladder forces nu=0; Habiro integrality EXCLUDES nu_q=hbar_q/2 (at q=i, (1+i)/2 not in Z[i]; Habiro evaluation property cited). All scope (a). Remaining: Lean BKLS §4 statement in their setting (paper-faithful) — needs a metric/ODE model, not started; content block.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

_2026-12-22T21:44:33Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PROVED in Lean, issue #17669: QOU/Transcendental/FluidDynamics/HorizonViscosity.lean, horizon_regular_iff_viscosity_eq (BKLS section 4, linear): with (r h')' = 0, h(r_c) = 0 and Brown-York stress r_c h'(r_c) = (eta/r_c - 1) sigma, sigma /= 0, h is bounded up to r = 0 iff eta = r_c. The three hypotheses are derived on paper, not in Lean; the Einstein component R_ij = -(r h')'/2 was checked symbolically. The QOU side was already done (ViscosityRegularityRoutes) and the owner ruled 2026-11-30 that the paper stays unchanged. Complete when merged.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Done: on main through PR #17739 (merged 2026-12-22 23:27 UTC, issue #17669, DR-1916).
