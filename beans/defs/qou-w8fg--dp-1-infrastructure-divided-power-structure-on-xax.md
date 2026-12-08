---
# qou-w8fg
$schema: bean/1.0.0
title: 'DP-1 Infrastructure: divided-power structure on X·A[[X]] (compose exp, log with series)'
status: completed
type: feature
priority: high
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:41Z
updated_at: 2026-12-07T03:47:40Z
parent: qou-ifwe
---

Blocker for everything that needs exp K or log F for a general series K, F (pdLog ∘ ℏ for ln q = Σ (n−1)! ℏ^[n]; exp of a cumulant series; Garoufalidis–Zagier exp(Σ z_k (24v)^k)). Today the toolkit handles these only as ODEs (moment_cumulant_ode). Check whether a newer Mathlib has DividedPowers on power-series ideals before building. Deliverable: a PD structure on X·I[[X]] or on (X) in A[[X]], with composition lemmas. MathlibExt.


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-03T13:23Z (session_0151ZZJy1AVkFZ7kVUxgipSw):** Done on branch `claude/constructive-divided-powers-2026-12-03` (issue #10913), new file `MathlibExt/HurwitzExpLog.lean`, generic `[CommRing R]`, no `1/n!`. Pinned Mathlib has only `DividedPowers/{Basic,DPMorphism,RatAlgebra,SubDPIdeal}`, nothing on series ideals, so built in the Hurwitz ring per the 2026-11-30 ruling. Proved: `expH` (complete Bell recursion) with `dpDeriv_expH`, ODE uniqueness, `expH_add`, `isUnit_expH`; `logH` with `expH_logH`, `logH_expH` (= K − K₀), `logH_mul`; partial-Bell `dpow` with `Σ γₙ = exp`, `mul_dpow`, `dpow_add`, `dpow_mul` (any series a), `dpow_comp` (uniformBell); and `dividedPowers : DividedPowers augIdeal` (Mathlib structure, `[DecidableEq R]` only for the off-ideal zero). lean-direct exit 0; `#print axioms`: propext, Classical.choice, Quot.sound (no sorryAx). Open follow-ups: the ℚ bridge (`toHurwitz` of PowerSeries exp∘K equals `expH`), the PowerSeries-side PD structure on X·I[[X]] for I with DP (not built: the Hurwitz form covers the ask), and porting consumers (pdLog∘ℏ, moment_cumulant_ode, GZ exp) onto `expH`, which edits existing files and waits on the owner. Not closed: awaiting review of PR #10928.

- **2026-12-07 (session_01Qmmkt7b4Fs8C9ztoj6BeGR):** Verified on main: MathlibExt/HurwitzExpLog.lean (expH, logH, dpow, dividedPowers on augIdeal) is merged; status was stale at todo.
