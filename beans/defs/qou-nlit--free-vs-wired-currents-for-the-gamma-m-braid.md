---
# qou-nlit
$schema: bean/1.0.0
title: Free vs wired currents for the gamma^m braid-word direct limit (recurrence of the strip)
status: todo
type: task
created_at: 2026-11-29T18:05:00Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

The Kirchhoff work (PR #10391, MathlibExt/Electrical/) proves free/wired exhaustion monotonicity and both limits as Dedekind cuts in Q (`Exhaustion.wiredLimit_le_freeLimit`). For a FIXED braid word the network is a fixed finite graph, so HD = constants trivially and the t-adic tower is an inverse limit of coefficient rings (`starMesh_map`). The real free-vs-wired question is the DIRECT limit in word length, gamma^m as m -> infinity (photon 1 + phi0 sigma0 + phi1 sigma1 + phi01 sigma0 sigma1^-1, letters as Lam-Pylyavskyy generators with e' = -e, owner choice 2026-11-29).
Conjecture: with conductances bounded above, the gamma^m networks form a strip of bounded width, hence recurrent (Nash-Williams cutset criterion), hence HD = constants and R^F_inf = R^W_inf.
## Done when
The gamma^m network is defined in Lean as an `Exhaustion`, and either free = wired is proved (Nash-Williams lower bound on R^W_n) or a precise obstruction is stated.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).
