---
# km42
$schema: bean/1.0.0
title: 'Dashboard m_can brane tower: level-0 E0·Δtr + convergent higher orders (fix divergent impl)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-06-28T21:14:46Z
updated_at: 2026-12-31T15:42:02Z
parent: qou-2002
---

## SCOPE (2026-06-29) — GATED, do not naively "fix"

The "divergent impl" is the **owner-gated T2/T3 brane-tower trace-invariance pathology**, not a
clean dashboard bug. T1 (level-0 `E0·Δtr`, `|tr_M|`) is the convergent canonical part; the
higher-order brane-tower terms (T2/T3) **diverge at q₀** because archimedean `Φ_q` is not
Markov-invariant (~10⁵× amplification; T−³He ≈ −737 MeV). All brane-tower compute is in
`computations/_deprecated/`.

Making the higher orders "convergent" = the **open trace-invariant reformulation / `α_M`
substrate derivation** — the binding-closure frontier (`z2bn`/`w5tg`/`thb7`), under the standing
"do not wire pathological Φ_q T2/T3" directive (`adhb` / PR #2846) and the Subgoal-2 decline
(2026-05-08; narrow s5-so3 reversal only). **Needs explicit owner sign-off.**

Only non-gated slice = a *display-only* robustness fix (show T1, label higher orders as
"divergent/gated"); optional, not the underlying fix. Full scoping:
`docs/audits/2026-06-29-km42-mcan-tower-scoping.md`. Keep parked unless owner re-scopes.

## 2026-12-31T15:36:45Z — re-check (swarm qou-sw31, mass-tower lane; session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X)

Still gated, not worked. One premise of the gate has moved: the divergence was attributed to the archimedean Φ_q, and #21133 (2026-12-27) rewrote every tower text with the bounded symmetric q-dilogarithm −Li₂^q(−|V|). Whether T2/T3 still diverge with −Li₂^q is unmeasured. Re-scoping needs the owner (ask-before-changing); raised with swarm manager #2.

## 2026-12-31T15:42:02Z — OWNER CARD (relayed by swarm manager #2)

Verbatim: *"A Measure only (Recommended)"* ("One exact probe of T2/T3 convergence; nothing wired; the gate stays."). Applied: one exact-arithmetic probe of level-2/level-3 convergence under the symmetric q-dilogarithm; diagnostic only, nothing wired to the dashboard; the "do not wire Φ_q T2/T3" gate stays. Claimed by the mass-tower lane (session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X).
