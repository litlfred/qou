---
# qou-otpr
$schema: bean/1.0.0
title: Align prop:lamb-literature-cut-moment analytic branch-cut integral claim with ring-first Lean assembly
status: in-progress
type: task
priority: normal
created_at: 2026-12-30T01:02:08Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---

## Defect & Evidence (`origin/main @ 5927ad3d795`)

Cold 3-round-trip `proof-narrative-lean-equiv` review of `prop:lamb-literature-cut-moment` (`folio/quantum-observable-universe/observations/lamb-literature-cut-moment.{md,ts}`, currently `NEW ... agreement:unreviewed` in `scripts/result-completeness-ratchet.py --check`) found a Class A/B analytic-vs-ring gap:

- `lamb-literature-cut-moment.md:6-14` states unconditionally in the italic Proposition:
  1. The closed-form branch-cut discontinuity `g_lit(t) = -(1/pi) Im R(-t + i 0)` of the one-loop electron self-energy factor `R(x) = x L(x)` on `t > 0` and `t > 4`; and
  2. The improper integral evaluation `K_lit = int_0^infty (g_lit(t) - g_base(t)) / t^(5/2) dt = pi (95 + 192 ln 2) / 768`.
- `lamb-literature-cut-moment.ts:15,18` points `lean.ref` at `qou:QOU.StandardModel.LambSelfEnergyRealState.literatureCutMoment_assembly` (`MathlibContrib/Algebra/Ring/LambSelfEnergyRealState.lean:80-83`), which defines no `R(x)`, no `g_lit(t)`, and no integral: over `[CommRing R]` it assumes `(h1 : 24 * I1 = 7 * p)` and `(h2 : 256 * I2 = 64 * p * l - 43 * p)` as hypotheses and proves only `768 * (I1 + I2) = p * (95 + 192 * l)` via `linear_combination 32 * h1 + 3 * h2`.

## Done when
1. Either formalise the branch-cut discontinuity `g_lit(t)` and the two `t^(-5/2)` finite-part integrals `I_1, I_2` in `QOU/Transcendental/` and bundle them with `literatureCutMoment_assembly`, OR ask the owner on a decision card before restating `prop:lamb-literature-cut-moment` so any cited/external analytic integral inputs are explicit hypotheses rather than unconditional conclusions.
2. Refresh `.jsonld` if `.md`/`.ts` changes and record an independent cold `proof-narrative-lean-equiv` review.

Claimed by Swarm-1 (2026-12-31 15:29Z)
