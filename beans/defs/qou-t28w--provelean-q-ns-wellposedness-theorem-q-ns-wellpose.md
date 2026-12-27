---
# qou-t28w
$schema: bean/1.0.0
title: 'Global well-posedness of q-Navier-Stokes at infinite rank, for a fixed q > 1 (conj:q-ns-wellposedness)'
status: todo
type: task
priority: normal
tags:
    - infra-blocked
    - reorg-2026-10-04
    - lean
    - cited-sorry
    - paper-qou
created_at: 2026-08-01T23:31:05Z
updated_at: 2026-12-22T16:22:00Z
parent: qou-gdcu
targets:
    - 'conj:q-ns-wellposedness'
---

**State on main 636d864766 (2026-12-27).** There is no `sorry`. The file is now `QOU/Transcendental/FluidDynamics/q_ns_wellposedness.lean`; the theorem is in `q_ns_wellposedness/QNsWellposedness.lean`.

- **Assumed:** existence with uniqueness, and smoothness. They are the fields `existence_uniqueness` and `smooth_of_isSolution` of the class `QNsWellposednessContext`, and the theorem returns them unchanged. The equations (energy balance, modal balance) are also fields.
- **Proved:** the energy inequality, from the energy balance. Decay of a single mode, for flows without transfer between modes only.
- **Proved at finite rank, without the two assumed fields:** `global_solution` in `FiniteRankFlow/GlobalSolution.lean` (from bean qou-1gpn). Its hypotheses are on the operators only: viscosity at least 0, a non-negative Laplacian, and an advection term that does no work.
- The instance `canonicalQNsWellposednessContext` has one-point velocity and pressure spaces. It shows that the fields are consistent, and proves nothing about a flow.

**What is open.** Existence, uniqueness and smoothness for all time of the q-deformed equation on an infinite-rank space of velocities, for one fixed q > 1. Nothing here is uniform as q goes to 1, and nothing is claimed about the classical equation.

**Done when** the two assumed fields are theorems about a defined flow. The finite-rank solutions already satisfy |v(t)| <= |v(0)| at every rank. What is missing is control strong enough to pass to the limit in the advection term, and uniqueness and smoothness of the limit.

**Bookkeeping.** `conj:q-ns-wellposedness` has `tracking: ["qou-innq"]`, a list of other fluid problems. It should name this bean.

## Earlier description and history (from August 2026 on; superseded by the text above)

**File:** `QOU/FluidDynamics/q_ns_wellposedness.lean` (QOU)  ·  1 cited sorry(s)
**GitHub:** https://github.com/litlfred/qou/blob/claude/cited-sorry-formalization-catalog-2026-08-01/folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_ns_wellposedness.lean

### `q_ns_wellposedness`  —  line 109  ·  tier **B** (infra-blocked / open-conjecture)
- **Proposition:** `theorem q_ns_wellposedness [ctx : QNsWellposednessContext] : (∃! sol : ℝ → ctx.Velocity × ctx.Pressure, ctx.IsSolution sol) ∧ (∀ sol : ℝ → ctx.Velocity × ctx.Pressure, ctx.IsSolution sol → ctx.Smooth (fun t => (sol t).1) ∧ (∀ t : ℝ, 0 ≤ t → ctx.norm_sq (sol t).1 + 2 * ctx.ν_q * ctx.dissipation (fun `
- **Cited:** `[manuscript]`, `[manuscript]`
  - [manuscript] quantum-observable-universe/fluid-dynamics/q-ns-wellposedness.md
  - [manuscript] thm:q-ns-wellposedness,
- **Tractability:** Existence+uniqueness+smoothness of q-Navier–Stokes solutions; millennium-type, open.
- **Next step:** Infra-blocked: needs Mathlib theory that does not exist. Track upstream; do not launder via axiom/class.

**Scope narrowed 2026-08-29** (PR #6041). The theorem no longer assumes itself:
(ii) the energy inequality and (iii) the Delta_q spectral decay are now PROVED in
`QOU/FluidDynamics/q_ns_energy_and_decay.lean` by Gronwall comparison, from the
pointwise energy balance and the modal differential inequality respectively.

What remains open, and all that remains, is global existence + uniqueness +
regularity -- the Millennium-adjacent core. The class fields are now
`existence_uniqueness` and `smooth_of_isSolution`; tier B still applies to
those, but no longer to the whole statement.

Note the tracked artifact had drifted: this bean and `qou-7aj0` both described
'1 cited sorry at line 109'; the file had no sorry at all, it had a
self-assuming projection. See `qou-llew`.


## RE-TRIAGED 2026-08-31 — MILLENNIUM-CLASS OPEN PROBLEM — not a Mathlib gap

The `Next step` line above ("Infra-blocked: needs Mathlib theory that does not exist. Track
upstream") is one verdict that was stamped on fourteen beans in six seconds, and is wrong here.
Full audit: `docs/audits/2026-08-31-individuating-the-fourteen-infra-blocked-verdicts.md`.

Existence + uniqueness + smoothness for q-Navier-Stokes. The Tractability line already says
"millennium-type, open"; the Next-step line then attributes the blockage to missing Mathlib.
Those are different claims and only the first is right.

Note `q_ns_energy_inequality` in the same file DOES real work -- it applies
`energy_inequality_of_balance`, an external lemma -- so the class there is carrying genuine
hypotheses, not the conclusion.

The original text is kept above, not deleted: the Tractability line is per-item and is accurate;
only the Next-step verdict is being corrected.

## Claim reset and applicability review 2026-11-22T21:40:00Z

Reset in-progress -> todo on owner card 2026-11-22 ("Do all three", analytic-conjectures drain thread). No bean update or main commit was carrying this claim. Re-claim with `bun run beans:claim` if you pick it up.

Applicability check against the rulings in force on 2026-11-22 (docs/coordination/owner-rulings.md): strand colour states, the rescaled generator b = -qX, convention D, photon norm 1, block-level U(1)_em charge, the photon/electron words. Verdict: Still applies, RESTATED in scope: well-posedness at a fixed q > 1 only. Per the 2026-11-21 ruling it says nothing about classical NS and is not a Clay route; Part A (Omega(q) -> infinity as q -> 1+) means any regularity bound must degenerate as q -> 1.

## 2026-11-22T21:58:00Z: applicability review — RESCOPE

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. See the reset note: well-posedness at a fixed q > 1 only; not a Clay route.


Correction 2026-11-22T22:00:00Z: the reset note above lists "photon norm 1" among the rulings checked. That wording was wrong: the 2026-11-22 ruling keeps the photon as 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 with its fixed constant term 1, not a norm-one definition. No verdict here depended on it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — Lean honesty re-check (owner card "Both of those"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
On main `q_ns_wellposedness` (`QOU/Transcendental/FluidDynamics/q_ns_wellposedness.lean`) takes `[ctx : QNsWellposednessContext]` as a hypothesis; `canonical_q_ns_wellposedness` evaluates it in a degenerate zero-flow context only to show the hypothesis is satisfiable, not as a proof of the conjecture. Nothing to change for honesty; the open conjecture stays open, so the bean stays todo.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Partial progress from qou-1gpn: existence, uniqueness, smoothness and the energy inequality are proved without hypotheses on the solution for the incompressible flow at finite rank (`global_solution`). The infinite-rank statement at fixed q > 1 stays open, and nothing here is uniform as q -> 1.
