---
# qou-tnz2
$schema: bean/1.0.0
title: Restate conjectures on cuts (periods, volume conjecture, RH, Kontsevich–Zagier, …)
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler
created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-26T21:33:19Z
parent: qou-tnz0
---

Each named conjecture becomes a statement about located cuts / AdelicStep towers; [Coev] only where no rate exists (push-coev ruling 2026-11-30). Owner 20:37Z: "also can we restart conjecture (period, vol, RH, ,,,) with these in mind". RH instance coordinated with the RH thread (HasseDividedPower, ContinuationBoundary).

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-20 — triage (thread "Build a hyperbolic 3-space library in Lean", backlog drain)
Umbrella over conjecture families. The hyperbolic family (qou-tnz6) is narrowed in its own note today; the volume conjecture (qou-tnz7) stays with the Kashaev lane. Left open.



## 2026-12-26 21:35Z claimed
Claimed by 'Work the backlog, lane 3 of 3' (restart after litlfred 21:15Z).

## 2026-12-26 claimed: lane 3
Claimed by 'Work the backlog, lane 3 of 3' (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), branch claude/lane3-tnz2-1798320926. Surveyed on main: the volume conjecture for 4₁, the GKZ period transcendence statements (π, Vol(4₁), Vol(Borromean), CDT) and the Grothendieck period conjecture forms are already on cuts in Core. Not yet on cuts: the odd zeta values (π, ζ(3), ζ(5), … algebraically independent), the braid and double-shuffle period conjectures (stated with real MZVs in Transcendental/Zeta/BraidPeriodRealisation.lean), Rohrlich–Lang (Transcendental/Zeta/GammaRohrlichLang.lean) and RH. First piece: the odd zeta values, in QOU/Core/ZetaPeriodConjectureCuts.lean, with a bridge.

- 2026-12-27 (lane 3): PR #20590. Multiple zeta values as located cuts (QOU/Core/MZVStep, rational tail rate, no analysis); PeriodConjectureCut with braid and double-shuffle instances (QOU/Core/MZVPeriodConjectureCuts); bridge periodConjectureCut_iff to BraidPeriod.PeriodConjecture rel mzvVal. Strangler clean, KG pass. Waiting on owner card. Remaining families: Rohrlich–Lang, RH on cuts.
