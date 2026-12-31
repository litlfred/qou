---
# qou-zau7
$schema: bean/1.0.0
title: 'Settle conj:proton-normaliser-kl-coordinate: The Borromean normaliser $q^{-3}$ as a derivative in an integral, bar-invariant coordinate'
status: todo
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:29Z
updated_at: 2026-12-31T15:44:25Z
parent: b9cj
targets:
    - 'conj:proton-normaliser-kl-coordinate'
---

Tracking bean for the conjecture block conj:proton-normaliser-kl-coordinate in the braids-and-knots chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.


## 2026-12-22 — re-measured (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measured on main: the block is a kept negative record. Proved in Lean (QOU/MassTheory/ProtonQ3OcneanuSlopes.lean): integral bar-invariant coordinates are exactly b = ±(σ − q) + c, giving derivative ±q^{-3}, each condition needed. Already reduced to one named premise, stated in the block: "that the observable must be read in such a coordinate" (no axiom on record). That premise is an owner call; nothing further to prove here without it.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

Status note; the conjecture stays as recorded on 2026-12-22. New on main since: PR #19208 (commit e04dbc2a16, 2026-12-25) adds BorromeanNormaliserAndMuonSeriesBridge.lean (Stage-T2) and a dual-precision probe; commit 451c2815ee stamps its 85-dps witness. Neither removes the named premise that the observable must be read in an integral bar-invariant coordinate.
