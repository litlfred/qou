---
# qou-1zh7
$schema: bean/1.0.0
title: 'Settle conj:categorical-fourier-peter-weyl: Peter–Weyl description of the categorical Fourier transform'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:43Z
updated_at: 2027-01-02T15:00:21Z
parent: b9cj
---

Tracking bean for the conjecture block conj:categorical-fourier-peter-weyl in the quantum-observable-universes chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.


## 2026-12-22 — re-measured (lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Main: conj:categorical-fourier-peter-weyl depends on conj:categorical-fourier-exists (still a conjecture) and has no Lean ref. Cannot be settled before its premise. Stays open.



## 2026-12-27 18:03Z claimed
Claimed by session_01Qmmkt8gPmgevR6mdNNhScP.

2027-01-02: Proved for O_q(SU(2)) with only the quantum integers inverted (prop:quantum-integer-peter-weyl). Open for a universe given only by axioms. PR #22816, merged 2027-01-02T11:48:28Z (audit docs/audits/2027-01-02-foundations-and-bring-conjectures.md).

2027-01-02: Settled: the statement for a general universe is false (functions on the group of two elements over F_2(q)). With a Schur family and invertible weights it holds over any commutative ring, in Lean; the block is now prop:categorical-fourier-peter-weyl. PR #22889, merged 2027-01-02T14:55:05Z (audit docs/audits/2027-01-02-foundations-open-parts.md).
