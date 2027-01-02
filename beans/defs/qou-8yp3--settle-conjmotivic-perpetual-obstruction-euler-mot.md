---
# qou-8yp3
$schema: bean/1.0.0
title: 'Settle conj:motivic-perpetual-obstruction-euler: Motivic perpetual obstruction, Euler form: $\chi^{\mathrm{mot}}_A$ is non-trivial at every finite place $p \nmid \chi(A)$'
status: completed
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:32Z
updated_at: 2027-01-02T11:52:00Z
parent: b9cj
targets:
    - 'conj:motivic-perpetual-obstruction-euler'
    - 'thm:motivic-perpetual-obstruction'
---

Tracking bean for the conjecture block conj:motivic-perpetual-obstruction-euler in the lifting-and-descent chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.


## 2026-12-22 — re-measured (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Main: the block names its own missing step: "the identification of the trace of the Frobenius character with chi_eu(M_0) mod p". Already reduced to that named premise; thm:motivic-perpetual-obstruction proves the almost-everywhere form under a trace-growth hypothesis. Stays open.

2027-01-02: Settled: the Euler form is false (trivial at p^k = 2, otherwise independent of the Euler number). The block is now rem:motivic-perpetual-obstruction-euler. PR #22816, merged 2027-01-02T11:48:28Z (audit docs/audits/2027-01-02-foundations-and-bring-conjectures.md).
