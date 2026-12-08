---
# qou-rpe2
$schema: bean/1.0.0
title: Remark interpreting squier-burau-unitary-1984.pdf at QOU.Machinery.HeckeMonodromyJordan
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:19Z
updated_at: 2026-11-24T13:03:56Z
parent: qou-aqfj
---

Record the invariant-form statement next to the Burau-at-i monodromy work, together with what must be checked before it is used: whether the J_0 form and the corpus's Markov trace form agree (they are different objects on different modules), and what happens to the form's signature at the specialisation t = -1 / q = i where the corpus's eigenvalues collide. Deliberately not proposed as aid-proof: the Jordan-block proof is already sorry-free and does not need this, and the two forms have not been reconciled.

**From the source**
- Theorem (p. 199) and section 3 — There is a nonsingular matrix J_0 over Z[t,t^{-1}] with beta(w)* J_0 beta(w) = J_0 for all braid words; over Z[s,s^{-1}] (s^2 = t) a change of basis makes it Hermitian, and each generator acts as a unitary reflection.
  Use here: Supplies the standard invariant-form statement for the braid representation the corpus's Burau-at-i computation uses, and a citable anchor for the corpus's otherwise unsourced unitarity assertion.

Source: `library/squier-burau-unitary-1984/squier-burau-unitary-1984.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/squier-burau-unitary-1984/  ->  [squier1984]
  The Burau representation is unitary

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [squier1984] as the citation key when you do it.


## 2026-11-22 — remark drafted, PR #9127

Remark block written on branch claude/library-remarks-2026-11-22, draft PR https://github.com/litlfred/qou/pull/9127 (issue #9121). Locators read from the held PDF. Stays open until the PR merges.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu



## 2026-11-24 — Tranche 3 origin/main reconciliation

Verified on origin/main (acb646cc6fe): burau-invariant-form-prior-art.{md,ts} (Squier invariant form scoped at t = -1) landed in braids-and-knots in merged PR #9184 (0c5d908c3ff / dc8919ec7a3).
