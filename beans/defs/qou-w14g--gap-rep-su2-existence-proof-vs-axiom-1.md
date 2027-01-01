---
# qou-w14g
$schema: bean/1.0.0
title: 'GAP: prf:quantum-universe-exists says Rep(SU(2)) establishes existence; ex:quantum-universe-su2 says it satisfies only axioms 2-4'
status: completed
type: bug
priority: normal
tags:
    - part-1-foundations
    - quantum-universe-axioms
created_at: 2026-11-20T17:30:00Z
updated_at: 2026-12-30T11:55:00Z
parent: qou-d4kh
---

Found by W14b while draining Ch 1 (PR #8577), not changed.

- `quantum-universes/quantum-universe-exists-proof.md`: "A richer witness is C = Rep(SU(2)) with A the regular representation. Both establish existence."
- `quantum-universes/quantum-universe-su2.md` (v): the braiding of Rep(SU(2)) is the flip, which is symmetric, and "a symmetric braiding induces none" of the well-ordering axiom 1 asks for; "the example verifies axioms 2–4 and is the symmetric point of a one-parameter family that verifies all four".

At most one is right. If (v) is right, the existence proof's second witness is not a witness and should be replaced by the deformed family (which needs Ch 2's parameter) or dropped; the trivial witness A = R (Omega^1 = 0) still stands, but whether its braiding satisfies axiom 1 should be checked by the same criterion. Content decision for the owner: which reading of axiom 1 is intended (does a symmetric braiding vacuously induce a well-founded ordering, or none at all).

Created by W14b (https://claude.ai/code/session_01VQDpPc68uEsyxoN3soj6Ws).

## 2026-11-21 — paper-structure drain (https://claude.ai/code/session_01Qmmkt8R1YXFpKDbBiKB3hh)

Still live on main; owner decision (which reading of axiom 1).

Report: docs/audits/2026-11-21-paper-structure-bean-drain.md on branch claude/paper-structure-drain-2026-11-21.

Ruling check (owner-rulings.md on main 2ae54ab401, 2026-11-21): no superseded premise (photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ = 2 − h⁴, fitted values in proofs) is used by this bean's finding.



## 2026-12-28 05:09Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



## 2026-12-28 05:37Z
The contradiction was already resolved on main: both blocks say the flip satisfies all four axioms, because axiom 1 needs only a well-founded order on braid words, and the Lean witness exists. The owner chose 'Fix the note, close the bean' (card in 'Prove so(N) and sp(N) braid relations', 05:25Z). litlfred/qou#21208 corrects the stale 2026-09-15 author note. Close this bean when that PR merges.

## 2026-12-30T11:55Z — Status-Lag Closure (`qou-y48h` Round 3, Worker S7 `qou-sw29`)
Verified PR `#21208` merged onto `origin/main` at `788d70f22b340a488253701a68aec576593d23f0` (`folio/meqou-foundations/quantum-universes/quantum-universe-su2.ts`, `docs/coordination/owner-rulings.md`) with `0` Rule §13a conjecture references, fulfilling the `2026-12-28 05:37Z` close condition. Flipping `in-progress -> completed`.
