---
# qou-rsrg
$schema: bean/1.0.0
title: 'SEPARATE LANE (not a dependency): resurgence / Stokes as an INDEPENDENT check on S(0) = 3·S(π) = −3π²/2'
status: todo
type: task
priority: low
tags:
    - 5two
    - resurgence
    - independent-check
    - qou-0yqu
    - reorg-2026-10-04
created_at: 2026-08-08T17:30:00Z
updated_at: 2026-12-22T09:47:13Z
parent: qou-frzo
---

## What this is, and what it is NOT

**Not a route to proving the sum rule**, and nothing in the transport chain
depends on it. It is a proposal for an **independent check** on a relation the
lane currently knows only from its own machinery:

    S(0) = 3 · S(π) = −3π²/2

The factor **3** is suggestive: it is the number of saddles. The GGM
(Garoufalidis–Gu–Mariño) deformed 5₂ curve is the native frame in which the
saddle count and the Stokes data are the primary objects, so if that framework
independently produces the same factor, it is corroboration from machinery that
shares nothing with the envelope argument.

Independent corroboration is exactly what this lane's error record argues for:
twelve of its recorded failures are "a check that tests something adjacent to
what it claims", and the fix for that class is a check built on **different**
machinery, not a more careful version of the same one.

## Why it is low priority, stated honestly

* It is corroboration, not proof. Even complete success moves nothing from
  "verified to 80 dps, unproved".
* Alien calculus was considered earlier in this lane as an *attack* route and
  set aside — the Stokes constants for this curve are not known in closed form
  in a way that would give the identity, only in a way that would let one check
  it numerically. That assessment has not changed.
* The transport work (`qou-glbl`, `qou-asem`) and the analytic work
  (`qou-invr`) are all strictly more valuable per hour.

Recorded so it is not silently forgotten, and so nobody re-derives the "is
alien calculus a route?" question from scratch a third time.

## Attack vectors

### F1 — Check the saddle count against the factor 3, numerically, first
Before any theory: does the deformed curve have exactly 3 saddles on the
relevant contour at `x = 1` and at `x = −1`, and does the count change across
`φ₀`? If the count is not 3 at both ends, the "factor 3 = saddle count" reading
is wrong and this whole bean is a misreading worth closing. **Cheapest possible
test of the premise, and it should be done before anything else.**

### F2 — Stokes constants from the GGM curve, numerically
Compute the Stokes data for the 5₂ deformed curve at 50+ dps and check whether
the relation `S(0) = 3·S(π)` falls out of the connection formulae. Use
`mcp__sage__sage_faddeev_dilog` / `sage_eval` if the Sage MCP server is
available — it has the quantum-dilogarithm primitives and is *independently
implemented* from this lane's mpmath code, which is the point.

### F3 — Cross-check against the `S_leak` retraction on main
Main's `d4c9a36022` **retracted** an `S_leak` filter and added a generic guard
so it would not recur. Anyone entering this area should read that commit first —
it is the nearest prior art and it went wrong once already.

## ⚠ Guardrails, because this area invites overclaiming

* Any result here is a **check**, and must be reported as one. "Resurgence
  confirms the sum rule" is not a sentence that can be true at the current state
  of knowledge.
* The independence is the whole value. If the computation ends up reusing this
  lane's own root-finding or its `cLiTwoExt`, it is **not** an independent check
  and should not be described as one.
* `mpf("...")` constants, `int(nint(x))` not `round(float(x))`, and run
  `scripts/probe-float64-guard.py --diff` on anything new.

## Refs

* `qou-0yqu` (the sum rule), `qou-trns` (the transport this would corroborate)
* Route 32 (where `S(0) = 3·S(π)` was measured), Route 31 (the arc data)
* GGM: Garoufalidis–Gu–Mariño, deformed 5₂ curve
* Prior art on main: the `S_leak` retraction, `d4c9a36022`

**The 5₂ sum rule remains verified to 80 dps, unproved.**

## Progress Note (2026-11-16, PR #8204)
- Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/QGevreyCauchyAndFWGGMStokes.lean` (wired into `QOU.lean`, `0` `sorry`, `0` `axiom`, `0 CRITICAL / 0 advisory` across all 8 Lean static vacuity/borrowed-name audits).
- Verified by 80-dps `mpmath` / exact rational probe `computations/probes/qgevrey_cauchy_and_fw_ggm_stokes_probe.py` and witness `computations/probes/qgevrey-cauchy-and-fw-ggm-stokes.witness.json` (`scriptCommitSha: 8ee650e779786706f931cf4f825d18b2810370eb`, `scriptHash: 7ed9e0953101`, `allPassed: true`, `0` raw `float64` fields).
- PR: https://github.com/litlfred/qou/pull/8204 (`6b9e46ecf45f518a03c0a6fb1de251bf59b285da`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — applicability review after the q-Borel no-gos (thread "Close the resurgence and answered beans")

Verdict: **APPLIES, unaffected.** This bean's object is the 5₂ (or 4₁) knot series and its state integrals, which are q-holonomic (Garoufalidis–Gu–Mariño, arXiv:2007.10190: the Stokes data are fixed by linear q-difference equations). The no-gos of #12706 and #12768 concern the deuteron-wall series and the derived binding period, which solve no linear q-difference equation, so they say nothing here. The progress block above cites a PR closed unmerged (#8204 or #8235), so its Lean file is not evidence on main.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8204 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): this bean's object is not the Q_beta c_k ladder, so its scope is unchanged.
Grouped under theme R2 (knot-side Stokes, DT and Habiro); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-22 — parked (owner card R2, option A)
